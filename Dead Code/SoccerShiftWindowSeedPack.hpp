#ifndef SOCCER_SHIFT_WINDOW_SEED_PACK_HPP_
#define SOCCER_SHIFT_WINDOW_SEED_PACK_HPP_

#include <bit>
#include <bitset>
#include <cstddef>
#include <cstdint>
#include <limits>
#include <utility>

// Archived with SoccerRBPStackData. WindowBytes is the physical window size within a 1 MiB block. SelectedCount
// is XYZ: the number of window INDICES written to mWindow, not byte offsets.
// The private permutation and the numeric fallback both use 1..N-1 inclusive,
// where N=1 MiB/WindowBytes. Zero is the identity rotation.
//
// XYZ math: after n choices, a new value conflicts iff it is a difference of
// two existing subset sums modulo N. There are at most 3^n such differences
// (coefficients -1,0,+1). Counting I ignored indices and zero separately,
// 3^(XYZ-1)+I+1 < N guarantees a candidate remains before every strict choice.
// The three manual presets choose the largest XYZ supported by this bound:
//   bytes     N       XYZ    3^(XYZ-1)    guaranteed ignore capacity I
//     256     4096       8        2187                  1907
//      64    16384       9        6561                  9821
//      32    32768      10       19683                 13083
// These are conservative sufficient bounds, not a claim that larger selections
// cannot exist. Duplicate/out-of-range ignore entries only loosen the bound.
template<std::size_t WindowBytes, std::size_t SelectedCount>
class SoccerShiftWindowSeedPack {
public:
    static constexpr std::size_t kBlockBytes = 1048576U;
    static_assert(WindowBytes > 0U && kBlockBytes % WindowBytes == 0U);
    static constexpr std::size_t kWindowBytes = WindowBytes;
    static constexpr std::size_t kWindowCount = kBlockBytes / WindowBytes;
    static_assert(kWindowCount >= 4U && std::has_single_bit(kWindowCount));
    static_assert(SelectedCount > 0U);
    static constexpr std::size_t kListCount = kWindowCount - 1U;
    static constexpr std::size_t kSelectedCount = SelectedCount;
    static constexpr std::size_t kSignedDifferenceBound = [] {
        std::size_t aBound = 1U;
        for (std::size_t i = 1U; i < SelectedCount; ++i) {
            if (aBound > kWindowCount / 3U) return kWindowCount;
            aBound *= 3U;
        }
        return aBound;
    }();
    static constexpr bool kHasStrictSelectionGuarantee = kSignedDifferenceBound < kListCount;
    static constexpr std::size_t kStrictIgnoreCapacity = kHasStrictSelectionGuarantee
        ? kListCount - 1U - kSignedDifferenceBound : 0U;

    std::size_t mWindow[SelectedCount]{};

    SoccerShiftWindowSeedPack() { Reset(); }

    // Restore the private list to 1..N-1 and clear choices and diagnostics.
    void Reset() {
        for (std::size_t i = 0U; i < kListCount; ++i) mList[i] = i + 1U;
        for (auto &aWindow : mWindow) aWindow = 0U;
        mShuffleBytesRead = 0U;
        mShuffleComplete = false;
        mSelectionPass = 0U;
        mCombinationSafeCount = 0U;
    }

    // Consume at most pLength bytes starting at pEntropy+pOffset. The caller
    // supplies a buffer covering that range. This shuffles the current list.
    // Forward Fisher-Yates fixes entries from the front; pReverse fixes them
    // from the back. Both read entropy forwards and use rejection, not modulo,
    // for uniform swap choices. A short range leaves a partial permutation;
    // IsShuffleComplete()/GetShuffleBytesRead() describe THIS call's pass.
    void Shuffle(const std::uint8_t *pEntropy, std::size_t pOffset,
                 std::size_t pLength, bool pReverse) {
        mShuffleBytesRead = 0U;
        mShuffleComplete = false;
        if (!pEntropy || pOffset > std::numeric_limits<std::size_t>::max() - pLength) return;
        const auto *aEntropy = pEntropy + pOffset;
        for (std::size_t aRemaining = kListCount; aRemaining > 1U; --aRemaining) {
            const auto aBits = std::bit_width(aRemaining - 1U);
            const std::size_t aBytes = (aBits + 7U) / 8U;
            const auto aMask = (std::size_t{1U} << aBits) - 1U;
            std::size_t aSwap;
            do {
                if (pLength - mShuffleBytesRead < aBytes) return;
                aSwap = 0U;
                for (std::size_t i = 0U; i < aBytes; ++i)
                    aSwap |= std::size_t{aEntropy[mShuffleBytesRead++]} << (8U * i);
                aSwap &= aMask;
            } while (aSwap >= aRemaining);
            const auto aPosition = pReverse ? aRemaining - 1U : kListCount - aRemaining;
            const auto aOther = pReverse ? aPosition - aSwap : aPosition + aSwap;
            std::swap(mList[aPosition], mList[aOther]);
        }
        mShuffleComplete = true;
    }

    // Precondition: the caller has shuffled mList. Each call selects afresh.
    // Every pass scans the ENTIRE list from index zero, stopping when full:
    // 1: avoid ignore entries AND all internal subset-sum collisions modulo N;
    // 2: ignore the ignore list, retaining the same combination restriction;
    // 3: avoid ignore entries and exact repeats, allowing combination collisions;
    // 4: avoid exact repeats only; 5: accept any list values, including repeats.
    // Then fill any remainder by cycling through 1..N-1.
    // A null ignore pointer means an empty ignore list; membership is exact,
    // without implicitly adding complements or combinations of ignored values.
    // The presets guarantee completion in pass 2 even if every value is ignored.
    // Passes 3-5/numeric fill retain the requested fallback for larger XYZs;
    // a valid full permutation with XYZ<=N-1 needs no fallback beyond pass 4.
    void Select(const std::size_t *pIgnoreList, std::size_t pIgnoreListCount) {
        std::bitset<kWindowCount> aIgnored;
        // Capture ignores before clearing output, permitting Select(mWindow,...).
        if (pIgnoreList) for (std::size_t i = 0U; i < pIgnoreListCount; ++i)
            if (pIgnoreList[i] < kWindowCount) aIgnored[pIgnoreList[i]] = true;
        for (auto &aWindow : mWindow) aWindow = 0U;
        mSelectionPass = 0U;
        mCombinationSafeCount = 0U;

        std::bitset<kWindowCount> aBlocked;
        aBlocked[0U] = true;
        std::size_t aSums[kSubsetCapacity]{}; // Includes the empty subset, sum 0.
        std::size_t aSumCount = 1U;
        std::size_t aCount = 0U;
        for (unsigned aPass = 1U; aPass <= 5U; ++aPass) {
            for (auto aValue : mList) {
                if ((aPass == 1U || aPass == 3U) && aIgnored[aValue]) continue;
                if (aPass <= 2U) {
                    if (aBlocked[aValue]) continue;
                } else if (aPass < 5U && Contains(aValue, aCount)) continue;

                mWindow[aCount++] = aValue;
                mSelectionPass = aPass;
                if (aPass <= 2U) mCombinationSafeCount = aCount;
                if (aCount == SelectedCount) return;
                if (aPass <= 2U) AddSubsetDifferences(aValue, aSums, aSumCount, aBlocked);
            }
        }
        mSelectionPass = 6U; // Numeric fallback after the five list scans.
        std::size_t aValue = 1U;
        while (aCount < SelectedCount) {
            mWindow[aCount++] = aValue++;
            if (aValue == kWindowCount) {
                aValue = 1U;
            }
        }
    }

    std::size_t GetShuffleBytesRead() const { return mShuffleBytesRead; }
    bool IsShuffleComplete() const { return mShuffleComplete; }
    unsigned GetSelectionPass() const { return mSelectionPass; }
    // Only this leading prefix is guaranteed combination-safe after relaxation.
    std::size_t GetCombinationSafeCount() const { return mCombinationSafeCount; }

private:
    static constexpr std::size_t kWindowMask = kWindowCount - 1U;
    static constexpr std::size_t kSubsetCapacity = [] {
        if constexpr (SelectedCount < std::numeric_limits<std::size_t>::digits) {
            const auto aCount = std::size_t{1U} << SelectedCount;
            return aCount < kWindowCount ? aCount : kWindowCount;
        } else return kWindowCount;
    }();

    bool Contains(std::size_t pValue, std::size_t pCount) const {
        for (std::size_t i = 0U; i < pCount; ++i)
            if (mWindow[i] == pValue) return true;
        return false;
    }

    static void AddSubsetDifferences(std::size_t pValue, std::size_t *pSums,
                                    std::size_t &pCount, std::bitset<kWindowCount> &pBlocked) {
        // If old sums are S, new sums are S+v. Their mutual differences equal
        // old differences, so only cross differences need to be added. Block
        // both signs; a candidate outside this map keeps all subset sums unique.
        for (std::size_t i = 0U; i < pCount; ++i) {
            const auto aSum = (pSums[i] + pValue) & kWindowMask;
            pSums[pCount + i] = aSum;
            for (std::size_t j = 0U; j < pCount; ++j) {
                const auto aDifference = (aSum + kWindowCount - pSums[j]) & kWindowMask;
                pBlocked[aDifference] = true;
                pBlocked[(kWindowCount - aDifference) & kWindowMask] = true;
            }
        }
        pCount *= 2U;
    }

    std::size_t mList[kListCount];
    std::size_t mShuffleBytesRead = 0U;
    bool mShuffleComplete = false;
    unsigned mSelectionPass = 0U;
    std::size_t mCombinationSafeCount = 0U;
};

using SoccerShiftWindowSeedPack256 = SoccerShiftWindowSeedPack<256U, 8U>;
using SoccerShiftWindowSeedPack64 = SoccerShiftWindowSeedPack<64U, 9U>;
using SoccerShiftWindowSeedPack32 = SoccerShiftWindowSeedPack<32U, 10U>;
using SoccerShiftWindowSeedPack16 = SoccerShiftWindowSeedPack<16U, 11U>;

#endif // SOCCER_SHIFT_WINDOW_SEED_PACK_HPP_
