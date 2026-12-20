//
//  Test_CipherInsurance_BitReverse.m
//  ScrambleTests
//
//  Created by Icarus Brown on 12/20/26.
//

#import <Foundation/Foundation.h>

//
//  Test_CipherInsurance_Crow.m
//  ScrambleTests
//
//  Created by Icarus Brown on 12/20/26.
//

#import <XCTest/XCTest.h>
#include "Soccer3.hpp"
#include "Random.hpp"
#include "WorkSpaceTools.hpp"
#include "LaneTool.hpp"
#include "BitReverseKernel.hpp"
#include "BitReverseKernel.hpp"
#include "TwoRavenKernel.hpp"
#include "BitReverseMock.hpp"

#include <cstdint>
#include <cstdio>
#include <iterator>
#include <vector>

@interface Test_CipherInsurance_Crow : XCTestCase

@end

@implementation Test_CipherInsurance_Crow

- (void)test_ManyTrialsCrow {
    
    std::uint8_t aDestA[SOCCER_BLOCK_SIZE];
    std::uint8_t aDestB[SOCCER_BLOCK_SIZE];
    std::uint8_t aWorker[SOCCER_BLOCK_SIZE];
    
    for (std::size_t aTrial = 0U; aTrial < 2048U; aTrial++) {
        
        std::uint64_t aBuffer64[SOCCER_BLOCK_SIZE / sizeof(std::uint64_t)];
        WorkSpaceTools::Fill64(aBuffer64, SOCCER_BLOCK_SIZE / sizeof(std::uint64_t));
        
        std::uint8_t *aBuffer = reinterpret_cast<std::uint8_t *>(aBuffer64);
        
        BitReverseMock aKernelTest;
        BitReverseKernel aKernelReal;
        
        aKernelTest.SealData(aBuffer, aWorker, aDestA, SOCCER_BLOCK_SIZE);
        aKernelReal.SealData(aBuffer, aWorker, aDestB, SOCCER_BLOCK_SIZE, nullptr);
        
        if (std::memcmp(aDestA, aDestB, SOCCER_BLOCK_SIZE) != 0) {
            XCTFail(@"Mock Bit Reverse Cipher Failed On Trial %zu.", aTrial);
            return;
        }
    }
}

@end
