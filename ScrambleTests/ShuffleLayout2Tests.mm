//
//  ShuffleLayout2Tests.m
//  ScrambleTests
//
//  Created by Icarus Black on 12/3/26.
//

#import <XCTest/XCTest.h>
#include "ShuffleLayout2.hpp"
#include <cstdio>
#include <limits>
#include <string>
#include <vector>

@interface ShuffleLayout2Tests : XCTestCase

@end

@implementation ShuffleLayout2Tests



bool RangeLegal(std::size_t pStart, std::size_t pLength) {
    if (pLength == 0U) {
        return false;
    }
    if (pStart >= S_BLOCK) {
        return false;
    }

    const std::size_t aBytesRemaining = S_BLOCK - pStart;
    if (pLength > aBytesRemaining) {
        return false;
    }
    return true;
}

bool RangesOverlap(std::size_t pStartA, std::size_t pLengthA, std::size_t pStartB, std::size_t pLengthB) {
    if (!RangeLegal(pStartA, pLengthA)) {
        return false;
    }
    if (!RangeLegal(pStartB, pLengthB)) {
        return false;
    }

    const std::size_t aLastByteA = pStartA + pLengthA - 1U;
    const std::size_t aLastByteB = pStartB + pLengthB - 1U;

    if (pStartA >= pStartB && pStartA <= aLastByteB) {
        return true;
    }
    if (pStartB >= pStartA && pStartB <= aLastByteA) {
        return true;
    }
    return false;
}

bool RangeContained(std::size_t pStartA, std::size_t pLengthA, std::size_t pStartB, std::size_t pLengthB) {
    if (!RangeLegal(pStartA, pLengthA)) {
        return false;
    }
    if (!RangeLegal(pStartB, pLengthB)) {
        return false;
    }

    // A is fully contained within B.
    if (pStartA < pStartB) {
        return false;
    }
    const std::size_t aLastByteA = pStartA + pLengthA - 1U;
    const std::size_t aLastByteB = pStartB + pLengthB - 1U;
    
    if (aLastByteA > aLastByteB) {
        return false;
    }
    
    return true;
}

struct RangeItem {
    std::string mName;
    std::size_t mStart = 0;
    std::size_t mLength = 0;

    NSString *Description() const {
        if (mLength == 0U) {
            return [NSString stringWithFormat:@"%s (start %zu, length 0)", mName.c_str(), mStart];
        }
        if (mLength - 1U > std::numeric_limits<std::size_t>::max() - mStart) {
            return [NSString stringWithFormat:@"%s (start %zu, length %zu, last byte overflows size_t)",
                                              mName.c_str(), mStart, mLength];
        }
        const std::size_t aLastByte = mStart + (mLength - 1U);
        return [NSString stringWithFormat:@"%s [%zu to %zu] (length %zu)", mName.c_str(), mStart, aLastByte, mLength];
    }
};

static void Append(std::vector<RangeItem> *pDestination, const std::vector<RangeItem> &pItems) {
    pDestination->insert(pDestination->end(), pItems.begin(), pItems.end());
}

static void Append(std::vector<RangeItem> *pDestination, const RangeItem &pItem) {
    pDestination->push_back(pItem);
}

- (void)test_ranges_main {

    std::vector<RangeItem> aMaterials;
    aMaterials.push_back(RangeItem("material a", ShuffleLayout2::kMaterialsStartA, ShuffleLayout2::kMaterialsLengthA));
    aMaterials.push_back(RangeItem("material b", ShuffleLayout2::kMaterialsStartB, ShuffleLayout2::kMaterialsLengthB));
    aMaterials.push_back(RangeItem("material c", ShuffleLayout2::kMaterialsStartC, ShuffleLayout2::kMaterialsLengthC));

    std::vector<RangeItem> aExpanders;
    aExpanders.push_back(RangeItem("expander a", ShuffleLayout2::kExpandersStartA, ShuffleLayout2::kExpandersLengthA));
    aExpanders.push_back(RangeItem("expander b", ShuffleLayout2::kExpandersStartB, ShuffleLayout2::kExpandersLengthB));
    aExpanders.push_back(RangeItem("expander c", ShuffleLayout2::kExpandersStartC, ShuffleLayout2::kExpandersLengthC));

    std::vector<RangeItem> aWorkSpaces;
    aWorkSpaces.push_back(RangeItem("workspace a", ShuffleLayout2::kWorkSpacesStartA, ShuffleLayout2::kWorkSpacesLengthA));
    aWorkSpaces.push_back(RangeItem("workspace b", ShuffleLayout2::kWorkSpacesStartB, ShuffleLayout2::kWorkSpacesLengthB));
    aWorkSpaces.push_back(RangeItem("workspace c", ShuffleLayout2::kWorkSpacesStartC, ShuffleLayout2::kWorkSpacesLengthC));

    std::vector<RangeItem> aDenses;
    aDenses.push_back(RangeItem("dense a", ShuffleLayout2::kDenseStartA, ShuffleLayout2::kDenseLengthA));
    aDenses.push_back(RangeItem("dense b", ShuffleLayout2::kDenseStartB, ShuffleLayout2::kDenseLengthB));
    aDenses.push_back(RangeItem("dense c", ShuffleLayout2::kDenseStartC, ShuffleLayout2::kDenseLengthC));
    aDenses.push_back(RangeItem("dense d", ShuffleLayout2::kDenseStartD, ShuffleLayout2::kDenseLengthD));
    
    std::vector<RangeItem> aWindows;
    aWindows.push_back(RangeItem("window a", ShuffleLayout2::kWindowStartA, ShuffleLayout2::kWindowLengthA));
    aWindows.push_back(RangeItem("window b", ShuffleLayout2::kWindowStartB, ShuffleLayout2::kWindowLengthB));
    
    std::vector<RangeItem> aInternals;
    aInternals.push_back(RangeItem("internal a", ShuffleLayout2::kInternalStartA, ShuffleLayout2::kInternalLengthA));
    aInternals.push_back(RangeItem("internal b", ShuffleLayout2::kInternalStartB, ShuffleLayout2::kInternalLengthB));
    aInternals.push_back(RangeItem("internal c", ShuffleLayout2::kInternalStartC, ShuffleLayout2::kInternalLengthC));
    
    std::vector<RangeItem> aSources;
    aSources.push_back(RangeItem("source a", ShuffleLayout2::kSourcesStartA, ShuffleLayout2::kSourcesLengthA));
    aSources.push_back(RangeItem("source b", ShuffleLayout2::kSourcesStartB, ShuffleLayout2::kSourcesLengthB));
    aSources.push_back(RangeItem("source c", ShuffleLayout2::kSourcesStartC, ShuffleLayout2::kSourcesLengthC));

    std::vector<RangeItem> aCrosses;
    aCrosses.push_back(RangeItem("cross a", ShuffleLayout2::kCrossStartA, ShuffleLayout2::kCrossLengthA));
    aCrosses.push_back(RangeItem("cross b", ShuffleLayout2::kCrossStartB, ShuffleLayout2::kCrossLengthB));
    aCrosses.push_back(RangeItem("cross c", ShuffleLayout2::kCrossStartC, ShuffleLayout2::kCrossLengthC));

    std::vector<RangeItem> aPrimary;
    Append(&aPrimary, aWindows);
    Append(&aPrimary, aDenses);
    Append(&aPrimary, aMaterials);
    Append(&aPrimary, aSources);
    Append(&aPrimary, aExpanders);
    Append(&aPrimary, aWorkSpaces);
    Append(&aPrimary, aCrosses);

    for (std::size_t aIndexA = 0U; aIndexA < aPrimary.size(); ++aIndexA) {
        const RangeItem &aRangeA = aPrimary[aIndexA];
        for (std::size_t aIndexB = aIndexA + 1U; aIndexB < aPrimary.size(); ++aIndexB) {
            const RangeItem &aRangeB = aPrimary[aIndexB];
            if (RangesOverlap(aRangeA.mStart, aRangeA.mLength, aRangeB.mStart, aRangeB.mLength)) {
                XCTFail(@"test_ranges_main: %@ overlaps %@", aRangeA.Description(), aRangeB.Description());
                return;
            }
        }
    }
    
    std::vector<RangeItem> aInternalMembersA;
    Append(&aInternalMembersA, aMaterials[0]);
    Append(&aInternalMembersA, aSources[0]);
    Append(&aInternalMembersA, aExpanders[0]);
    Append(&aInternalMembersA, aWorkSpaces[0]);
    Append(&aInternalMembersA, aCrosses[0]);

    std::vector<RangeItem> aInternalMembersB;
    Append(&aInternalMembersB, aMaterials[1]);
    Append(&aInternalMembersB, aSources[1]);
    Append(&aInternalMembersB, aExpanders[1]);
    Append(&aInternalMembersB, aWorkSpaces[1]);
    Append(&aInternalMembersB, aCrosses[1]);

    std::vector<RangeItem> aInternalMembersC;
    Append(&aInternalMembersC, aMaterials[2]);
    Append(&aInternalMembersC, aSources[2]);
    Append(&aInternalMembersC, aExpanders[2]);
    Append(&aInternalMembersC, aWorkSpaces[2]);
    Append(&aInternalMembersC, aCrosses[2]);

    std::vector<RangeItem> aEarlyMaterials;
    aEarlyMaterials.push_back(RangeItem("early material a", ShuffleLayout2::kEarlyMaterialStartA, ShuffleLayout2::kEarlyMaterialLengthA));
    aEarlyMaterials.push_back(RangeItem("early material b", ShuffleLayout2::kEarlyMaterialStartB, ShuffleLayout2::kEarlyMaterialLengthB));
    aEarlyMaterials.push_back(RangeItem("early material c", ShuffleLayout2::kEarlyMaterialStartC, ShuffleLayout2::kEarlyMaterialLengthC));
    aEarlyMaterials.push_back(RangeItem("early material d", ShuffleLayout2::kEarlyMaterialStartD, ShuffleLayout2::kEarlyMaterialLengthD));
    aEarlyMaterials.push_back(RangeItem("early material e", ShuffleLayout2::kEarlyMaterialStartE, ShuffleLayout2::kEarlyMaterialLengthE));
    aEarlyMaterials.push_back(RangeItem("early material f", ShuffleLayout2::kEarlyMaterialStartF, ShuffleLayout2::kEarlyMaterialLengthF));
    aEarlyMaterials.push_back(RangeItem("early material g", ShuffleLayout2::kEarlyMaterialStartG, ShuffleLayout2::kEarlyMaterialLengthG));
    aEarlyMaterials.push_back(RangeItem("early material h", ShuffleLayout2::kEarlyMaterialStartH, ShuffleLayout2::kEarlyMaterialLengthH));

    std::vector<RangeItem> aEarlyExpanders;
    aEarlyExpanders.push_back(RangeItem("early expander a", ShuffleLayout2::kEarlyExpanderStartA, ShuffleLayout2::kEarlyExpanderLengthA));
    aEarlyExpanders.push_back(RangeItem("early expander b", ShuffleLayout2::kEarlyExpanderStartB, ShuffleLayout2::kEarlyExpanderLengthB));
    aEarlyExpanders.push_back(RangeItem("early expander c", ShuffleLayout2::kEarlyExpanderStartC, ShuffleLayout2::kEarlyExpanderLengthC));
    aEarlyExpanders.push_back(RangeItem("early expander d", ShuffleLayout2::kEarlyExpanderStartD, ShuffleLayout2::kEarlyExpanderLengthD));
    aEarlyExpanders.push_back(RangeItem("early expander e", ShuffleLayout2::kEarlyExpanderStartE, ShuffleLayout2::kEarlyExpanderLengthE));
    aEarlyExpanders.push_back(RangeItem("early expander f", ShuffleLayout2::kEarlyExpanderStartF, ShuffleLayout2::kEarlyExpanderLengthF));
    aEarlyExpanders.push_back(RangeItem("early expander g", ShuffleLayout2::kEarlyExpanderStartG, ShuffleLayout2::kEarlyExpanderLengthG));
    aEarlyExpanders.push_back(RangeItem("early expander h", ShuffleLayout2::kEarlyExpanderStartH, ShuffleLayout2::kEarlyExpanderLengthH));

    std::vector<RangeItem> aEarlyWorkSpaces;
    aEarlyWorkSpaces.push_back(RangeItem("early workspace a", ShuffleLayout2::kEarlyWorkSpaceStartA, ShuffleLayout2::kEarlyWorkSpaceLengthA));
    aEarlyWorkSpaces.push_back(RangeItem("early workspace b", ShuffleLayout2::kEarlyWorkSpaceStartB, ShuffleLayout2::kEarlyWorkSpaceLengthB));
    aEarlyWorkSpaces.push_back(RangeItem("early workspace c", ShuffleLayout2::kEarlyWorkSpaceStartC, ShuffleLayout2::kEarlyWorkSpaceLengthC));
    aEarlyWorkSpaces.push_back(RangeItem("early workspace d", ShuffleLayout2::kEarlyWorkSpaceStartD, ShuffleLayout2::kEarlyWorkSpaceLengthD));
    aEarlyWorkSpaces.push_back(RangeItem("early workspace e", ShuffleLayout2::kEarlyWorkSpaceStartE, ShuffleLayout2::kEarlyWorkSpaceLengthE));
    aEarlyWorkSpaces.push_back(RangeItem("early workspace f", ShuffleLayout2::kEarlyWorkSpaceStartF, ShuffleLayout2::kEarlyWorkSpaceLengthF));
    aEarlyWorkSpaces.push_back(RangeItem("early workspace g", ShuffleLayout2::kEarlyWorkSpaceStartG, ShuffleLayout2::kEarlyWorkSpaceLengthG));
    aEarlyWorkSpaces.push_back(RangeItem("early workspace h", ShuffleLayout2::kEarlyWorkSpaceStartH, ShuffleLayout2::kEarlyWorkSpaceLengthH));

    // Window A contains early passes A through D.
    std::vector<RangeItem> aEarlyMembersA;
    Append(&aEarlyMembersA, aEarlyExpanders[0]);
    Append(&aEarlyMembersA, aEarlyMaterials[0]);
    Append(&aEarlyMembersA, aEarlyWorkSpaces[0]);

    Append(&aEarlyMembersA, aEarlyExpanders[1]);
    Append(&aEarlyMembersA, aEarlyMaterials[1]);
    Append(&aEarlyMembersA, aEarlyWorkSpaces[1]);

    Append(&aEarlyMembersA, aEarlyExpanders[2]);
    Append(&aEarlyMembersA, aEarlyMaterials[2]);
    Append(&aEarlyMembersA, aEarlyWorkSpaces[2]);

    Append(&aEarlyMembersA, aEarlyExpanders[3]);
    Append(&aEarlyMembersA, aEarlyMaterials[3]);
    Append(&aEarlyMembersA, aEarlyWorkSpaces[3]);

    // Window B contains early passes E through H.
    std::vector<RangeItem> aEarlyMembersB;
    Append(&aEarlyMembersB, aEarlyExpanders[4]);
    Append(&aEarlyMembersB, aEarlyMaterials[4]);
    Append(&aEarlyMembersB, aEarlyWorkSpaces[4]);

    Append(&aEarlyMembersB, aEarlyExpanders[5]);
    Append(&aEarlyMembersB, aEarlyMaterials[5]);
    Append(&aEarlyMembersB, aEarlyWorkSpaces[5]);

    Append(&aEarlyMembersB, aEarlyExpanders[6]);
    Append(&aEarlyMembersB, aEarlyMaterials[6]);
    Append(&aEarlyMembersB, aEarlyWorkSpaces[6]);

    Append(&aEarlyMembersB, aEarlyExpanders[7]);
    Append(&aEarlyMembersB, aEarlyMaterials[7]);
    Append(&aEarlyMembersB, aEarlyWorkSpaces[7]);
    
    std::vector<RangeItem> aSecondary;
    Append(&aSecondary, aCrosses);
    Append(&aSecondary, aEarlyMembersA);
    Append(&aSecondary, aEarlyMembersB);

    for (std::size_t aIndexA = 0U; aIndexA < aSecondary.size(); ++aIndexA) {
        const RangeItem &aRangeA = aSecondary[aIndexA];
        for (std::size_t aIndexB = aIndexA + 1U; aIndexB < aSecondary.size(); ++aIndexB) {
            const RangeItem &aRangeB = aSecondary[aIndexB];
            if (RangesOverlap(aRangeA.mStart, aRangeA.mLength, aRangeB.mStart, aRangeB.mLength)) {
                XCTFail(@"test_ranges_secondary: %@ overlaps %@", aRangeA.Description(), aRangeB.Description());
                return;
            }
        }
    }

    for (std::size_t aIndexA = 0U; aIndexA < aEarlyMembersA.size(); ++aIndexA) {
        const RangeItem &aRangeA = aEarlyMembersA[aIndexA];
        for (std::size_t aIndexB = aIndexA + 1U; aIndexB < aCrosses.size(); ++aIndexB) {
            const RangeItem &aRangeB = aCrosses[aIndexB];
            if (RangesOverlap(aRangeA.mStart, aRangeA.mLength, aRangeB.mStart, aRangeB.mLength)) {
                XCTFail(@"test_ranges_cross_a: %@ overlaps %@", aRangeA.Description(), aRangeB.Description());
                return;
            }
        }
    }
    
    for (std::size_t aIndexA = 0U; aIndexA < aEarlyMembersB.size(); ++aIndexA) {
        const RangeItem &aRangeA = aEarlyMembersB[aIndexA];
        for (std::size_t aIndexB = aIndexA + 1U; aIndexB < aCrosses.size(); ++aIndexB) {
            const RangeItem &aRangeB = aCrosses[aIndexB];
            if (RangesOverlap(aRangeA.mStart, aRangeA.mLength, aRangeB.mStart, aRangeB.mLength)) {
                XCTFail(@"test_ranges_cross_a: %@ overlaps %@", aRangeA.Description(), aRangeB.Description());
                return;
            }
        }
    }
    
}

@end
