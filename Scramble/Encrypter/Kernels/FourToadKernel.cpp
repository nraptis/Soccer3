#include "FourToadKernel.hpp"

#include <algorithm>
#include <atomic>
#include <cstring>
#include <mutex>
#include <system_error>
#include <thread>

// Select the backend here without depending on Soccer3.hpp or shared helpers.
// Keep the project's existing IGNORE_SIMD switch for scalar builds.
#if (!defined(IGNORE_SIMD) || !IGNORE_SIMD) && (defined(__ARM_NEON) || defined(__ARM_NEON__))
#define SOCCER_FOUR_TOAD_USE_NEON 1
#include <arm_neon.h>
#else
#define SOCCER_FOUR_TOAD_USE_NEON 0
#endif

#if !SOCCER_FOUR_TOAD_USE_NEON && (!defined(IGNORE_SIMD) || !IGNORE_SIMD) && \
    (defined(__SSE2__) || defined(_M_X64) || (defined(_M_IX86_FP) && _M_IX86_FP >= 2))
#define SOCCER_FOUR_TOAD_USE_SSE2 1
#include <immintrin.h>
#else
#define SOCCER_FOUR_TOAD_USE_SSE2 0
#endif

namespace {
using Byte = std::uint8_t;
constexpr std::size_t kWindowBytes = FourToadKernel::kWindowBytes;
constexpr std::size_t kPackedWindowBytes = kWindowBytes / 4;
constexpr std::size_t kParallelBytes = 64U * 1024U;
constexpr std::size_t kWorkerCount = 4;

#if SOCCER_FOUR_TOAD_USE_NEON
using Vec = uint8x16_t;
inline Vec Load(const Byte *p) { return vld1q_u8(p); }
inline void Store(Byte *p, Vec v) { vst1q_u8(p, v); }
inline Vec Broadcast(Byte v) { return vdupq_n_u8(v); }
#elif SOCCER_FOUR_TOAD_USE_SSE2
// Keep 128-bit vectors in macOS x86 builds, even with AVX2 enabled.
// Rosetta was faster with this width. Native AVX2 builds elsewhere use 256.
#if defined(__AVX2__) && !defined(__APPLE__)
using Vec = __m256i;
#define TOAD_X86(op) _mm256_##op
#define TOAD_BITS(op) _mm256_##op##_si256
#else
using Vec = __m128i;
#define TOAD_X86(op) _mm_##op
#define TOAD_BITS(op) _mm_##op##_si128
#endif
inline Vec Load(const Byte *p) { return TOAD_BITS(loadu)(reinterpret_cast<const Vec *>(p)); }
inline void Store(Byte *p, Vec v) { TOAD_BITS(storeu)(reinterpret_cast<Vec *>(p), v); }
inline Vec Broadcast(Byte v) { return TOAD_X86(set1_epi8)(static_cast<char>(v)); }
template<int Shift>
inline void Exchange(Vec &a, Vec &b, Vec mask) {
    // Only fields that differ need flipping. The mask also discards bits
    // shifted across byte boundaries by the 16-bit shift instructions.
    const auto different = TOAD_BITS(xor)(b, TOAD_X86(srli_epi16)(a, Shift));
    const auto bits = TOAD_BITS(and)(different, mask);
    a = TOAD_BITS(xor)(a, TOAD_X86(slli_epi16)(bits, Shift));
    b = TOAD_BITS(xor)(b, bits);
}
#else
// Portable fallback. Process independent byte lanes using ordinary unsigned
// arithmetic. memcpy permits unaligned buffers and keeps the native byte order.
using Vec = std::uint64_t;
constexpr Vec kOnes = 0x0101010101010101ULL;
inline Vec Broadcast(Byte v) { return v * kOnes; }
inline Vec Load(const Byte *p) {
    Vec v;
    std::memcpy(&v, p, sizeof(v));
    return v;
}
inline void Store(Byte *p, Vec v) { std::memcpy(p, &v, sizeof(v)); }
#endif

constexpr std::size_t kWidth = sizeof(Vec);
static_assert(kPackedWindowBytes % kWidth == 0);
struct FourVectors {
    Vec a, b, c, d;
};

// The scratch buffer stores row pairs. In a group of four vectors,
// byte i holds pairs from i, i+width, i+2*width and i+3*width.
// Within a pair row A is the low bit and row B is the high bit.
struct RowPacker {
#if SOCCER_FOUR_TOAD_USE_NEON
    int8x16_t mShiftA, mShiftB;
    explicit RowPacker(const FourToadKernel::Stage &s)
        : mShiftA(vdupq_n_s8(static_cast<std::int8_t>(-static_cast<int>(s.mRowA)))),
          mShiftB(vdupq_n_s8(static_cast<std::int8_t>(-static_cast<int>(s.mRowB)))) {}

    Vec Pair(Vec v) const {
        return vsliq_n_u8(vshlq_u8(v, mShiftA), vshlq_u8(v, mShiftB), 1);
    }

    Vec Pack(FourVectors v) const {
        // Inserts discard all but the low two bits of each pair.
        const auto low = vsliq_n_u8(Pair(v.a), Pair(v.b), 2);
        const auto high = vsliq_n_u8(Pair(v.c), Pair(v.d), 2);
        return vsliq_n_u8(low, high, 4);
    }
#elif SOCCER_FOUR_TOAD_USE_SSE2
    __m128i mShiftA, mShiftB;
    explicit RowPacker(const FourToadKernel::Stage &s)
        : mShiftA(_mm_cvtsi32_si128(static_cast<int>(s.mRowA))),
          mShiftB(_mm_cvtsi32_si128(static_cast<int>(s.mRowB))) {}

    Vec Pair(Vec v) const {
        // Mask after shifting 16-bit lanes to discard any neighboring bits.
        const auto a = TOAD_BITS(and)(TOAD_X86(srl_epi16)(v, mShiftA), Broadcast(1));
        const auto b = TOAD_BITS(and)(TOAD_X86(srl_epi16)(v, mShiftB), Broadcast(1));
        return TOAD_BITS(or)(a, TOAD_X86(slli_epi16)(b, 1));
    }

    Vec Pack(FourVectors v) const {
        const auto low = TOAD_BITS(or)(Pair(v.a), TOAD_X86(slli_epi16)(Pair(v.b), 2));
        const auto high = TOAD_BITS(or)(Pair(v.c), TOAD_X86(slli_epi16)(Pair(v.d), 2));
        return TOAD_BITS(or)(low, TOAD_X86(slli_epi16)(high, 4));
    }
#else
    std::size_t mRowA, mRowB;
    explicit RowPacker(const FourToadKernel::Stage &s) : mRowA(s.mRowA), mRowB(s.mRowB) {}

    Vec Pair(Vec v) const {
        return ((v >> mRowA) & kOnes) | (((v >> mRowB) & kOnes) << 1);
    }

    Vec Pack(FourVectors v) const {
        return Pair(v.a) | (Pair(v.b) << 2) | (Pair(v.c) << 4) | (Pair(v.d) << 6);
    }
#endif
};

// Input vectors represent four windows. Output vectors represent four
// groups of consecutive byte offsets.
// Each output byte has the pairs from windows A, B, C, D at shifts 0, 2, 4, 6.
// First exchange nibbles between A/C and B/D, then exchange two-bit fields.
inline FourVectors Transpose(Vec a, Vec b, Vec c, Vec d) {
#if SOCCER_FOUR_TOAD_USE_NEON
    const auto even = Broadcast(0x33);
    const auto ac01 = vsliq_n_u8(a, c, 4);
    const auto ac23 = vsriq_n_u8(c, a, 4);
    const auto bd01 = vsliq_n_u8(b, d, 4);
    const auto bd23 = vsriq_n_u8(d, b, 4);
    return {vbslq_u8(even, ac01, vshlq_n_u8(bd01, 2)),
            vbslq_u8(even, vshrq_n_u8(ac01, 2), bd01),
            vbslq_u8(even, ac23, vshlq_n_u8(bd23, 2)),
            vbslq_u8(even, vshrq_n_u8(ac23, 2), bd23)};
#elif SOCCER_FOUR_TOAD_USE_SSE2
    Exchange<4>(a, c, Broadcast(0x0F));
    Exchange<4>(b, d, Broadcast(0x0F));
    Exchange<2>(a, b, Broadcast(0x33));
    Exchange<2>(c, d, Broadcast(0x33));
    return {a, b, c, d};
#else
    const auto word = [&](unsigned shift) {
        const Vec pairs = 3 * kOnes;
        return ((a >> shift) & pairs) | (((b >> shift) & pairs) << 2) |
               (((c >> shift) & pairs) << 4) | (((d >> shift) & pairs) << 6);
    };
    return {word(0), word(2), word(4), word(6)};
#endif
}

// A true gate gives an all-ones byte. XOR first, then clear the two gate
// positions. Ones in the current byte pass carries, zeros pass borrows.
template<bool Inverse>
inline Vec Change(Vec value, Vec word, Vec mask, [[maybe_unused]] const RowPacker &rows) {
#if SOCCER_FOUR_TOAD_USE_NEON
    const auto gate = vceqq_u8(vandq_u8(word, mask), mask);
    const auto key = vbicq_u8(veorq_u8(word, gate), mask);
    const auto changed = Inverse ? vsubq_u8(vbicq_u8(value, mask), key)
                                 : vaddq_u8(vorrq_u8(value, mask), key);
    return vbslq_u8(mask, value, changed);
#elif SOCCER_FOUR_TOAD_USE_SSE2
    const auto gate = TOAD_X86(cmpeq_epi8)(TOAD_BITS(and)(word, mask), mask);
    const auto key = TOAD_BITS(andnot)(mask, TOAD_BITS(xor)(word, gate));
    const auto changed = Inverse ? TOAD_X86(sub_epi8)(TOAD_BITS(andnot)(mask, value), key)
                                 : TOAD_X86(add_epi8)(TOAD_BITS(or)(value, mask), key);
    return TOAD_BITS(or)(TOAD_BITS(and)(mask, value), TOAD_BITS(andnot)(mask, changed));
#else
    constexpr Vec high = 0x80 * kOnes;
    constexpr Vec low = ~high;
    // Expand one AND result per byte to 0x00 or 0xFF in that byte.
    const Vec both = (word >> rows.mRowA) & (word >> rows.mRowB) & kOnes;
    const Vec gate = both * 255;
    const Vec key = (word ^ gate) & ~mask;
    const Vec base = Inverse ? (value & ~mask) : (value | mask);
    // Reserve bit 7 to contain carry or borrow, then restore its contribution.
    const Vec changed = Inverse ? (((base | high) - (key & low)) ^ (~(base ^ key) & high))
                                : (((base & low) + (key & low)) ^ ((base ^ key) & high));
    return (value & mask) | (changed & ~mask);
#endif
}

#if SOCCER_FOUR_TOAD_USE_SSE2
#undef TOAD_X86
#undef TOAD_BITS
#endif

struct StagePlan {
    std::array<std::size_t, 4> mRotations;
    RowPacker mPacker;
    Vec mMask;

    StagePlan(const FourToadKernel::Stage &pStage, std::size_t pWindowCount)
        : mRotations(pStage.mWindowRotations), mPacker(pStage),
          mMask(Broadcast(static_cast<Byte>((1U << pStage.mRowA) | (1U << pStage.mRowB)))) {
        for (auto &aRotation : mRotations) {
            aRotation %= pWindowCount;
        }
    }

    void PackRows(const Byte *pInput, Byte *pPairs, std::size_t pBegin, std::size_t pEnd) const {
        const auto aPacker = mPacker;
        for (auto i = pBegin * kWindowBytes; i < pEnd * kWindowBytes; i += 4 * kWidth) {
            const auto *p = pInput + i;
            Store(pPairs + i / 4, aPacker.Pack({Load(p), Load(p + kWidth),
                                               Load(p + 2 * kWidth), Load(p + 3 * kWidth)}));
        }
    }

    template<bool Inverse, bool PackNext>
    void Transform(const Byte *pInput, Byte *pOutput, const Byte *pPairs,
                   std::size_t pWindowCount, std::size_t pBegin, std::size_t pEnd,
                   const RowPacker *pNext = nullptr, Byte *pNextPairs = nullptr) const {
        const auto aMask = mMask;
        const auto aPacker = mPacker;
        const auto aNextPacker = PackNext ? *pNext : mPacker;
        auto aSamples = mRotations;
        for (auto &aSample : aSamples) {
            aSample = (aSample + pBegin) % pWindowCount;
        }

        // Process contiguous runs up to the next wrap of any source window.
        while (pBegin < pEnd) {
            auto aCount = pEnd - pBegin;
            for (auto aSample : aSamples) {
                aCount = std::min(aCount, pWindowCount - aSample);
            }
            const auto *aA = pPairs + aSamples[0] * kPackedWindowBytes;
            const auto *aB = pPairs + aSamples[1] * kPackedWindowBytes;
            const auto *aC = pPairs + aSamples[2] * kPackedWindowBytes;
            const auto *aD = pPairs + aSamples[3] * kPackedWindowBytes;
            for (std::size_t i = 0; i < aCount * kPackedWindowBytes; i += kWidth) {
                const auto aWords = Transpose(Load(aA + i), Load(aB + i), Load(aC + i), Load(aD + i));
                const auto aOffset = pBegin * kPackedWindowBytes + i;
                const auto *aSource = pInput + 4 * aOffset;
                auto *aDestination = pOutput + 4 * aOffset;
                const FourVectors aValues{
                    Change<Inverse>(Load(aSource), aWords.a, aMask, aPacker),
                    Change<Inverse>(Load(aSource + kWidth), aWords.b, aMask, aPacker),
                    Change<Inverse>(Load(aSource + 2 * kWidth), aWords.c, aMask, aPacker),
                    Change<Inverse>(Load(aSource + 3 * kWidth), aWords.d, aMask, aPacker)};
                Store(aDestination, aValues.a);
                Store(aDestination + kWidth, aValues.b);
                Store(aDestination + 2 * kWidth, aValues.c);
                Store(aDestination + 3 * kWidth, aValues.d);
                if constexpr (PackNext) {
                    Store(pNextPairs + aOffset, aNextPacker.Pack(aValues));
                }
            }
            pBegin += aCount;
            for (auto &aSample : aSamples) {
                aSample += aCount;
                if (aSample == pWindowCount) {
                    aSample = 0;
                }
            }
        }
    }
};

// The final arrival publishes the entire stage. Keep the count off the
// cache line polled by readers and only sleep if the wait is prolonged.
class StageBarrier {
public:
    void Wait() {
        const auto aPhase = mPhase.load(std::memory_order_relaxed);
        if (mRemaining.fetch_sub(1, std::memory_order_acq_rel) == 1) {
            mRemaining.store(kWorkerCount, std::memory_order_relaxed);
            mPhase.fetch_add(1, std::memory_order_release);
            mPhase.notify_all();
        } else {
            constexpr unsigned kSpinLimit = 24000;
            for (unsigned i = 0; i < kSpinLimit; ++i) {
                if (mPhase.load(std::memory_order_acquire) != aPhase) {
                    return;
                }
            }
            mPhase.wait(aPhase, std::memory_order_acquire);
        }
    }

private:
    alignas(128) std::atomic<unsigned> mRemaining{kWorkerCount};
    alignas(128) std::atomic<unsigned> mPhase{0};
};

struct FourToadKernelJob {
    const std::array<StagePlan, 4> &mStages;
    const Byte *mSource;
    Byte *mDestination;
    Byte *mPairs;
    std::size_t mWindowCount;
    bool mInverse;
    Byte *mNextPairs = nullptr;

    template<bool Inverse>
    void RunStages(std::size_t pWorker, StageBarrier *pBarrier) const {
        // Divide the endpoints separately so uneven partitions keep every window.
        const auto aBegin = pBarrier ? mWindowCount * pWorker / kWorkerCount : 0;
        const auto aEnd = pBarrier ? mWindowCount * (pWorker + 1) / kWorkerCount : mWindowCount;
        const auto *aInput = mSource;
        auto *aPairs = mPairs;
        auto *aNextPairs = mNextPairs;

        for (std::size_t aStep = 0; aStep < mStages.size(); ++aStep) {
            const auto aIndex = Inverse ? mStages.size() - 1 - aStep : aStep;
            const auto &aStage = mStages[aIndex];
            const bool aHasNext = aStep + 1 < mStages.size();
            if (aStep == 0 || !aNextPairs) {
                aStage.PackRows(aInput, aPairs, aBegin, aEnd);
                if (pBarrier) {
                    pBarrier->Wait();
                }
            }
            if (aNextPairs && aHasNext) {
                // Pack the next rows from this stage's result, never from the
                // original block. Distinct buffers keep current reads stable.
                const auto &aNext = mStages[Inverse ? aIndex - 1 : aIndex + 1];
                aStage.Transform<Inverse, true>(aInput, mDestination, aPairs, mWindowCount,
                                               aBegin, aEnd, &aNext.mPacker, aNextPairs);
                std::swap(aPairs, aNextPairs);
            } else {
                aStage.Transform<Inverse, false>(aInput, mDestination, aPairs, mWindowCount, aBegin, aEnd);
            }
            if (pBarrier && aHasNext) {
                pBarrier->Wait();
            }
            aInput = mDestination;
        }
    }

    void Run(std::size_t pWorker, StageBarrier *pBarrier) const {
        if (mInverse) {
            RunStages<true>(pWorker, pBarrier);
        } else {
            RunStages<false>(pWorker, pBarrier);
        }
    }
};

// One team serves all four stages. The caller owns one partition.
class FourToadKernelWorkers {
public:
    FourToadKernelWorkers() {
        try {
            for (std::size_t aIndex = 0; aIndex < mThreads.size(); ++aIndex) {
                mThreads[aIndex] = std::thread(&FourToadKernelWorkers::WorkerLoop, this, aIndex + 1);
            }
            mAvailable = true;
        } catch (const std::system_error &) {
            Stop(); // A partial team cannot enter the barrier.
        }
    }

    ~FourToadKernelWorkers() { Stop(); }

    void Run(const FourToadKernelJob &pJob) {
        if (!mAvailable) {
            pJob.Run(0, nullptr);
            return;
        }
        const std::lock_guard aLock(mSubmission);
        auto aJob = pJob;
        if (aJob.mWindowCount <= mPipelinePairs.size() / kPackedWindowBytes) {
            aJob.mNextPairs = mPipelinePairs.data();
        }
        mJob = &aJob;
        WakeWorkers();
        aJob.Run(0, &mBarrier);
        mBarrier.Wait(); // All helpers have finished using pJob.
        mJob = nullptr;
    }

    static void ZeroPackedKeys(std::span<std::uint8_t> pPackedKeys) {
        const std::lock_guard aLock(mSubmission);

        for (volatile std::uint8_t &aByte : pPackedKeys) {
            aByte = 0U;
        }

        for (volatile std::uint8_t &aByte : mPipelinePairs) {
            aByte = 0U;
        }
    }

private:
    void WorkerLoop(std::size_t pWorker) {
        unsigned aGeneration = 0;
        for (;;) {
            mGeneration.wait(aGeneration);
            aGeneration = mGeneration.load();
            const auto *aJob = mJob;
            if (!aJob) {
                return;
            }
            aJob->Run(pWorker, &mBarrier);
            mBarrier.Wait();
        }
    }

    void WakeWorkers() {
        mGeneration.fetch_add(1);
        mGeneration.notify_all();
    }

    void Stop() {
        mJob = nullptr;
        WakeWorkers();
        for (auto &aThread : mThreads) {
            if (aThread.joinable()) {
                aThread.join();
            }
        }
    }

    std::array<std::thread, kWorkerCount - 1> mThreads;
    alignas(128) inline static std::array<std::uint8_t, FourToadKernel::kBlockBytes / 4U> mPipelinePairs{};
    std::atomic<unsigned> mGeneration{0};
    StageBarrier mBarrier;
    inline static std::mutex mSubmission;

    const FourToadKernelJob *mJob = nullptr;
    bool mAvailable = false;
};

bool Overlaps(const std::uint8_t *pFirst, std::size_t pFirstLength,
              const std::uint8_t *pSecond, std::size_t pSecondLength) {
    const auto aFirst = reinterpret_cast<std::uintptr_t>(pFirst);
    const auto aSecond = reinterpret_cast<std::uintptr_t>(pSecond);
    return aFirst <= aSecond ? aSecond - aFirst < pFirstLength : aFirst - aSecond < pSecondLength;
}
} // namespace

FourToadKernel::FourToadKernel(Stage pFirst, Stage pSecond, Stage pThird, Stage pFourth,
                   std::span<std::uint8_t> pPackedKeys)
    : Kernel(KernelType::kFourToadKernel), mStages{pFirst, pSecond, pThird, pFourth}, mPackedKeys(pPackedKeys) {}

FourToadKernel::FourToadKernel(Stage pFirst, Stage pSecond, Stage pThird, Stage pFourth,
                              std::uint8_t *pPackedKeys)
    : FourToadKernel(pFirst, pSecond, pThird, pFourth,
                     std::span<std::uint8_t>(pPackedKeys, pPackedKeys ? kBlockBytes / 4U : 0U)) {}

bool FourToadKernel::SealData(const std::uint8_t *pSource, std::uint8_t *, std::uint8_t *pDestination,
                        std::size_t pLength, KernelErrorCode *pErrorCode) const {
    return Apply(false, pSource, pDestination, pLength, pErrorCode);
}

bool FourToadKernel::UnsealData(const std::uint8_t *pSource, std::uint8_t *, std::uint8_t *pDestination,
                          std::size_t pLength, KernelErrorCode *pErrorCode) const {
    return Apply(true, pSource, pDestination, pLength, pErrorCode);
}

bool FourToadKernel::Apply(bool pInverse, const std::uint8_t *pSource, std::uint8_t *pDestination,
                     std::size_t pLength, KernelErrorCode *pErrorCode) const {
    if (pLength == 0) {
        SetKernelErrorCode(pErrorCode, KernelErrorCode::kNone);
        return true;
    }
    if (pLength % kWindowBytes != 0) {
        SetKernelErrorCode(pErrorCode, KernelErrorCode::kInvalidLength);
        return false;
    }
    if (!pSource || !pDestination) {
        SetKernelErrorCode(pErrorCode, KernelErrorCode::kNullBuffer);
        return false;
    }
    const auto aKeyLength = pLength / 4;
    if (!mPackedKeys.data() || mPackedKeys.size() < aKeyLength) {
        SetKernelErrorCode(pErrorCode, KernelErrorCode::kInvalidParameter);
        return false;
    }
    if (Overlaps(pSource, pLength, pDestination, pLength) ||
        Overlaps(mPackedKeys.data(), aKeyLength, pSource, pLength) ||
        Overlaps(mPackedKeys.data(), aKeyLength, pDestination, pLength)) {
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
    const std::array aPlans = {StagePlan(mStages[0], aWindows), StagePlan(mStages[1], aWindows),
                               StagePlan(mStages[2], aWindows), StagePlan(mStages[3], aWindows)};
    const FourToadKernelJob aJob{aPlans, pSource, pDestination, mPackedKeys.data(), aWindows, pInverse};
    if (pLength < kParallelBytes) {
        aJob.Run(0, nullptr);
    } else {
        static FourToadKernelWorkers aWorkers;
        aWorkers.Run(aJob);
    }
    SetKernelErrorCode(pErrorCode, KernelErrorCode::kNone);
    return true;
}

void FourToadKernel::Zero() {
    FourToadKernelWorkers::ZeroPackedKeys(mPackedKeys);
    mStages = {};
    mPackedKeys = {};
}
