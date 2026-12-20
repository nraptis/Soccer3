#ifndef SOCCER_SHIFT_WINDOW_HPP_
#define SOCCER_SHIFT_WINDOW_HPP_

#include <algorithm>
#include <cstddef>
#include <cstdio>
#include <bitset>

// A seed owns the order in which a stage will try the 4,095 nonzero windows.
struct ShiftWindowSeed {
    static constexpr std::size_t kWindowSize = 256U;
    static constexpr std::size_t kWindowCount = 1048576U / kWindowSize; // 4,096

    std::size_t mCandidateList[kWindowCount - 1U];

    ShiftWindowSeed() { }

    void Reset() {
        for (std::size_t aIndex = 0U; aIndex < (kWindowCount - 1U); aIndex++) {
            mCandidateList[aIndex] = aIndex + 1U;
        }
    }
};

// Each round keeps its picks in selection order after the stage moves on.
struct ShiftWindowRound {
    static constexpr std::size_t kSelectionCount = 8U;
    std::size_t mSelection[kSelectionCount];
};

class ShiftWindowStage {
public:
    void Reset() { mIgnoreListCount = 0U; }

    void Select(const ShiftWindowSeed &pSeed, ShiftWindowRound &pRound) {
        constexpr std::size_t kCount = ShiftWindowSeed::kWindowCount;

        // Block individual windows and complements from previous lists.
        std::fill_n(mBlocked, kCount, false);

        for (std::size_t i = 0U; i < mIgnoreListCount; ++i) {
            const std::size_t aWindow = mIgnoreList[i];

            if (aWindow > 0U && aWindow < kCount) {
                mBlocked[aWindow] = true;
                mBlocked[kCount - aWindow] = true;
            }
        }

        // Start with the difference between two empty subsets.
        mDifferences.reset();
        mDifferences.set(0U);

        std::size_t aRing = 0U;

        for (const std::size_t aWindow : pSeed.mCandidateList) {
            if (mIgnoreListCount == kIgnoreCapacity) {
                break;
            }

            if (!IsCandidateValid(aWindow)) {
                continue;
            }

            // Every existing difference can now include +window or -window.
            // Compute both from the original bitset before updating it.
            const std::size_t aWrap = kCount - aWindow;

            const auto aPlus = (mDifferences << aWindow) |
                               (mDifferences >> aWrap);

            const auto aMinus = (mDifferences >> aWindow) |
                                (mDifferences << aWrap);

            mDifferences |= aPlus | aMinus;

            pRound.mSelection[aRing++] = aWindow;
            mIgnoreList[mIgnoreListCount++] = aWindow;

            if (aRing == ShiftWindowRound::kSelectionCount) {
                return;
            }
        }

        std::fill(pRound.mSelection + aRing,
                  pRound.mSelection + ShiftWindowRound::kSelectionCount,
                  0U);

        const char *aReason = mIgnoreListCount == kIgnoreCapacity
                            ? "ignore list full"
                            : "exhausted candidates";

        std::printf("ShiftWindowStage::Select: %s after %zu of %zu picks this round\n",
                    aReason, aRing, ShiftWindowRound::kSelectionCount);
    }
    
    /*
    // Rebuild this round's grid and carry each selected window into subsequent rounds.
    void Select(const ShiftWindowSeed &pSeed, ShiftWindowRound &pRound) {
        std::fill_n(mBlocked, ShiftWindowSeed::kWindowCount, false);
        mBlocked[0] = true;
        for (std::size_t i = 0U; i < mIgnoreListCount; ++i) {
            const std::size_t aWindow = mIgnoreList[i];
            if (aWindow < ShiftWindowSeed::kWindowCount) {
                mBlocked[aWindow] = true;
            }
        }

        std::size_t aRing = 0U;
        for (const std::size_t aWindow : pSeed.mCandidateList) {
            if (!IsCandidateValid(aWindow)) {
                continue;
            }
            if (mIgnoreListCount == kIgnoreCapacity) {
                break;
            }

            pRound.mSelection[aRing] = aWindow;
            mIgnoreList[mIgnoreListCount++] = aWindow;
            mGrid[aRing][0] = aWindow;
            mBlocked[aWindow] = true;
            for (std::size_t aPriorRing = 0U; aPriorRing < aRing; ++aPriorRing) {
                // The prior ring's 2^aPriorRing sums occupy the next ring starting at that same index.
                const std::size_t aPriorCount = 1U << aPriorRing;
                for (std::size_t i = 0U; i < aPriorCount; ++i) {
                    std::size_t aSum = mGrid[aPriorRing][i] + aWindow;
                    if (aSum >= ShiftWindowSeed::kWindowCount) {
                        aSum -= ShiftWindowSeed::kWindowCount;
                    }
                    mGrid[aRing][aPriorCount + i] = aSum;
                    mBlocked[aSum] = true;
                }
            }
            ++aRing;
            if (aRing == ShiftWindowRound::kSelectionCount) {
                return;
            }
        }
        std::fill(pRound.mSelection + aRing, pRound.mSelection + ShiftWindowRound::kSelectionCount, 0U);
        const char *aReason = mIgnoreListCount == kIgnoreCapacity ? "ignore list full" : "exhausted candidates";
        std::printf("ShiftWindowStage::Select: %s after %zu of %zu picks this round\n",
                    aReason, aRing, ShiftWindowRound::kSelectionCount);
    }
    */
    
private:
    friend class ShiftWindowDiagnostics;

    static constexpr std::size_t kIgnoreCapacity = 288U;
    static constexpr std::size_t kRowSlots = 256U;

    std::size_t mIgnoreList[kIgnoreCapacity];
    std::size_t mIgnoreListCount = 0U;
    bool mBlocked[ShiftWindowSeed::kWindowCount];
    
    //std::size_t mGrid[ShiftWindowRound::kSelectionCount][kRowSlots];
    std::bitset<ShiftWindowSeed::kWindowCount> mDifferences;
    
    /*
    bool IsCandidateValid(std::size_t pWindow) const {
        return pWindow < ShiftWindowSeed::kWindowCount && !mBlocked[pWindow] && !mBlocked[ShiftWindowSeed::kWindowCount - pWindow];
    }
    */
    
    bool IsCandidateValid(std::size_t pWindow) const {
        return pWindow > 0U &&
               pWindow < ShiftWindowSeed::kWindowCount &&
               !mBlocked[pWindow] &&
               !mDifferences[pWindow];
    }
    
};

#endif // SOCCER_SHIFT_WINDOW_HPP_
