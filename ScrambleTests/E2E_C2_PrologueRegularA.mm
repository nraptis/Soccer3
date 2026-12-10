//
//  E2E_C2_PrologueRegularA.m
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

template <typename T>
static bool IsListUnique(const std::vector<T *> &pList) {
    for (std::size_t aFirst=0; aFirst<pList.size(); aFirst++) {
        for (std::size_t aSecond=aFirst+1; aSecond<pList.size(); aSecond++) {
            if (pList[aFirst] == pList[aSecond]) {
                return false;
            }
        }
    }
    return true;
}

template <typename T>
static bool IsListSubset(const std::vector<T *> &pListA, const std::vector<T *> &pListB) {
    for (T *aMember : pListA) {
        if (std::find(pListB.begin(), pListB.end(), aMember) == pListB.end()) {
            return false;
        }
    }
    return true;
}

static bool IsMaterialListUnique(const std::vector<std::uint8_t *> &pList) {
    return IsListUnique(pList);
}

static bool IsMaterialListSubset(const std::vector<std::uint8_t *> &pListA, const std::vector<std::uint8_t *> &pListB) {
    return IsListSubset(pListA, pListB);
}

static bool IsExpanderListUnique(const std::vector<TwistExpander *> &pList) {
    return IsListUnique(pList);
}

static bool IsExpanderListSubset(const std::vector<TwistExpander *> &pListA, const std::vector<TwistExpander *> &pListB) {
    return IsListSubset(pListA, pListB);
}

static bool IsWorkSpaceListUnique(const std::vector<TwistWorkSpace *> &pList) {
    return IsListUnique(pList);
}

static bool IsWorkSpaceListSubset(const std::vector<TwistWorkSpace *> &pListA, const std::vector<TwistWorkSpace *> &pListB) {
    return IsListSubset(pListA, pListB);
}

@interface E2E_C2_PrologueRegularA : XCTestCase

@end

@implementation E2E_C2_PrologueRegularA

- (void)test_Prologue {
    
    Soccer3::Zero();
    
    const char *const aStrengthNames[] = {"Weak", "Normal", "Strong"};
    
    std::vector<EncryptionStrength> aStrengthList;
    aStrengthList.push_back(EncryptionStrength::kWeak);
    aStrengthList.push_back(EncryptionStrength::kNormal);
    aStrengthList.push_back(EncryptionStrength::kStrong);
    
    for (std::size_t aStrengthIndex=0; aStrengthIndex<aStrengthList.size(); aStrengthIndex++) {
        
        EncryptionStrength aStrength = aStrengthList[aStrengthIndex];
        const char *aStrengthName = aStrengthNames[static_cast<std::size_t>(aStrength)];
        
        std::size_t aExpectedCountRound1 = 0;
        std::size_t aExpectedCountRound2 = 0;
        std::size_t aExpectedCountRound3 = 0;
        std::size_t aExpectedCountRound4 = 0;
        
        if (aStrength == EncryptionStrength::kWeak) {
            aExpectedCountRound1 = 1U;
            aExpectedCountRound2 = 2U;
            aExpectedCountRound3 = 3U;
            aExpectedCountRound4 = 4U;
            
        } else if (aStrength == EncryptionStrength::kStrong) {
            aExpectedCountRound1 = 4U;
            aExpectedCountRound2 = 8U;
            aExpectedCountRound3 = 12U;
            aExpectedCountRound4 = 16U;
            
        } else {
            aExpectedCountRound1 = 2U;
            aExpectedCountRound2 = 4U;
            aExpectedCountRound3 = 6U;
            aExpectedCountRound4 = 8U;
        }
        
        Soccer3::Zero();
        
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
        std::uint8_t aPassword[] = {0x41U, 0x42U};
        std::size_t aPasswordLength = 2;
        const std::uint64_t aNonce = 1U;
        Soccer3::SeedPrelude(aPassword, aPasswordLength, aNonce, ARX_STATE_VARS);
        
        std::size_t aLanesPerBatch = 0U;
        if (aStrength == EncryptionStrength::kWeak) {
            aLanesPerBatch = 1U;
        } else if (aStrength == EncryptionStrength::kStrong) {
            aLanesPerBatch = 4U;
        } else {
            aLanesPerBatch = 2U;
        }
        
        std::size_t BLOCK_COUNT = (SOCCER_BLOCK_SIZE / S_BLOCK);
        
        std::size_t WARM_UP_ROUNDS = 5;
        std::size_t WARM_UP_BLOCKS = (WARM_UP_ROUNDS + 1);
        
        const std::size_t aWarmUpStartIndex = (BLOCK_COUNT - WARM_UP_BLOCKS) * S_BLOCK;
        
        
        // From here.
        std::vector<std::uint8_t *> aMaterialList;
        std::vector<TwistExpander *> aExpanderList;
        std::vector<TwistWorkSpace *> aWorkSpaceList;
        const std::size_t aExpectedCounts[4] = {
            aExpectedCountRound1, aExpectedCountRound2, aExpectedCountRound3, aExpectedCountRound4
        };
        
        for (std::size_t aBatchIndex=0; aBatchIndex<4; aBatchIndex++) {
            const std::size_t aRound = aBatchIndex + 1;
            const std::size_t aPreviousCount = aMaterialList.size();
            const std::size_t aExpectedCount = aExpectedCounts[aBatchIndex];
            
            // Save the front of each list before this batch claims it.
            for (std::size_t aLaneInBatch=0; aLaneInBatch<aLanesPerBatch; aLaneInBatch++) {
                aMaterialList.push_back(Soccer3::mMaterials[aLaneInBatch]);
                aExpanderList.push_back(Soccer3::mExpanders[aLaneInBatch]);
                aWorkSpaceList.push_back(Soccer3::mWorkSpaces[aLaneInBatch]);
            }
            
            for (std::size_t aLaneInBatch=0; aLaneInBatch<aLanesPerBatch; aLaneInBatch++) {
                Soccer3::SeedPrologue_Regular_A_Step(aLaneInBatch, aPassword, aPasswordLength, aNonce, ARX_STATE_VARS);
            }
            
            if (Soccer3::mClaimedMaterialCount != aExpectedCount) {
                XCTFail(@"Prologue A [%s] round %zu expected %zu claimed materials, got %zu.",
                        aStrengthName, aRound, aExpectedCount, Soccer3::mClaimedMaterialCount);
                return;
            }
            if (Soccer3::mClaimedExpanderCount != aExpectedCount) {
                XCTFail(@"Prologue A [%s] round %zu expected %zu claimed expanders, got %zu.",
                        aStrengthName, aRound, aExpectedCount, Soccer3::mClaimedExpanderCount);
                return;
            }
            if (Soccer3::mClaimedWorkSpaceCount != aExpectedCount) {
                XCTFail(@"Prologue A [%s] round %zu expected %zu claimed workspaces, got %zu.",
                        aStrengthName, aRound, aExpectedCount, Soccer3::mClaimedWorkSpaceCount);
                return;
            }
            
            // Earlier claims must survive and new claims must match the saved front slots.
            for (std::size_t aIndex=0; aIndex<aMaterialList.size(); aIndex++) {
                if (Soccer3::mClaimedMaterials[aIndex] != aMaterialList[aIndex]) {
                    XCTFail(@"Prologue A [%s] round %zu material claim %zu differs from the saved pointer.", aStrengthName, aRound, aIndex);
                    return;
                }
                if (Soccer3::mClaimedExpanders[aIndex] != aExpanderList[aIndex]) {
                    XCTFail(@"Prologue A [%s] round %zu expander claim %zu differs from the saved pointer.", aStrengthName, aRound, aIndex);
                    return;
                }
                if (Soccer3::mClaimedWorkSpaces[aIndex] != aWorkSpaceList[aIndex]) {
                    XCTFail(@"Prologue A [%s] round %zu workspace claim %zu differs from the saved pointer.", aStrengthName, aRound, aIndex);
                    return;
                }
            }
            
            if (!IsMaterialListUnique(aMaterialList)) {
                XCTFail(@"Prologue A [%s] round %zu claimed a material twice.", aStrengthName, aRound);
                return;
            }
            if (!IsExpanderListUnique(aExpanderList)) {
                XCTFail(@"Prologue A [%s] round %zu claimed an expander twice.", aStrengthName, aRound);
                return;
            }
            if (!IsWorkSpaceListUnique(aWorkSpaceList)) {
                XCTFail(@"Prologue A [%s] round %zu claimed a workspace twice.", aStrengthName, aRound);
                return;
            }
            
            // The current batch still occupies the front until the shuffle.
            for (std::size_t aLaneInBatch=0; aLaneInBatch<aLanesPerBatch; aLaneInBatch++) {
                const std::size_t aClaimIndex = aPreviousCount + aLaneInBatch;
                if (Soccer3::mMaterials[aLaneInBatch] != aMaterialList[aClaimIndex]) {
                    XCTFail(@"Prologue A [%s] round %zu material moved from front slot %zu before the shuffle.", aStrengthName, aRound, aLaneInBatch);
                    return;
                }
                if (Soccer3::mExpanders[aLaneInBatch] != aExpanderList[aClaimIndex]) {
                    XCTFail(@"Prologue A [%s] round %zu expander moved from front slot %zu before the shuffle.", aStrengthName, aRound, aLaneInBatch);
                    return;
                }
                if (Soccer3::mWorkSpaces[aLaneInBatch] != aWorkSpaceList[aClaimIndex]) {
                    XCTFail(@"Prologue A [%s] round %zu workspace moved from front slot %zu before the shuffle.", aStrengthName, aRound, aLaneInBatch);
                    return;
                }
            }
            
            if (aBatchIndex != 3) {
                Soccer3::Shuffle_MEWBlockZero(&Soccer3::mClaimedMaterials[Soccer3::mClaimedMaterialCount - 1U][aWarmUpStartIndex]);
                
                // All claims so far must occupy the tail. Their order there can change.
                const std::size_t aTailStart = 16 - aExpectedCount;
                const std::vector<std::uint8_t *> aMaterialTail(Soccer3::mMaterials + aTailStart, Soccer3::mMaterials + 16);
                const std::vector<TwistExpander *> aExpanderTail(Soccer3::mExpanders + aTailStart, Soccer3::mExpanders + 16);
                const std::vector<TwistWorkSpace *> aWorkSpaceTail(Soccer3::mWorkSpaces + aTailStart, Soccer3::mWorkSpaces + 16);
                
                if (!SoccerSnapshotter::MaterialsAllUnique() || !IsMaterialListSubset(aMaterialList, aMaterialTail)) {
                    XCTFail(@"Prologue A [%s] round %zu expected 16 distinct materials with all %zu claims in the tail.", aStrengthName, aRound, aExpectedCount);
                    return;
                }
                if (!SoccerSnapshotter::ExpandersAllUnique() || !IsExpanderListSubset(aExpanderList, aExpanderTail)) {
                    XCTFail(@"Prologue A [%s] round %zu expected 16 distinct expanders with all %zu claims in the tail.", aStrengthName, aRound, aExpectedCount);
                    return;
                }
                if (!SoccerSnapshotter::WorkSpacesAllUnique() || !IsWorkSpaceListSubset(aWorkSpaceList, aWorkSpaceTail)) {
                    XCTFail(@"Prologue A [%s] round %zu expected 16 distinct workspaces with all %zu claims in the tail.", aStrengthName, aRound, aExpectedCount);
                    return;
                }
            }
        }
    }
}

- (void)test_ProloguePasswordInfluence {
    std::uint8_t aPasswordA[] = {0x41U, 0x42U};
    std::uint8_t aPasswordB[] = {0x43U, 0x41U};
    std::uint8_t aPasswordC[] = {0x41U, 0x42U};
    std::uint8_t aPasswordD[] = {0x43U, 0x41U};

    struct Spin {
        char mName;
        std::uint8_t *mPassword;
        std::size_t mPasswordLength;
        std::uint64_t mNonce;
    };
    const Spin aSpinList[4] = {
        {'A', aPasswordA, sizeof(aPasswordA), 1U},
        {'B', aPasswordB, sizeof(aPasswordB), 1U},
        {'C', aPasswordC, sizeof(aPasswordC), 2U},
        {'D', aPasswordD, sizeof(aPasswordD), 2U}
    };

    const EncryptionStrength aStrengthList[3] = {
        EncryptionStrength::kWeak, EncryptionStrength::kNormal, EncryptionStrength::kStrong
    };
    const char *const aStrengthNames[3] = {"Weak", "Normal", "Strong"};
    const std::size_t aExpectedClaimCounts[3] = {4, 8, 16};
    const std::size_t aMaxMatchCounts[3] = {2, 3, 4};

    for (std::size_t aStrengthIndex=0; aStrengthIndex<3; aStrengthIndex++) {
        const EncryptionStrength aStrength = aStrengthList[aStrengthIndex];
        const char *aStrengthName = aStrengthNames[aStrengthIndex];
        const std::size_t aExpectedCount = aExpectedClaimCounts[aStrengthIndex];
        const std::size_t aMaxMatches = aMaxMatchCounts[aStrengthIndex];

        std::vector<std::uint8_t *> aMaterialLists[4];
        std::vector<TwistExpander *> aExpanderLists[4];
        std::vector<TwistWorkSpace *> aWorkSpaceLists[4];

        for (std::size_t aSpinIndex=0; aSpinIndex<4; aSpinIndex++) {
            const Spin *aSpin = &aSpinList[aSpinIndex];
            Soccer3::Zero();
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

            Soccer3::SeedPrelude(aSpin->mPassword, aSpin->mPasswordLength, aSpin->mNonce, ARX_STATE_VARS);
            if (!Soccer3::SeedPrologue_Regular_A(aSpin->mPassword,
                                                 aSpin->mPasswordLength,
                                                 aSpin->mNonce,
                                                 ARX_STATE_VARS,
                                                 nullptr)) {
                XCTFail(@"Prologue A [%s] spin %c did not finish.", aStrengthName, aSpin->mName);
                return;
            }

            if (Soccer3::mClaimedMaterialCount != aExpectedCount ||
                Soccer3::mClaimedExpanderCount != aExpectedCount ||
                Soccer3::mClaimedWorkSpaceCount != aExpectedCount) {
                XCTFail(@"Prologue A [%s] spin %c expected %zu claims per list. Got %zu materials, %zu expanders, %zu workspaces.",
                        aStrengthName, aSpin->mName, aExpectedCount, Soccer3::mClaimedMaterialCount,
                        Soccer3::mClaimedExpanderCount, Soccer3::mClaimedWorkSpaceCount);
                return;
            }

            for (std::size_t aClaimIndex=0; aClaimIndex<aExpectedCount; aClaimIndex++) {
                aMaterialLists[aSpinIndex].push_back(Soccer3::mClaimedMaterials[aClaimIndex]);
                aExpanderLists[aSpinIndex].push_back(Soccer3::mClaimedExpanders[aClaimIndex]);
                aWorkSpaceLists[aSpinIndex].push_back(Soccer3::mClaimedWorkSpaces[aClaimIndex]);
            }
        }

        // Compare the same claim position in every pair of spins (AB, AC, AD, BC, BD, CD).
        for (std::size_t aFirst=0; aFirst<4; aFirst++) {
            for (std::size_t aSecond=aFirst+1; aSecond<4; aSecond++) {
                const char aFirstName = aSpinList[aFirst].mName;
                const char aSecondName = aSpinList[aSecond].mName;
                std::size_t aMaterialMatches = 0;
                std::size_t aExpanderMatches = 0;
                std::size_t aWorkSpaceMatches = 0;

                for (std::size_t aClaimIndex=0; aClaimIndex<aExpectedCount; aClaimIndex++) {
                    if (aMaterialLists[aFirst][aClaimIndex] == aMaterialLists[aSecond][aClaimIndex]) {
                        aMaterialMatches++;
                    }
                    if (aExpanderLists[aFirst][aClaimIndex] == aExpanderLists[aSecond][aClaimIndex]) {
                        aExpanderMatches++;
                    }
                    if (aWorkSpaceLists[aFirst][aClaimIndex] == aWorkSpaceLists[aSecond][aClaimIndex]) {
                        aWorkSpaceMatches++;
                    }
                }

                if (aMaterialMatches > aMaxMatches) {
                    XCTFail(@"Prologue A [%s] spins %c and %c matched %zu material positions. Maximum allowed is %zu.",
                            aStrengthName, aFirstName, aSecondName, aMaterialMatches, aMaxMatches);
                }
                if (aExpanderMatches > aMaxMatches) {
                    XCTFail(@"Prologue A [%s] spins %c and %c matched %zu expander positions. Maximum allowed is %zu.",
                            aStrengthName, aFirstName, aSecondName, aExpanderMatches, aMaxMatches);
                }
                if (aWorkSpaceMatches > aMaxMatches) {
                    XCTFail(@"Prologue A [%s] spins %c and %c matched %zu workspace positions. Maximum allowed is %zu.",
                            aStrengthName, aFirstName, aSecondName, aWorkSpaceMatches, aMaxMatches);
                }
            }
        }
    }
}

- (void)test_PrologueByteRichness {
    const EncryptionStrength aStrengthList[3] = {
        EncryptionStrength::kWeak, EncryptionStrength::kNormal, EncryptionStrength::kStrong
    };
    const char *const aStrengthNames[3] = {"Weak", "Normal", "Strong"};
    const std::size_t aExpectedClaimCounts[3] = {4, 8, 16};
    const std::size_t aBlockCount = 32;
    const std::size_t aStarterBlockIndex = 26;
    const std::size_t aMinimumExclusiveRichness = 512;
    constexpr std::size_t aSaltByteCount = S_SALT * sizeof(std::uint64_t);

    // ByteRichness scores an all-zero buffer as 3. Compare its bytes directly when it should be blank.
    static const std::uint8_t aZeroBlock[S_BLOCK] = {};
    static_assert(aSaltByteCount <= sizeof(aZeroBlock));

    for (std::size_t aStrengthIndex=0; aStrengthIndex<3; aStrengthIndex++) {
        const EncryptionStrength aStrength = aStrengthList[aStrengthIndex];
        const char *aStrengthName = aStrengthNames[aStrengthIndex];
        const std::size_t aExpectedCount = aExpectedClaimCounts[aStrengthIndex];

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

        if (Soccer3::mClaimedMaterialCount != aExpectedCount || Soccer3::mClaimedWorkSpaceCount != aExpectedCount) {
            XCTFail(@"Prologue A [%s] expected %zu claims per list. Got %zu materials and %zu workspaces.",
                    aStrengthName, aExpectedCount, Soccer3::mClaimedMaterialCount, Soccer3::mClaimedWorkSpaceCount);
            return;
        }

        // Only the starter block of each claimed material should contain data.
        for (std::size_t aLaneIndex=0; aLaneIndex<16; aLaneIndex++) {
            std::uint8_t *aMaterial = aMaterialList[aLaneIndex];
            const char aLaneName = 'A' + aLaneIndex;
            std::uint8_t **aClaimEnd = Soccer3::mClaimedMaterials + aExpectedCount;
            const bool aClaimed = std::find(Soccer3::mClaimedMaterials, aClaimEnd, aMaterial) != aClaimEnd;

            for (std::size_t aBlockIndex=0; aBlockIndex<aBlockCount; aBlockIndex++) {
                std::uint8_t *aBlock = aMaterial + aBlockIndex * S_BLOCK;
                const std::size_t aRichness = LaneTool::ByteRichness(aBlock, S_BLOCK);
                if (aClaimed && aBlockIndex == aStarterBlockIndex) {
                    if (aRichness <= aMinimumExclusiveRichness) {
                        XCTFail(@"Prologue A [%s] claimed material %c block %zu has byte richness %zu. Expected greater than %zu.",
                                aStrengthName, aLaneName, aBlockIndex, aRichness, aMinimumExclusiveRichness);
                    }
                } else if (!std::equal(aBlock, aBlock + S_BLOCK, aZeroBlock)) {
                    XCTFail(@"Prologue A [%s] material %c block %zu contains nonzero bytes. Expected a blank block. Byte richness was %zu.",
                            aStrengthName, aLaneName, aBlockIndex, aRichness);
                }
            }
        }
    }
    
}

@end
