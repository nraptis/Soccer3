//
//  E2E_C2_TwistRound.m
//  ScrambleTests
//
//  Created by Icarus Clay on 12/10/26.
//

#import <XCTest/XCTest.h>
#include "LaneTool.hpp"
#include "Soccer3.hpp"
#include "WorkSpaceTools.hpp"
#include <array>
#include <cstring>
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

@interface E2E_C2_TwistRound : XCTestCase

@end

@implementation E2E_C2_TwistRound

- (void)test_TwistRound_A {
    
    const EncryptionStrength aStrengthList[3] = { EncryptionStrength::kWeak, EncryptionStrength::kNormal, EncryptionStrength::kStrong };
    const char *const aStrengthNames[3] = {"Weak", "Normal", "Strong"};
    
    // ChatGPT: Exercise the real post-twist fold with synthetic destination blocks.
    // TwistRound feeds each lane's source and four cross blocks into TwistBlock.
    // Once all destination blocks are written, it points mSources at those blocks,
    // folds them into mRandom, reverses selected blocks, and shuffles for the next round.
    // Treat FillBytes as a stand-in for TwistBlock's output and run the actual fold.
    // Vary one lane at a time to check how each lane affects the folded bytes.
    // To cover the reversal later, snapshot the destination bytes before reversing
    // and compare them afterward, keeping the fold before the reversal.
    Soccer3::Zero();
    constexpr std::size_t aBlockCount = SOCCER_BLOCK_SIZE / S_BLOCK;
    constexpr std::size_t aMinimumByteRichness = 512U;
    std::uint64_t aFixtureWords[S_BLOCK / sizeof(std::uint64_t)];
    static_assert(sizeof(aFixtureWords) == S_BLOCK);
    
    // ChatGPT: Keep the baseline inputs and all fold outputs off the stack.
    std::vector<std::array<std::uint8_t, S_BLOCK>> aData(16U);
    std::vector<std::array<std::uint8_t, S_BLOCK>> aRandom(17U);
    constexpr std::size_t aMinimumDifferentBytes = S_BLOCK / 2U;

    for (std::size_t aTrial = 0U; aTrial < 16U; aTrial++) {
        for (std::size_t aBlock = 0U; aBlock < aBlockCount; aBlock++) {
            const std::size_t aByteIndex = aBlock * S_BLOCK;
            for (std::size_t aStrengthIndex = 0U; aStrengthIndex < 3U; aStrengthIndex++) {
                const EncryptionStrength aStrength = aStrengthList[aStrengthIndex];
                const char *aStrengthName = aStrengthNames[aStrengthIndex];
                const std::size_t aComplexity = ActiveLaneCount(aStrength);
                Soccer3::mStrength = aStrength;

                // ChatGPT: Fold the baseline, then restore it and replace one lane per pass.
                for (std::size_t aLaneIndex = 0U; aLaneIndex < aComplexity; aLaneIndex++) {
                    WorkSpaceTools::FillBytes(reinterpret_cast<std::uint8_t *>(aFixtureWords), S_BLOCK);
                    std::memcpy(aData[aLaneIndex].data(), aFixtureWords, S_BLOCK);
                }

                for (std::size_t aPass = 0U; aPass <= aComplexity; aPass++) {
                    for (std::size_t aLaneIndex = 0U; aLaneIndex < aComplexity; aLaneIndex++) {
                        std::memcpy(&Soccer3::mMaterials[aLaneIndex][aByteIndex],
                                    aData[aLaneIndex].data(), S_BLOCK);
                    }
                    if (aPass != 0U) {
                        WorkSpaceTools::FillBytes(reinterpret_cast<std::uint8_t *>(aFixtureWords), S_BLOCK);
                        std::memcpy(&Soccer3::mMaterials[aPass - 1U][aByteIndex], aFixtureWords, S_BLOCK);
                    }

                    if (aStrength == EncryptionStrength::kWeak) {
                        Soccer3::FoldMaterialsIntoRandomForBlock_4(aBlock);
                    } else if (aStrength == EncryptionStrength::kStrong) {
                        Soccer3::FoldMaterialsIntoRandomForBlock_16(aBlock);
                    } else {
                        Soccer3::FoldMaterialsIntoRandomForBlock_8(aBlock);
                    }
                    std::memcpy(aRandom[aPass].data(), Soccer3::mRandom, S_BLOCK);
                }

                const std::size_t aRichness = LaneTool::ByteRichness(aRandom[0].data(), S_BLOCK);
                if (aRichness < aMinimumByteRichness) {
                    XCTFail(@"TwistRound fold [%s] trial %zu block %zu has byte richness %zu (expected at least %zu).",
                            aStrengthName, aTrial, aBlock, aRichness, aMinimumByteRichness);
                    return;
                }
                
                for (std::size_t aFirst = 0U; aFirst < aComplexity; aFirst++) {
                    for (std::size_t aSecond = aFirst + 1U; aSecond <= aComplexity; aSecond++) {
                        std::size_t aDifferentBytes = 0U;
                        for (std::size_t aIndex = 0U; aIndex < S_BLOCK; aIndex++) {
                            if (aRandom[aFirst][aIndex] != aRandom[aSecond][aIndex]) {
                                aDifferentBytes++;
                            }
                        }
                        if (aDifferentBytes < aMinimumDifferentBytes) {
                            XCTFail(@"TwistRound fold [%s] trial %zu block %zu passes %zu and %zu differ in %zu bytes (expected at least %zu). Pass 0 is the baseline. Pass n replaces lane n - 1.",
                                    aStrengthName, aTrial, aBlock, aFirst, aSecond,
                                    aDifferentBytes, aMinimumDifferentBytes);
                            return;
                        }
                    }
                }
            }
            
        }
    }
}

@end
