//
//  Test_CipherInsurance_Toad.m
//  ScrambleTests
//
//  Created by Icarus Clay on 12/18/26.
//

#import <XCTest/XCTest.h>
#include "Soccer3.hpp"
#include "Random.hpp"
#include "WorkSpaceTools.hpp"
#include "LaneTool.hpp"
#include "FourToadKernel.hpp"
#include "TwoCrowKernel.hpp"
#include "TwoRavenKernel.hpp"
#include "FourToadMock.hpp"

#include <cstdint>
#include <cstdio>
#include <iterator>
#include <vector>

@interface Test_CipherInsurance_Toad : XCTestCase

@end

@implementation Test_CipherInsurance_Toad

- (void)test_ManyTrialsToad {
    
    std::uint8_t aDestA[SOCCER_BLOCK_SIZE];
    std::uint8_t aDestB[SOCCER_BLOCK_SIZE];
    
    std::uint8_t aWorker[SOCCER_BLOCK_SIZE];
    std::uint8_t aPacked[SOCCER_BLOCK_SIZE];
    
    for (std::size_t aTrial = 0U; aTrial < 2048U; aTrial++) {
        
        std::uint64_t aBuffer64[SOCCER_BLOCK_SIZE / sizeof(std::uint64_t)];
        WorkSpaceTools::Fill64(aBuffer64, SOCCER_BLOCK_SIZE / sizeof(std::uint64_t));
        
        std::uint8_t *aBuffer = reinterpret_cast<std::uint8_t *>(aBuffer64);
        FourToadMock aKernelTest({ 0, 0, { 0, 0, 0, 0 }},
                                 { 0, 0, { 0, 0, 0, 0 }},
                                 { 0, 0, { 0, 0, 0, 0 }},
                                 { 0, 0, { 0, 0, 0, 0 }});
    
        for (std::size_t aIndex=0; aIndex<4; aIndex++) {
            while (true) {
                aKernelTest.mStages[aIndex].mRowA = Random::Get() % 8;
                aKernelTest.mStages[aIndex].mRowB = Random::Get() % 8;
                if (aKernelTest.mStages[aIndex].mRowA != aKernelTest.mStages[aIndex].mRowB) {
                    break;
                }
            }
            aKernelTest.mStages[aIndex].mWindowRotations[0] = Random::Get() % 4095 + 1;
            aKernelTest.mStages[aIndex].mWindowRotations[1] = Random::Get() % 4095 + 1;
            aKernelTest.mStages[aIndex].mWindowRotations[2] = Random::Get() % 4095 + 1;
            aKernelTest.mStages[aIndex].mWindowRotations[3] = Random::Get() % 4095 + 1;
        }
        
        FourToadKernel aKernelReal({ 0, 0, { 0, 0, 0, 0 }},
                                   { 0, 0, { 0, 0, 0, 0 }},
                                   { 0, 0, { 0, 0, 0, 0 }},
                                   { 0, 0, { 0, 0, 0, 0 }}, aPacked);
        
        for (std::size_t aIndex=0; aIndex<4; aIndex++) {
            aKernelReal.mStages[aIndex].mRowA = aKernelTest.mStages[aIndex].mRowA;
            aKernelReal.mStages[aIndex].mRowB = aKernelTest.mStages[aIndex].mRowB;
            aKernelReal.mStages[aIndex].mWindowRotations[0] = aKernelTest.mStages[aIndex].mWindowRotations[0];
            aKernelReal.mStages[aIndex].mWindowRotations[1] = aKernelTest.mStages[aIndex].mWindowRotations[1];
            aKernelReal.mStages[aIndex].mWindowRotations[2] = aKernelTest.mStages[aIndex].mWindowRotations[2];
            aKernelReal.mStages[aIndex].mWindowRotations[3] = aKernelTest.mStages[aIndex].mWindowRotations[3];
        }
        
        aKernelTest.SealData(aBuffer, aWorker, aDestA, SOCCER_BLOCK_SIZE);
        aKernelReal.SealData(aBuffer, aWorker, aDestB, SOCCER_BLOCK_SIZE, nullptr);
        
        if (std::memcmp(aDestA, aDestB, SOCCER_BLOCK_SIZE) != 0) {
            XCTFail(@"Mock Toad Cipher Failed On Trial %zu.", aTrial);
            return;
        }
    }
}

@end
