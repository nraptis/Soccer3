//
//  E2E_C3_Epilogue_Regular_D_ToadBitMasks.m
//  ScrambleTests
//
//  Created by Icarus Clay on 12/18/26.
//

#import <XCTest/XCTest.h>
#include "BitPlaneData.hpp"
#include "Soccer3.hpp"
#include "FourToadKernel.hpp"
#include "Random.hpp"
#include "WorkSpaceTools.hpp"
#include "BitPlaneDataValidator.hpp"
#include <cstdio>
#include <iterator>
#include <vector>

@interface E2E_C3_Epilogue_Regular_D_ToadBitMasks : XCTestCase

@end

@implementation E2E_C3_Epilogue_Regular_D_ToadBitMasks

- (void)test_AllToadBitPlanes {
    
    const EncryptionStrength aStrengths[] = {
        EncryptionStrength::kWeak, EncryptionStrength::kNormal, EncryptionStrength::kStrong
    };
    const char *const aStrengthNames[] = {"Weak", "Normal", "Strong"};
    const std::size_t aLaneCounts[] = {4U, 8U, 16U};
    
    std::size_t aToadRotationGrid[64][8];
    
    for (std::size_t aTrial = 0U; aTrial < 256U; aTrial++) {

        for (std::size_t aStrengthIndex = 0U; aStrengthIndex < std::size(aStrengths); aStrengthIndex++) {
            
            const EncryptionStrength aStrength = aStrengths[aStrengthIndex];
            const char *aStrengthName = aStrengthNames[aStrengthIndex];
            
            if ((aTrial % 32) == 0) {
                printf("Trial #%zu at strength %s\n", aTrial, aStrengthName);
            }
            
            memset(aToadRotationGrid, 0, sizeof(aToadRotationGrid));
            
            Soccer3::Zero();
            Soccer3::mStrength = aStrength;

            const std::size_t aLaneCount = aLaneCounts[aStrengthIndex];
            for (std::size_t aLaneIndex = 0U; aLaneIndex < aLaneCount; aLaneIndex++) {
                WorkSpaceTools::FillBytes(Soccer3::mMaterials[aLaneIndex], sizeof(Soccer3::mMaterialA));
            }
            Random::Shuffle(Soccer3::mMaterials, static_cast<int>(aLaneCount));

            const std::size_t aRoundCount = Vault::RoundCountForStrength(aStrength);
            for (std::size_t aRoundIndex = 0U; aRoundIndex < aRoundCount; aRoundIndex++) {
                RBPRoundSeedData &aRound = Soccer3::mSchemeSeedData.mRounds[aRoundIndex];
                aRound.mPlaneSelectWord = Random::Get64();
                aRound.mPlaneRowWord = Random::Get64();
                aRound.mPlaneColumnWord = Random::Get64();

                for (RBPRoundSliceSeedData &aSlice : aRound.mSlices) {
                    WorkSpaceTools::Fill64(aSlice.mFreeRotationOffsetWords, std::size(aSlice.mFreeRotationOffsetWords));
                    WorkSpaceTools::Fill64(aSlice.mRotationMaskShuffleWords, std::size(aSlice.mRotationMaskShuffleWords));
                }
                
                ShiftWindowSeed &aFreeSeed = Soccer3::mSchemeSeedData.mFreeRotationWindowSeeds[aRoundIndex];
                Random::Shuffle(aFreeSeed.mCandidateList, static_cast<int>(std::size(aFreeSeed.mCandidateList)));
                for (ShiftWindowSeed &aToadSeed : aRound.mToadRotationWindowSeeds) {
                    Random::Shuffle(aToadSeed.mCandidateList, static_cast<int>(std::size(aToadSeed.mCandidateList)));
                }
            }

            if (!Soccer3::SeedEpilogue_Regular_D()) {
                XCTFail(@"Epilogue D [%s] trial %zu failed to derive or build the Vault ciphers.", aStrengthName, aTrial);
                return;
            }
            
            std::vector<std::vector<std::vector<FourToadKernel::Stage>>> aStageGrid;
            for (std::size_t aStackIndex = 0U; aStackIndex < aRoundCount; aStackIndex++) {
                std::vector<std::vector<FourToadKernel::Stage>> aStageGridLayer;
                for (std::size_t aPassIndex = 0U; aPassIndex < VaultStack::kPassCount; aPassIndex++) {
                    
                    std::vector<FourToadKernel::Stage> aStageGridLayerList;
                    const VaultPass *aPass = Soccer3::mVault.GetPass(aStackIndex, aPassIndex);
                    for (std::size_t aKernelIndex = 0U; aKernelIndex < aPass->GetKernelCount(); aKernelIndex++) {
                        if (aPass->GetKernel(aKernelIndex)->mType == KernelType::kFourToadKernel) {
                            const auto *aToadKernel = static_cast<const FourToadKernel *>(aPass->GetKernel(aKernelIndex));
                            for (std::size_t aStageIndex = 0U; aStageIndex < aToadKernel->mStages.size(); aStageIndex++) {
                                const FourToadKernel::Stage &aStage = aToadKernel->mStages[aStageIndex];
                                aStageGridLayerList.push_back(aStage);
                            }
                        }
                    }
                    aStageGridLayer.push_back(aStageGridLayerList);
                }
                aStageGrid.push_back(aStageGridLayer);
            }
            
            BitPlaneData aBitPlaneData;
            aBitPlaneData.mLayers.resize(aStageGrid.size());

            for (std::size_t aStackIndex = 0U; aStackIndex < aStageGrid.size(); aStackIndex++) {
                BitPlaneData::PairGrid &aLayer = aBitPlaneData.mLayers[aStackIndex];

                for (std::size_t aPassIndex = 0U; aPassIndex < aLayer.size(); aPassIndex++) {
                    const auto &aStageList = aStageGrid[aStackIndex][aPassIndex];
                    BitPlaneData::PairRow &aRow = aLayer[aPassIndex];
                    if (aStageList.size() != aRow.size()) {
                        XCTFail(@"Epilogue D [%s] trial %zu stack %zu pass %zu has %zu Toad stages, expected %zu.",
                                aStrengthName, aTrial, aStackIndex, aPassIndex, aStageList.size(), aRow.size());
                        return;
                    }

                    for (std::size_t aStageIndex = 0U; aStageIndex < aStageList.size(); aStageIndex++) {
                        const FourToadKernel::Stage &aStage = aStageList[aStageIndex];
                        if (aStage.mRowA > 7U || aStage.mRowB > 7U) {
                            XCTFail(@"Epilogue D [%s] trial %zu stack %zu pass %zu stage %zu has invalid bit indices (%zu, %zu).",
                                    aStrengthName, aTrial, aStackIndex, aPassIndex, aStageIndex, aStage.mRowA, aStage.mRowB);
                            return;
                        }

                        BitPlanePair &aPair = aRow[aStageIndex];
                        aPair.mBitA = static_cast<std::uint8_t>(aStage.mRowA);
                        aPair.mBitB = static_cast<std::uint8_t>(aStage.mRowB);
                    }
                }
            }
            
            if (!BitPlaneDataValidator::Validate(aBitPlaneData, aStrength)) {
                XCTFail(@"Epilogue D [%s] trial %zu.", aStrengthName, aTrial);
                return;
            }
        }
    }
}

@end
