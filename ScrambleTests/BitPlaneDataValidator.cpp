//
//  BitPlaneDataValidator.cpp
//  ScrambleTests
//
//  Created by Icarus Cley on 12/15/26.
//

#include "BitPlaneDataValidator.hpp"
#include <cstdio>
#include <cstdlib>

// NR-Verify 12.16.2026 - Looks Good Here
std::size_t BitPlaneDataValidator::SharedPairCount(const OrientedRow &pFirst, const OrientedRow &pSecond) {
    std::size_t aCount = 0U;
    for (const BitPlanePair &aFirst : pFirst.mPairs) {
        for (const BitPlanePair &aSecond : pSecond.mPairs) {
            const bool aEqualA = (aFirst.mBitA == aSecond.mBitA) && (aFirst.mBitB == aSecond.mBitB);
            const bool aEqualB = (aFirst.mBitA == aSecond.mBitB) && (aFirst.mBitB == aSecond.mBitA);
            if (aEqualA || aEqualB) {
                ++aCount;
                break;
            }
        }
    }
    return aCount;
}

// NR-Verify 12.16.2026 - Looks Good Here
bool BitPlaneDataValidator::LayerCount(const BitPlaneData &pData, EncryptionStrength pStrength) {
    std::size_t aExpected = 0U;
    
    if (pStrength == EncryptionStrength::kWeak) {
        aExpected = 2U;
    } else if (pStrength == EncryptionStrength::kStrong) {
        aExpected = 4U;
    } else {
        aExpected = 3U;
    }
    
    if (pData.mLayers.size() != aExpected) {
        std::fprintf(stderr, "Expected %zu layers, got %zu.\n", aExpected, pData.mLayers.size());
        return false;
    }
    return true;
}

// NR-Verify 12.16.2026 - Looks Good Here
bool BitPlaneDataValidator::ValidPairs(const BitPlaneData &pData) {
    
    for (std::size_t aLayerIndex = 0U; aLayerIndex < pData.mLayers.size(); ++aLayerIndex) {
        for (std::size_t aRowIndex = 0U; aRowIndex < 4U; aRowIndex++) {
            for (std::size_t aColumnIndex = 0U; aColumnIndex < 4U; aColumnIndex++) {
                
                const BitPlanePair &aPair = pData.mLayers[aLayerIndex][aRowIndex][aColumnIndex];
                
                if (aPair.mBitA > 7U || aPair.mBitB > 7U) {
                    std::fprintf(stderr, "Out of range bit\n");
                    return false;
                }
                
                if (aPair.mBitA == aPair.mBitB) {
                    std::fprintf(stderr, "Two of the same bit\n");
                    return false;
                }
                
            }
        }
    }
    return true;
}

// NR-Verify 12.16.2026 - Looks Good Here
bool BitPlaneDataValidator::NoAdjacentPairs(const BitPlaneData &pData) {
    for (std::size_t aLayerIndex = 0U; aLayerIndex < pData.mLayers.size(); ++aLayerIndex) {
        for (std::size_t aRow = 0U; aRow < 4U; ++aRow) {
            for (std::size_t aCol = 0U; aCol < 4U; ++aCol) {
                const BitPlanePair &aPair = pData.mLayers[aLayerIndex][aRow][aCol];
                const int aGap = std::abs(aPair.mBitA - aPair.mBitB);
                
                if (aGap <= 1) {
                    std::fprintf(stderr, "Bits %hhu and %hhu are too near.\n", aPair.mBitA, aPair.mBitB);
                    return false;
                } else if (aGap >= 7) {
                    std::fprintf(stderr, "Bits %hhu and %hhu are too near (wrapping case).\n", aPair.mBitA, aPair.mBitB);
                    return false;
                }
            }
        }
    }
    return true;
}

// NR-Verify 12.16.2026 - Looks Good Here
bool BitPlaneDataValidator::NoDuplicateRow(const BitPlaneData &pData) {
    for (std::size_t aLayerIndex = 0U; aLayerIndex < pData.mLayers.size(); aLayerIndex++) {
        for (std::size_t aRowIndexA = 0U; aRowIndexA < 4U; ++aRowIndexA) {
            const BitPlaneData::BitLine aBitsA = pData.RowBits(aLayerIndex, aRowIndexA);
            for (std::size_t aRowIndexB = aRowIndexA + 1U; aRowIndexB < 4U; aRowIndexB++) {
                
                const BitPlaneData::BitLine aBitsB = pData.RowBits(aLayerIndex, aRowIndexB);
                
                bool aEqual = true;
                for (std::size_t aBitIndex=0; aBitIndex<8; aBitIndex++) {
                    if (aBitsA[aBitIndex] != aBitsB[aBitIndex]) {
                        aEqual = false;
                        break;
                    }
                }
                
                if (aEqual == true) {
                    return false;
                }
            }
        }
    }
    return true;
}

// NR-Verify 12.16.2026 - Looks Good Here
bool BitPlaneDataValidator::NoDuplicateCol(const BitPlaneData &pData) {
    
    for (std::size_t aLayerIndex = 0U; aLayerIndex < pData.mLayers.size(); aLayerIndex++) {
    
        for (std::size_t aColIndexA = 0U; aColIndexA < 4U; ++aColIndexA) {
        
            const BitPlaneData::BitLine aBitsA = pData.ColumnBits(aLayerIndex, aColIndexA);
            for (std::size_t aColIndexB = aColIndexA + 1U; aColIndexB < 4U; aColIndexB++) {

                const BitPlaneData::BitLine aBitsB = pData.ColumnBits(aLayerIndex, aColIndexB);

                bool aEqual = true;
                for (std::size_t aBitIndex=0; aBitIndex<8; aBitIndex++) {
                    if (aBitsA[aBitIndex] != aBitsB[aBitIndex]) {
                        aEqual = false;
                        break;
                    }
                }

                if (aEqual == true) {
                    std::fprintf(stderr, "Layer %c columns %zu and %zu are identical.\n",
                                 static_cast<char>('A' + aLayerIndex), aColIndexA, aColIndexB);
                    return false;
                }
            }
        }
    }
    return true;
}

// NR-Verify 12.16.2026 - Looks Good Here
bool BitPlaneDataValidator::EachRowCoversAllBits(const BitPlaneData &pData) {
    
    for (std::size_t aLayerIndex = 0U; aLayerIndex < pData.mLayers.size(); aLayerIndex++) {
        for (std::size_t aRowIndex = 0U; aRowIndex < 4U; aRowIndex++) {
        
            const BitPlaneData::BitLine aBits = pData.RowBits(aLayerIndex, aRowIndex);
            
            std::size_t aCounts[8];
            for (std::size_t aIndex=0; aIndex<8; aIndex++) {
                aCounts[aIndex] = 0;
            }
            
            for (std::size_t aIndex=0; aIndex<8; aIndex++) {
                std::size_t aBitNumber = aBits[aIndex];
                if (aBitNumber > 7) {
                    std::fprintf(stderr, "Layer %c row %zu has out-of-range bit %zu.\n",
                                 static_cast<char>('A' + aLayerIndex), aRowIndex, aBitNumber);
                    return false;
                }
                aCounts[aBitNumber]++;
            }
            
            bool aAllOne = true;
            for (std::size_t aIndex=0; aIndex<8; aIndex++) {
                if (aCounts[aIndex] != 1) {
                    std::fprintf(stderr, "Layer %c row %zu contains bit %zu %zu times.\n",
                                 static_cast<char>('A' + aLayerIndex), aRowIndex, aIndex, aCounts[aIndex]);
                    aAllOne = false;
                    break;
                }
            }
            
            if (aAllOne == false) {
                return false;
            }
        }
    }
    return true;
}

// NR-Verify 12.16.2026 - Looks Good Here
bool BitPlaneDataValidator::EachColCoversAllBits(const BitPlaneData &pData) {

    for (std::size_t aLayerIndex = 0U; aLayerIndex < pData.mLayers.size(); aLayerIndex++) {
        for (std::size_t aColumnIndex = 0U; aColumnIndex < 4U; aColumnIndex++) {
            const BitPlaneData::BitLine aBits = pData.ColumnBits(aLayerIndex, aColumnIndex);

            std::size_t aCounts[8];
            for (std::size_t aIndex=0; aIndex<8; aIndex++) {
                aCounts[aIndex] = 0;
            }

            for (std::size_t aIndex=0; aIndex<8; aIndex++) {
                std::size_t aBitNumber = aBits[aIndex];
                if (aBitNumber > 7) {
                    std::fprintf(stderr, "Layer %c column %zu has out-of-range bit %zu.\n",
                                 static_cast<char>('A' + aLayerIndex), aColumnIndex, aBitNumber);
                    return false;
                }
                aCounts[aBitNumber]++;
            }

            bool aAllOne = true;
            for (std::size_t aIndex=0; aIndex<8; aIndex++) {
                if (aCounts[aIndex] != 1) {
                    std::fprintf(stderr, "Layer %c column %zu contains bit %zu %zu times.\n",
                                 static_cast<char>('A' + aLayerIndex), aColumnIndex, aIndex, aCounts[aIndex]);
                    aAllOne = false;
                    break;
                }
            }

            if (aAllOne == false) {
                return false;
            }
        }
    }
    return true;
}

// NR-Verify 12.16.2026 - Looks Good Here
bool BitPlaneDataValidator::NoRepeatedPlane(const BitPlaneData &pData) {
    
    for (std::size_t aLayerIndexA = 0U; aLayerIndexA < pData.mLayers.size(); aLayerIndexA++) {
        for (std::size_t aLayerIndexB = aLayerIndexA + 1U; aLayerIndexB < pData.mLayers.size(); aLayerIndexB++) {
            if (pData.SameFarmEntry(aLayerIndexA, aLayerIndexB)) {
                std::fprintf(stderr, "Layers %c and %c reuse the same farm entry.\n",
                             static_cast<char>('A' + aLayerIndexA), static_cast<char>('A' + aLayerIndexB));
                return false;
            }
        }
    }
    
    return true;
}

bool BitPlaneDataValidator::IsDynamicRowSeparationLegit(const BitPlaneData &pData) {
    
    enum : std::size_t { A, B, C, D };
    
    if (pData.mLayers.size() < 2U || pData.mLayers.size() > 4U) {
        std::fprintf(stderr, "Row separation requires 2 to 4 layers, got %zu.\n", pData.mLayers.size());
        return false;
    }

    // Each boundary flips the earlier layer. Two flips cancel.
    // Compare each row in the earlier layer with every row in the later layer.
    for (std::size_t aRowIndexA = 0U; aRowIndexA < 4U; aRowIndexA++) {
        for (std::size_t aRowIndexB = 0U; aRowIndexB < 4U; aRowIndexB++) {

            // At B, A has crossed one boundary.
            const OrientedRow aFlippedA = pData.GetRow(A, aRowIndexA, true);
            const OrientedRow aRowB = pData.GetRow(B, aRowIndexB, false);
            if (SharedPairCount(aFlippedA, aRowB) > 1U) {
                std::fprintf(stderr, "Flipped A row %zu and B row %zu share more than 1 pair.\n",
                             aRowIndexA, aRowIndexB);
                return false;
            }

            // At C, A has crossed two boundaries and B has crossed one.
            if (pData.mLayers.size() >= 3U) {
                const OrientedRow aUnflippedA = pData.GetRow(A, aRowIndexA, false);
                const OrientedRow aFlippedB = pData.GetRow(B, aRowIndexA, true);
                const OrientedRow aRowC = pData.GetRow(C, aRowIndexB, false);
                if (SharedPairCount(aUnflippedA, aRowC) > 2U) {
                    std::fprintf(stderr, "Unflipped A row %zu and C row %zu share more than 2 pairs.\n",
                                 aRowIndexA, aRowIndexB);
                    return false;
                }
                if (SharedPairCount(aFlippedB, aRowC) > 2U) {
                    std::fprintf(stderr, "Flipped B row %zu and C row %zu share more than 2 pairs.\n",
                                 aRowIndexA, aRowIndexB);
                    return false;
                }
            }

            // At D, A has crossed three boundaries, B two and C one.
            if (pData.mLayers.size() == 4U) {
                const OrientedRow aUnflippedB = pData.GetRow(B, aRowIndexA, false);
                const OrientedRow aFlippedC = pData.GetRow(C, aRowIndexA, true);
                const OrientedRow aRowD = pData.GetRow(D, aRowIndexB, false);
                if (SharedPairCount(aFlippedA, aRowD) > 2U) {
                    std::fprintf(stderr, "Flipped A row %zu and D row %zu share more than 2 pairs.\n",
                                 aRowIndexA, aRowIndexB);
                    return false;
                }
                if (SharedPairCount(aUnflippedB, aRowD) > 2U) {
                    std::fprintf(stderr, "Unflipped B row %zu and D row %zu share more than 2 pairs.\n",
                                 aRowIndexA, aRowIndexB);
                    return false;
                }
                if (SharedPairCount(aFlippedC, aRowD) > 2U) {
                    std::fprintf(stderr, "Flipped C row %zu and D row %zu share more than 2 pairs.\n",
                                 aRowIndexA, aRowIndexB);
                    return false;
                }
            }
        }
    }
    return true;
}

bool BitPlaneDataValidator::Validate(const BitPlaneData &pData, EncryptionStrength pStrength) {
    if (!LayerCount(pData, pStrength)) {
        return false;
    }
    if (!ValidPairs(pData)) {
        return false;
    }
    if (!NoAdjacentPairs(pData)) {
        return false;
    }
    if (!NoDuplicateRow(pData)) {
        return false;
    }
    if (!NoDuplicateCol(pData)) {
        return false;
    }
    if (!EachRowCoversAllBits(pData)) {
        return false;
    }
    if (!EachColCoversAllBits(pData)) {
        return false;
    }
    if (!NoRepeatedPlane(pData)) {
        return false;
    }
    return IsDynamicRowSeparationLegit(pData);
}
