//
//  BitPlanePossibilityCheckTests.mm
//  ScrambleTests
//
//  Created by Icarus Black on 11/25/26.
//

#import <XCTest/XCTest.h>
#include "BitPlaneFarm.hpp"

#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdio>
#include <vector>

namespace {
// Historical scoring used only by the two existing penalty diagnostics.
std::size_t ScoreRowsForPenaltyDiagnostic(const BitPlane *pPlaneA, const BitPlane *pPlaneB) {
    constexpr std::size_t kPenalties[5] = {1024U, 512U, 256U, 192U, 128U};
    std::size_t aPenalty = 0U;
    for (std::size_t aRowA = 0U; aRowA < 4U; ++aRowA) {
        std::size_t aMinimumDifference = 4U;
        for (std::size_t aRowB = 0U; aRowB < 4U; ++aRowB) {
            aMinimumDifference = std::min(aMinimumDifference,
                BitPlane::RowDiff(pPlaneA, aRowA, pPlaneB, aRowB));
        }
        aPenalty += kPenalties[aMinimumDifference];
    }
    return aPenalty;
}
} // namespace

@interface BitPlanePossibilityCheckTests : XCTestCase
@end

@implementation BitPlanePossibilityCheckTests

- (void)testFindWorstPenaltyAfterOneFlip {
    const std::size_t aPlaneCount = BitPlaneFarm::kBitPlaneCount;
    std::vector<std::size_t> aBaselinePenalties;
    std::vector<std::size_t> aFirstDifferentPenalties;
    std::size_t aMatchingLists = 0U;
    std::size_t aFirstDifferentPlane = aPlaneCount;
    
    // After stack A, reflect A's bits before comparing it with each other B.
    // RowPenalty(Flip(A), B) equals RowPenalty(A, Flip(B)).
    // Row/column permutations do not change this comparison's penalty.
    std::printf("\nSorted RowPenalty lists after one flip\n");
    std::printf("RowPenalty(Flip(A), B), excluding B == A; %zu planes, %zu penalties per list.\n",
                aPlaneCount, aPlaneCount - 1U);
    std::fflush(stdout);
    
    for (std::size_t aPlaneIndexA = 0U; aPlaneIndexA < aPlaneCount; ++aPlaneIndexA) {
        auto aPlaneA = BitPlaneFarm::mBitPlanes[aPlaneIndexA];
        aPlaneA.Flip();
        std::vector<std::size_t> aPenalties;
        aPenalties.reserve(aPlaneCount - 1U);
        
        for (std::size_t aPlaneIndexB = 0U; aPlaneIndexB < aPlaneCount; ++aPlaneIndexB) {
            if (aPlaneIndexA == aPlaneIndexB) continue;
            const auto *aPlaneB = &BitPlaneFarm::mBitPlanes[aPlaneIndexB];
            aPenalties.push_back(ScoreRowsForPenaltyDiagnostic(&aPlaneA, aPlaneB));
        }
        std::sort(aPenalties.begin(), aPenalties.end());
        
        if (aPlaneIndexA == 0U) aBaselinePenalties = aPenalties;
        if (aPenalties == aBaselinePenalties) {
            ++aMatchingLists;
        } else if (aFirstDifferentPlane == aPlaneCount) {
            aFirstDifferentPlane = aPlaneIndexA;
            aFirstDifferentPenalties = aPenalties;
        }
        
        if ((aPlaneIndexA + 1U) % 128U == 0U || aPlaneIndexA + 1U == aPlaneCount) {
            std::printf("Compared %zu/%zu planes.\n", aPlaneIndexA + 1U, aPlaneCount);
            std::fflush(stdout);
        }
    }
    
    std::printf("All sorted penalty lists equal: %s\n", aMatchingLists == aPlaneCount ? "YES" : "NO");
    std::printf("Lists matching plane 0: %zu/%zu (including plane 0); different: %zu.\n",
                aMatchingLists, aPlaneCount, aPlaneCount - aMatchingLists);
    
    if (aFirstDifferentPlane != aPlaneCount) {
        const auto aMismatch = std::mismatch(aBaselinePenalties.begin(), aBaselinePenalties.end(),
                                             aFirstDifferentPenalties.begin());
        const auto aSortedIndex = static_cast<std::size_t>(aMismatch.first - aBaselinePenalties.begin());
        std::printf("First different list: plane %zu.\n", aFirstDifferentPlane);
        std::printf("First mismatch at sorted index %zu (zero-based): plane 0 = %zu, plane %zu = %zu.\n",
                    aSortedIndex, *aMismatch.first, aFirstDifferentPlane, *aMismatch.second);
        std::printf("Plane 0: min=%zu, max=%zu. Plane %zu: min=%zu, max=%zu.\n",
                    aBaselinePenalties.front(), aBaselinePenalties.back(), aFirstDifferentPlane,
                    aFirstDifferentPenalties.front(), aFirstDifferentPenalties.back());
    }
    // Equality is the question being explored, so either answer is reported.
    std::fflush(stdout);
}

- (void)testFindPenaltyForTwoPairExhaustive {
    const std::size_t aPlaneCount = BitPlaneFarm::kBitPlaneCount;
    const std::size_t aOtherPlaneCount = aPlaneCount - 1U;
    // Strictly below 25%: 4 * candidateCount < otherPlaneCount.
    const std::size_t aMaximumCandidateCount = (aOtherPlaneCount - 1U) / 4U;
    std::vector<std::vector<std::size_t>> aScoreLists(aPlaneCount);
    std::size_t aScoreThreshold = 0U;
    std::size_t aLimitingPlane = 0U;
    
    std::printf("\nExhaustive two-plane penalty cutoff after one flip\n");
    std::printf("RowPenalty(Flip(A), B), excluding B == A; %zu other planes per list.\n", aOtherPlaneCount);
    std::printf("Strictly below 25%% allows at most %zu candidates per plane.\n", aMaximumCandidateCount);
    std::fflush(stdout);
    
    for (std::size_t aPlaneIndexA = 0U; aPlaneIndexA < aPlaneCount; ++aPlaneIndexA) {
        const BitPlane *aPlaneA = &(BitPlaneFarm::mBitPlanes[aPlaneIndexA]);
        auto aFlippedPlaneA = *aPlaneA;
        aFlippedPlaneA.Flip();
        auto &aScoreList = aScoreLists[aPlaneIndexA];
        aScoreList.reserve(aOtherPlaneCount);
        
        for (std::size_t aPlaneIndexB = 0U; aPlaneIndexB < aPlaneCount; ++aPlaneIndexB) {
            if (aPlaneIndexB != aPlaneIndexA) {
                const BitPlane *aPlaneB = &(BitPlaneFarm::mBitPlanes[aPlaneIndexB]);
                aScoreList.push_back(ScoreRowsForPenaltyDiagnostic(&aFlippedPlaneA, aPlaneB));
            }
        }
        std::sort(aScoreList.begin(), aScoreList.end());
        
        // Exclude the entire score group containing the first candidate over
        // the limit. Taking the smallest cutoff makes it safe for EVERY A.
        const auto aLocalThreshold = aScoreList[aMaximumCandidateCount];
        if (aPlaneIndexA == 0U || aLocalThreshold < aScoreThreshold) {
            aScoreThreshold = aLocalThreshold;
            aLimitingPlane = aPlaneIndexA;
        }
        if ((aPlaneIndexA + 1U) % 128U == 0U || aPlaneIndexA + 1U == aPlaneCount) {
            std::printf("Scored %zu/%zu planes.\n", aPlaneIndexA + 1U, aPlaneCount);
            std::fflush(stdout);
        }
    }
    
    std::printf("Shared cutoff: score < %zu (limited by plane %zu). Equal-score ties stay together.\n",
                aScoreThreshold, aLimitingPlane);
    std::printf("Plane    Candidates below cutoff    Percent of other planes\n");
    
    std::size_t aWorstCount = aOtherPlaneCount + 1U;
    std::size_t aWorstPlane = 0U;
    std::size_t aBestCount = 0U;
    std::size_t aBestPlane = 0U;
    std::size_t aTotalCount = 0U;
    for (std::size_t aPlaneIndexA = 0U; aPlaneIndexA < aPlaneCount; ++aPlaneIndexA) {
        const auto &aScoreList = aScoreLists[aPlaneIndexA];
        const auto aCount = static_cast<std::size_t>(
                                                     std::lower_bound(aScoreList.begin(), aScoreList.end(), aScoreThreshold) - aScoreList.begin());
        std::printf("%5zu    %5zu / %zu                %6.2f%%\n",
                    aPlaneIndexA, aCount, aOtherPlaneCount, 100.0 * aCount / aOtherPlaneCount);
        if (aCount < aWorstCount) { aWorstCount = aCount; aWorstPlane = aPlaneIndexA; }
        if (aPlaneIndexA == 0U || aCount > aBestCount) { aBestCount = aCount; aBestPlane = aPlaneIndexA; }
        aTotalCount += aCount;
    }
    
    std::printf("Worst availability: %zu candidates (plane %zu, %.2f%%).\n",
                aWorstCount, aWorstPlane, 100.0 * aWorstCount / aOtherPlaneCount);
    std::printf("Best availability: %zu candidates (plane %zu, %.2f%%).\n",
                aBestCount, aBestPlane, 100.0 * aBestCount / aOtherPlaneCount);
    std::printf("Mean availability: %.2f candidates per plane.\n", static_cast<double>(aTotalCount) / aPlaneCount);
    if (aBestCount == 0U) {
        std::printf("No non-empty shared score cutoff can keep every list strictly below 25%% without splitting equal-score ties.\n");
    }
    
    const auto &aLimitingScores = aScoreLists[aLimitingPlane];
    const auto aCountIncludingThreshold = static_cast<std::size_t>(
                                                                   std::upper_bound(aLimitingScores.begin(), aLimitingScores.end(), aScoreThreshold) - aLimitingScores.begin());
    std::printf("Including penalty %zu would give plane %zu %zu candidates (%.2f%%), exceeding the strict limit.\n",
                aScoreThreshold, aLimitingPlane, aCountIncludingThreshold,
                100.0 * aCountIncludingThreshold / aOtherPlaneCount);
    std::fflush(stdout);
}

- (void)testFindNoTwoRowsSameLists {
    const std::size_t aPlaneCount = BitPlaneFarm::kBitPlaneCount;
    std::printf("\nOther planes sharing no complete row after one flip\n");
    std::printf("Compare all 4x4 row combinations of Flip(A) and B; exclude B == A.\n");
    std::printf("Plane    Candidates with no matching row\n");
    
    for (std::size_t aPlaneIndexA = 0U; aPlaneIndexA < aPlaneCount; ++aPlaneIndexA) {
        const BitPlane *aPlaneA = &(BitPlaneFarm::mBitPlanes[aPlaneIndexA]);
        auto aFlippedPlaneA = *aPlaneA;
        aFlippedPlaneA.Flip();
        std::size_t aNumberWithNoTwoRowsSame = 0U;
        
        for (std::size_t aPlaneIndexB = 0U; aPlaneIndexB < aPlaneCount; ++aPlaneIndexB) {
            if (aPlaneIndexA == aPlaneIndexB) continue;
            const BitPlane *aPlaneB = &(BitPlaneFarm::mBitPlanes[aPlaneIndexB]);
            bool aHasMatchingRow = false;
            
            for (std::size_t aRowA = 0U; aRowA < 4U && !aHasMatchingRow; ++aRowA) {
                for (std::size_t aRowB = 0U; aRowB < 4U; ++aRowB) {
                    if (aFlippedPlaneA.RowDiff(&aFlippedPlaneA, aRowA, aPlaneB, aRowB) == 0U) {
                        aHasMatchingRow = true;
                        break;
                    }
                }
            }
            if (!aHasMatchingRow) ++aNumberWithNoTwoRowsSame;
        }
        
        std::printf("%5zu    %5zu / %zu\n", aPlaneIndexA, aNumberWithNoTwoRowsSame, aPlaneCount - 1U);
    }
    std::fflush(stdout);
}

- (void)testFindNoTwoRowsSameListsTwice {
    const std::size_t aPlaneCount = BitPlaneFarm::kBitPlaneCount;
    std::vector<std::vector<unsigned char>> aAllowedAfterFlip(
        aPlaneCount, std::vector<unsigned char>(aPlaneCount, 0U));
    std::vector<std::vector<unsigned char>> aAllowedWithoutFlip(
        aPlaneCount, std::vector<unsigned char>(aPlaneCount, 0U));

    std::printf("\nNo matching rows through two successive selections\n");
    std::printf("Before B: compare Flip(A) with B. Before C: compare A and Flip(B) with C.\n");
    std::printf("All selected indices are distinct; check all 4x4 row combinations per plane pair.\n");
    std::fflush(stdout);

    // Cache only pair compatibility; the exhaustive A/B/C loops below still
    // count every possible C for every valid A/B prefix.
    for (std::size_t aPlaneIndexA = 0U; aPlaneIndexA < aPlaneCount; ++aPlaneIndexA) {
        auto aPlaneA = BitPlaneFarm::mBitPlanes[aPlaneIndexA];
        auto aFlippedPlaneA = aPlaneA;
        aFlippedPlaneA.Flip();

        for (std::size_t aPlaneIndexB = 0U; aPlaneIndexB < aPlaneCount; ++aPlaneIndexB) {
            if (aPlaneIndexA == aPlaneIndexB) continue;
            const BitPlane *aPlaneB = &(BitPlaneFarm::mBitPlanes[aPlaneIndexB]);
            bool aHasMatchingRowAfterFlip = false;
            bool aHasMatchingRowWithoutFlip = false;

            for (std::size_t aRowA = 0U; aRowA < 4U; ++aRowA) {
                for (std::size_t aRowB = 0U; aRowB < 4U; ++aRowB) {
                    if (aFlippedPlaneA.RowDiff(&aFlippedPlaneA, aRowA, aPlaneB, aRowB) == 0U)
                        aHasMatchingRowAfterFlip = true;
                    if (aPlaneA.RowDiff(&aPlaneA, aRowA, aPlaneB, aRowB) == 0U)
                        aHasMatchingRowWithoutFlip = true;
                }
            }
            aAllowedAfterFlip[aPlaneIndexA][aPlaneIndexB] = !aHasMatchingRowAfterFlip;
            aAllowedWithoutFlip[aPlaneIndexA][aPlaneIndexB] = !aHasMatchingRowWithoutFlip;
        }
        if ((aPlaneIndexA + 1U) % 128U == 0U || aPlaneIndexA + 1U == aPlaneCount) {
            std::printf("Cached row comparisons for %zu/%zu planes.\n", aPlaneIndexA + 1U, aPlaneCount);
            std::fflush(stdout);
        }
    }

    std::size_t aCheckedPairs = 0U;
    std::size_t aEmptyLists = 0U;
    std::size_t aPlanesWithoutB = 0U;
    std::size_t aMinimumCountC = aPlaneCount;
    std::size_t aWorstPlaneA = 0U;
    std::size_t aWorstPlaneB = 0U;
    std::printf("Plane A    Valid B    Minimum C over all B    Worst B    Empty C lists\n");

    for (std::size_t aPlaneIndexA = 0U; aPlaneIndexA < aPlaneCount; ++aPlaneIndexA) {
        std::size_t aNumberOfValidB = 0U;
        std::size_t aMinimumCountCForA = aPlaneCount;
        std::size_t aWorstBForA = 0U;
        std::size_t aEmptyListsForA = 0U;

        for (std::size_t aPlaneIndexB = 0U; aPlaneIndexB < aPlaneCount; ++aPlaneIndexB) {
            if (!aAllowedAfterFlip[aPlaneIndexA][aPlaneIndexB]) continue;
            ++aNumberOfValidB;
            std::size_t aNumberOfValidC = 0U;

            for (std::size_t aPlaneIndexC = 0U; aPlaneIndexC < aPlaneCount; ++aPlaneIndexC) {
                if (aPlaneIndexC == aPlaneIndexA || aPlaneIndexC == aPlaneIndexB) continue;
                if (aAllowedWithoutFlip[aPlaneIndexA][aPlaneIndexC] &&
                    aAllowedAfterFlip[aPlaneIndexB][aPlaneIndexC]) {
                    ++aNumberOfValidC;
                }
            }

            ++aCheckedPairs;
            if (aNumberOfValidC == 0U) { ++aEmptyLists; ++aEmptyListsForA; }
            if (aNumberOfValidC < aMinimumCountCForA) {
                aMinimumCountCForA = aNumberOfValidC;
                aWorstBForA = aPlaneIndexB;
            }
            if (aNumberOfValidC < aMinimumCountC) {
                aMinimumCountC = aNumberOfValidC;
                aWorstPlaneA = aPlaneIndexA;
                aWorstPlaneB = aPlaneIndexB;
            }
        }

        if (aNumberOfValidB == 0U) {
            ++aPlanesWithoutB;
            std::printf("%7zu    No valid B\n", aPlaneIndexA);
        } else {
            std::printf("%7zu    %7zu    %22zu    %7zu    %13zu\n", aPlaneIndexA,
                        aNumberOfValidB, aMinimumCountCForA, aWorstBForA, aEmptyListsForA);
        }
        if ((aPlaneIndexA + 1U) % 128U == 0U) std::fflush(stdout);
    }

    std::printf("Every starting plane has a valid B: %s (%zu without one).\n",
                aPlanesWithoutB == 0U ? "YES" : "NO", aPlanesWithoutB);
    std::printf("Every valid A/B list has at least one C: %s (%zu empty lists out of %zu checked pairs).\n",
                aCheckedPairs != 0U && aEmptyLists == 0U ? "YES" : "NO", aEmptyLists, aCheckedPairs);
    if (aCheckedPairs != 0U) {
        std::printf("Overall minimum: %zu C candidates for A=%zu, B=%zu.\n",
                    aMinimumCountC, aWorstPlaneA, aWorstPlaneB);
    }
    std::fflush(stdout);
}

- (void)testFindNoTwoRowsSameListsThrice {
    constexpr std::size_t aPlaneCount = BitPlaneFarm::kBitPlaneCount;
    constexpr std::size_t aWordCount = (aPlaneCount + 63U) / 64U;
    using CandidateBits = std::array<std::uint64_t, aWordCount>;
    std::vector<CandidateBits> aAllowedAfterFlip(aPlaneCount, CandidateBits{});
    std::vector<CandidateBits> aAllowedWithoutFlip(aPlaneCount, CandidateBits{});

    std::printf("\nNo matching rows through three successive selections\n");
    std::printf("Before B: Flip(A). Before C: A, Flip(B). Before D: Flip(A), B, Flip(C).\n");
    std::printf("All four indices are distinct; check all 4x4 row combinations per plane pair.\n");
    std::printf("Count every valid A/B/C sequence; mask intersections count its complete D list.\n");
    std::fflush(stdout);

    // Each bit represents one permitted next plane. Diagonal entries and
    // unused upper bits remain zero, excluding repeated and nonexistent IDs.
    for (std::size_t aPlaneIndexA = 0U; aPlaneIndexA < aPlaneCount; ++aPlaneIndexA) {
        auto aPlaneA = BitPlaneFarm::mBitPlanes[aPlaneIndexA];
        auto aFlippedPlaneA = aPlaneA;
        aFlippedPlaneA.Flip();

        for (std::size_t aPlaneIndexB = 0U; aPlaneIndexB < aPlaneCount; ++aPlaneIndexB) {
            if (aPlaneIndexA == aPlaneIndexB) continue;
            const BitPlane *aPlaneB = &(BitPlaneFarm::mBitPlanes[aPlaneIndexB]);
            bool aHasMatchingRowAfterFlip = false;
            bool aHasMatchingRowWithoutFlip = false;

            for (std::size_t aRowA = 0U; aRowA < 4U; ++aRowA) {
                for (std::size_t aRowB = 0U; aRowB < 4U; ++aRowB) {
                    if (aFlippedPlaneA.RowDiff(&aFlippedPlaneA, aRowA, aPlaneB, aRowB) == 0U)
                        aHasMatchingRowAfterFlip = true;
                    if (aPlaneA.RowDiff(&aPlaneA, aRowA, aPlaneB, aRowB) == 0U)
                        aHasMatchingRowWithoutFlip = true;
                }
            }
            const auto aBitB = std::uint64_t{1U} << (aPlaneIndexB % 64U);
            if (!aHasMatchingRowAfterFlip) aAllowedAfterFlip[aPlaneIndexA][aPlaneIndexB / 64U] |= aBitB;
            if (!aHasMatchingRowWithoutFlip) aAllowedWithoutFlip[aPlaneIndexA][aPlaneIndexB / 64U] |= aBitB;
        }
        if ((aPlaneIndexA + 1U) % 128U == 0U || aPlaneIndexA + 1U == aPlaneCount) {
            std::printf("Cached row comparisons for %zu/%zu planes.\n", aPlaneIndexA + 1U, aPlaneCount);
            std::fflush(stdout);
        }
    }

    std::size_t aCheckedPairs = 0U;
    std::size_t aCheckedTriples = 0U;
    std::size_t aPlanesWithoutB = 0U;
    std::size_t aEmptyCLists = 0U;
    std::size_t aEmptyDLists = 0U;
    std::size_t aMinimumCountD = aPlaneCount;
    std::size_t aWorstPlaneA = 0U, aWorstPlaneB = 0U, aWorstPlaneC = 0U;
    std::printf("Plane A    Valid B    Valid A/B/C sequences    Minimum D    Worst B    Worst C    Empty D lists\n");

    for (std::size_t aPlaneIndexA = 0U; aPlaneIndexA < aPlaneCount; ++aPlaneIndexA) {
        std::size_t aNumberOfValidB = 0U;
        std::size_t aCheckedTriplesForA = 0U;
        std::size_t aMinimumCountDForA = aPlaneCount;
        std::size_t aWorstBForA = 0U, aWorstCForA = 0U;
        std::size_t aEmptyDListsForA = 0U;

        for (std::size_t aPlaneIndexB = 0U; aPlaneIndexB < aPlaneCount; ++aPlaneIndexB) {
            const auto aBitB = std::uint64_t{1U} << (aPlaneIndexB % 64U);
            if ((aAllowedAfterFlip[aPlaneIndexA][aPlaneIndexB / 64U] & aBitB) == 0U) continue;
            ++aNumberOfValidB;
            ++aCheckedPairs;

            CandidateBits aCandidatesC{}, aCandidatesDBeforeCheckingC{};
            for (std::size_t aWord = 0U; aWord < aWordCount; ++aWord) {
                // Before C, A has flipped twice and B has flipped once.
                aCandidatesC[aWord] = aAllowedWithoutFlip[aPlaneIndexA][aWord] &
                                     aAllowedAfterFlip[aPlaneIndexB][aWord];
                // Before D, A has flipped three times and B twice.
                aCandidatesDBeforeCheckingC[aWord] = aAllowedAfterFlip[aPlaneIndexA][aWord] &
                                                    aAllowedWithoutFlip[aPlaneIndexB][aWord];
            }

            std::size_t aNumberOfValidC = 0U;
            for (std::size_t aPlaneIndexC = 0U; aPlaneIndexC < aPlaneCount; ++aPlaneIndexC) {
                const auto aBitC = std::uint64_t{1U} << (aPlaneIndexC % 64U);
                if ((aCandidatesC[aPlaneIndexC / 64U] & aBitC) == 0U) continue;
                ++aNumberOfValidC;
                ++aCheckedTriples;
                ++aCheckedTriplesForA;

                // C has flipped once before D. The three intersected rows
                // have zero bits at A, B and C, so D is distinct from all three.
                std::size_t aNumberOfValidD = 0U;
                for (std::size_t aWord = 0U; aWord < aWordCount; ++aWord) {
                    const auto aCandidatesD = aCandidatesDBeforeCheckingC[aWord] &
                                              aAllowedAfterFlip[aPlaneIndexC][aWord];
                    aNumberOfValidD += static_cast<std::size_t>(std::popcount(aCandidatesD));
                }

                if (aNumberOfValidD == 0U) { ++aEmptyDLists; ++aEmptyDListsForA; }
                if (aNumberOfValidD < aMinimumCountDForA) {
                    aMinimumCountDForA = aNumberOfValidD;
                    aWorstBForA = aPlaneIndexB;
                    aWorstCForA = aPlaneIndexC;
                }
                if (aNumberOfValidD < aMinimumCountD) {
                    aMinimumCountD = aNumberOfValidD;
                    aWorstPlaneA = aPlaneIndexA;
                    aWorstPlaneB = aPlaneIndexB;
                    aWorstPlaneC = aPlaneIndexC;
                }
            }
            if (aNumberOfValidC == 0U) ++aEmptyCLists;
        }

        if (aNumberOfValidB == 0U) {
            ++aPlanesWithoutB;
            std::printf("%7zu    No valid B\n", aPlaneIndexA);
        } else if (aCheckedTriplesForA == 0U) {
            std::printf("%7zu    %7zu    No valid A/B/C sequence\n", aPlaneIndexA, aNumberOfValidB);
        } else {
            std::printf("%7zu    %7zu    %21zu    %9zu    %7zu    %7zu    %13zu\n",
                        aPlaneIndexA, aNumberOfValidB, aCheckedTriplesForA, aMinimumCountDForA,
                        aWorstBForA, aWorstCForA, aEmptyDListsForA);
        }
        if ((aPlaneIndexA + 1U) % 64U == 0U) std::fflush(stdout);
    }

    std::printf("Every starting plane has a valid B: %s (%zu without one).\n",
                aPlanesWithoutB == 0U ? "YES" : "NO", aPlanesWithoutB);
    std::printf("Every valid A/B list has at least one C: %s (%zu empty lists out of %zu checked pairs).\n",
                aCheckedPairs != 0U && aEmptyCLists == 0U ? "YES" : "NO", aEmptyCLists, aCheckedPairs);
    std::printf("Every valid A/B/C list has at least one D: %s (%zu empty lists out of %zu checked triples).\n",
                aCheckedTriples != 0U && aEmptyDLists == 0U ? "YES" : "NO", aEmptyDLists, aCheckedTriples);
    if (aCheckedTriples != 0U) {
        std::printf("Overall minimum: %zu D candidates for A=%zu, B=%zu, C=%zu.\n",
                    aMinimumCountD, aWorstPlaneA, aWorstPlaneB, aWorstPlaneC);
    }
    std::fflush(stdout);
}

- (void)testFindAtLeastThreePairsDifferentLists {
    const std::size_t aPlaneCount = BitPlaneFarm::kBitPlaneCount;
    const std::size_t aRequiredRowDifference = 3U;
    const std::size_t aRequiredCandidateCount = 60U;
    std::size_t aMinimumCandidateCount = aPlaneCount;
    std::size_t aMaximumCandidateCount = 0U;
    std::size_t aWorstPlane = 0U, aBestPlane = 0U;
    std::size_t aListsBelowRequirement = 0U;

    std::printf("\nAt least three of four pairs different in EVERY row comparison\n");
    std::printf("Compare Flip(A) with B; all 4x4 row comparisons must have RowDiff >= %zu.\n",
                aRequiredRowDifference);
    std::printf("At most one pair may match per row comparison. Exclude B == A.\n");
    std::printf("Require a minimum of %zu candidates before adding the three-plane version.\n",
                aRequiredCandidateCount);
    std::printf("Plane A    Valid B candidates    Meets requirement\n");
    std::fflush(stdout);

    for (std::size_t aPlaneIndexA = 0U; aPlaneIndexA < aPlaneCount; ++aPlaneIndexA) {
        auto aFlippedPlaneA = BitPlaneFarm::mBitPlanes[aPlaneIndexA];
        aFlippedPlaneA.Flip();
        std::size_t aCandidateCount = 0U;

        for (std::size_t aPlaneIndexB = 0U; aPlaneIndexB < aPlaneCount; ++aPlaneIndexB) {
            if (aPlaneIndexA == aPlaneIndexB) continue;
            const BitPlane *aPlaneB = &(BitPlaneFarm::mBitPlanes[aPlaneIndexB]);
            bool aAllRowsDifferentEnough = true;

            for (std::size_t aRowA = 0U; aRowA < 4U && aAllRowsDifferentEnough; ++aRowA) {
                for (std::size_t aRowB = 0U; aRowB < 4U; ++aRowB) {
                    if (aFlippedPlaneA.RowDiff(&aFlippedPlaneA, aRowA, aPlaneB, aRowB) < aRequiredRowDifference) {
                        aAllRowsDifferentEnough = false;
                        break;
                    }
                }
            }
            if (aAllRowsDifferentEnough) ++aCandidateCount;
        }

        if (aCandidateCount < aMinimumCandidateCount) {
            aMinimumCandidateCount = aCandidateCount;
            aWorstPlane = aPlaneIndexA;
        }
        if (aPlaneIndexA == 0U || aCandidateCount > aMaximumCandidateCount) {
            aMaximumCandidateCount = aCandidateCount;
            aBestPlane = aPlaneIndexA;
        }
        if (aCandidateCount < aRequiredCandidateCount) ++aListsBelowRequirement;
        std::printf("%7zu    %5zu / %zu          %s\n", aPlaneIndexA, aCandidateCount,
                    aPlaneCount - 1U, aCandidateCount >= aRequiredCandidateCount ? "YES" : "NO");
        if ((aPlaneIndexA + 1U) % 128U == 0U) std::fflush(stdout);
    }

    std::printf("Minimum: %zu candidates for A=%zu.\n", aMinimumCandidateCount, aWorstPlane);
    std::printf("Maximum: %zu candidates for A=%zu.\n", aMaximumCandidateCount, aBestPlane);
    std::printf("Lists below %zu candidates: %zu/%zu.\n",
                aRequiredCandidateCount, aListsBelowRequirement, aPlaneCount);
    std::printf("Two-plane minimum meets the >=%zu gate: %s.\n", aRequiredCandidateCount,
                aMinimumCandidateCount >= aRequiredCandidateCount ? "YES" : "NO");
    std::fflush(stdout);
}

- (void)testFindAtLeastTwoThreePairsDifferentListsA {
    const std::size_t aPlaneCount = BitPlaneFarm::kBitPlaneCount;
    const std::size_t aFirstSelectionDifference = 2U;
    const std::size_t aSecondSelectionDifference = 3U;
    std::vector<std::vector<unsigned char>> aMinimumDiffAfterFlip(
        aPlaneCount, std::vector<unsigned char>(aPlaneCount, 0U));
    std::vector<std::vector<unsigned char>> aMinimumDiffWithoutFlip(
        aPlaneCount, std::vector<unsigned char>(aPlaneCount, 0U));

    std::printf("\nMixed row differences A: select with >=%zu, then >=%zu different pairs\n",
                aFirstSelectionDifference, aSecondSelectionDifference);
    std::printf("Before B: Flip(A). Before C: A and Flip(B); apply the second threshold to BOTH.\n");
    std::printf("All selected indices are distinct; take the minimum RowDiff over all 4x4 row comparisons.\n");
    std::fflush(stdout);

    for (std::size_t aPlaneIndexA = 0U; aPlaneIndexA < aPlaneCount; ++aPlaneIndexA) {
        auto aPlaneA = BitPlaneFarm::mBitPlanes[aPlaneIndexA];
        auto aFlippedPlaneA = aPlaneA;
        aFlippedPlaneA.Flip();
        for (std::size_t aPlaneIndexB = 0U; aPlaneIndexB < aPlaneCount; ++aPlaneIndexB) {
            if (aPlaneIndexA == aPlaneIndexB) continue;
            const BitPlane *aPlaneB = &(BitPlaneFarm::mBitPlanes[aPlaneIndexB]);
            std::size_t aMinimumAfterFlip = 4U, aMinimumWithoutFlip = 4U;
            for (std::size_t aRowA = 0U; aRowA < 4U; ++aRowA) {
                for (std::size_t aRowB = 0U; aRowB < 4U; ++aRowB) {
                    aMinimumAfterFlip = std::min(aMinimumAfterFlip,
                        aFlippedPlaneA.RowDiff(&aFlippedPlaneA, aRowA, aPlaneB, aRowB));
                    aMinimumWithoutFlip = std::min(aMinimumWithoutFlip,
                        aPlaneA.RowDiff(&aPlaneA, aRowA, aPlaneB, aRowB));
                }
            }
            aMinimumDiffAfterFlip[aPlaneIndexA][aPlaneIndexB] = static_cast<unsigned char>(aMinimumAfterFlip);
            aMinimumDiffWithoutFlip[aPlaneIndexA][aPlaneIndexB] = static_cast<unsigned char>(aMinimumWithoutFlip);
        }
        if ((aPlaneIndexA + 1U) % 128U == 0U || aPlaneIndexA + 1U == aPlaneCount) {
            std::printf("Cached row comparisons for %zu/%zu planes.\n", aPlaneIndexA + 1U, aPlaneCount);
            std::fflush(stdout);
        }
    }

    std::size_t aCheckedPairs = 0U, aEmptyLists = 0U, aPlanesWithoutB = 0U;
    std::size_t aMinimumCountB = aPlaneCount, aWorstStartingPlane = 0U;
    std::size_t aMinimumCountC = aPlaneCount, aWorstPlaneA = 0U, aWorstPlaneB = 0U;
    std::printf("Plane A    Valid B    Minimum C over all B    Worst B    Empty C lists\n");

    for (std::size_t aPlaneIndexA = 0U; aPlaneIndexA < aPlaneCount; ++aPlaneIndexA) {
        std::size_t aNumberOfValidB = 0U, aEmptyListsForA = 0U;
        std::size_t aMinimumCountCForA = aPlaneCount, aWorstBForA = 0U;
        for (std::size_t aPlaneIndexB = 0U; aPlaneIndexB < aPlaneCount; ++aPlaneIndexB) {
            if (aMinimumDiffAfterFlip[aPlaneIndexA][aPlaneIndexB] < aFirstSelectionDifference) continue;
            ++aNumberOfValidB;
            ++aCheckedPairs;
            std::size_t aNumberOfValidC = 0U;
            for (std::size_t aPlaneIndexC = 0U; aPlaneIndexC < aPlaneCount; ++aPlaneIndexC) {
                if (aPlaneIndexC == aPlaneIndexA || aPlaneIndexC == aPlaneIndexB) continue;
                if (aMinimumDiffWithoutFlip[aPlaneIndexA][aPlaneIndexC] >= aSecondSelectionDifference &&
                    aMinimumDiffAfterFlip[aPlaneIndexB][aPlaneIndexC] >= aSecondSelectionDifference)
                    ++aNumberOfValidC;
            }
            if (aNumberOfValidC == 0U) { ++aEmptyLists; ++aEmptyListsForA; }
            if (aNumberOfValidC < aMinimumCountCForA) {
                aMinimumCountCForA = aNumberOfValidC;
                aWorstBForA = aPlaneIndexB;
            }
            if (aNumberOfValidC < aMinimumCountC) {
                aMinimumCountC = aNumberOfValidC;
                aWorstPlaneA = aPlaneIndexA;
                aWorstPlaneB = aPlaneIndexB;
            }
        }
        if (aNumberOfValidB < aMinimumCountB) {
            aMinimumCountB = aNumberOfValidB;
            aWorstStartingPlane = aPlaneIndexA;
        }
        if (aNumberOfValidB == 0U) {
            ++aPlanesWithoutB;
            std::printf("%7zu    No valid B\n", aPlaneIndexA);
        } else {
            std::printf("%7zu    %7zu    %22zu    %7zu    %13zu\n", aPlaneIndexA,
                        aNumberOfValidB, aMinimumCountCForA, aWorstBForA, aEmptyListsForA);
        }
        if ((aPlaneIndexA + 1U) % 128U == 0U) std::fflush(stdout);
    }

    std::printf("Type A minimum B: %zu candidates for A=%zu.\n", aMinimumCountB, aWorstStartingPlane);
    if (aCheckedPairs != 0U)
        std::printf("Type A minimum C: %zu candidates for A=%zu, B=%zu.\n", aMinimumCountC, aWorstPlaneA, aWorstPlaneB);
    std::printf("Type A every starting plane has a B: %s (%zu without one).\n",
                aPlanesWithoutB == 0U ? "YES" : "NO", aPlanesWithoutB);
    std::printf("Type A every valid A/B has a C: %s (%zu empty lists out of %zu checked pairs).\n",
                aCheckedPairs != 0U && aEmptyLists == 0U ? "YES" : "NO", aEmptyLists, aCheckedPairs);
    std::fflush(stdout);
}

- (void)testFindAtLeastTwoThreePairsDifferentListsB {
    const std::size_t aPlaneCount = BitPlaneFarm::kBitPlaneCount;
    const std::size_t aFirstSelectionDifference = 3U;
    const std::size_t aSecondSelectionDifference = 2U;
    std::vector<std::vector<unsigned char>> aMinimumDiffAfterFlip(
        aPlaneCount, std::vector<unsigned char>(aPlaneCount, 0U));
    std::vector<std::vector<unsigned char>> aMinimumDiffWithoutFlip(
        aPlaneCount, std::vector<unsigned char>(aPlaneCount, 0U));

    std::printf("\nMixed row differences B: select with >=%zu, then >=%zu different pairs\n",
                aFirstSelectionDifference, aSecondSelectionDifference);
    std::printf("Before B: Flip(A). Before C: A and Flip(B); apply the second threshold to BOTH.\n");
    std::printf("All selected indices are distinct; take the minimum RowDiff over all 4x4 row comparisons.\n");
    std::fflush(stdout);

    for (std::size_t aPlaneIndexA = 0U; aPlaneIndexA < aPlaneCount; ++aPlaneIndexA) {
        auto aPlaneA = BitPlaneFarm::mBitPlanes[aPlaneIndexA];
        auto aFlippedPlaneA = aPlaneA;
        aFlippedPlaneA.Flip();
        for (std::size_t aPlaneIndexB = 0U; aPlaneIndexB < aPlaneCount; ++aPlaneIndexB) {
            if (aPlaneIndexA == aPlaneIndexB) continue;
            const BitPlane *aPlaneB = &(BitPlaneFarm::mBitPlanes[aPlaneIndexB]);
            std::size_t aMinimumAfterFlip = 4U, aMinimumWithoutFlip = 4U;
            for (std::size_t aRowA = 0U; aRowA < 4U; ++aRowA) {
                for (std::size_t aRowB = 0U; aRowB < 4U; ++aRowB) {
                    aMinimumAfterFlip = std::min(aMinimumAfterFlip,
                        aFlippedPlaneA.RowDiff(&aFlippedPlaneA, aRowA, aPlaneB, aRowB));
                    aMinimumWithoutFlip = std::min(aMinimumWithoutFlip,
                        aPlaneA.RowDiff(&aPlaneA, aRowA, aPlaneB, aRowB));
                }
            }
            aMinimumDiffAfterFlip[aPlaneIndexA][aPlaneIndexB] = static_cast<unsigned char>(aMinimumAfterFlip);
            aMinimumDiffWithoutFlip[aPlaneIndexA][aPlaneIndexB] = static_cast<unsigned char>(aMinimumWithoutFlip);
        }
        if ((aPlaneIndexA + 1U) % 128U == 0U || aPlaneIndexA + 1U == aPlaneCount) {
            std::printf("Cached row comparisons for %zu/%zu planes.\n", aPlaneIndexA + 1U, aPlaneCount);
            std::fflush(stdout);
        }
    }

    std::size_t aCheckedPairs = 0U, aEmptyLists = 0U, aPlanesWithoutB = 0U;
    std::size_t aMinimumCountB = aPlaneCount, aWorstStartingPlane = 0U;
    std::size_t aMinimumCountC = aPlaneCount, aWorstPlaneA = 0U, aWorstPlaneB = 0U;
    std::printf("Plane A    Valid B    Minimum C over all B    Worst B    Empty C lists\n");

    for (std::size_t aPlaneIndexA = 0U; aPlaneIndexA < aPlaneCount; ++aPlaneIndexA) {
        std::size_t aNumberOfValidB = 0U, aEmptyListsForA = 0U;
        std::size_t aMinimumCountCForA = aPlaneCount, aWorstBForA = 0U;
        for (std::size_t aPlaneIndexB = 0U; aPlaneIndexB < aPlaneCount; ++aPlaneIndexB) {
            if (aMinimumDiffAfterFlip[aPlaneIndexA][aPlaneIndexB] < aFirstSelectionDifference) continue;
            ++aNumberOfValidB;
            ++aCheckedPairs;
            std::size_t aNumberOfValidC = 0U;
            for (std::size_t aPlaneIndexC = 0U; aPlaneIndexC < aPlaneCount; ++aPlaneIndexC) {
                if (aPlaneIndexC == aPlaneIndexA || aPlaneIndexC == aPlaneIndexB) continue;
                if (aMinimumDiffWithoutFlip[aPlaneIndexA][aPlaneIndexC] >= aSecondSelectionDifference &&
                    aMinimumDiffAfterFlip[aPlaneIndexB][aPlaneIndexC] >= aSecondSelectionDifference)
                    ++aNumberOfValidC;
            }
            if (aNumberOfValidC == 0U) { ++aEmptyLists; ++aEmptyListsForA; }
            if (aNumberOfValidC < aMinimumCountCForA) {
                aMinimumCountCForA = aNumberOfValidC;
                aWorstBForA = aPlaneIndexB;
            }
            if (aNumberOfValidC < aMinimumCountC) {
                aMinimumCountC = aNumberOfValidC;
                aWorstPlaneA = aPlaneIndexA;
                aWorstPlaneB = aPlaneIndexB;
            }
        }
        if (aNumberOfValidB < aMinimumCountB) {
            aMinimumCountB = aNumberOfValidB;
            aWorstStartingPlane = aPlaneIndexA;
        }
        if (aNumberOfValidB == 0U) {
            ++aPlanesWithoutB;
            std::printf("%7zu    No valid B\n", aPlaneIndexA);
        } else {
            std::printf("%7zu    %7zu    %22zu    %7zu    %13zu\n", aPlaneIndexA,
                        aNumberOfValidB, aMinimumCountCForA, aWorstBForA, aEmptyListsForA);
        }
        if ((aPlaneIndexA + 1U) % 128U == 0U) std::fflush(stdout);
    }

    std::printf("Type B minimum B: %zu candidates for A=%zu.\n", aMinimumCountB, aWorstStartingPlane);
    if (aCheckedPairs != 0U)
        std::printf("Type B minimum C: %zu candidates for A=%zu, B=%zu.\n", aMinimumCountC, aWorstPlaneA, aWorstPlaneB);
    std::printf("Type B every starting plane has a B: %s (%zu without one).\n",
                aPlanesWithoutB == 0U ? "YES" : "NO", aPlanesWithoutB);
    std::printf("Type B every valid A/B has a C: %s (%zu empty lists out of %zu checked pairs).\n",
                aCheckedPairs != 0U && aEmptyLists == 0U ? "YES" : "NO", aEmptyLists, aCheckedPairs);
    std::fflush(stdout);
}

- (void)testFindSelect4ThreeTwoThreeAndThreeTwoTwoLists {
    constexpr std::size_t aPlaneCount = BitPlaneFarm::kBitPlaneCount;
    constexpr std::size_t aWordCount = (aPlaneCount + 63U) / 64U;
    using CandidateBits = std::array<std::uint64_t, aWordCount>;
    std::vector<CandidateBits> aAllowedAfterFlip2(aPlaneCount, CandidateBits{});
    std::vector<CandidateBits> aAllowedWithoutFlip2(aPlaneCount, CandidateBits{});
    std::vector<CandidateBits> aAllowedAfterFlip3(aPlaneCount, CandidateBits{});
    std::vector<CandidateBits> aAllowedWithoutFlip3(aPlaneCount, CandidateBits{});

    std::printf("\nSelect4 comparison: 3 -> 2 -> 3 and 3 -> 2 -> 2\n");
    std::printf("Each threshold applies to EVERY row comparison against EVERY predecessor.\n");
    std::printf("Before B: Flip(A). Before C: A, Flip(B). Before D: Flip(A), B, Flip(C).\n");
    std::printf("3 -> 2 -> 2 checks ALL SIX pairs: AB>=3; AC/BC/AD/BD/CD>=2, in those orientations.\n");
    std::printf("Each stage rescans the entire farm. Whole-chain minimum means the smallest B, C or D list along any chain.\n");
    std::printf("All four indices are distinct. Both cases use the same exhaustive 3 -> 2 prefixes.\n");
    std::fflush(stdout);

    // Each bit represents one eligible index. Self-index bits and unused
    // upper bits stay zero, so intersections also exclude all earlier IDs.
    for (std::size_t aPlaneIndexA = 0U; aPlaneIndexA < aPlaneCount; ++aPlaneIndexA) {
        auto aPlaneA = BitPlaneFarm::mBitPlanes[aPlaneIndexA];
        auto aFlippedPlaneA = aPlaneA;
        aFlippedPlaneA.Flip();
        for (std::size_t aPlaneIndexB = 0U; aPlaneIndexB < aPlaneCount; ++aPlaneIndexB) {
            if (aPlaneIndexA == aPlaneIndexB) continue;
            const BitPlane *aPlaneB = &(BitPlaneFarm::mBitPlanes[aPlaneIndexB]);
            std::size_t aMinimumAfterFlip = 4U, aMinimumWithoutFlip = 4U;
            for (std::size_t aRowA = 0U; aRowA < 4U; ++aRowA) {
                for (std::size_t aRowB = 0U; aRowB < 4U; ++aRowB) {
                    aMinimumAfterFlip = std::min(aMinimumAfterFlip,
                        aFlippedPlaneA.RowDiff(&aFlippedPlaneA, aRowA, aPlaneB, aRowB));
                    aMinimumWithoutFlip = std::min(aMinimumWithoutFlip,
                        aPlaneA.RowDiff(&aPlaneA, aRowA, aPlaneB, aRowB));
                }
            }
            const auto aBitB = std::uint64_t{1U} << (aPlaneIndexB % 64U);
            if (aMinimumAfterFlip >= 2U) aAllowedAfterFlip2[aPlaneIndexA][aPlaneIndexB / 64U] |= aBitB;
            if (aMinimumWithoutFlip >= 2U) aAllowedWithoutFlip2[aPlaneIndexA][aPlaneIndexB / 64U] |= aBitB;
            if (aMinimumAfterFlip >= 3U) aAllowedAfterFlip3[aPlaneIndexA][aPlaneIndexB / 64U] |= aBitB;
            if (aMinimumWithoutFlip >= 3U) aAllowedWithoutFlip3[aPlaneIndexA][aPlaneIndexB / 64U] |= aBitB;
        }
        if ((aPlaneIndexA + 1U) % 128U == 0U || aPlaneIndexA + 1U == aPlaneCount) {
            std::printf("Cached row comparisons for %zu/%zu planes.\n", aPlaneIndexA + 1U, aPlaneCount);
            std::fflush(stdout);
        }
    }

    std::size_t aCheckedPairs = 0U, aCheckedTriples = 0U, aEmptyCLists = 0U;
    std::size_t aMinimumCountB = aPlaneCount, aMinimumCountC = aPlaneCount;
    std::size_t aMinimumD323 = aPlaneCount, aMinimumD322 = aPlaneCount;
    std::size_t aWholeChainMinimum323 = aPlaneCount, aWholeChainMinimum322 = aPlaneCount;
    std::size_t aEmptyDLists323 = 0U, aEmptyDLists322 = 0U;
    std::size_t aWorstA323 = 0U, aWorstB323 = 0U, aWorstC323 = 0U;
    std::size_t aWorstA322 = 0U, aWorstB322 = 0U, aWorstC322 = 0U;
    std::printf("Plane A    Valid B    Valid A/B/C    Min D(323)    Min D(322)    Chain min(323)    Chain min(322)    Empty D(323)    Empty D(322)\n");

    for (std::size_t aPlaneIndexA = 0U; aPlaneIndexA < aPlaneCount; ++aPlaneIndexA) {
        std::size_t aNumberOfValidB = 0U, aCheckedTriplesForA = 0U;
        std::size_t aMinimumCountCForA = aPlaneCount;
        std::size_t aMinimumD323ForA = aPlaneCount, aMinimumD322ForA = aPlaneCount;
        std::size_t aEmptyDLists323ForA = 0U, aEmptyDLists322ForA = 0U;

        for (std::size_t aPlaneIndexB = 0U; aPlaneIndexB < aPlaneCount; ++aPlaneIndexB) {
            const auto aBitB = std::uint64_t{1U} << (aPlaneIndexB % 64U);
            if ((aAllowedAfterFlip3[aPlaneIndexA][aPlaneIndexB / 64U] & aBitB) == 0U) continue;
            ++aNumberOfValidB;
            ++aCheckedPairs;

            CandidateBits aCandidatesC{}, aBaseD323{}, aBaseD322{};
            for (std::size_t aWord = 0U; aWord < aWordCount; ++aWord) {
                // C requires >=2 against unflipped A and flipped B.
                aCandidatesC[aWord] = aAllowedWithoutFlip2[aPlaneIndexA][aWord] &
                                     aAllowedAfterFlip2[aPlaneIndexB][aWord];
                // Before D, A is flipped and B is unflipped.
                aBaseD323[aWord] = aAllowedAfterFlip3[aPlaneIndexA][aWord] &
                                   aAllowedWithoutFlip3[aPlaneIndexB][aWord];
                aBaseD322[aWord] = aAllowedAfterFlip2[aPlaneIndexA][aWord] &
                                   aAllowedWithoutFlip2[aPlaneIndexB][aWord];
            }

            std::size_t aNumberOfValidC = 0U;
            for (std::size_t aPlaneIndexC = 0U; aPlaneIndexC < aPlaneCount; ++aPlaneIndexC) {
                const auto aBitC = std::uint64_t{1U} << (aPlaneIndexC % 64U);
                if ((aCandidatesC[aPlaneIndexC / 64U] & aBitC) == 0U) continue;
                ++aNumberOfValidC;
                ++aCheckedTriples;
                ++aCheckedTriplesForA;

                std::size_t aCountD323 = 0U, aCountD322 = 0U;
                for (std::size_t aWord = 0U; aWord < aWordCount; ++aWord) {
                    // C is flipped before D. Count every eligible D index
                    // for both thresholds over this SAME valid A/B/C prefix.
                    aCountD323 += static_cast<std::size_t>(std::popcount(
                        aBaseD323[aWord] & aAllowedAfterFlip3[aPlaneIndexC][aWord]));
                    aCountD322 += static_cast<std::size_t>(std::popcount(
                        aBaseD322[aWord] & aAllowedAfterFlip2[aPlaneIndexC][aWord]));
                }

                if (aCountD323 == 0U) { ++aEmptyDLists323; ++aEmptyDLists323ForA; }
                if (aCountD322 == 0U) { ++aEmptyDLists322; ++aEmptyDLists322ForA; }
                aMinimumD323ForA = std::min(aMinimumD323ForA, aCountD323);
                aMinimumD322ForA = std::min(aMinimumD322ForA, aCountD322);
                if (aCountD323 < aMinimumD323) {
                    aMinimumD323 = aCountD323;
                    aWorstA323 = aPlaneIndexA; aWorstB323 = aPlaneIndexB; aWorstC323 = aPlaneIndexC;
                }
                if (aCountD322 < aMinimumD322) {
                    aMinimumD322 = aCountD322;
                    aWorstA322 = aPlaneIndexA; aWorstB322 = aPlaneIndexB; aWorstC322 = aPlaneIndexC;
                }
            }
            if (aNumberOfValidC == 0U) ++aEmptyCLists;
            aMinimumCountC = std::min(aMinimumCountC, aNumberOfValidC);
            aMinimumCountCForA = std::min(aMinimumCountCForA, aNumberOfValidC);
        }

        aMinimumCountB = std::min(aMinimumCountB, aNumberOfValidB);
        const auto aChainMinimum323ForA = std::min({aNumberOfValidB, aMinimumCountCForA, aMinimumD323ForA});
        const auto aChainMinimum322ForA = std::min({aNumberOfValidB, aMinimumCountCForA, aMinimumD322ForA});
        aWholeChainMinimum323 = std::min(aWholeChainMinimum323, aChainMinimum323ForA);
        aWholeChainMinimum322 = std::min(aWholeChainMinimum322, aChainMinimum322ForA);
        if (aNumberOfValidB == 0U) {
            std::printf("%7zu    No valid B\n", aPlaneIndexA);
        } else if (aCheckedTriplesForA == 0U) {
            std::printf("%7zu    %7zu    No valid A/B/C sequence\n", aPlaneIndexA, aNumberOfValidB);
        } else {
            std::printf("%7zu    %7zu    %11zu    %10zu    %10zu    %14zu    %14zu    %12zu    %12zu\n",
                        aPlaneIndexA, aNumberOfValidB, aCheckedTriplesForA,
                        aMinimumD323ForA, aMinimumD322ForA, aChainMinimum323ForA, aChainMinimum322ForA,
                        aEmptyDLists323ForA, aEmptyDLists322ForA);
        }
        if ((aPlaneIndexA + 1U) % 64U == 0U) std::fflush(stdout);
    }

    std::printf("Shared 3 -> 2 prefix: minimum B=%zu, minimum C=%zu; %zu empty C lists out of %zu A/B pairs.\n",
                aMinimumCountB, aMinimumCountC, aEmptyCLists, aCheckedPairs);
    std::printf("Exhaustive A/B/C sequences checked for BOTH cases: %zu.\n", aCheckedTriples);
    std::printf("3 -> 2 -> 3 WHOLE-CHAIN minimum candidate count: %zu.\n", aWholeChainMinimum323);
    std::printf("3 -> 2 -> 2 WHOLE-CHAIN minimum candidate count: %zu.\n", aWholeChainMinimum322);
    if (aCheckedTriples != 0U) {
        std::printf("3 -> 2 -> 3 minimum D: %zu candidates for A=%zu, B=%zu, C=%zu.\n",
                    aMinimumD323, aWorstA323, aWorstB323, aWorstC323);
        std::printf("3 -> 2 -> 2 minimum D: %zu candidates for A=%zu, B=%zu, C=%zu.\n",
                    aMinimumD322, aWorstA322, aWorstB322, aWorstC322);
    }
    std::printf("3 -> 2 -> 3 every prefix has a D: %s (%zu empty lists).\n",
                aCheckedTriples != 0U && aEmptyDLists323 == 0U ? "YES" : "NO", aEmptyDLists323);
    std::printf("3 -> 2 -> 2 every prefix has a D: %s (%zu empty lists).\n",
                aCheckedTriples != 0U && aEmptyDLists322 == 0U ? "YES" : "NO", aEmptyDLists322);
    std::fflush(stdout);
}

@end
