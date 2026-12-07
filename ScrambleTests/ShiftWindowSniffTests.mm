//
//  ShiftWindowSniffTests.mm
//  ScrambleTests
//
//  Created by Icarus Brown on 11/28/26.
//

#import <XCTest/XCTest.h>

#include "Random.hpp"
#include "ShiftWindow.hpp"

#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <iterator>
#include <limits>
#include <span>

class ShiftWindowDiagnostics {
public:
    ShiftWindowSeed mSeed;
    ShiftWindowStage mStage;
    ShiftWindowRound mRound;

    void ResetAndShuffleSeed() {
        mSeed.Reset();
        Random::Shuffle(mSeed.mCandidateList, static_cast<int>(std::size(mSeed.mCandidateList)));
    }

    bool PutCandidatesFirst(std::span<const std::size_t> pWindows) {
        auto *aNext = std::begin(mSeed.mCandidateList);
        auto *aEnd = std::end(mSeed.mCandidateList);
        for (auto aWindow : pWindows) {
            auto *aMatch = std::find(aNext, aEnd, aWindow);
            if (aMatch == aEnd) {
                return false;
            }
            std::iter_swap(aNext++, aMatch);
        }
        return true;
    }

    std::size_t GetIgnoreCount() const { return mStage.mIgnoreListCount; }

    std::size_t Assess() const {
        std::size_t aCount = 0U;
        for (auto aWindow : mSeed.mCandidateList) {
            if (mStage.IsCandidateValid(aWindow)) {
                ++aCount;
            }
        }
        return aCount;
    }

    void PrintCounts() const {
        constexpr auto kSlots = ShiftWindowStage::kRowSlots;
        std::printf("Ring  Count  Ring max  %% of ring max  %% of %zu slots\n", kSlots);
        for (std::size_t aRing = 0U; aRing < ShiftWindowRound::kSelectionCount; ++aRing) {
            const std::size_t aRingMax = 1U << aRing;
            const std::size_t aCount = mRound.mSelection[aRing] ? aRingMax : 0U;
            std::printf("%4zu  %5zu  %8zu  %12.2f%%  %14.2f%%\n", aRing, aCount, aRingMax,
                        100.0 * aCount / aRingMax, 100.0 * aCount / kSlots);
        }
    }
};

@interface ShiftWindowSniffTests : XCTestCase
@end

@implementation ShiftWindowSniffTests

- (void)testQuickRun {
    ShiftWindowDiagnostics aRun;
    aRun.mStage.Reset();

    for (std::size_t aIteration = 0U; aIteration < 32U; ++aIteration) {
        aRun.ResetAndShuffleSeed();
        aRun.mStage.Select(aRun.mSeed, aRun.mRound);

        std::printf("Round %zu | valid candidates left: %zu\n", aIteration + 1U, aRun.Assess());
        aRun.PrintCounts();
    }
}

- (void)testSniffWorst {
    ShiftWindowDiagnostics aRun;
    constexpr std::size_t kIterations = 100U;
    constexpr std::size_t kRoundsPerIteration = 32U;
    static_assert(kIterations > 0U && kRoundsPerIteration > 0U);

    std::size_t aFailedIterations = 0U;
    std::size_t aFewestLeft = std::numeric_limits<std::size_t>::max();
    std::uint64_t aTotalLeft = 0U;

    for (std::size_t i = 0U; i < kIterations; ++i) {
        aRun.mStage.Reset();
        for (std::size_t aRound = 0U; aRound < kRoundsPerIteration; ++aRound) {
            aRun.ResetAndShuffleSeed();
            aRun.mStage.Select(aRun.mSeed, aRun.mRound);
        }

        if (aRun.GetIgnoreCount() != kRoundsPerIteration * ShiftWindowRound::kSelectionCount) {
            ++aFailedIterations;
        }
        const std::size_t aLeft = aRun.Assess();
        aFewestLeft = std::min(aFewestLeft, aLeft);
        aTotalLeft += aLeft;
    }

    std::printf("testSniffWorst | %zu iterations | %zu rounds each | %zu-byte windows | %zu picks per round\n"
                "Failed iterations: %zu of %zu\nFewest valid candidates left: %zu\nAverage valid candidates left: %.2f\n",
                kIterations, kRoundsPerIteration, ShiftWindowSeed::kWindowSize, ShiftWindowRound::kSelectionCount,
                aFailedIterations, kIterations,
                aFewestLeft, static_cast<double>(aTotalLeft) / kIterations);
}

- (void)testKnownWorst {
    ShiftWindowDiagnostics aRun;
    constexpr std::size_t kRounds = 32U;
    constexpr std::size_t kPicks = ShiftWindowRound::kSelectionCount;
    constexpr std::size_t kKnownMinimum = 3089U; // 4,095 candidates minus 503 blocked values and 503 complements.

    aRun.mStage.Reset();
    for (std::size_t aRound = 0U; aRound < kRounds; ++aRound) {
        aRun.ResetAndShuffleSeed();

        std::size_t aPrefix[kPicks];
        // Carry 256..503 into the final round, then pick powers of two
        // whose nonempty subset sums cover 1..255.
        for (std::size_t i = 0U; i < kPicks; ++i) {
            aPrefix[i] = aRound + 1U == kRounds ? (1U << i) : 256U + aRound * kPicks + i;
        }
        if (!aRun.PutCandidatesFirst(aPrefix)) {
            XCTFail(@"Could not place the eight candidate windows for round %zu", aRound + 1U);
            return;
        }
        aRun.mStage.Select(aRun.mSeed, aRun.mRound);
        XCTAssertTrue(std::equal(std::begin(aPrefix), std::end(aPrefix), aRun.mRound.mSelection),
                      @"Unexpected selection in round %zu", aRound + 1U);
    }

    const auto aAppended = aRun.GetIgnoreCount();
    const auto aLeft = aRun.Assess();
    std::printf("testKnownWorst | %zu rounds | %zu-byte windows | %zu picks per round\n"
                "Windows appended: %zu\nValid candidates left: %zu (known minimum %zu)\n",
                kRounds, ShiftWindowSeed::kWindowSize, kPicks, aAppended, aLeft, kKnownMinimum);
    XCTAssertEqual(aAppended, kRounds * kPicks);
    XCTAssertEqual(aLeft, kKnownMinimum);
}

@end
