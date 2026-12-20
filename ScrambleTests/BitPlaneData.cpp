//
//  BitPlaneData.cpp
//  ScrambleTests
//
//  Created by Icarus Cley on 12/15/26.
//

#include "BitPlaneData.hpp"
#include "Soccer3.hpp"
#include <utility>

// NR-Verify 12.16.2026 - Looks Good Here
BitPlaneData::OrientedRow BitPlaneData::GetRow(std::size_t pLayer, std::size_t pRow, bool pFlipped) const {
    OrientedRow aResult{pLayer, pRow, pFlipped, mLayers.at(pLayer).at(pRow)};
    if (pFlipped) {
        for (BitPlanePair &aPair : aResult.mPairs) {
            aPair.mBitA = static_cast<std::uint8_t>(7U - aPair.mBitA);
            aPair.mBitB = static_cast<std::uint8_t>(7U - aPair.mBitB);
            if (aPair.mBitA > aPair.mBitB) {
                std::swap(aPair.mBitA, aPair.mBitB);
            }
        }
    }
    return aResult;
}

// NR-Verify 12.15.2026 - Looks Good Here
BitPlaneData BitPlaneData::Capture(EncryptionStrength pStrength) {
    BitPlaneData aResult;
    std::size_t aRoundCount = Vault::RoundCountForStrength(pStrength);
    aResult.mLayers.clear();

    for (std::size_t aRoundIndex = 0U; aRoundIndex < aRoundCount; aRoundIndex++) {
        PairGrid aLayer{};
        const BitPlane &aPlane = Soccer3::mSchemeCipherData.mRounds[aRoundIndex].mBitPlane;
        for (std::size_t aRow = 0U; aRow < 4U; ++aRow) {
            for (std::size_t aCol = 0U; aCol < 4U; ++aCol) {
                aLayer[aRow][aCol] = aPlane.mColumns[aCol].mPairs[aRow];
            }
        }
        aResult.mLayers.push_back(aLayer);
    }
    return aResult;
}

// NR-Verify 12.16.2026 - Looks Good Here
BitPlaneData::BitLine BitPlaneData::RowBits(std::size_t pLayer, std::size_t pRow) const {
    const PairRow &aRow = mLayers.at(pLayer).at(pRow);
    BitLine aBits{};
    for (std::size_t aCol = 0U; aCol < 4U; ++aCol) {
        BitPlanePair aPair = aRow[aCol];

        std::uint8_t aBitA = aPair.mBitA;
        std::uint8_t aBitB = aPair.mBitB;

        if (aBitA <= aBitB) {
            aBits[2U * aCol] = aBitA;
            aBits[2U * aCol + 1U] = aBitB;
        } else {
            aBits[2U * aCol] = aBitB;
            aBits[2U * aCol + 1U] = aBitA;
        }
    }
    return aBits;
}

// NR-Verify 12.16.2026 - Looks Good Here
BitPlaneData::BitLine BitPlaneData::ColumnBits(std::size_t pLayer, std::size_t pColumn) const {
    const PairGrid &aLayer = mLayers.at(pLayer);
    BitLine aBits{};
    for (std::size_t aRow = 0U; aRow < 4U; ++aRow) {
        BitPlanePair aPair = aLayer[aRow].at(pColumn);
        
        std::uint8_t aBitA = aPair.mBitA;
        std::uint8_t aBitB = aPair.mBitB;
        
        if (aBitA <= aBitB) {
            aBits[2U * aRow] = aBitA;
            aBits[2U * aRow + 1U] = aBitB;
        } else {
            aBits[2U * aRow] = aBitB;
            aBits[2U * aRow + 1U] = aBitA;
        }
    }
    return aBits;
}

// NR-Verify 12.16.2026 - Looks Good Here
BitPlaneData::PairGrid BitPlaneData::UnorderedPairs(std::size_t pLayer) const {
    PairGrid aPairs = mLayers.at(pLayer);
    for (PairRow &aRow : aPairs) {
        for (BitPlanePair &aPair : aRow) {
            if (aPair.mBitA > aPair.mBitB) {
                std::swap(aPair.mBitA, aPair.mBitB);
            }
        }
    }
    return aPairs;
}

// NR-Verify 12.16.2026 - Looks Good Here
bool BitPlaneData::SameFarmEntry(std::size_t pFirstLayer, std::size_t pSecondLayer) const {
    
    static constexpr std::uint8_t kPermutations[24][4] = {
        {3U, 0U, 1U, 2U}, // 0
        {2U, 3U, 1U, 0U}, // 1
        {2U, 0U, 3U, 1U}, // 2
        {2U, 0U, 1U, 3U}, // 3
        {3U, 2U, 0U, 1U}, // 4
        {1U, 3U, 0U, 2U}, // 5
        {1U, 2U, 3U, 0U}, // 6
        {1U, 2U, 0U, 3U}, // 7
        {3U, 0U, 2U, 1U}, // 8
        {1U, 3U, 2U, 0U}, // 9
        {1U, 0U, 3U, 2U}, // 10
        {1U, 0U, 2U, 3U}, // 11
        {3U, 1U, 0U, 2U}, // 12
        {2U, 3U, 0U, 1U}, // 13
        {2U, 1U, 3U, 0U}, // 14
        {2U, 1U, 0U, 3U}, // 15
        {3U, 2U, 1U, 0U}, // 16
        {0U, 3U, 1U, 2U}, // 17
        {0U, 2U, 3U, 1U}, // 18
        {0U, 2U, 1U, 3U}, // 19
        {3U, 1U, 2U, 0U}, // 20
        {0U, 3U, 2U, 1U}, // 21
        {0U, 1U, 3U, 2U}, // 22
        {0U, 1U, 2U, 3U}, // 23
    };

    const PairGrid aFirst = UnorderedPairs(pFirstLayer);
    const PairGrid aSecond = UnorderedPairs(pSecondLayer);

    // Try all 24 row orders with all 24 column orders.
    // Each entry gives the destination of the original row or column.
    for (const std::uint8_t *aRowOrder : kPermutations) {
        for (const std::uint8_t *aColumnOrder : kPermutations) {
            
            bool aMatch = true;
            for (std::size_t aRow = 0U; aRow < 4U && aMatch; ++aRow) {
                for (std::size_t aCol = 0U; aCol < 4U; ++aCol) {
                    
                    std::size_t aRowB = aRowOrder[aRow];
                    std::size_t aColB = aColumnOrder[aCol];
                    
                    const BitPlanePair &aPairA = aFirst[aRow][aCol];
                    const BitPlanePair &aPairB = aSecond[aRowB][aColB];

                    const bool aEquals = (aPairA.mBitA == aPairB.mBitA) && (aPairA.mBitB == aPairB.mBitB);
                    
                    if (!aEquals) {
                        aMatch = false;
                        break;
                    }
                }
            }
            if (aMatch) {
                return true;
            }
        }
    }
    return false;
}
