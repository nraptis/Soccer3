//
//  Test_CipherInsurance_Raven.m
//  ScrambleTests
//
//  Created by Icarus Brown on 12/20/26.
//

#import <Foundation/Foundation.h>
//
//  Test_CipherInsurance_Raven.m
//  ScrambleTests
//
//  Created by Icarus Brown on 12/20/26.
//

#import <XCTest/XCTest.h>
#include "Soccer3.hpp"
#include "Random.hpp"
#include "WorkSpaceTools.hpp"
#include "LaneTool.hpp"
#include "TwoRavenKernel.hpp"
#include "TwoRavenKernel.hpp"
#include "TwoRavenKernel.hpp"
#include "TwoRavenMock.hpp"

#include <cstdint>
#include <cstdio>
#include <iterator>
#include <vector>

@interface Test_CipherInsurance_Raven : XCTestCase

@end

@implementation Test_CipherInsurance_Raven

- (void)test_ManyTrialsRaven {
    
    std::uint8_t aDestA[SOCCER_BLOCK_SIZE];
    std::uint8_t aDestB[SOCCER_BLOCK_SIZE];
    std::uint8_t aWorker[SOCCER_BLOCK_SIZE];
    
    for (std::size_t aTrial = 0U; aTrial < 2048U; aTrial++) {
        
        std::uint64_t aBuffer64[SOCCER_BLOCK_SIZE / sizeof(std::uint64_t)];
        WorkSpaceTools::Fill64(aBuffer64, SOCCER_BLOCK_SIZE / sizeof(std::uint64_t));
        std::uint8_t *aBuffer = reinterpret_cast<std::uint8_t *>(aBuffer64);
        
        std::uint64_t aMaterial64[SOCCER_BLOCK_SIZE / sizeof(std::uint64_t)];
        WorkSpaceTools::Fill64(aMaterial64, SOCCER_BLOCK_SIZE / sizeof(std::uint64_t));
        std::uint8_t *aMaterial = reinterpret_cast<std::uint8_t *>(aMaterial64);
        
        std::uint8_t aBits[8];
        for (std::size_t aIndex=0; aIndex<8; aIndex++) {
            aBits[aIndex] = static_cast<std::uint8_t>(aIndex);
        }
        
        for (std::size_t aSwapIndex=0; aSwapIndex<16; aSwapIndex++) {
            std::size_t aIndexA = Random::Get(8);
            std::size_t aIndexB = Random::Get(8);
            std::swap(aBits[aIndexA], aBits[aIndexB]);
        }
        
        std::uint8_t aMaskA = (1 << aBits[0]) | (1 << aBits[1]);
        std::size_t aAmountA = Random::Get(SOCCER_BLOCK_SIZE);
        
        std::uint8_t aMaskB = (1 << aBits[2]) | (1 << aBits[3]);
        std::size_t aAmountB = Random::Get(SOCCER_BLOCK_SIZE);
        
        TwoRavenMock aKernelTest({aMaskA, aAmountA}, {aMaskB, aAmountB}, aMaterial);
        TwoRavenKernel aKernelReal({aMaskA, aAmountA}, {aMaskB, aAmountB}, aMaterial);
        
        aKernelTest.SealData(aBuffer, aWorker, aDestA, SOCCER_BLOCK_SIZE);
        aKernelReal.SealData(aBuffer, aWorker, aDestB, SOCCER_BLOCK_SIZE, nullptr);
        
        if (std::memcmp(aDestA, aDestB, SOCCER_BLOCK_SIZE) != 0) {
            XCTFail(@"Mock Raven Cipher Failed On Trial %zu.", aTrial);
            return;
        }
    }
}

@end
