#import <XCTest/XCTest.h>
#include "BitReverseKernel.hpp"
#include "CipherGauntlet.hpp"

@interface Battery_BitReverse : XCTestCase
@end

@implementation Battery_BitReverse

- (void)test_gauntlet_BitReverseCipher {
    
    static CipherGauntlet aGauntlet;

    for (std::size_t aTrial = 0U; aTrial < 4096U; ++aTrial) {
        BitReverseKernel aCipher{};

        if (!aGauntlet.RunCipher(&aCipher, "BitReverseKernel")) {
            XCTFail("[BitReverseKernel] gauntlet failed at trial %zu.", aTrial);
            return;
        }
    }
}

@end
