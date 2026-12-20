//
//  E2E_C2_Shuffle_Dense.m
//  ScrambleTests
//
//  Created by Icarus Clay on 12/11/26.
//

#import <XCTest/XCTest.h>
#include "Soccer3.hpp"
#include "ShuffleLayout2.hpp"
#include <initializer_list>

namespace {
using Layout = ShuffleLayout2;

// ChatGPT: Check the four half-open dense byte ranges from the engine layout.
bool IsDenseRange(std::size_t pByteIndex) {
    for (std::size_t aStart : {Layout::kDenseStartA, Layout::kDenseStartB,
                               Layout::kDenseStartC, Layout::kDenseStartD}) {
        if (pByteIndex >= aStart && pByteIndex - aStart < Layout::kDenseLength) {
            return true;
        }
    }
    return false;
}
}

@interface E2E_C2_Shuffle_Dense : XCTestCase

@end

@implementation E2E_C2_Shuffle_Dense

- (void)test_Shuffle_Dense {
    
    for (auto &aRound : Soccer3::mSchemeSeedData.mRounds) {
        aRound.mPlaneSelectWord = 0;
        aRound.mPlaneRowWord = 0;
        aRound.mPlaneColumnWord = 0;
        for (auto &aSlice : aRound.mSlices) {
            for (auto &aWord : aSlice.mFreeRotationOffsetWords) {
                aWord = 0;
            }
            for (auto &aWord : aSlice.mRotationMaskShuffleWords) {
                aWord = 0;
            }
        }
    }
    
    // ChatGPT: Identify the seed field if the zero baseline is invalid.
    for (auto &aRound : Soccer3::mSchemeSeedData.mRounds) {
        if (aRound.mPlaneSelectWord != 0) {
            XCTFail(@"Shuffle_Dense after resetting the seed data: expected mPlaneSelectWord to be zero, got 0x%llX.",
                static_cast<unsigned long long>(aRound.mPlaneSelectWord));
            return;
        }
        if (aRound.mPlaneRowWord != 0) {
            XCTFail(@"Shuffle_Dense after resetting the seed data: expected mPlaneRowWord to be zero, got 0x%llX.",
                static_cast<unsigned long long>(aRound.mPlaneRowWord));
            return;
        }
        if (aRound.mPlaneColumnWord != 0) {
            XCTFail(@"Shuffle_Dense after resetting the seed data: expected mPlaneColumnWord to be zero, got 0x%llX.",
                static_cast<unsigned long long>(aRound.mPlaneColumnWord));
            return;
        }
        for (auto &aSlice : aRound.mSlices) {
            for (auto aWord : aSlice.mFreeRotationOffsetWords) {
                if (aWord != 0) {
                    XCTFail(@"Shuffle_Dense after resetting the seed data: expected mFreeRotationOffsetWords entry to be zero, got 0x%llX.",
                    static_cast<unsigned long long>(aWord));
                    return;
                }
            }
            for (auto aWord : aSlice.mRotationMaskShuffleWords) {
                if (aWord != 0) {
                    XCTFail(@"Shuffle_Dense after resetting the seed data: expected mRotationMaskShuffleWords entry to be zero, got 0x%llX.",
                    static_cast<unsigned long long>(aWord));
                    return;
                }
            }
        }
    }
    
    // ChatGPT: Initialize every byte so the outside-only case has zero dense input.
    for (std::size_t aByteIndex = 0; aByteIndex < S_BLOCK; aByteIndex++) {
        Soccer3::mRandom[aByteIndex] = IsDenseRange(aByteIndex) ? 0x00 : 0xDD;
    }
    Soccer3::Shuffle_Dense(Layout::kDenseStartA);
    Soccer3::Shuffle_Dense(Layout::kDenseStartB);
    Soccer3::Shuffle_Dense(Layout::kDenseStartC);
    Soccer3::Shuffle_Dense(Layout::kDenseStartD);
    
    // ChatGPT: Report which seed field changed with nonzero bytes outside the dense ranges.
    for (auto &aRound : Soccer3::mSchemeSeedData.mRounds) {
        if (aRound.mPlaneSelectWord != 0) {
            XCTFail(@"Shuffle_Dense after shuffling with nonzero bytes outside the dense ranges: expected mPlaneSelectWord to be zero, got 0x%llX.",
                static_cast<unsigned long long>(aRound.mPlaneSelectWord));
            return;
        }
        if (aRound.mPlaneRowWord != 0) {
            XCTFail(@"Shuffle_Dense after shuffling with nonzero bytes outside the dense ranges: expected mPlaneRowWord to be zero, got 0x%llX.",
                static_cast<unsigned long long>(aRound.mPlaneRowWord));
            return;
        }
        if (aRound.mPlaneColumnWord != 0) {
            XCTFail(@"Shuffle_Dense after shuffling with nonzero bytes outside the dense ranges: expected mPlaneColumnWord to be zero, got 0x%llX.",
                static_cast<unsigned long long>(aRound.mPlaneColumnWord));
            return;
        }
        for (auto &aSlice : aRound.mSlices) {
            for (auto aWord : aSlice.mFreeRotationOffsetWords) {
                if (aWord != 0) {
                    XCTFail(@"Shuffle_Dense after shuffling with nonzero bytes outside the dense ranges: expected mFreeRotationOffsetWords entry to be zero, got 0x%llX.",
                    static_cast<unsigned long long>(aWord));
                    return;
                }
            }
            for (auto aWord : aSlice.mRotationMaskShuffleWords) {
                if (aWord != 0) {
                    XCTFail(@"Shuffle_Dense after shuffling with nonzero bytes outside the dense ranges: expected mRotationMaskShuffleWords entry to be zero, got 0x%llX.",
                    static_cast<unsigned long long>(aWord));
                    return;
                }
            }
        }
    }
    
    for (std::size_t aByteIndex=0; aByteIndex<S_BLOCK; aByteIndex++) {
        if (IsDenseRange(aByteIndex) == true) {
            Soccer3::mRandom[aByteIndex] = 0xDD;
        } else {
            Soccer3::mRandom[aByteIndex] = 0x00;
        }
    }
    
    Soccer3::Shuffle_Dense(Layout::kDenseStartA);
    Soccer3::Shuffle_Dense(Layout::kDenseStartB);
    Soccer3::Shuffle_Dense(Layout::kDenseStartC);
    Soccer3::Shuffle_Dense(Layout::kDenseStartD);

    // ChatGPT: Report which seed field stayed zero with nonzero dense bytes.
    for (auto &aRound : Soccer3::mSchemeSeedData.mRounds) {
        if (aRound.mPlaneSelectWord == 0) {
            XCTFail(@"Shuffle_Dense with nonzero dense bytes: mPlaneSelectWord stayed zero.");
            return;
        }
        if (aRound.mPlaneRowWord == 0) {
            XCTFail(@"Shuffle_Dense with nonzero dense bytes: mPlaneRowWord stayed zero.");
            return;
        }
        if (aRound.mPlaneColumnWord == 0) {
            XCTFail(@"Shuffle_Dense with nonzero dense bytes: mPlaneColumnWord stayed zero.");
            return;
        }
        for (auto &aSlice : aRound.mSlices) {
            for (auto aWord : aSlice.mFreeRotationOffsetWords) {
                if (aWord == 0) {
                    XCTFail(@"Shuffle_Dense with nonzero dense bytes: mFreeRotationOffsetWords entry stayed zero.");
                    return;
                }
            }
            for (auto aWord : aSlice.mRotationMaskShuffleWords) {
                if (aWord == 0) {
                    XCTFail(@"Shuffle_Dense with nonzero dense bytes: mRotationMaskShuffleWords entry stayed zero.");
                    return;
                }
            }
        }
    }
    
    
}

@end
