//
//  E2E_C1_Prelude.m
//  ScrambleTests
//
//  Created by Icaruz Black on 12/7/26.
//

#import <XCTest/XCTest.h>
#include "Soccer3.hpp"
#include "WorkSpaceTools.hpp"
#include "LaneTool.hpp"
#include "Random.hpp"
#include "SoccerSnapshotter.hpp"
#include <algorithm>
#include <iterator>

static bool ContainsExpander(TwistExpander *const *pList, std::size_t pListCount, const TwistExpander *pTarget) {
    for (std::size_t aIndex=0; aIndex<pListCount; aIndex++) {
        if (pList[aIndex] == pTarget) {
            return true;
        }
    }
    return false;
}

static bool SanityCheckExpanders() {
    TwistExpander *const *aList = Soccer3::mExpanders;
    constexpr std::size_t aListCount = std::size(Soccer3::mExpanders);
    static_assert(aListCount == 16U);

    // Check that the list contains the 16 lane expanders.
    if (!ContainsExpander(aList, aListCount, &Soccer3::mAldebaran)) { return false; }
    if (!ContainsExpander(aList, aListCount, &Soccer3::mAltair)) { return false; }
    if (!ContainsExpander(aList, aListCount, &Soccer3::mAntares)) { return false; }
    if (!ContainsExpander(aList, aListCount, &Soccer3::mArcturus)) { return false; }
    if (!ContainsExpander(aList, aListCount, &Soccer3::mBellatrix)) { return false; }
    if (!ContainsExpander(aList, aListCount, &Soccer3::mCapella)) { return false; }
    if (!ContainsExpander(aList, aListCount, &Soccer3::mCastor)) { return false; }
    if (!ContainsExpander(aList, aListCount, &Soccer3::mMimosa)) { return false; }
    if (!ContainsExpander(aList, aListCount, &Soccer3::mPolaris)) { return false; }
    if (!ContainsExpander(aList, aListCount, &Soccer3::mPollux)) { return false; }
    if (!ContainsExpander(aList, aListCount, &Soccer3::mProcyon)) { return false; }
    if (!ContainsExpander(aList, aListCount, &Soccer3::mRegulus)) { return false; }
    if (!ContainsExpander(aList, aListCount, &Soccer3::mRigel)) { return false; }
    if (!ContainsExpander(aList, aListCount, &Soccer3::mSaiph)) { return false; }
    if (!ContainsExpander(aList, aListCount, &Soccer3::mSirius)) { return false; }
    if (!ContainsExpander(aList, aListCount, &Soccer3::mVega)) { return false; }
    return true;
}

static bool ContainsMaterial(std::uint8_t *const *pList, std::size_t pListCount, const std::uint8_t *pTarget) {
    for (std::size_t aIndex=0; aIndex<pListCount; aIndex++) {
        if (pList[aIndex] == pTarget) {
            return true;
        }
    }
    return false;
}

static bool SanityCheckMaterials() {
    std::uint8_t *const *aList = Soccer3::mMaterials;
    constexpr std::size_t aListCount = std::size(Soccer3::mMaterials);
    static_assert(aListCount == 16U);

    // Check that the list contains material buffers A through P.
    if (!ContainsMaterial(aList, aListCount, Soccer3::mMaterialA)) { return false; }
    if (!ContainsMaterial(aList, aListCount, Soccer3::mMaterialB)) { return false; }
    if (!ContainsMaterial(aList, aListCount, Soccer3::mMaterialC)) { return false; }
    if (!ContainsMaterial(aList, aListCount, Soccer3::mMaterialD)) { return false; }
    if (!ContainsMaterial(aList, aListCount, Soccer3::mMaterialE)) { return false; }
    if (!ContainsMaterial(aList, aListCount, Soccer3::mMaterialF)) { return false; }
    if (!ContainsMaterial(aList, aListCount, Soccer3::mMaterialG)) { return false; }
    if (!ContainsMaterial(aList, aListCount, Soccer3::mMaterialH)) { return false; }
    if (!ContainsMaterial(aList, aListCount, Soccer3::mMaterialI)) { return false; }
    if (!ContainsMaterial(aList, aListCount, Soccer3::mMaterialJ)) { return false; }
    if (!ContainsMaterial(aList, aListCount, Soccer3::mMaterialK)) { return false; }
    if (!ContainsMaterial(aList, aListCount, Soccer3::mMaterialL)) { return false; }
    if (!ContainsMaterial(aList, aListCount, Soccer3::mMaterialM)) { return false; }
    if (!ContainsMaterial(aList, aListCount, Soccer3::mMaterialN)) { return false; }
    if (!ContainsMaterial(aList, aListCount, Soccer3::mMaterialO)) { return false; }
    if (!ContainsMaterial(aList, aListCount, Soccer3::mMaterialP)) { return false; }
    return true;
}

static bool ContainsWorkSpace(TwistWorkSpace *const *pList, std::size_t pListCount, const TwistWorkSpace *pTarget) {
    for (std::size_t aIndex=0; aIndex<pListCount; aIndex++) {
        if (pList[aIndex] == pTarget) {
            return true;
        }
    }
    return false;
}

static bool SanityCheckWorkSpaces() {
    TwistWorkSpace *const *aList = Soccer3::mWorkSpaces;
    constexpr std::size_t aListCount = std::size(Soccer3::mWorkSpaces);
    static_assert(aListCount == 16U);

    // Check that the list contains workspaces A through P.
    if (!ContainsWorkSpace(aList, aListCount, &Soccer3::mWorkSpaceA)) { return false; }
    if (!ContainsWorkSpace(aList, aListCount, &Soccer3::mWorkSpaceB)) { return false; }
    if (!ContainsWorkSpace(aList, aListCount, &Soccer3::mWorkSpaceC)) { return false; }
    if (!ContainsWorkSpace(aList, aListCount, &Soccer3::mWorkSpaceD)) { return false; }
    if (!ContainsWorkSpace(aList, aListCount, &Soccer3::mWorkSpaceE)) { return false; }
    if (!ContainsWorkSpace(aList, aListCount, &Soccer3::mWorkSpaceF)) { return false; }
    if (!ContainsWorkSpace(aList, aListCount, &Soccer3::mWorkSpaceG)) { return false; }
    if (!ContainsWorkSpace(aList, aListCount, &Soccer3::mWorkSpaceH)) { return false; }
    if (!ContainsWorkSpace(aList, aListCount, &Soccer3::mWorkSpaceI)) { return false; }
    if (!ContainsWorkSpace(aList, aListCount, &Soccer3::mWorkSpaceJ)) { return false; }
    if (!ContainsWorkSpace(aList, aListCount, &Soccer3::mWorkSpaceK)) { return false; }
    if (!ContainsWorkSpace(aList, aListCount, &Soccer3::mWorkSpaceL)) { return false; }
    if (!ContainsWorkSpace(aList, aListCount, &Soccer3::mWorkSpaceM)) { return false; }
    if (!ContainsWorkSpace(aList, aListCount, &Soccer3::mWorkSpaceN)) { return false; }
    if (!ContainsWorkSpace(aList, aListCount, &Soccer3::mWorkSpaceO)) { return false; }
    if (!ContainsWorkSpace(aList, aListCount, &Soccer3::mWorkSpaceP)) { return false; }
    return true;
}

static bool ContainsWindowIdentifier(const Soccer3::WindowSeedIdentifier *pList, std::size_t pListCount,
                                     Soccer3::WindowSeedIdentifier pTarget) {
    for (std::size_t aIndex=0; aIndex<pListCount; aIndex++) {
        if (pList[aIndex] == pTarget) {
            return true;
        }
    }
    return false;
}

@interface E2E_C1_Prelude : XCTestCase

@end

@implementation E2E_C1_Prelude

- (void)test_ZeroFillsArrays {
    Soccer3::Zero();
    XCTAssertTrue(SanityCheckExpanders(), @"mExpanders is missing an expected expander after Zero().");
    XCTAssertTrue(SanityCheckMaterials(), @"mMaterials is missing an expected material after Zero().");
    XCTAssertTrue(SanityCheckWorkSpaces(), @"mWorkSpaces is missing an expected workspace after Zero().");
}

- (void)test_InitializeWindowSeedIdentifiers {
    using Identifier = Soccer3::WindowSeedIdentifier;
    const EncryptionStrength aStrengthList[] = {
        EncryptionStrength::kWeak, EncryptionStrength::kNormal, EncryptionStrength::kStrong
    };

    for (EncryptionStrength aStrength : aStrengthList) {
        Soccer3::Zero();
        Soccer3::mStrength = aStrength;
        Soccer3::InitializeWindowSeedIdentifiers(aStrength);

        const Identifier *aList = Soccer3::mWindowSeedIdentifierList;
        const std::size_t aSearchCount = std::min(Soccer3::mWindowSeedIdentifierCount,
                                                  std::size(Soccer3::mWindowSeedIdentifierList));

        if (aStrength == EncryptionStrength::kWeak) {
            XCTAssertEqual(Soccer3::mWindowSeedIdentifierCount, 18U, @"Weak");

            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Free_A), @"Weak");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Free_B), @"Weak");

            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_A_A), @"Weak");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_A_B), @"Weak");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_A_C), @"Weak");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_A_D), @"Weak");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_A_E), @"Weak");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_A_F), @"Weak");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_A_G), @"Weak");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_A_H), @"Weak");

            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_B_A), @"Weak");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_B_B), @"Weak");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_B_C), @"Weak");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_B_D), @"Weak");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_B_E), @"Weak");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_B_F), @"Weak");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_B_G), @"Weak");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_B_H), @"Weak");
        } else if (aStrength == EncryptionStrength::kNormal) {
            XCTAssertEqual(Soccer3::mWindowSeedIdentifierCount, 27U, @"Normal");

            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Free_A), @"Normal");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Free_B), @"Normal");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Free_C), @"Normal");

            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_A_A), @"Normal");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_A_B), @"Normal");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_A_C), @"Normal");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_A_D), @"Normal");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_A_E), @"Normal");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_A_F), @"Normal");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_A_G), @"Normal");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_A_H), @"Normal");

            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_B_A), @"Normal");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_B_B), @"Normal");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_B_C), @"Normal");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_B_D), @"Normal");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_B_E), @"Normal");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_B_F), @"Normal");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_B_G), @"Normal");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_B_H), @"Normal");

            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_C_A), @"Normal");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_C_B), @"Normal");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_C_C), @"Normal");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_C_D), @"Normal");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_C_E), @"Normal");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_C_F), @"Normal");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_C_G), @"Normal");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_C_H), @"Normal");
        } else {
            XCTAssertEqual(Soccer3::mWindowSeedIdentifierCount, 36U, @"Strong");

            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Free_A), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Free_B), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Free_C), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Free_D), @"Strong");

            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_A_A), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_A_B), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_A_C), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_A_D), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_A_E), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_A_F), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_A_G), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_A_H), @"Strong");

            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_B_A), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_B_B), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_B_C), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_B_D), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_B_E), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_B_F), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_B_G), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_B_H), @"Strong");

            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_C_A), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_C_B), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_C_C), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_C_D), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_C_E), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_C_F), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_C_G), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_C_H), @"Strong");

            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_D_A), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_D_B), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_D_C), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_D_D), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_D_E), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_D_F), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_D_G), @"Strong");
            XCTAssertTrue(ContainsWindowIdentifier(aList, aSearchCount, Identifier::kWindowSeed_Toad_D_H), @"Strong");
        }
    }
}

- (void)test_Prelude {
     self.continueAfterFailure = YES;
     const std::size_t aMinimumByteRichness = 512U;
     const char *const aStrengthNames[] = {"Weak", "Normal", "Strong"};

     std::vector<EncryptionStrength> aStrengthList;
     aStrengthList.push_back(EncryptionStrength::kWeak);
     aStrengthList.push_back(EncryptionStrength::kNormal);
     aStrengthList.push_back(EncryptionStrength::kStrong);
     
     for (std::size_t aStrengthIndex=0; aStrengthIndex<aStrengthList.size(); aStrengthIndex++) {
         EncryptionStrength aStrength = aStrengthList[aStrengthIndex];
         const char *aStrengthName = aStrengthNames[static_cast<std::size_t>(aStrength)];
         
         Soccer3::Zero();
         
         SoccerSnapshotter::ExpandersSnapshot();
         SoccerSnapshotter::MaterialsSnapshot();
         SoccerSnapshotter::WorkSpacesSnapshot();
         
         Soccer3::mStrength = aStrength;
     
         Soccer3::InitializeWindowSeedIdentifiers(aStrength);
         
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
         
         // Chapter I - Prelude
         std::uint8_t aPassword[] = {0x41U};
         const std::uint64_t aNonce = 1U;
         Soccer3::SeedPrelude(aPassword, sizeof(aPassword), aNonce, ARX_STATE_VARS);
         
         // The starter overwrites SOCCER_SCRATCH_WORKER_A in place. SOCCER_PRELUDE_RAND names that final output.
         const std::size_t aOutputRichness = LaneTool::ByteRichness(Soccer3::SOCCER_PRELUDE_RAND, S_BLOCK);
         printf("test_Prelude [%s] final output mCollapseLaneB byte richness = %zu (minimum %zu)\n",
                aStrengthName, aOutputRichness, aMinimumByteRichness);
         XCTAssertGreaterThanOrEqual(aOutputRichness, aMinimumByteRichness,
                                     @"test_Prelude [%s] final output mCollapseLaneB byte richness was %zu, expected at least %zu.",
                                     aStrengthName, aOutputRichness, aMinimumByteRichness);

         XCTAssertTrue(SanityCheckExpanders(), @"mExpanders is missing an expected expander after SeedPrelude.");
         XCTAssertTrue(SanityCheckMaterials(), @"mMaterials is missing an expected material after SeedPrelude.");
         XCTAssertTrue(SanityCheckWorkSpaces(), @"mWorkSpaces is missing an expected workspace after SeedPrelude.");
         
         if (!SoccerSnapshotter::ExpandersAllUnique()) {
             XCTFail(@"test_Prelude [%s] mExpanders contains a null or duplicate pointer after SeedPrelude.", aStrengthName);
             return;
         }
         
         if (!SoccerSnapshotter::ExpandersDidChange(12)) {
             XCTFail(@"test_Prelude [%s] fewer than 12 of 16 mExpanders slots changed after SeedPrelude.", aStrengthName);
             return;
         }
         
         if (!SoccerSnapshotter::WorkSpacesAllUnique()) {
             XCTFail(@"test_Prelude [%s] mWorkSpaces contains a null or duplicate pointer after SeedPrelude.", aStrengthName);
             return;
         }
         
         if (!SoccerSnapshotter::WorkSpacesDidChange(12)) {
             XCTFail(@"test_Prelude [%s] fewer than 12 of 16 mWorkSpaces slots changed after SeedPrelude.", aStrengthName);
             return;
         }
         
         if (!SoccerSnapshotter::MaterialsAllUnique()) {
             XCTFail(@"test_Prelude [%s] mMaterials contains a null or duplicate pointer after SeedPrelude.", aStrengthName);
             return;
         }
         
         if (!SoccerSnapshotter::MaterialsDidChange(12)) {
             XCTFail(@"test_Prelude [%s] fewer than 12 of 16 mMaterials slots changed after SeedPrelude.", aStrengthName);
             return;
         }
         
     }
    
}

@end
