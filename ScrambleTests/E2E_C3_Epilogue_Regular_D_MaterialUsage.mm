//
//  E2E_C3_Epilogue_Regular_D_MaterialUsage.m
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

#include <cstdint>
#include <cstdio>
#include <iterator>
#include <vector>

namespace {

static std::size_t ActiveLaneCount(EncryptionStrength pStrength) {
    if (pStrength == EncryptionStrength::kWeak) {
        return 4;
    }
    if (pStrength == EncryptionStrength::kStrong) {
        return 16;
    }
    return 8;
}

};

@interface E2E_C3_Epilogue_Regular_D_MaterialUsage : XCTestCase

@end

@implementation E2E_C3_Epilogue_Regular_D_MaterialUsage

- (void)test_AllUsedOnce {
    
    const EncryptionStrength aStrengths[] = {
        EncryptionStrength::kWeak, EncryptionStrength::kNormal, EncryptionStrength::kStrong
    };
    const char *const aStrengthNames[] = {"Weak", "Normal", "Strong"};
    const std::uint8_t *const aMaterialsBase[] = {
        Soccer3::mMaterialA, Soccer3::mMaterialB, Soccer3::mMaterialC, Soccer3::mMaterialD,
        Soccer3::mMaterialE, Soccer3::mMaterialF, Soccer3::mMaterialG, Soccer3::mMaterialH,
        Soccer3::mMaterialI, Soccer3::mMaterialJ, Soccer3::mMaterialK, Soccer3::mMaterialL,
        Soccer3::mMaterialM, Soccer3::mMaterialN, Soccer3::mMaterialO, Soccer3::mMaterialP
    };
    
    for (std::size_t aTrial = 0U; aTrial < 256U; aTrial++) {

        for (std::size_t aStrengthIndex = 0U; aStrengthIndex < std::size(aStrengths); aStrengthIndex++) {
            
            const EncryptionStrength aStrength = aStrengths[aStrengthIndex];
            const char *aStrengthName = aStrengthNames[aStrengthIndex];
            
            if ((aTrial % 32) == 0) {
                printf("Trial #%zu at strength %s\n", aTrial, aStrengthName);
            }
            
            Soccer3::Zero();
            Soccer3::mStrength = aStrength;

            const std::size_t aLaneCount = ActiveLaneCount(aStrength);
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
            
            std::vector<const std::uint8_t *> aMaterialsUsed;
            std::vector<const std::uint8_t *> aMaterialsExpected;
            
            for (std::size_t aLaneIndex = 0U; aLaneIndex < aLaneCount; aLaneIndex++) {
                aMaterialsExpected.push_back(Soccer3::mMaterials[aLaneIndex]);
            }

            for (std::size_t aStackIndex = 0U; aStackIndex < aRoundCount; aStackIndex++) {
                for (std::size_t aPassIndex = 0U; aPassIndex < VaultStack::kPassCount; aPassIndex++) {
                    const VaultPass *aPass = Soccer3::mVault.GetPass(aStackIndex, aPassIndex);
                    for (std::size_t aKernelIndex = 0U; aKernelIndex < aPass->GetKernelCount(); aKernelIndex++) {
                        const Kernel *aKernel = aPass->GetKernel(aKernelIndex);
                        if (aKernel->mType == KernelType::kTwoRavenKernel) {
                            const TwoRavenKernel *aTwoRavenKernel = static_cast<const TwoRavenKernel *>(aKernel);
                            aMaterialsUsed.push_back(aTwoRavenKernel->mMaterial);
                        }
                    }
                }
            }
            
            if (aMaterialsExpected.size() != aLaneCount || aMaterialsUsed.size() != aLaneCount) {
                XCTFail(@"Epilogue D [%s] trial %zu expected %zu lanes, found %zu material pointers and %zu Raven uses.",
                        aStrengthName, aTrial, aLaneCount, aMaterialsExpected.size(), aMaterialsUsed.size());
                return;
            }
            
            for (std::size_t aExpectedIndex=0; aExpectedIndex<aMaterialsExpected.size(); aExpectedIndex++) {

                bool aExists = false;
                for (std::size_t aUsedIndex=0; aUsedIndex<aMaterialsUsed.size(); aUsedIndex++) {
                    if (aMaterialsUsed[aUsedIndex] == aMaterialsExpected[aExpectedIndex]) {
                        aExists = true;
                        break;
                    }
                }
                if (!aExists) {
                    XCTFail(@"Epilogue D [%s] trial %zu material lane %zu was not used by any Raven.",
                            aStrengthName, aTrial, aExpectedIndex);
                    return;
                }
            }

            for (std::size_t aExpectedIndexA=0; aExpectedIndexA<aMaterialsExpected.size(); aExpectedIndexA++) {
                const std::uint8_t *aMaterialA = aMaterialsExpected[aExpectedIndexA];
                const std::uintptr_t aAddressA = reinterpret_cast<std::uintptr_t>(aMaterialA);
                for (std::size_t aExpectedIndexB=aExpectedIndexA + 1; aExpectedIndexB<aMaterialsExpected.size(); aExpectedIndexB++) {
                    const std::uint8_t *aMaterialB = aMaterialsExpected[aExpectedIndexB];
                    if (aMaterialA == aMaterialB) {
                        XCTFail(@"Epilogue D [%s] trial %zu material lanes %zu and %zu point to the same buffer.",
                                aStrengthName, aTrial, aExpectedIndexA, aExpectedIndexB);
                        return;
                    }

                    const std::uintptr_t aAddressB = reinterpret_cast<std::uintptr_t>(aMaterialB);
                    const std::uintptr_t aDistance = aAddressA < aAddressB ? aAddressB - aAddressA : aAddressA - aAddressB;
                    if (aDistance < sizeof(Soccer3::mMaterialA)) {
                        XCTFail(@"Epilogue D [%s] trial %zu material lanes %zu and %zu overlap.",
                                aStrengthName, aTrial, aExpectedIndexA, aExpectedIndexB);
                        return;
                    }
                }

                bool aExists = false;
                for (std::size_t aBaseIndex=0; aBaseIndex<std::size(aMaterialsBase); aBaseIndex++) {
                    if (aMaterialA == aMaterialsBase[aBaseIndex]) {
                        aExists = true;
                        break;
                    }
                }
                if (!aExists) {
                    XCTFail(@"Epilogue D [%s] trial %zu material lane %zu does not point to the start of a Soccer3 material buffer.",
                            aStrengthName, aTrial, aExpectedIndexA);
                    return;
                }
            }

        }
    }
}

@end
