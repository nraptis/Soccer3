#include "RBPSchemeData.hpp"
#include "BitPlaneFarm.hpp"

bool RBPSchemeSeedData::Derive(RBPSchemeCipherData &pCipherData, std::size_t pNumberOfRounds) const {

    RBPSchemeCipherData aDerived{};
    const RBPRoundSeedData &aSeedA = mRounds[0];
    const RBPRoundSeedData &aSeedB = mRounds[1];
    const RBPRoundSeedData &aSeedC = mRounds[2];
    const RBPRoundSeedData &aSeedD = mRounds[3];
    
    if (pNumberOfRounds == 2U) {
        BitPlaneFarm::Select2(aSeedA.mPlaneSelectWord, aSeedA.mPlaneRowWord, aSeedA.mPlaneColumnWord,
                              aSeedB.mPlaneSelectWord, aSeedB.mPlaneRowWord, aSeedB.mPlaneColumnWord,
                              &aDerived.mRounds[0].mBitPlane, &aDerived.mRounds[1].mBitPlane);
    } else if (pNumberOfRounds == 3U) {
        BitPlaneFarm::Select3(aSeedA.mPlaneSelectWord, aSeedA.mPlaneRowWord, aSeedA.mPlaneColumnWord,
                              aSeedB.mPlaneSelectWord, aSeedB.mPlaneRowWord, aSeedB.mPlaneColumnWord,
                              aSeedC.mPlaneSelectWord, aSeedC.mPlaneRowWord, aSeedC.mPlaneColumnWord,
                              &aDerived.mRounds[0].mBitPlane, &aDerived.mRounds[1].mBitPlane,
                              &aDerived.mRounds[2].mBitPlane);
    } else if (pNumberOfRounds == 4U) {
        BitPlaneFarm::Select4(aSeedA.mPlaneSelectWord, aSeedA.mPlaneRowWord, aSeedA.mPlaneColumnWord,
                              aSeedB.mPlaneSelectWord, aSeedB.mPlaneRowWord, aSeedB.mPlaneColumnWord,
                              aSeedC.mPlaneSelectWord, aSeedC.mPlaneRowWord, aSeedC.mPlaneColumnWord,
                              aSeedD.mPlaneSelectWord, aSeedD.mPlaneRowWord, aSeedD.mPlaneColumnWord,
                              &aDerived.mRounds[0].mBitPlane, &aDerived.mRounds[1].mBitPlane,
                              &aDerived.mRounds[2].mBitPlane, &aDerived.mRounds[3].mBitPlane);
    } else {
        return false;
    }

    // The mask selectors share scratch and must run A through D for each stack.
    for (std::size_t aRoundIndex = 0U; aRoundIndex < pNumberOfRounds; ++aRoundIndex) {
        const RBPRoundSeedData &aSeed = mRounds[aRoundIndex];
        RBPRoundCipherData &aRound = aDerived.mRounds[aRoundIndex];
        RBPRoundSliceCipherData &aSliceA = aRound.mSlices[0];
        RBPRoundSliceCipherData &aSliceB = aRound.mSlices[1];
        RBPRoundSliceCipherData &aSliceC = aRound.mSlices[2];
        RBPRoundSliceCipherData &aSliceD = aRound.mSlices[3];

        aRound.mBitPlane.GetRotationMasksA(&aSliceA.mFreeRotations[0].mMask,
                                          &aSliceA.mFreeRotations[1].mMask,
                                          aSeed.mSlices[0].mRotationMaskShuffleWords);
        aRound.mBitPlane.GetRotationMasksB(&aSliceB.mFreeRotations[0].mMask,
                                          &aSliceB.mFreeRotations[1].mMask,
                                          aSeed.mSlices[1].mRotationMaskShuffleWords);
        aRound.mBitPlane.GetRotationMasksC(&aSliceC.mFreeRotations[0].mMask,
                                          &aSliceC.mFreeRotations[1].mMask,
                                          aSeed.mSlices[2].mRotationMaskShuffleWords);
        aRound.mBitPlane.GetRotationMasksD(&aSliceD.mFreeRotations[0].mMask,
                                          &aSliceD.mFreeRotations[1].mMask,
                                          aSeed.mSlices[3].mRotationMaskShuffleWords);
    }

    // Each Free list supplies two windows per slice, in slice order.
    constexpr std::size_t kWindowBytes = ShiftWindowSeed::kWindowSize;
    ShiftWindowStage aWindowStage;
    for (std::size_t aRoundIndex = 0U; aRoundIndex < pNumberOfRounds; ++aRoundIndex) {
        ShiftWindowRound aFreeWindows{};
        aWindowStage.Select(mFreeRotationWindowSeeds[aRoundIndex], aFreeWindows);

        std::size_t aFreeIndex = 0U;
        for (std::size_t aSliceIndex = 0U; aSliceIndex < RBPRoundSeedData::kSliceCount; ++aSliceIndex) {
            const RBPRoundSliceSeedData &aSliceSeed = mRounds[aRoundIndex].mSlices[aSliceIndex];
            RBPRoundSliceCipherData &aSlice = aDerived.mRounds[aRoundIndex].mSlices[aSliceIndex];
            for (std::size_t i = 0U; i < RBPRoundSliceSeedData::kFreeRotationCount; ++i) {
                const std::size_t aWindow = aFreeWindows.mSelection[aFreeIndex++];
                if (aWindow == 0U) {
                    return false;
                }
                const std::size_t aOffset = 1U + aSliceSeed.mFreeRotationOffsetWords[i] % (kWindowBytes - 1U);
                aSlice.mFreeRotations[i].mRotation = aWindow * kWindowBytes + aOffset;
            }
        }
    }

    // Each Toad list supplies eight windows, enough for two consecutive stages.
    constexpr std::size_t kWindowsPerSelection = ShiftWindowRound::kSelectionCount;
    //ShiftWindowStage aToadStage;
    
    for (std::size_t aRoundIndex = 0U; aRoundIndex < pNumberOfRounds; ++aRoundIndex) {
        const RBPRoundSeedData &aRoundSeed = mRounds[aRoundIndex];
        RBPRoundCipherData &aRound = aDerived.mRounds[aRoundIndex];
        ShiftWindowRound aToadWindows[RBPRoundSeedData::kToadWindowSeedCount]{};
        for (std::size_t i = 0U; i < RBPRoundSeedData::kToadWindowSeedCount; ++i) {
            aWindowStage.Select(aRoundSeed.mToadRotationWindowSeeds[i], aToadWindows[i]);
        }

        std::size_t aToadIndex = 0U;
        for (std::size_t aSliceIndex = 0U; aSliceIndex < RBPRoundSeedData::kSliceCount; ++aSliceIndex) {
            RBPRoundSliceCipherData &aSlice = aRound.mSlices[aSliceIndex];
            const BitPlaneRow aRow = aRound.mBitPlane.GetRow(aSliceIndex);
            for (std::size_t aStage = 0U; aStage < RBPRoundSliceCipherData::kToadStageCount; ++aStage) {
                aSlice.mToadBitPairs[aStage] = aRow.mPairs[aStage];
                for (std::uint16_t &aRotation : aDerived.mToadWindowRotations[aRoundIndex][aSliceIndex][aStage]) {
                    const ShiftWindowRound &aSelection = aToadWindows[aToadIndex / kWindowsPerSelection];
                    const std::size_t aWindow = aSelection.mSelection[aToadIndex % kWindowsPerSelection];
                    if (aWindow == 0U) {
                        return false;
                    }
                    aRotation = static_cast<std::uint16_t>(aWindow);
                    ++aToadIndex;
                }
            }
        }
    }

    pCipherData = aDerived;
    return true;
}

std::uint64_t RBPSchemeSeedData::cOffsetWord = 0U;

ShiftWindowSeed *RBPSchemeSeedData::GetShiftWindowSeed(RBPSchemeSeedData *pData,
                                                      ShiftWindowSeedIdentifier pIdentifier) {
    const auto aIndex = static_cast<std::size_t>(pIdentifier);
    if (pData == nullptr || aIndex >= kWindowSeedCount) {
        return nullptr;
    }
    if (aIndex < kFreeWindowSeedCount) {
        return &pData->mFreeRotationWindowSeeds[aIndex];
    }
    const std::size_t aToadIndex = aIndex - kFreeWindowSeedCount;
    constexpr std::size_t kSeedsPerRound = RBPRoundSeedData::kToadWindowSeedCount;
    return &pData->mRounds[aToadIndex / kSeedsPerRound].mToadRotationWindowSeeds[aToadIndex % kSeedsPerRound];
}

void RBPSchemeSeedData::Reset() {
    for (auto &aRound : mRounds) {
        aRound.mPlaneSelectWord = 0U;
        aRound.mPlaneRowWord = 0U;
        aRound.mPlaneColumnWord = 0U;
        for (auto &aSlice : aRound.mSlices) {
            aSlice = {};
        }
        for (auto &aSeed : aRound.mToadRotationWindowSeeds) {
            aSeed.Reset();
        }
    }
    for (auto &aSeed : mFreeRotationWindowSeeds) {
        aSeed.Reset();
    }
    cOffsetWord = 0U;
}

void RBPSchemeCipherData::Reset() {
    for (auto &aRound : mRounds) {
        aRound.mBitPlane = {};
        for (auto &aSlice : aRound.mSlices) {
            aSlice = {};
        }
    }
    for (auto &aRound : mToadWindowRotations) {
        for (auto &aSlice : aRound) {
            for (auto &aStage : aSlice) {
                for (auto &aWindow : aStage) {
                    aWindow = 0U;
                }
            }
        }
    }
}
