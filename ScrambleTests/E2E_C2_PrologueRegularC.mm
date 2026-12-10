//
//  E2E_C2_PrologueRegularC.m
//  ScrambleTests
//
//  Created by Icaruz Black on 12/8/26.
//

#import <XCTest/XCTest.h>
#include "CrossPoolValidator.hpp"
#include "Soccer3.hpp"
#include "WorkSpaceTools.hpp"
#include "LaneTool.hpp"
#include "Random.hpp"
#include "SoccerSnapshotter.hpp"
#include "TwistMix64.hpp"
#include <algorithm>
#include <iterator>
#include <unordered_set>
#include <vector>

static std::size_t ActiveLaneCount(EncryptionStrength pStrength) {
    if (pStrength == EncryptionStrength::kWeak) {
        return 4;
    }
    if (pStrength == EncryptionStrength::kStrong) {
        return 16;
    }
    return 8;
}

static constexpr std::size_t kWarmUpSeedBlockIndex = (SOCCER_BLOCK_SIZE / S_BLOCK) - 6U;
static constexpr std::size_t kWarmUp1BlockIndex = kWarmUpSeedBlockIndex + 1U;
static constexpr std::size_t kWarmUp2BlockIndex = kWarmUpSeedBlockIndex + 2U;
static constexpr std::size_t kWarmUp3BlockIndex = kWarmUpSeedBlockIndex + 3U;
static constexpr std::size_t kWarmUp4BlockIndex = kWarmUpSeedBlockIndex + 4U;

// Expected contents of each numbered warm-up pool before its twist.
static void GetExpectedCross_WarmUp1(std::size_t pLaneIndex, std::vector<std::uint8_t *> *pList) {
    pList->clear();
    const std::size_t aLaneCount = ActiveLaneCount(Soccer3::mStrength);
    const std::size_t aSeedByteIndex = kWarmUpSeedBlockIndex * S_BLOCK;
    const std::uint8_t *aSource = Soccer3::mSources[pLaneIndex];
    for (std::size_t aMaterialIndex=0U; aMaterialIndex<aLaneCount; aMaterialIndex++) {
        std::uint8_t *aCandidate = &Soccer3::mMaterials[aMaterialIndex][aSeedByteIndex];
        if (aCandidate != aSource) {
            pList->push_back(aCandidate);
        }
    }
    pList->push_back(Soccer3::SOCCER_PRELUDE_RAND);
}

static void GetExpectedCross_WarmUp2(std::size_t pLaneIndex, std::vector<std::uint8_t *> *pList) {
    pList->clear();
    const std::size_t aLaneCount = ActiveLaneCount(Soccer3::mStrength);
    const std::size_t aSeedByteIndex = kWarmUpSeedBlockIndex * S_BLOCK;
    const std::size_t aWarmUp1ByteIndex = kWarmUp1BlockIndex * S_BLOCK;
    const std::uint8_t *aSource = Soccer3::mSources[pLaneIndex];

    for (std::size_t aMaterialIndex=0U; aMaterialIndex<aLaneCount; aMaterialIndex++) {
        pList->push_back(&Soccer3::mMaterials[aMaterialIndex][aSeedByteIndex]);
    }
    for (std::size_t aMaterialIndex=0U; aMaterialIndex<aLaneCount; aMaterialIndex++) {
        std::uint8_t *aCandidate = &Soccer3::mMaterials[aMaterialIndex][aWarmUp1ByteIndex];
        if (aCandidate != aSource) {
            pList->push_back(aCandidate);
        }
    }
    pList->push_back(Soccer3::SOCCER_PRELUDE_RAND);
}

static void GetExpectedCross_WarmUp3(std::size_t pLaneIndex, std::vector<std::uint8_t *> *pList) {
    pList->clear();
    const std::size_t aLaneCount = ActiveLaneCount(Soccer3::mStrength);
    const std::size_t aWarmUp1ByteIndex = kWarmUp1BlockIndex * S_BLOCK;
    const std::size_t aWarmUp2ByteIndex = kWarmUp2BlockIndex * S_BLOCK;
    const std::uint8_t *aSource = Soccer3::mSources[pLaneIndex];

    for (std::size_t aMaterialIndex=0U; aMaterialIndex<aLaneCount; aMaterialIndex++) {
        pList->push_back(&Soccer3::mMaterials[aMaterialIndex][aWarmUp1ByteIndex]);
    }
    for (std::size_t aMaterialIndex=0U; aMaterialIndex<aLaneCount; aMaterialIndex++) {
        std::uint8_t *aCandidate = &Soccer3::mMaterials[aMaterialIndex][aWarmUp2ByteIndex];
        if (aCandidate != aSource) {
            pList->push_back(aCandidate);
        }
    }
    pList->push_back(Soccer3::SOCCER_PRELUDE_RAND);
}

static void GetExpectedCross_WarmUp4(std::size_t pLaneIndex, std::vector<std::uint8_t *> *pList) {
    pList->clear();
    const std::size_t aLaneCount = ActiveLaneCount(Soccer3::mStrength);
    const std::size_t aSeedByteIndex = kWarmUpSeedBlockIndex * S_BLOCK;
    const std::size_t aWarmUp1ByteIndex = kWarmUp1BlockIndex * S_BLOCK;
    const std::size_t aWarmUp2ByteIndex = kWarmUp2BlockIndex * S_BLOCK;
    const std::uint8_t *aSource = Soccer3::mSources[pLaneIndex];

    // After twist 3, BuildCrossPool_WarmUp4 visits the current sources in mSources order.
    for (std::size_t aSourceIndex=0U; aSourceIndex<aLaneCount; aSourceIndex++) {
        std::uint8_t *aCandidate = Soccer3::mSources[aSourceIndex];
        if (aCandidate != aSource) {
            pList->push_back(aCandidate);
        }
    }
    pList->push_back(Soccer3::SOCCER_PRELUDE_RAND);

    for (std::size_t aMaterialIndex=0U; aMaterialIndex<aLaneCount; aMaterialIndex++) {
        pList->push_back(&Soccer3::mMaterials[aMaterialIndex][aSeedByteIndex]);
    }
    for (std::size_t aMaterialIndex=0U; aMaterialIndex<aLaneCount; aMaterialIndex++) {
        pList->push_back(&Soccer3::mMaterials[aMaterialIndex][aWarmUp1ByteIndex]);
    }
    for (std::size_t aMaterialIndex=0U; aMaterialIndex<aLaneCount; aMaterialIndex++) {
        pList->push_back(&Soccer3::mMaterials[aMaterialIndex][aWarmUp2ByteIndex]);
    }
}

// ChatGPT: Build the expected regular pool from the current sources and four history offsets.
[[maybe_unused]] static void GetExpectedCross_Regular(
    std::size_t pLaneIndex,
    std::size_t pFourRoundsBackByteIndex,
    std::size_t pThreeRoundsBackByteIndex,
    std::size_t pTwoRoundsBackByteIndex,
    std::size_t pOneRoundBackByteIndex,
    std::vector<std::uint8_t *> *pList) {
    
    pList->clear();
    
    const std::size_t aLaneCount = ActiveLaneCount(Soccer3::mStrength);
    const std::uint8_t *aSource = Soccer3::mSources[pLaneIndex];
    for (std::size_t aSourceIndex = 0U; aSourceIndex < aLaneCount; aSourceIndex++) {
        std::uint8_t *aCandidate = Soccer3::mSources[aSourceIndex];
        if (aCandidate != aSource) {
            pList->push_back(aCandidate);
        }
    }

    pList->push_back(&Soccer3::mMaterials[pLaneIndex][pFourRoundsBackByteIndex]);
    const std::size_t aHistoryByteIndices[] = {
        pThreeRoundsBackByteIndex, pTwoRoundsBackByteIndex, pOneRoundBackByteIndex
    };
    for (std::size_t aByteIndex : aHistoryByteIndices) {
        for (std::size_t aMaterialIndex = 0U; aMaterialIndex < aLaneCount; aMaterialIndex++) {
            pList->push_back(&Soccer3::mMaterials[aMaterialIndex][aByteIndex]);
        }
    }
}

@interface E2E_C2_PrologueRegularC : XCTestCase

@end

@implementation E2E_C2_PrologueRegularC

- (void)test_BuildCrossPool_WarmUp_1_2_3_4 {
    
    const EncryptionStrength aStrengthList[3] = { EncryptionStrength::kWeak, EncryptionStrength::kNormal, EncryptionStrength::kStrong };
    const char *const aStrengthNames[3] = {"Weak", "Normal", "Strong"};
    
    for(std::size_t aTrial=0;aTrial<16;aTrial++) {
        
        for (std::size_t aStrengthIndex=0; aStrengthIndex<3; aStrengthIndex++) {
            const EncryptionStrength aStrength = aStrengthList[aStrengthIndex];
            const char *aStrengthName = aStrengthNames[aStrengthIndex];
            
            std::uint64_t aIngress   = 0xE025CAEA83AB99CFULL; std::uint64_t aCarry     = 0x6530BC4A53A443B8ULL;
            std::uint64_t aWandererA = 0x4E06885276D20E3DULL; std::uint64_t aWandererB = 0xEBF1E1AB6DF26920ULL;
            std::uint64_t aWandererC = 0x99478E05E833FBB1ULL; std::uint64_t aWandererD = 0x73A9F7B5B01778B2ULL;
            std::uint64_t aWandererE = 0xB9AB363EA936D1EDULL; std::uint64_t aWandererF = 0x847430D62AD62F79ULL;
            std::uint64_t aWandererG = 0x0D6FE89E3169B0E1ULL; std::uint64_t aWandererH = 0xD22934C37E3EE9B7ULL;
            std::uint64_t aWandererI = 0x648E293C4DCD6ED1ULL; std::uint64_t aWandererJ = 0xA31C40A884CAD927ULL;
            std::uint64_t aWandererK = 0x183169CC43C8BCE3ULL;
            
            std::uint8_t aPassword[] = {0x41U, 0x42U};
            std::size_t aPasswordLength = 2;
            const std::uint64_t aNonce = 1U;
            
            Soccer3::Zero();
            Soccer3::mStrength = aStrength;
            Soccer3::SeedPrelude(aPassword, aPasswordLength, aNonce, ARX_STATE_VARS);
            
            if (!Soccer3::SeedPrologue_Regular_A(aPassword,
                                                 aPasswordLength,
                                                 aNonce,
                                                 ARX_STATE_VARS,
                                                 nullptr)) {
                XCTFail(@"WarmUp1 [%s] could not finish Prologue A during setup.", aStrengthName);
                return;
            }
            
            Soccer3::SeedPrologue_Regular_B();
            
            std::size_t aComplexity = 8;
            if (aStrength == EncryptionStrength::kWeak) {
                aComplexity = 4;
            } else if (aStrength == EncryptionStrength::kStrong) {
                aComplexity = 16;
            }
            
            std::size_t BLOCK_COUNT = (SOCCER_BLOCK_SIZE / S_BLOCK);
            std::size_t WARM_UP_ROUNDS = 5;
            std::size_t WARM_UP_BLOCKS = (WARM_UP_ROUNDS + 1);
            
            const std::size_t aWarmUpSeedBlockIndex = BLOCK_COUNT - WARM_UP_BLOCKS;
            const std::size_t aWarmUpSeedByteIndex = aWarmUpSeedBlockIndex * S_BLOCK;
            const std::size_t aWarmUp1ByteIndex = (aWarmUpSeedBlockIndex + 1U) * S_BLOCK;
            const std::size_t aWarmUp2ByteIndex = (aWarmUpSeedBlockIndex + 2U) * S_BLOCK;
            
            Soccer3::Shuffle_EarlyEMW();
            
            Soccer3::BuildCrossPool_WarmUp1(aComplexity,
                                            aWarmUpSeedByteIndex);
            
            for (std::size_t aLaneIndex=0U; aLaneIndex<aComplexity; aLaneIndex++) {
                std::vector<std::uint8_t *> aListWarmUp1;
                GetExpectedCross_WarmUp1(aLaneIndex, &aListWarmUp1);
                if (!CrossPoolValidator::ValidateCrossPoolExactlyMatches(aLaneIndex, &aListWarmUp1)) {
                    XCTFail(@"WarmUp1 [%s] trial %zu lane %zu cross pool must contain each expected pointer exactly once (expected %zu entries, got %zu).",
                            aStrengthName, aTrial, aLaneIndex, aListWarmUp1.size(),
                            Soccer3::mCrossPoolCount[aLaneIndex]);
                    return;
                }
                
                if (!CrossPoolValidator::ValidateCrossPoolContainsHealthyData(aLaneIndex)) {
                    XCTFail(@"WarmUp1 [%s] trial %zu lane %zu failed cross pool health validation. See the validator diagnostic.",
                            aStrengthName, aTrial, aLaneIndex);
                    return;
                }
            }
            
            Soccer3::ShuffleAndArrangeCross(aComplexity);
            
            for (std::size_t aLaneIndex=0U; aLaneIndex<aComplexity; aLaneIndex++) {
                if (!CrossPoolValidator::ValidateCrossSelectionIsUniqueSubsetOfCrossPool(aLaneIndex)) {
                    XCTFail(@"WarmUp1 [%s] trial %zu lane %zu must select four distinct non-null pointers from its cross pool.",
                            aStrengthName, aTrial, aLaneIndex);
                    return;
                }
            }
            
            // ChatGPT: Identify the round, strength, and trial on twist failure.
            if (!Soccer3::TwistRound(aWarmUpSeedBlockIndex + 1U, true, ARX_STATE_VARS, nullptr)) {
                XCTFail(@"WarmUp1 [%s] trial %zu TwistRound failed.", aStrengthName, aTrial);
                return;
            }

            Soccer3::BuildCrossPool_WarmUp2(aComplexity,
                                   aWarmUpSeedByteIndex,
                                   aWarmUp1ByteIndex);
            
            for (std::size_t aLaneIndex=0U; aLaneIndex<aComplexity; aLaneIndex++) {
                std::vector<std::uint8_t *> aListWarmUp2;
                GetExpectedCross_WarmUp2(aLaneIndex, &aListWarmUp2);
                if (!CrossPoolValidator::ValidateCrossPoolExactlyMatches(aLaneIndex, &aListWarmUp2)) {
                    XCTFail(@"WarmUp2 [%s] trial %zu lane %zu cross pool must contain each expected pointer exactly once (expected %zu entries, got %zu).",
                            aStrengthName, aTrial, aLaneIndex, aListWarmUp2.size(),
                            Soccer3::mCrossPoolCount[aLaneIndex]);
                    return;
                }
                
                if (!CrossPoolValidator::ValidateCrossPoolContainsHealthyData(aLaneIndex)) {
                    XCTFail(@"WarmUp2 [%s] trial %zu lane %zu failed cross pool health validation. See the validator diagnostic.",
                            aStrengthName, aTrial, aLaneIndex);
                    return;
                }
            }
            
            Soccer3::ShuffleAndArrangeCross(aComplexity);
            
            for (std::size_t aLaneIndex=0U; aLaneIndex<aComplexity; aLaneIndex++) {
                if (!CrossPoolValidator::ValidateCrossSelectionIsUniqueSubsetOfCrossPool(aLaneIndex)) {
                    XCTFail(@"WarmUp2 [%s] trial %zu lane %zu must select four distinct non-null pointers from its cross pool.",
                            aStrengthName, aTrial, aLaneIndex);
                    return;
                }
            }
            
            // ChatGPT: Write to WarmUp2 and identify the round, strength, and trial on failure.
            if (!Soccer3::TwistRound(aWarmUpSeedBlockIndex + 2U, true, ARX_STATE_VARS, nullptr)) {
                XCTFail(@"WarmUp2 [%s] trial %zu TwistRound failed.", aStrengthName, aTrial);
                return;
            }
            
            Soccer3::BuildCrossPool_WarmUp3(aComplexity,
                                   aWarmUp1ByteIndex,
                                   aWarmUp2ByteIndex);
            
            for (std::size_t aLaneIndex=0U; aLaneIndex<aComplexity; aLaneIndex++) {
                std::vector<std::uint8_t *> aListWarmUp3;
                GetExpectedCross_WarmUp3(aLaneIndex, &aListWarmUp3);
                if (!CrossPoolValidator::ValidateCrossPoolExactlyMatches(aLaneIndex, &aListWarmUp3)) {
                    XCTFail(@"WarmUp3 [%s] trial %zu lane %zu cross pool must contain each expected pointer exactly once (expected %zu entries, got %zu).",
                            aStrengthName, aTrial, aLaneIndex, aListWarmUp3.size(),
                            Soccer3::mCrossPoolCount[aLaneIndex]);
                    return;
                }
                
                if (!CrossPoolValidator::ValidateCrossPoolContainsHealthyData(aLaneIndex)) {
                    XCTFail(@"WarmUp3 [%s] trial %zu lane %zu failed cross pool health validation. See the validator diagnostic.",
                            aStrengthName, aTrial, aLaneIndex);
                    return;
                }
            }
            
            Soccer3::ShuffleAndArrangeCross(aComplexity);
            for (std::size_t aLaneIndex=0U; aLaneIndex<aComplexity; aLaneIndex++) {
                if (!CrossPoolValidator::ValidateCrossSelectionIsUniqueSubsetOfCrossPool(aLaneIndex)) {
                    XCTFail(@"WarmUp3 [%s] trial %zu lane %zu must select four distinct non-null pointers from its cross pool.",
                            aStrengthName, aTrial, aLaneIndex);
                    return;
                }
            }
            
            if (!Soccer3::TwistRound(aWarmUpSeedBlockIndex + 3U, true, ARX_STATE_VARS, nullptr)) {
                XCTFail(@"WarmUp3 [%s] trial %zu TwistRound failed.", aStrengthName, aTrial);
                return;
            }
            
            Soccer3::BuildCrossPool_WarmUp4(aComplexity,
                                   aWarmUpSeedByteIndex,
                                   aWarmUp1ByteIndex,
                                   aWarmUp2ByteIndex);
            
            for (std::size_t aLaneIndex=0U; aLaneIndex<aComplexity; aLaneIndex++) {
                std::vector<std::uint8_t *> aListWarmUp4;
                GetExpectedCross_WarmUp4(aLaneIndex, &aListWarmUp4);
                if (!CrossPoolValidator::ValidateCrossPoolExactlyMatches(aLaneIndex, &aListWarmUp4)) {
                    XCTFail(@"WarmUp4 [%s] trial %zu lane %zu cross pool must contain each expected pointer exactly once (expected %zu entries, got %zu).",
                            aStrengthName, aTrial, aLaneIndex, aListWarmUp4.size(),
                            Soccer3::mCrossPoolCount[aLaneIndex]);
                    return;
                }
                
                if (!CrossPoolValidator::ValidateCrossPoolContainsHealthyData(aLaneIndex)) {
                    XCTFail(@"WarmUp4 [%s] trial %zu lane %zu failed cross pool health validation. See the validator diagnostic.",
                            aStrengthName, aTrial, aLaneIndex);
                    return;
                }
            }
            
            Soccer3::ShuffleAndArrangeCross(aComplexity);
            
            for (std::size_t aLaneIndex=0U; aLaneIndex<aComplexity; aLaneIndex++) {
                if (!CrossPoolValidator::ValidateCrossSelectionIsUniqueSubsetOfCrossPool(aLaneIndex)) {
                    // ChatGPT: Label the WarmUp4 selection failure correctly.
                    XCTFail(@"WarmUp4 [%s] trial %zu lane %zu must select four distinct non-null pointers from its cross pool.",
                            aStrengthName, aTrial, aLaneIndex);
                    return;
                }
            }
            
            // ChatGPT: Write to WarmUp4 and identify the round, strength, and trial on failure.
            if (!Soccer3::TwistRound(aWarmUpSeedBlockIndex + 4U, true, ARX_STATE_VARS, nullptr)) {
                XCTFail(@"WarmUp4 [%s] trial %zu TwistRound failed.", aStrengthName, aTrial);
                return;
            }
        }
    }
    
}

- (void)test_BuildCrossPool_WarmUp_Finish {
    
    const EncryptionStrength aStrengthList[3] = { EncryptionStrength::kWeak, EncryptionStrength::kNormal, EncryptionStrength::kStrong };
    const char *const aStrengthNames[3] = {"Weak", "Normal", "Strong"};
    
    for(std::size_t aTrial=0;aTrial<16;aTrial++) {
        
        for (std::size_t aStrengthIndex=0; aStrengthIndex<3; aStrengthIndex++) {
            const EncryptionStrength aStrength = aStrengthList[aStrengthIndex];
            const char *aStrengthName = aStrengthNames[aStrengthIndex];
            
            std::uint64_t aIngress   = 0xE025CAEA83AB99CFULL; std::uint64_t aCarry     = 0x6530BC4A53A443B8ULL;
            std::uint64_t aWandererA = 0x4E06885276D20E3DULL; std::uint64_t aWandererB = 0xEBF1E1AB6DF26920ULL;
            std::uint64_t aWandererC = 0x99478E05E833FBB1ULL; std::uint64_t aWandererD = 0x73A9F7B5B01778B2ULL;
            std::uint64_t aWandererE = 0xB9AB363EA936D1EDULL; std::uint64_t aWandererF = 0x847430D62AD62F79ULL;
            std::uint64_t aWandererG = 0x0D6FE89E3169B0E1ULL; std::uint64_t aWandererH = 0xD22934C37E3EE9B7ULL;
            std::uint64_t aWandererI = 0x648E293C4DCD6ED1ULL; std::uint64_t aWandererJ = 0xA31C40A884CAD927ULL;
            std::uint64_t aWandererK = 0x183169CC43C8BCE3ULL;
            
            std::uint8_t aPassword[] = {0x41U, 0x42U};
            std::size_t aPasswordLength = 2;
            const std::uint64_t aNonce = 1U;
            
            Soccer3::Zero();
            Soccer3::mStrength = aStrength;
            Soccer3::SeedPrelude(aPassword, aPasswordLength, aNonce, ARX_STATE_VARS);
            
            if (!Soccer3::SeedPrologue_Regular_A(aPassword,
                                                 aPasswordLength,
                                                 aNonce,
                                                 ARX_STATE_VARS,
                                                 nullptr)) {
                XCTFail(@"WarmUp1 [%s] could not finish Prologue A during setup.", aStrengthName);
                return;
            }
            
            Soccer3::SeedPrologue_Regular_B();
            
            std::size_t aComplexity = 8;
            if (aStrength == EncryptionStrength::kWeak) {
                aComplexity = 4;
            } else if (aStrength == EncryptionStrength::kStrong) {
                aComplexity = 16;
            }
            
            std::size_t BLOCK_COUNT = (SOCCER_BLOCK_SIZE / S_BLOCK);
            std::size_t WARM_UP_ROUNDS = 5;
            std::size_t WARM_UP_BLOCKS = (WARM_UP_ROUNDS + 1);
            
            const std::size_t aWarmUpSeedBlockIndex = BLOCK_COUNT - WARM_UP_BLOCKS;
            const std::size_t aWarmUpSeedByteIndex = aWarmUpSeedBlockIndex * S_BLOCK;
            const std::size_t aWarmUp1ByteIndex = (aWarmUpSeedBlockIndex + 1U) * S_BLOCK;
            const std::size_t aWarmUp2ByteIndex = (aWarmUpSeedBlockIndex + 2U) * S_BLOCK;
            const std::size_t aWarmUp3ByteIndex = (aWarmUpSeedBlockIndex + 3U) * S_BLOCK;
            
            Soccer3::Shuffle_EarlyEMW();
            
            Soccer3::BuildCrossPool_WarmUp1(aComplexity,
                                            aWarmUpSeedByteIndex);
            Soccer3::ShuffleAndArrangeCross(aComplexity);
            if (!Soccer3::TwistRound(aWarmUpSeedBlockIndex + 1U, true, ARX_STATE_VARS, nullptr)) {
                XCTFail(@"WarmUp1 [%s] trial %zu TwistRound failed.", aStrengthName, aTrial);
                return;
            }
            
            Soccer3::BuildCrossPool_WarmUp2(aComplexity,
                                            aWarmUpSeedByteIndex,
                                            aWarmUp1ByteIndex);
            Soccer3::ShuffleAndArrangeCross(aComplexity);
            if (!Soccer3::TwistRound(aWarmUpSeedBlockIndex + 2U, true, ARX_STATE_VARS, nullptr)) {
                XCTFail(@"WarmUp2 [%s] trial %zu TwistRound failed.", aStrengthName, aTrial);
                return;
            }
            
            Soccer3::BuildCrossPool_WarmUp3(aComplexity,
                                            aWarmUp1ByteIndex,
                                            aWarmUp2ByteIndex);
            Soccer3::ShuffleAndArrangeCross(aComplexity);
            if (!Soccer3::TwistRound(aWarmUpSeedBlockIndex + 3U, true, ARX_STATE_VARS, nullptr)) {
                XCTFail(@"WarmUp3 [%s] trial %zu TwistRound failed.", aStrengthName, aTrial);
                return;
            }
            
            Soccer3::BuildCrossPool_WarmUp4(aComplexity,
                                            aWarmUpSeedByteIndex,
                                            aWarmUp1ByteIndex,
                                            aWarmUp2ByteIndex);
            Soccer3::ShuffleAndArrangeCross(aComplexity);
            if (!Soccer3::TwistRound(aWarmUpSeedBlockIndex + 4U, true, ARX_STATE_VARS, nullptr)) {
                XCTFail(@"WarmUp4 [%s] trial %zu TwistRound failed.", aStrengthName, aTrial);
                return;
            }
            
            Soccer3::BuildCrossPool_Regular(aComplexity,
                                            aWarmUpSeedByteIndex,
                                            aWarmUp1ByteIndex,
                                            aWarmUp2ByteIndex,
                                            aWarmUp3ByteIndex);
            
            for (std::size_t aLaneIndex=0U; aLaneIndex<aComplexity; aLaneIndex++) {
                
                std::vector<std::uint8_t *> aListRegular;
                GetExpectedCross_Regular(aLaneIndex, aWarmUpSeedByteIndex, aWarmUp1ByteIndex, aWarmUp2ByteIndex, aWarmUp3ByteIndex, &aListRegular);
                
                if (!CrossPoolValidator::ValidateCrossPoolExactlyMatches(aLaneIndex, &aListRegular)) {
                    XCTFail(@"Regular [%s] trial %zu lane %zu cross pool must contain each expected pointer exactly once (expected %zu entries, got %zu).",
                            aStrengthName, aTrial, aLaneIndex, aListRegular.size(),
                            Soccer3::mCrossPoolCount[aLaneIndex]);
                    return;
                }
                
                if (!CrossPoolValidator::ValidateCrossPoolContainsHealthyData(aLaneIndex)) {
                    XCTFail(@"Regular [%s] trial %zu lane %zu failed cross pool health validation. See the validator diagnostic.",
                            aStrengthName, aTrial, aLaneIndex);
                    return;
                }
            }
            
            Soccer3::ShuffleAndArrangeCross(aComplexity);
            
            for (std::size_t aLaneIndex=0U; aLaneIndex<aComplexity; aLaneIndex++) {
                if (!CrossPoolValidator::ValidateCrossSelectionIsUniqueSubsetOfCrossPool(aLaneIndex)) {
                    XCTFail(@"Regular [%s] trial %zu lane %zu must select four distinct non-null pointers from its cross pool.",
                            aStrengthName, aTrial, aLaneIndex);
                    return;
                }
            }
            
            // ChatGPT: Identify the round, strength, and trial on twist failure.
            if (!Soccer3::TwistRound(aWarmUpSeedBlockIndex + 1U, true, ARX_STATE_VARS, nullptr)) {
                XCTFail(@"Regular [%s] trial %zu TwistRound failed.", aStrengthName, aTrial);
                return;
            }
            
        }
    }
}

- (void)test_Shuffle_EarlyEMW {
    
    std::uint64_t aValue = 0;
    
    const EncryptionStrength aStrengthList[3] = {
        EncryptionStrength::kWeak, EncryptionStrength::kNormal, EncryptionStrength::kStrong
    };
    const char *const aStrengthNames[3] = {"Weak", "Normal", "Strong"};
    const std::size_t aMinimumChanges[3] = {2, 3, 4};
    
    // ByteRichness scores an all-zero buffer as 3. Compare its bytes directly when it should be blank.
    
    for(std::size_t aTrial=0;aTrial<16;aTrial++) {
        
        for (std::size_t aStrengthIndex=0; aStrengthIndex<3; aStrengthIndex++) {
            const EncryptionStrength aStrength = aStrengthList[aStrengthIndex];
            const char *aStrengthName = aStrengthNames[aStrengthIndex];
            const std::size_t aActiveLaneCount = ActiveLaneCount(aStrength);
            const std::size_t aMaterialCount = aActiveLaneCount;
            const std::size_t aExpanderCount = SOCCER_EXPANDER_COUNT;
            const std::size_t aWorkSpaceCount = aActiveLaneCount;
            
            Soccer3::Zero();
            Soccer3::mStrength = aStrength;
            
            for (std::size_t aIndex=0; aIndex<S_BLOCK; aIndex++) {
                std::uint64_t aNumber = TwistMix64::DiffuseA(aValue);
                Soccer3::mRandom[aIndex] = static_cast<std::uint8_t>(aNumber);
                aValue = aValue * 33 + 33333333333333333 + aIndex;
            }
            
            const std::vector<std::uint8_t *> aInitialMaterialList(Soccer3::mMaterials, Soccer3::mMaterials + aMaterialCount);
            const std::vector<TwistExpander *> aInitialExpanderList(Soccer3::mExpanders, Soccer3::mExpanders + aExpanderCount);
            const std::vector<TwistWorkSpace *> aInitialWorkSpaceList(Soccer3::mWorkSpaces, Soccer3::mWorkSpaces + aWorkSpaceCount);
            
            Soccer3::Shuffle_EarlyEMW();
            
            const std::vector<std::uint8_t *> aModifiedMaterialList(Soccer3::mMaterials, Soccer3::mMaterials + aMaterialCount);
            const std::vector<TwistExpander *> aModifiedExpanderList(Soccer3::mExpanders, Soccer3::mExpanders + aExpanderCount);
            const std::vector<TwistWorkSpace *> aModifiedWorkSpaceList(Soccer3::mWorkSpaces, Soccer3::mWorkSpaces + aWorkSpaceCount);
            
            std::size_t aMaterialChanges = 0;
            std::size_t aExpanderChanges = 0;
            std::size_t aWorkSpaceChanges = 0;
            for (std::size_t aIndex=0; aIndex<aMaterialCount; aIndex++) {
                if (aInitialMaterialList[aIndex] != aModifiedMaterialList[aIndex]) {
                    aMaterialChanges++;
                }
            }
            for (std::size_t aIndex=0; aIndex<aExpanderCount; aIndex++) {
                if (aInitialExpanderList[aIndex] != aModifiedExpanderList[aIndex]) {
                    aExpanderChanges++;
                }
            }
            for (std::size_t aIndex=0; aIndex<aWorkSpaceCount; aIndex++) {
                if (aInitialWorkSpaceList[aIndex] != aModifiedWorkSpaceList[aIndex]) {
                    aWorkSpaceChanges++;
                }
            }
            
            const std::size_t aMinimum = aMinimumChanges[aStrengthIndex];
            if (aMaterialChanges < aMinimum) {
                XCTFail(@"Shuffle_EarlyEMW [%s] changed %zu material positions. Expected at least %zu.",
                        aStrengthName, aMaterialChanges, aMinimum);
                return;
            }
            if (aExpanderChanges < aMinimum) {
                XCTFail(@"Shuffle_EarlyEMW [%s] changed %zu expander positions. Expected at least %zu.",
                        aStrengthName, aExpanderChanges, aMinimum);
                return;
            }
            if (aWorkSpaceChanges < aMinimum) {
                XCTFail(@"Shuffle_EarlyEMW [%s] changed %zu workspace positions. Expected at least %zu.",
                        aStrengthName, aWorkSpaceChanges, aMinimum);
                return;
            }
        }
    }
    
}

@end
