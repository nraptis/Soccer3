//
//  E2E_C3_Epilogue_Regular_D_CipherConfiguration.m
//  ScrambleTests
//
//  Created by Icarus Cley on 12/16/26.
//


#import <XCTest/XCTest.h>
#include "Soccer3.hpp"
#include "Random.hpp"
#include "WorkSpaceTools.hpp"

#include "BitPlaneData.hpp"
#include "CipherMaterialMatcher.hpp"
#include "BitPlaneDataValidator.hpp"
#include "CipherConfigurationValidator.hpp"

#include <cstdio>
#include <iterator>

@interface E2E_C3_Epilogue_Regular_D_CipherConfiguration : XCTestCase

@end

@implementation E2E_C3_Epilogue_Regular_D_CipherConfiguration

- (void)test_CipherConfig_All {
    
    const EncryptionStrength aStrengths[] = {
        EncryptionStrength::kWeak, EncryptionStrength::kNormal, EncryptionStrength::kStrong
    };
    const char *const aStrengthNames[] = {"Weak", "Normal", "Strong"};
    const std::size_t aLaneCounts[] = {4U, 8U, 16U};
    
    for (std::size_t aTrial = 0U; aTrial < 16U; aTrial++) {

        for (std::size_t aStrengthIndex = 0U; aStrengthIndex < std::size(aStrengths); aStrengthIndex++) {
            
            const EncryptionStrength aStrength = aStrengths[aStrengthIndex];
            const char *aStrengthName = aStrengthNames[aStrengthIndex];
            
            printf("Trial #%zu at strength %s\n", aTrial, aStrengthName);
            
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
                
                // Zero() initialized each list with windows 1 through 4095. Shuffle each list once.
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
            Soccer3::mEncryptionReady = true;
            
            if (!CipherConfigurationValidator::Validate(aStrength)) {
                XCTFail(@"Epilogue D [%s] trial %zu failed cipher configuration validation.", aStrengthName, aTrial);
                return;
            }

            if (!CipherMaterialMatcher::Validate(aStrength)) {
                XCTFail(@"Epilogue D [%s] trial %zu failed material usage validation.", aStrengthName, aTrial);
                return;
            }
            
            const BitPlaneData aBitPlaneData = BitPlaneData::Capture(aStrength);
            
            if (!BitPlaneDataValidator::Validate(aBitPlaneData, aStrength)) {
                XCTFail(@"Epilogue D [%s] trial %zu.", aStrengthName, aTrial);
                return;
            }
        }
    }
}

@end
