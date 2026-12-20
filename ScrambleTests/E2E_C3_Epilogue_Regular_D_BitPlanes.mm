//
//  E2E_C3_Epilogue_Regular_D.m
//  ScrambleTests
//
//  Created by Icarus Cley on 12/15/26.
//

#import <XCTest/XCTest.h>
#include "Soccer3.hpp"
#include "BitPlanePair.hpp"

#include "BitPlaneData.hpp"
#include "BitPlaneDataValidator.hpp"

#include <algorithm>
#include <array>
#include <cstdio>
#include <cstdlib>
#include <iterator>
#include <utility>
#include <vector>

@interface E2E_C3_Epilogue_Regular_D : XCTestCase

@end

@implementation E2E_C3_Epilogue_Regular_D

- (void)test_EpilogueD_BitPlaneMaterial {
    
    std::uint8_t aPasswordA[] = {0x41U, 0x46U, 0x40U};
    std::uint8_t aPasswordB[] = {0x43U, 0x42U};
    std::uint8_t aPasswordC[] = {0x41U, 0x46U, 0x40U};
    std::uint8_t aPasswordD[] = {0x43U, 0x42U};
    
    struct Spin {
        char mName;
        std::uint8_t *mPassword;
        std::size_t mPasswordLength;
        std::uint64_t mNonce;
    };
    
    const Spin aSpinList[4] = {
        {'A', aPasswordA, sizeof(aPasswordA), 0xB0DD0DED00DED00D},
        {'B', aPasswordB, sizeof(aPasswordB), 0xB0DD0DED00DED00D},
        {'C', aPasswordC, sizeof(aPasswordC), 0xB0FF1FED88DEFEED},
        {'D', aPasswordD, sizeof(aPasswordD), 0xB0FF1FED88DEFEED},
    };
    
    const EncryptionStrength aStrengths[] = {
        EncryptionStrength::kWeak, EncryptionStrength::kNormal, EncryptionStrength::kStrong
    };
    const char *const aStrengthNames[] = {"Weak", "Normal", "Strong"};
    
    for (std::size_t aTrial = 0U; aTrial < 4U; aTrial++) {
        for (std::size_t aStrengthIndex = 0U; aStrengthIndex < std::size(aStrengths); aStrengthIndex++) {
            
            const EncryptionStrength aStrength = aStrengths[aStrengthIndex];
            const char *aStrengthName = aStrengthNames[aStrengthIndex];
            
            printf("Trial #%zu at strength %s\n", aTrial, aStrengthName);
            
            for (std::size_t aSpinIndex=0; aSpinIndex<4; aSpinIndex++) {
                
                const Spin *aSpin = &aSpinList[aSpinIndex];
                
                Soccer3::Zero();
                
                std::uint32_t aAckWord = 0;
                if (!Soccer3::AttemptSeed_Encrypt(aStrength,
                                                  aSpin->mPassword,
                                                  aSpin->mPasswordLength,
                                                  aSpin->mNonce,
                                                  &aAckWord,
                                                  0,
                                                  nullptr)) {
                    XCTFail(@"Epilogue D [%s] trial %zu spin %c failed to seed before bit plane validation.",
                            aStrengthName, aTrial, aSpin->mName);
                    return;
                }
                
                const BitPlaneData aBitPlaneData = BitPlaneData::Capture(aStrength);
                
                if (!BitPlaneDataValidator::Validate(aBitPlaneData, aStrength)) {
                    
                    XCTFail(@"Epilogue D [%s] trial %zu spin %c.", aStrengthName, aTrial, aSpin->mName);
                    return;
                }
            }
        }
    }
}

- (void)test_EpilogueD_BitPlaneCiphers {
    
    std::uint8_t aPasswordA[] = {0x41U, 0x46U, 0x40U};
    std::uint8_t aPasswordB[] = {0x43U, 0x42U};
    std::uint8_t aPasswordC[] = {0x41U, 0x46U, 0x40U};
    std::uint8_t aPasswordD[] = {0x43U, 0x42U};
    
    struct Spin {
        char mName;
        std::uint8_t *mPassword;
        std::size_t mPasswordLength;
        std::uint64_t mNonce;
    };
    
    const Spin aSpinList[4] = {
        {'A', aPasswordA, sizeof(aPasswordA), 0xB0DD0DED00DED00D},
        {'B', aPasswordB, sizeof(aPasswordB), 0xB0DD0DED00DED00D},
        {'C', aPasswordC, sizeof(aPasswordC), 0xB0FF1FED88DEFEED},
        {'D', aPasswordD, sizeof(aPasswordD), 0xB0FF1FED88DEFEED},
    };
    
    const EncryptionStrength aStrengths[] = {
        EncryptionStrength::kWeak, EncryptionStrength::kNormal, EncryptionStrength::kStrong
    };
    const char *const aStrengthNames[] = {"Weak", "Normal", "Strong"};
    
    for (std::size_t aTrial = 0U; aTrial < 4U; aTrial++) {
        for (std::size_t aStrengthIndex = 0U; aStrengthIndex < std::size(aStrengths); aStrengthIndex++) {
            
            const EncryptionStrength aStrength = aStrengths[aStrengthIndex];
            const char *aStrengthName = aStrengthNames[aStrengthIndex];
            
            printf("Trial #%zu at strength %s\n", aTrial, aStrengthName);
            
            for (std::size_t aSpinIndex=0; aSpinIndex<4; aSpinIndex++) {
                
                const Spin *aSpin = &aSpinList[aSpinIndex];
                
                Soccer3::Zero();
                
                std::uint32_t aAckWord = 0;
                if (!Soccer3::AttemptSeed_Encrypt(aStrength,
                                                  aSpin->mPassword,
                                                  aSpin->mPasswordLength,
                                                  aSpin->mNonce,
                                                  &aAckWord,
                                                  0,
                                                  nullptr)) {
                    XCTFail(@"Epilogue D [%s] trial %zu spin %c failed to seed before bit plane validation.",
                            aStrengthName, aTrial, aSpin->mName);
                    return;
                }
                
                const BitPlaneData aBitPlaneDataFromSeeder = BitPlaneData::Capture(aStrength);
                
                BitPlaneData aBitPlaneDataFromCiphers;
                
                
                
                
                
            }
        }
    }
    
}

@end
