//
//  E2E_C3_Epilogue_Regular_D_FreeRotations.m
//  ScrambleTests
//
//  Created by Icarus Cley on 12/16/26.
//


#import <XCTest/XCTest.h>
#include "CipherWrapper.hpp"
#include "Soccer3.hpp"
#include "TwoCrowKernel.hpp"
#include "TwoRavenKernel.hpp"
#include "Random.hpp"
#include "WorkSpaceTools.hpp"
#include "EightRotationValidator.hpp"
#include <cstdio>
#include <iterator>
#include <vector>

@interface E2E_C3_Epilogue_Regular_D_FreeRotations : XCTestCase

@end

@implementation E2E_C3_Epilogue_Regular_D_FreeRotations

- (void)test_AllBirdRotationWindows {
    
    const EncryptionStrength aStrengths[] = {
        EncryptionStrength::kWeak, EncryptionStrength::kNormal, EncryptionStrength::kStrong
    };
    const char *const aStrengthNames[] = {"Weak", "Normal", "Strong"};
    const std::size_t aLaneCounts[] = {4U, 8U, 16U};
    
    for (std::size_t aTrial = 0U; aTrial < 256U; aTrial++) {

        for (std::size_t aStrengthIndex = 0U; aStrengthIndex < std::size(aStrengths); aStrengthIndex++) {
            
            const EncryptionStrength aStrength = aStrengths[aStrengthIndex];
            const char *aStrengthName = aStrengthNames[aStrengthIndex];
            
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

            std::vector<std::vector<CipherWrapper>> aBirdGrid;
            for (std::size_t aStackIndex = 0U; aStackIndex < aRoundCount; aStackIndex++) {
                std::vector<CipherWrapper> &aBirdGridLayer = aBirdGrid.emplace_back();
                for (std::size_t aPassIndex = 0U; aPassIndex < VaultStack::kPassCount; aPassIndex++) {
                    const VaultPass *aPass = Soccer3::mVault.GetPass(aStackIndex, aPassIndex);
                    for (std::size_t aKernelIndex = 0U; aKernelIndex < aPass->GetKernelCount(); aKernelIndex++) {
                        const Kernel *aKernel = aPass->GetKernel(aKernelIndex);
                        if ((aKernel->mType == KernelType::kTwoCrowKernel) || (aKernel->mType == KernelType::kTwoRavenKernel)) {
                            aBirdGridLayer.push_back(CipherWrapper::Capture(*aKernel));
                        }
                    }
                }
            }

            std::size_t aBirdRotationGrid[RBPSchemeSeedData::kRoundCount][8]{};
            for (std::size_t aStackIndex = 0U; aStackIndex < aBirdGrid.size(); aStackIndex++) {
                const std::vector<CipherWrapper> &aBirdList = aBirdGrid[aStackIndex];
                auto &aRow = aBirdRotationGrid[aStackIndex];
                if (aBirdList.size() != std::size(aRow) / 2U) {
                    XCTFail(@"Epilogue D [%s] trial %zu stack %zu has %zu birds, expected four for eight windows.",
                            aStrengthName, aTrial, aStackIndex, aBirdList.size());
                    return;
                }

                std::size_t aRotationIndex = 0U;
                for (std::size_t aBirdIndex = 0U; aBirdIndex < aBirdList.size(); aBirdIndex++) {
                    const CipherWrapper &aBird = aBirdList[aBirdIndex];
                    aRow[aRotationIndex++] = aBird.mFreeShiftRotationA / ShiftWindowSeed::kWindowSize;
                    aRow[aRotationIndex++] = aBird.mFreeShiftRotationB / ShiftWindowSeed::kWindowSize;
                }
                
                if (!EightRotationValidator::Valid(aRow, std::size(aRow))) {
                    XCTFail(@"Epilogue D [%s] trial %zu stack %zu found a bird window subset-sum collision modulo %zu.",
                            aStrengthName, aTrial, aStackIndex, static_cast<std::size_t>(RWIN_SIZE));
                    return;
                }
            }
        }
    }
}

@end
