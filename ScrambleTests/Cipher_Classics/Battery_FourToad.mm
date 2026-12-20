//
//  Battery_FourToad.m
//  ScrambleTests
//
//  Created by Icarus Brown on 12/20/26.
//

#import <XCTest/XCTest.h>
#include "FourToadKernel.hpp"
#include "CipherGauntlet.hpp"
#include "Random.hpp"

@interface Battery_FourToad : XCTestCase
@end

@implementation Battery_FourToad

- (void)test_gauntlet_Toad {
    
    static CipherGauntlet aGauntlet;

    for (std::size_t aTrial = 0U; aTrial < 4096U; ++aTrial) {
        
        FourToadKernel aKernel({ 0, 0, { 0, 0, 0, 0 }},
                                 { 0, 0, { 0, 0, 0, 0 }},
                                 { 0, 0, { 0, 0, 0, 0 }},
                                 { 0, 0, { 0, 0, 0, 0 }}, nullptr);
    
        for (std::size_t aIndex=0; aIndex<4; aIndex++) {
            while (true) {
                aKernel.mStages[aIndex].mRowA = Random::Get() % 8;
                aKernel.mStages[aIndex].mRowB = Random::Get() % 8;
                if (aKernel.mStages[aIndex].mRowA != aKernel.mStages[aIndex].mRowB) {
                    break;
                }
            }
            aKernel.mStages[aIndex].mWindowRotations[0] = Random::Get() % 4095 + 1;
            aKernel.mStages[aIndex].mWindowRotations[1] = Random::Get() % 4095 + 1;
            aKernel.mStages[aIndex].mWindowRotations[2] = Random::Get() % 4095 + 1;
            aKernel.mStages[aIndex].mWindowRotations[3] = Random::Get() % 4095 + 1;
        }

        if (!aGauntlet.RunCipher(&aKernel, "FourToadKernel")) {
            XCTFail("[FourToadKernel] gauntlet failed at trial %zu.", aTrial);
            return;
        }
    }
}

@end
