#ifndef SOCCER_BIT_PLANE_DATA_FARM_HPP_
#define SOCCER_BIT_PLANE_DATA_FARM_HPP_

#include "BitPlane.hpp"
#include <cstddef>
#include <cstdint>

// The exhaustive tool writes the bank. Selection copies a representative
// and independently permutes its rows and columns using the supplied words.
// Empty candidate lists in Select2/3/4 fall back to farm entry 0, even if it
// repeats an earlier selection or does not satisfy the normal difference rule.
struct BitPlaneFarm {
    inline static constexpr BitPlane mBitPlanes[] = {
#include "BitPlaneFarmData.inc"
    };
    
    
    static constexpr std::size_t kBitPlaneCount = sizeof(mBitPlanes) / sizeof(mBitPlanes[0]);
    
    // mBitPlanes[pPlaneSelectWord % kBitPlaneCount]
    // row permutation: pRowWord % 24
    // column permutation: pColumnWord % 24
    // Requires a valid result pointer. The bank itself is never modified.
    static void                 Select(std::uint64_t pPlaneSelectWord,
                                       std::uint64_t pRowWord,
                                       std::uint64_t pColumnWord,
                                       BitPlane *pResultBitPlane);

    // Select2 requires >=3 different pairs in EVERY row comparison: at most
    // one of the four unordered pairs may match. The current farm has at
    // least 50 qualifying second planes for every first plane after one flip.
    // Hi selects B; Lo selects C and D against their predecessors.
    static constexpr unsigned kMinimumDifferentPairsPerRowLo = 2U;
    static constexpr unsigned kMinimumDifferentPairsPerRowHi = 3U;

    // A is selected exactly as by Select(). B is selected from ALL qualifying
    // other representatives, using pPlaneSelectWordB % qualifyingCount.
    // Copy A, flip a separate copy (bit r -> 7-r), populate mTemp using the
    // row criterion above, then copy the selected B. All row/column swaps
    // happen last. Independent swaps preserve the criterion. No quota.
    // Requires two valid, distinct output pointers. Does not modify the bank.
    static void                 Select2(std::uint64_t pPlaneSelectWordA,
                                        std::uint64_t pRowWordA,
                                        std::uint64_t pColumnWordA,
                                        
                                        std::uint64_t pPlaneSelectWordB,
                                        std::uint64_t pRowWordB,
                                        std::uint64_t pColumnWordB,
                                        
                                        BitPlane *pResultBitPlaneA,
                                        BitPlane *pResultBitPlaneB);
    
    // Select A and B exactly as Select2 does, then reuse mTemp for C.
    // Before C, A has flipped twice and B once: every C row must differ in
    // >=2 pairs from every row of unflipped A AND flipped B. The current farm
    // leaves >=265 third-plane choices for every qualifying A/B selection.
    // Qualifying candidates exclude earlier selections; all swaps happen last.
    // Requires three valid, distinct output pointers. Does not modify the bank.
    static void                 Select3(std::uint64_t pPlaneSelectWordA,
                                        std::uint64_t pRowWordA,
                                        std::uint64_t pColumnWordA,
                                        
                                        std::uint64_t pPlaneSelectWordB,
                                        std::uint64_t pRowWordB,
                                        std::uint64_t pColumnWordB,
                                        
                                        std::uint64_t pPlaneSelectWordC,
                                        std::uint64_t pRowWordC,
                                        std::uint64_t pColumnWordC,
                                        
                                        BitPlane *pResultBitPlaneA,
                                        BitPlane *pResultBitPlaneB,
                                        BitPlane *pResultBitPlaneC);

    // Preserve Select3's A/B/C selection, then reuse mTemp for D.
    // All six pair constraints hold together: AB>=3; AC/BC/AD/BD/CD>=2,
    // each over all 4x4 row comparisons with the intervening flips applied.
    // Before D compare flipped A, unflipped B and flipped C against D.
    // Current farm: B>=50, C>=265, D>=168 choices; whole-chain bottleneck=50.
    // Each stage scans the entire farm, excluding previously selected IDs.
    // Requires four valid, distinct outputs. All row/column swaps happen last.
    static void                 Select4(std::uint64_t pPlaneSelectWordA,
                                        std::uint64_t pRowWordA,
                                        std::uint64_t pColumnWordA,

                                        std::uint64_t pPlaneSelectWordB,
                                        std::uint64_t pRowWordB,
                                        std::uint64_t pColumnWordB,

                                        std::uint64_t pPlaneSelectWordC,
                                        std::uint64_t pRowWordC,
                                        std::uint64_t pColumnWordC,

                                        std::uint64_t pPlaneSelectWordD,
                                        std::uint64_t pRowWordD,
                                        std::uint64_t pColumnWordD,

                                        BitPlane *pResultBitPlaneA,
                                        BitPlane *pResultBitPlaneB,
                                        BitPlane *pResultBitPlaneC,
                                        BitPlane *pResultBitPlaneD);

private:
    // Shared candidate scratch for sequential, single-threaded Select2/3/4 calls.
    // Only the populated prefix is used; the pointed-to farm entries are const.
    static const BitPlane *mTemp[kBitPlaneCount];
};

#endif // SOCCER_BIT_PLANE_DATA_FARM_HPP_
