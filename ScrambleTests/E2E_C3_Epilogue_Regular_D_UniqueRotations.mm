//
//  E2E_C3_Epilogue_Regular_D_UniqueRotations.m
//  ScrambleTests
//
//  Created by Icarus Clay on 12/18/26.
//

#import <XCTest/XCTest.h>
#include "Soccer3.hpp"
#include "FourToadKernel.hpp"
#include "Random.hpp"
#include "WorkSpaceTools.hpp"
#include "EightRotationValidator.hpp"
#include "TwoCrowKernel.hpp"
#include "TwoRavenKernel.hpp"

#include <cstdio>
#include <iterator>
#include <unordered_map>

@interface E2E_C3_Epilogue_Regular_D_UniqueRotations : XCTestCase

@end

@implementation E2E_C3_Epilogue_Regular_D_UniqueRotations

- (void)test_AllUnique {
    
    const EncryptionStrength aStrengths[] = {
        EncryptionStrength::kWeak, EncryptionStrength::kNormal, EncryptionStrength::kStrong
    };
    const char *const aStrengthNames[] = {"Weak", "Normal", "Strong"};
    const std::size_t aLaneCounts[] = {4U, 8U, 16U};
    
    for (std::size_t aTrial = 0U; aTrial < 256U; aTrial++) {

        for (std::size_t aStrengthIndex = 0U; aStrengthIndex < std::size(aStrengths); aStrengthIndex++) {
            
            const EncryptionStrength aStrength = aStrengths[aStrengthIndex];
            const char *aStrengthName = aStrengthNames[aStrengthIndex];
            
            if ((aTrial % 32) == 0) {
                printf("Trial #%zu at strength %s\n", aTrial, aStrengthName);
            }
            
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
            
            std::unordered_map<std::size_t, std::size_t> aCounter;
            
            for (std::size_t aStackIndex = 0U; aStackIndex < aRoundCount; aStackIndex++) {
                for (std::size_t aPassIndex = 0U; aPassIndex < VaultStack::kPassCount; aPassIndex++) {
                    const VaultPass *aPass = Soccer3::mVault.GetPass(aStackIndex, aPassIndex);
                    for (std::size_t aKernelIndex = 0U; aKernelIndex < aPass->GetKernelCount(); aKernelIndex++) {
                        if (aPass->GetKernel(aKernelIndex)->mType == KernelType::kFourToadKernel) {
                            const auto *aToadKernel = static_cast<const FourToadKernel *>(aPass->GetKernel(aKernelIndex));
                            for (std::size_t aStageIndex = 0U; aStageIndex < aToadKernel->mStages.size(); aStageIndex++) {
                                const FourToadKernel::Stage &aStage = aToadKernel->mStages[aStageIndex];
                                for (std::size_t aRotation : aStage.mWindowRotations) {
                                    aCounter[aRotation]++;
                                }
                            }
                        }
                    }
                }
            }

            for (std::size_t aStackIndex = 0U; aStackIndex < aRoundCount; aStackIndex++) {
                
                for (std::size_t aPassIndex = 0U; aPassIndex < VaultStack::kPassCount; aPassIndex++) {
                    const VaultPass *aPass = Soccer3::mVault.GetPass(aStackIndex, aPassIndex);
                    for (std::size_t aKernelIndex = 0U; aKernelIndex < aPass->GetKernelCount(); aKernelIndex++) {
                        const Kernel *aKernel = aPass->GetKernel(aKernelIndex);
                        if (aKernel->mType == KernelType::kTwoCrowKernel) {
                            const TwoCrowKernel *aTwoCrowKernel = static_cast<const TwoCrowKernel *>(aKernel);
                            std::size_t aRotationA = aTwoCrowKernel->mShifts[0].mRotation / ShiftWindowSeed::kWindowSize;
                            std::size_t aRotationB = aTwoCrowKernel->mShifts[1].mRotation / ShiftWindowSeed::kWindowSize;
                            aCounter[aRotationA]++;
                            aCounter[aRotationB]++;
                        }
                        
                        if (aKernel->mType == KernelType::kTwoRavenKernel) {
                            const TwoRavenKernel *aTwoRavenKernel = static_cast<const TwoRavenKernel *>(aKernel);
                            std::size_t aRotationA = aTwoRavenKernel->mShifts[0].mRotation / ShiftWindowSeed::kWindowSize;
                            std::size_t aRotationB = aTwoRavenKernel->mShifts[1].mRotation / ShiftWindowSeed::kWindowSize;
                            aCounter[aRotationA]++;
                            aCounter[aRotationB]++;
                        }
                    }
                }
            }
            
            for (const auto &[aRotation, aCount] : aCounter) {
                if (aRotation == 0U || aRotation >= ShiftWindowSeed::kWindowCount) {
                    XCTFail(@"Epilogue D [%s] trial %zu found rotation window %zu outside the range 1...%zu.",
                            aStrengthName, aTrial, aRotation, ShiftWindowSeed::kWindowCount - 1U);
                    return;
                }
                if (aCount != 1U) {
                    XCTFail(@"Epilogue D [%s] trial %zu rotation window %zu appeared %zu times across Toads and birds, expected once.",
                            aStrengthName, aTrial, aRotation, aCount);
                    return;
                }
            }
        }
    }
}

@end
