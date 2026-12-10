//
//  E2E_C2_PrologueRegularB.m
//  ScrambleTests
//
//  Created by Icaruz Black on 12/8/26.
//


#import <XCTest/XCTest.h>
#include "Soccer3.hpp"
#include "WorkSpaceTools.hpp"
#include "LaneTool.hpp"
#include "Random.hpp"
#include "SoccerSnapshotter.hpp"
#include <algorithm>
#include <iterator>
#include <vector>

@interface E2E_C2_PrologueRegularB : XCTestCase

@end

@implementation E2E_C2_PrologueRegularB

- (void)test_PrologueB {
    
    const EncryptionStrength aStrengthList[3] = {
        EncryptionStrength::kWeak, EncryptionStrength::kNormal, EncryptionStrength::kStrong
    };
    const char *const aStrengthNames[3] = {"Weak", "Normal", "Strong"};
    
    // ByteRichness scores an all-zero buffer as 3. Compare its bytes directly when it should be blank.
    
    for (std::size_t aStrengthIndex=0; aStrengthIndex<3; aStrengthIndex++) {
        const EncryptionStrength aStrength = aStrengthList[aStrengthIndex];
        const char *aStrengthName = aStrengthNames[aStrengthIndex];
        
        Soccer3::Zero();
        Soccer3::mStrength = aStrength;
        Soccer3::InitializeWindowSeedIdentifiers(aStrength);
        
        // Save the physical A-P order before the Prelude shuffles the lists.
        std::uint8_t *aMaterialList[16];
        TwistWorkSpace *aWorkSpaceList[16];
        std::copy_n(Soccer3::mMaterials, 16, aMaterialList);
        std::copy_n(Soccer3::mWorkSpaces, 16, aWorkSpaceList);
        
        std::uint64_t aIngress = 0xE025CAEA83AB99CFULL;
        std::uint64_t aCarry = 0x6530BC4A53A443B8ULL;
        std::uint64_t aWandererA = 0x4E06885276D20E3DULL;
        std::uint64_t aWandererB = 0xEBF1E1AB6DF26920ULL;
        std::uint64_t aWandererC = 0x99478E05E833FBB1ULL;
        std::uint64_t aWandererD = 0x73A9F7B5B01778B2ULL;
        std::uint64_t aWandererE = 0xB9AB363EA936D1EDULL;
        std::uint64_t aWandererF = 0x847430D62AD62F79ULL;
        std::uint64_t aWandererG = 0x0D6FE89E3169B0E1ULL;
        std::uint64_t aWandererH = 0xD22934C37E3EE9B7ULL;
        std::uint64_t aWandererI = 0x648E293C4DCD6ED1ULL;
        std::uint64_t aWandererJ = 0xA31C40A884CAD927ULL;
        std::uint64_t aWandererK = 0x183169CC43C8BCE3ULL;
        
        std::uint8_t aPassword[] = {0x41U, 0x42U};
        std::size_t aPasswordLength = 2;
        const std::uint64_t aNonce = 1U;
        Soccer3::SeedPrelude(aPassword, aPasswordLength, aNonce, ARX_STATE_VARS);
        
        if (!Soccer3::SeedPrologue_Regular_A(aPassword,
                                             aPasswordLength,
                                             aNonce,
                                             ARX_STATE_VARS,
                                             nullptr)) {
            XCTFail(@"Prologue A [%s] did not finish the byte richness check setup.", aStrengthName);
            return;
        }
        
        Soccer3::SeedPrologue_Regular_B();
        
        std::vector<std::uint8_t *> aClaimedMaterials;
        std::vector<TwistExpander *> aClaimedExpanders;
        std::vector<TwistWorkSpace *> aClaimedWorkSpaces;
        
        std::vector<std::uint8_t *> aUnclaimedMaterials;
        std::vector<TwistExpander *> aUnclaimedExpanders;
        std::vector<TwistWorkSpace *> aUnclaimedWorkSpaces;
        
        for (std::size_t aIndex=0; aIndex<16; aIndex++) {
            bool aExists = false;
            for (std::size_t aClaimedIndex=0; aClaimedIndex<Soccer3::mClaimedExpanderCount; aClaimedIndex++) {
                if (Soccer3::mClaimedExpanders[aClaimedIndex] == Soccer3::mExpanders[aIndex]) {
                    aExists = true;
                    break;
                }
            }
            if (aExists) {
                aClaimedExpanders.push_back(Soccer3::mExpanders[aIndex]);
            } else {
                aUnclaimedExpanders.push_back(Soccer3::mExpanders[aIndex]);
            }
        }
        
        for (std::size_t aIndex=0; aIndex<16; aIndex++) {
            bool aExists = false;
            for (std::size_t aClaimedIndex=0; aClaimedIndex<Soccer3::mClaimedMaterialCount; aClaimedIndex++) {
                if (Soccer3::mClaimedMaterials[aClaimedIndex] == Soccer3::mMaterials[aIndex]) {
                    aExists = true;
                    break;
                }
            }
            if (aExists) {
                aClaimedMaterials.push_back(Soccer3::mMaterials[aIndex]);
            } else {
                aUnclaimedMaterials.push_back(Soccer3::mMaterials[aIndex]);
            }
        }
        
        for (std::size_t aIndex=0; aIndex<16; aIndex++) {
            bool aExists = false;
            for (std::size_t aClaimedIndex=0; aClaimedIndex<Soccer3::mClaimedWorkSpaceCount; aClaimedIndex++) {
                if (Soccer3::mClaimedWorkSpaces[aClaimedIndex] == Soccer3::mWorkSpaces[aIndex]) {
                    aExists = true;
                    break;
                }
            }
            if (aExists) {
                aClaimedWorkSpaces.push_back(Soccer3::mWorkSpaces[aIndex]);
            } else {
                aUnclaimedWorkSpaces.push_back(Soccer3::mWorkSpaces[aIndex]);
            }
        }
 
        // If claimed count is wrong for strength, fail
        const std::size_t aExpectedClaimCounts[3] = {4, 8, 16};
        const std::size_t aClaimedCount = aExpectedClaimCounts[aStrengthIndex];
        const std::size_t aUnclaimedCount = 16 - aClaimedCount;

        if (Soccer3::mClaimedExpanderCount != aClaimedCount) {
            XCTFail(@"Prologue B [%s] expected %zu claimed expanders, got %zu.",
                    aStrengthName, aClaimedCount, Soccer3::mClaimedExpanderCount);
            return;
        }
        if (Soccer3::mClaimedMaterialCount != aClaimedCount) {
            XCTFail(@"Prologue B [%s] expected %zu claimed materials, got %zu.",
                    aStrengthName, aClaimedCount, Soccer3::mClaimedMaterialCount);
            return;
        }
        if (Soccer3::mClaimedWorkSpaceCount != aClaimedCount) {
            XCTFail(@"Prologue B [%s] expected %zu claimed workspaces, got %zu.",
                    aStrengthName, aClaimedCount, Soccer3::mClaimedWorkSpaceCount);
            return;
        }
        
        
        // check first N items of expanders, they should all be aClaimedWorkSpaces
        // the last 16(or 15) - N - 1 items should all be unclaimed
        if (!std::is_permutation(aClaimedExpanders.begin(), aClaimedExpanders.end(),
                                 Soccer3::mExpanders, Soccer3::mExpanders + aClaimedCount)) {
            XCTFail(@"Prologue B [%s] expected the first %zu expander slots to contain all claimed expanders.",
                    aStrengthName, aClaimedCount);
            return;
        }
        if (!std::is_permutation(aClaimedMaterials.begin(), aClaimedMaterials.end(),
                                 Soccer3::mMaterials, Soccer3::mMaterials + aClaimedCount)) {
            XCTFail(@"Prologue B [%s] expected the first %zu material slots to contain all claimed materials.",
                    aStrengthName, aClaimedCount);
            return;
        }
        if (!std::is_permutation(aClaimedWorkSpaces.begin(), aClaimedWorkSpaces.end(),
                                 Soccer3::mWorkSpaces, Soccer3::mWorkSpaces + aClaimedCount)) {
            XCTFail(@"Prologue B [%s] expected the first %zu workspace slots to contain all claimed workspaces.",
                    aStrengthName, aClaimedCount);
            return;
        }

        if (!std::is_permutation(aUnclaimedExpanders.begin(), aUnclaimedExpanders.end(),
                                 Soccer3::mExpanders + aClaimedCount, Soccer3::mExpanders + 16)) {
            XCTFail(@"Prologue B [%s] expected the last %zu expander slots to contain all unclaimed expanders.",
                    aStrengthName, aUnclaimedCount);
            return;
        }
        if (!std::is_permutation(aUnclaimedMaterials.begin(), aUnclaimedMaterials.end(),
                                 Soccer3::mMaterials + aClaimedCount, Soccer3::mMaterials + 16)) {
            XCTFail(@"Prologue B [%s] expected the last %zu material slots to contain all unclaimed materials.",
                    aStrengthName, aUnclaimedCount);
            return;
        }
        if (!std::is_permutation(aUnclaimedWorkSpaces.begin(), aUnclaimedWorkSpaces.end(),
                                 Soccer3::mWorkSpaces + aClaimedCount, Soccer3::mWorkSpaces + 16)) {
            XCTFail(@"Prologue B [%s] expected the last %zu workspace slots to contain all unclaimed workspaces.",
                    aStrengthName, aUnclaimedCount);
            return;
        }
        
        
    }
    
}

@end
