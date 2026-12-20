#include "FourAmphibian.hpp"

#include <algorithm>
#include <atomic>
#include <memory>
#include <mutex>
#include <thread>
#include <vector>

#if (!defined(IGNORE_SIMD) || !IGNORE_SIMD) && (defined(__ARM_NEON) || defined(__ARM_NEON__))
#include <arm_neon.h>
#define AMPHIBIAN_NEON 1
#else
#define AMPHIBIAN_NEON 0
#endif

namespace {
using Byte = std::uint8_t;
constexpr std::size_t kWindowBytes = FourAmphibian::kWindowBytes;

struct Plan {
    std::array<std::size_t, 4> mRotations;
    std::size_t mRowA, mRowB;
    Byte mProtected, mLowest;

    Plan(const FourAmphibian::Stage &pStage, std::size_t pWindows)
        : mRotations(pStage.mWindowRotations), mRowA(pStage.mRowA), mRowB(pStage.mRowB) {
        for (auto &aOffset : mRotations) {
            aOffset %= pWindows;
        }
        mProtected = static_cast<Byte>((1U << mRowA) | (1U << mRowB));
        const unsigned aWritable = static_cast<Byte>(~mProtected);
        mLowest = static_cast<Byte>(aWritable & (0U - aWritable));
    }
};

// The caller participates. Helpers sleep between block calls and keep the
// same destination ranges across stages, even when the window count is uneven.
class Team {
public:
    explicit Team(std::size_t pCount) : mCount(pCount), mRemaining(static_cast<unsigned>(pCount)) {
        mThreads.reserve(mCount - 1);
        try {
            for (std::size_t i = 1; i < mCount; ++i) {
                mThreads.emplace_back([this, i] {
                    unsigned aTicket = 0;
                    for (;;) {
                        mTicket.wait(aTicket, std::memory_order_acquire);
                        aTicket = mTicket.load(std::memory_order_acquire);
                        if (!mWork) {
                            return;
                        }
                        mWork(mContext, i);
                        Sync();
                    }
                });
            }
        } catch (...) {
            Stop();
            throw;
        }
    }

    ~Team() {
        Stop();
    }

    template<class Function>
    void Submit(std::size_t pWindows, Function pRun) {
        const std::lock_guard aLock(mMutex);
        auto aTask = [&](std::size_t pIndex) {
            pRun(pWindows * pIndex / mCount, pWindows * (pIndex + 1) / mCount, this);
        };
        mContext = &aTask;
        mWork = [](void *pTask, std::size_t pIndex) {
            (*static_cast<decltype(aTask) *>(pTask))(pIndex);
        };
        Wake();
        aTask(0);
        Sync();
        mContext = nullptr;
    }

    // The last arrival publishes all writes before any worker switches buffers.
    // Keep the counter off the cache line polled by the other workers. Wait
    // briefly in user space for short stages, then sleep on a delayed peer.
    void Sync() {
        const auto aPhase = mPhase.load(std::memory_order_relaxed);
        if (mRemaining.fetch_sub(1, std::memory_order_acq_rel) == 1) {
            mRemaining.store(static_cast<unsigned>(mCount), std::memory_order_relaxed);
            mPhase.fetch_add(1, std::memory_order_release);
            mPhase.notify_all();
        } else {
            constexpr unsigned kSpinLimit = 48000;
            for (unsigned i = 0; i < kSpinLimit; ++i) {
                if (mPhase.load(std::memory_order_acquire) != aPhase) {
                    return;
                }
            }
            mPhase.wait(aPhase, std::memory_order_acquire);
        }
    }

private:
    void Wake() {
        mTicket.fetch_add(1, std::memory_order_release);
        mTicket.notify_all();
    }

    void Stop() {
        mWork = nullptr;
        Wake();
        for (auto &aThread : mThreads) {
            aThread.join();
        }
    }

    std::size_t mCount;
    std::mutex mMutex;
    std::vector<std::thread> mThreads;
    void *mContext = nullptr;
    void (*mWork)(void *, std::size_t) = nullptr;
    std::atomic<unsigned> mTicket{0};
    alignas(128) std::atomic<unsigned> mRemaining;
    alignas(128) std::atomic<unsigned> mPhase{0};
};

constexpr std::size_t kMaxWorkers = 16;

// Both directions and all kernel instances of a given width reuse one team.
Team &GetTeam(std::size_t pCount) {
    static std::array<std::once_flag, kMaxWorkers + 1> aFlags;
    static std::array<std::unique_ptr<Team>, kMaxWorkers + 1> aTeams;
    std::call_once(aFlags[pCount], [pCount] {
        aTeams[pCount] = std::make_unique<Team>(pCount);
    });
    return *aTeams[pCount];
}

// All four streams move forward one window at a time. Split only at wrap
// points so the inner loop can advance contiguous pointers.
template<class Function>
void WalkWindows(const Plan &pPlan, std::size_t pWindows, std::size_t pBegin,
                 std::size_t pEnd, Function pWork) {
    auto aSource = pPlan.mRotations;
    for (auto &aWindow : aSource) {
        aWindow = (aWindow + pBegin) % pWindows;
    }
    while (pBegin < pEnd) {
        const auto aLastSource = *std::max_element(aSource.begin(), aSource.end());
        const auto aCount = std::min(pEnd - pBegin, pWindows - aLastSource);
        pWork(pBegin, aSource, aCount);
        pBegin += aCount;
        for (auto &aWindow : aSource) {
            aWindow += aCount;
            if (aWindow == pWindows) {
                aWindow = 0;
            }
        }
    }
}

#if AMPHIBIAN_NEON
using Vector = uint8x16_t;

// Only bits 0 and 1 matter here. Pack discards the remaining six bits.
struct Pair {
    int8x16_t mShiftA, mShiftB;
    explicit Pair(const Plan &pPlan)
        : mShiftA(vdupq_n_s8(static_cast<int8_t>(-static_cast<int>(pPlan.mRowA)))),
          mShiftB(vdupq_n_s8(static_cast<int8_t>(-static_cast<int>(pPlan.mRowB)))) {}

    Vector operator()(Vector pBytes) const {
        return vsliq_n_u8(vshlq_u8(pBytes, mShiftA), vshlq_u8(pBytes, mShiftB), 1);
    }
};

// Only the low two bits of each input survive the three inserts.
inline Vector Pack(Vector pA, Vector pB, Vector pC, Vector pD) {
    return vsliq_n_u8(vsliq_n_u8(pA, pB, 2), vsliq_n_u8(pC, pD, 2), 4);
}

template<bool Inverse>
inline Vector Change(Vector pCurrent, Vector pPacked, Vector pMask, Vector pLowest) {
    const auto aGate = vceqq_u8(vandq_u8(pPacked, pMask), pMask);
    const auto aKey = vbicq_u8(veorq_u8(pPacked, vandq_u8(aGate, pLowest)), pMask);
    // Ones bridge carries and zeros bridge borrows across protected positions.
    const auto aChanged = Inverse ? vsubq_u8(vbicq_u8(pCurrent, pMask), aKey)
                                  : vaddq_u8(vorrq_u8(pCurrent, pMask), aKey);
    return vbslq_u8(pMask, pCurrent, aChanged);
}

// Store four groups of 16 row pairs in 16 bytes. Byte i contains the
// selected bits of offsets i, i+16, i+32 and i+48 in increasing order.
inline Vector ReadPairs(const Byte *pSource, const Pair &pPair) {
    return Pack(pPair(vld1q_u8(pSource)), pPair(vld1q_u8(pSource + 16)),
                pPair(vld1q_u8(pSource + 32)), pPair(vld1q_u8(pSource + 48)));
}

// Transpose four two-bit fields. Each output vector now holds A, B, C, D
// from the same offset of the four windows, at bit positions 0, 2, 4, 6.
inline uint8x16x4_t Transpose(Vector pA, Vector pB, Vector pC, Vector pD) {
    const auto aEven = vdupq_n_u8(0x33);
    const auto aAC01 = vsliq_n_u8(pA, pC, 4);
    const auto aAC23 = vsriq_n_u8(pC, pA, 4);
    const auto aBD01 = vsliq_n_u8(pB, pD, 4);
    const auto aBD23 = vsriq_n_u8(pD, pB, 4);
    return {{vbslq_u8(aEven, aAC01, vshlq_n_u8(aBD01, 2)),
             vbslq_u8(aEven, vshrq_n_u8(aAC01, 2), aBD01),
             vbslq_u8(aEven, aAC23, vshlq_n_u8(aBD23, 2)),
             vbslq_u8(aEven, vshrq_n_u8(aAC23, 2), aBD23)}};
}

template<bool Inverse, bool PackNext>
void Transform(const Plan &pPlan, const Plan &pNext, const Byte *pInput, Byte *pOutput,
               const Byte *pPairs, Byte *pNextPairs, std::size_t pWindows,
               std::size_t pBegin, std::size_t pEnd) {
    const Pair aPair(pNext);
    const auto aMask = vdupq_n_u8(pPlan.mProtected);
    const auto aLowest = vdupq_n_u8(pPlan.mLowest);
    constexpr auto kPairs = kWindowBytes / 4;
    WalkWindows(pPlan, pWindows, pBegin, pEnd, [&](auto pFirst, const auto &pSamples, auto pCount) {
        const auto *aA = pPairs + pSamples[0] * kPairs;
        const auto *aB = pPairs + pSamples[1] * kPairs;
        const auto *aC = pPairs + pSamples[2] * kPairs;
        const auto *aD = pPairs + pSamples[3] * kPairs;
        for (std::size_t i = 0; i < pCount * kPairs; i += 16) {
            const auto aPacked = Transpose(vld1q_u8(aA + i), vld1q_u8(aB + i),
                                           vld1q_u8(aC + i), vld1q_u8(aD + i));
            const auto aOffset = pFirst * kPairs + i;
            const auto *aCurrent = pInput + 4 * aOffset;
            auto *aResult = pOutput + 4 * aOffset;
            const auto a0 = Change<Inverse>(vld1q_u8(aCurrent), aPacked.val[0], aMask, aLowest);
            const auto a1 = Change<Inverse>(vld1q_u8(aCurrent + 16), aPacked.val[1], aMask, aLowest);
            const auto a2 = Change<Inverse>(vld1q_u8(aCurrent + 32), aPacked.val[2], aMask, aLowest);
            const auto a3 = Change<Inverse>(vld1q_u8(aCurrent + 48), aPacked.val[3], aMask, aLowest);
            vst1q_u8(aResult, a0);
            vst1q_u8(aResult + 16, a1);
            vst1q_u8(aResult + 32, a2);
            vst1q_u8(aResult + 48, a3);
            if constexpr (PackNext) {
                vst1q_u8(pNextPairs + aOffset, Pack(aPair(a0), aPair(a1), aPair(a2), aPair(a3)));
            }
        }
    });
}
#endif

template<bool Inverse>
void RunRange(const std::array<Plan, 4> &pPlans, const Byte *pSource, Byte *pWorker,
              Byte *pDestination, std::size_t pWindows, std::size_t pBegin,
              std::size_t pEnd, Team *pTeam) {
    const auto *aInput = pSource;
#if AMPHIBIAN_NEON
    // Each array contains two bits per input byte. All remote reads use these
    // immutable pairs, so we can update the destination in place after stage 1.
    const Pair aPair(pPlans[Inverse ? 3 : 0]);
    auto *aPairs = pWorker;
    auto *aNextPairs = pWorker + pWindows * (kWindowBytes / 4);
    for (std::size_t i = pBegin * kWindowBytes; i < pEnd * kWindowBytes; i += 64) {
        vst1q_u8(aPairs + i / 4, ReadPairs(pSource + i, aPair));
    }
    if (pTeam) {
        pTeam->Sync();
    }
#endif
    for (std::size_t aStep = 0; aStep < 4; ++aStep) {
        const auto aIndex = Inverse ? 3 - aStep : aStep;
        const auto &aPlan = pPlans[aIndex];
#if AMPHIBIAN_NEON
        if (aStep < 3) {
            const auto aNext = Inverse ? aIndex - 1 : aIndex + 1;
            Transform<Inverse, true>(aPlan, pPlans[aNext], aInput, pDestination,
                                     aPairs, aNextPairs, pWindows, pBegin, pEnd);
        } else {
            Transform<Inverse, false>(aPlan, aPlan, aInput, pDestination,
                                      aPairs, aNextPairs, pWindows, pBegin, pEnd);
        }
        aInput = pDestination;
        std::swap(aPairs, aNextPairs);
#else
        // Portable path. Use a separate output so the four source windows
        // always refer to the exact same stage input.
        Byte *aOutput = (aStep % 2 == 0) ? pWorker : pDestination;
        WalkWindows(aPlan, pWindows, pBegin, pEnd, [&](auto pFirst, const auto &pSamples, auto pCount) {
            const auto *aA = aInput + pSamples[0] * kWindowBytes;
            const auto *aB = aInput + pSamples[1] * kWindowBytes;
            const auto *aC = aInput + pSamples[2] * kWindowBytes;
            const auto *aD = aInput + pSamples[3] * kWindowBytes;
            const auto *aCurrent = aInput + pFirst * kWindowBytes;
            auto *aResult = aOutput + pFirst * kWindowBytes;
            const auto aPair = [&](Byte pValue) {
                return ((pValue >> aPlan.mRowA) & 1U) | (((pValue >> aPlan.mRowB) & 1U) << 1);
            };
            for (std::size_t i = 0; i < pCount * kWindowBytes; ++i) {
                unsigned aPacked = aPair(aA[i]) | (aPair(aB[i]) << 2) |
                                   (aPair(aC[i]) << 4) | (aPair(aD[i]) << 6);
                const unsigned aMask = aPlan.mProtected;
                if ((aPacked & aMask) == aMask) {
                    aPacked ^= aPlan.mLowest;
                }
                const unsigned aKey = aPacked & ~aMask;
                const unsigned aValue = aCurrent[i];
                const unsigned aChanged = Inverse ? (aValue & ~aMask) - aKey : (aValue | aMask) + aKey;
                aResult[i] = static_cast<Byte>((aValue & aMask) | (aChanged & ~aMask));
            }
        });
        aInput = aOutput;
#endif
        if (pTeam && aStep < 3) {
            pTeam->Sync();
        }
    }
}

bool Overlap(const Byte *pA, const Byte *pB, std::size_t pLength) {
    const auto a = reinterpret_cast<std::uintptr_t>(pA);
    const auto b = reinterpret_cast<std::uintptr_t>(pB);
    return a < b ? b - a < pLength : a - b < pLength;
}
} // namespace

FourAmphibian::FourAmphibian(Stage pFirst, Stage pSecond, Stage pThird, Stage pFourth,
                             std::size_t pWorkers)
    : Kernel(KernelType::kNone), mStages{pFirst, pSecond, pThird, pFourth},
      mWorkers(std::clamp<std::size_t>(pWorkers, 1, kMaxWorkers)) {}

bool FourAmphibian::SealData(const Byte *pSource, Byte *pWorker, Byte *pDestination,
                             std::size_t pLength, KernelErrorCode *pErrorCode) const {
    return Apply(false, pSource, pWorker, pDestination, pLength, pErrorCode);
}

bool FourAmphibian::UnsealData(const Byte *pSource, Byte *pWorker, Byte *pDestination,
                               std::size_t pLength, KernelErrorCode *pErrorCode) const {
    return Apply(true, pSource, pWorker, pDestination, pLength, pErrorCode);
}

bool FourAmphibian::Apply(bool pInverse, const Byte *pSource, Byte *pWorker, Byte *pDestination,
                          std::size_t pLength, KernelErrorCode *pErrorCode) const {
    SetKernelErrorCode(pErrorCode, KernelErrorCode::kNone);
    if (pLength == 0) {
        return true;
    }
    if (pLength % kWindowBytes != 0) {
        SetKernelErrorCode(pErrorCode, KernelErrorCode::kInvalidLength);
        return false;
    }
    if (!pSource || !pWorker || !pDestination) {
        SetKernelErrorCode(pErrorCode, KernelErrorCode::kNullBuffer);
        return false;
    }
    if (Overlap(pSource, pDestination, pLength) || Overlap(pSource, pWorker, pLength) ||
        Overlap(pWorker, pDestination, pLength)) {
        SetKernelErrorCode(pErrorCode, KernelErrorCode::kAliasedBuffer);
        return false;
    }
    for (const auto &aStage : mStages) {
        if (aStage.mRowA >= 8 || aStage.mRowB >= 8 || aStage.mRowA == aStage.mRowB) {
            SetKernelErrorCode(pErrorCode, KernelErrorCode::kInvalidParameter);
            return false;
        }
    }
    const auto aWindows = pLength / kWindowBytes;
    const std::array aPlans{Plan(mStages[0], aWindows), Plan(mStages[1], aWindows),
                            Plan(mStages[2], aWindows), Plan(mStages[3], aWindows)};
    const auto aRun = [&](std::size_t pBegin, std::size_t pEnd, Team *pTeam) {
        if (pInverse) {
            RunRange<true>(aPlans, pSource, pWorker, pDestination, aWindows, pBegin, pEnd, pTeam);
        } else {
            RunRange<false>(aPlans, pSource, pWorker, pDestination, aWindows, pBegin, pEnd, pTeam);
        }
    };
    if (mWorkers > 1 && pLength >= 64 * 1024) {
        GetTeam(mWorkers).Submit(aWindows, aRun);
    } else {
        aRun(0, aWindows, nullptr);
    }
    return true;
}

void FourAmphibian::Zero() {
    mStages = {};
}
