#include "BitPlane.hpp"

#include <bit>
#include <cassert>
#include <utility>

std::uint8_t BitPlane::cMaskChoiceList[BitPlane::kMaskChoiceCount]{};
std::uint8_t BitPlane::cMaskIgnoreList[BitPlane::kMaskIgnoreCount]{};

bool BitPlane::IsValid() const {
    unsigned aRowMasks[4]{};
    for (const auto &aColumn : mColumns) {
        unsigned aColumnMask = 0U;
        for (std::size_t aRow = 0U; aRow < 4U; ++aRow) {
            
            const auto &aPair = aColumn.mPairs[aRow];
            if (aPair.mBitA >= 8U || aPair.mBitB >= 8U) {
                return false;
            }
            
            const unsigned aDistance = (aPair.mBitA + 8U - aPair.mBitB) % 8U;
            if (aDistance < 2U || aDistance > 6U) {
                return false;
            }
            
            const unsigned aMask = (1U << aPair.mBitA) | (1U << aPair.mBitB);
            if ((aRowMasks[aRow] & aMask) != 0U || (aColumnMask & aMask) != 0U) {
                return false;
            }
            
            aRowMasks[aRow] |= aMask;
            aColumnMask |= aMask;
        }
        if (aColumnMask != 255U) {
            return false;
        }
    }
    for (const auto aMask : aRowMasks) {
        if (aMask != 255U) {
            return false;
        }
    }
    return true;
}

void BitPlane::Flip() {
    for (auto &aColumn : mColumns) {
        for (auto &aPair : aColumn.mPairs) {
            aPair.mBitA = static_cast<std::uint8_t>(7U - aPair.mBitA);
            aPair.mBitB = static_cast<std::uint8_t>(7U - aPair.mBitB);
        }
    }
}

std::size_t BitPlane::RowDiff(const BitPlane *pBitPlaneA, const std::size_t pRowA,
                             const BitPlane *pBitPlaneB, const std::size_t pRowB) {
    std::size_t aDifference = 4U;
    for (std::size_t aPairIndexA = 0U; aPairIndexA < 4U; ++aPairIndexA) {
        const auto &aPairA = pBitPlaneA->mColumns[aPairIndexA].mPairs[pRowA];
        for (std::size_t aPairIndexB = 0U; aPairIndexB < 4U; ++aPairIndexB) {
            const auto &aPairB = pBitPlaneB->mColumns[aPairIndexB].mPairs[pRowB];
            const bool aSameOrder = aPairA.mBitA == aPairB.mBitA && aPairA.mBitB == aPairB.mBitB;
            const bool aReversedOrder = aPairA.mBitA == aPairB.mBitB && aPairA.mBitB == aPairB.mBitA;
            if (aSameOrder || aReversedOrder) {
                --aDifference;
                break;
            }
        }
    }
    return aDifference;
}

void BitPlane::GetRotationMasksA(std::uint8_t *pMaskA,
                                 std::uint8_t *pMaskB,
                                 const std::uint64_t pSeedWords[kRotationMaskShuffleWordCount]) const {
    PrepareMaskChoicesForRow(0U, pSeedWords);
    SelectTwoMasksA(0U, pMaskA, pMaskB);
    cMaskIgnoreList[0U] = *pMaskA;
    cMaskIgnoreList[1U] = *pMaskB;
}

void BitPlane::GetRotationMasksB(std::uint8_t *pMaskA,
                                 std::uint8_t *pMaskB,
                                 const std::uint64_t pSeedWords[kRotationMaskShuffleWordCount]) const {
    PrepareMaskChoicesForRow(1U, pSeedWords);
    if (!SelectTwoMasksB(2U,
                         pMaskA,
                         pMaskB,
                         cMaskIgnoreList[0U],
                         cMaskIgnoreList[1U])) {
        SelectTwoMasksA(2U, pMaskA, pMaskB);
    }
    cMaskIgnoreList[2U] = *pMaskA;
    cMaskIgnoreList[3U] = *pMaskB;
}

void BitPlane::GetRotationMasksC(std::uint8_t *pMaskA,
                                 std::uint8_t *pMaskB,
                                 const std::uint64_t pSeedWords[kRotationMaskShuffleWordCount]) const {
    PrepareMaskChoicesForRow(2U, pSeedWords);
    if (!SelectTwoMasksC(4U,
                         pMaskA,
                         pMaskB,
                         cMaskIgnoreList[0U],
                         cMaskIgnoreList[1U],
                         cMaskIgnoreList[2U],
                         cMaskIgnoreList[3U])) {
        if (!SelectTwoMasksB(4U,
                             pMaskA,
                             pMaskB,
                             cMaskIgnoreList[2U],
                             cMaskIgnoreList[3U])) {
            SelectTwoMasksA(4U, pMaskA, pMaskB);
        }
    }
    cMaskIgnoreList[4U] = *pMaskA;
    cMaskIgnoreList[5U] = *pMaskB;
}

void BitPlane::GetRotationMasksD(std::uint8_t *pMaskA,
                                 std::uint8_t *pMaskB,
                                 const std::uint64_t pSeedWords[kRotationMaskShuffleWordCount]) const {
    PrepareMaskChoicesForRow(3U, pSeedWords);
    if (SelectTwoMasksD(6U,
                        pMaskA,
                        pMaskB,
                        cMaskIgnoreList[0U],
                        cMaskIgnoreList[1U],
                        cMaskIgnoreList[2U],
                        cMaskIgnoreList[3U],
                        cMaskIgnoreList[4U],
                        cMaskIgnoreList[5U])) {
        return;
    }

    if (SelectTwoMasksC(6U,
                        pMaskA,
                        pMaskB,
                        cMaskIgnoreList[2U],
                        cMaskIgnoreList[3U],
                        cMaskIgnoreList[4U],
                        cMaskIgnoreList[5U])) {
        return;
    }

    if (SelectTwoMasksB(6U,
                        pMaskA,
                        pMaskB,
                        cMaskIgnoreList[4U],
                        cMaskIgnoreList[5U])) {
        return;
    }

    SelectTwoMasksA(6U, pMaskA, pMaskB);
}

void BitPlane::PrepareMaskChoicesForRow(std::size_t pRow,
                                        const std::uint64_t pSeedWords[kRotationMaskShuffleWordCount]) const {
    const auto aRow = GetRow(pRow);
    // Six pair combinations, four cross-masks each: exactly 24 entries.
    std::size_t aCount = 0U;
    for (std::size_t aPairIndexA = 0U; aPairIndexA < 4U; ++aPairIndexA) {
        const auto &aPairA = aRow.mPairs[aPairIndexA];
        for (std::size_t aPairIndexB = aPairIndexA + 1U; aPairIndexB < 4U; ++aPairIndexB) {
            const auto &aPairB = aRow.mPairs[aPairIndexB];
            cMaskChoiceList[aCount++] = static_cast<std::uint8_t>((1U << aPairA.mBitA) | (1U << aPairB.mBitA));
            cMaskChoiceList[aCount++] = static_cast<std::uint8_t>((1U << aPairA.mBitA) | (1U << aPairB.mBitB));
            cMaskChoiceList[aCount++] = static_cast<std::uint8_t>((1U << aPairA.mBitB) | (1U << aPairB.mBitA));
            cMaskChoiceList[aCount++] = static_cast<std::uint8_t>((1U << aPairA.mBitB) | (1U << aPairB.mBitB));
        }
    }

    std::uint32_t aShuffleWords[kMaskChoiceCount];
    for (std::size_t i = 0U; i < kRotationMaskShuffleWordCount; ++i) {
        aShuffleWords[2U * i] = static_cast<std::uint32_t>(pSeedWords[i]);
        aShuffleWords[2U * i + 1U] = static_cast<std::uint32_t>(pSeedWords[i] >> 32U);
    }
    ShuffleMaskChoiceList(aShuffleWords);
}

void BitPlane::ShuffleMaskChoiceList(const std::uint32_t pShuffleWords[kMaskChoiceCount]) {
    // 24 items need 23 nontrivial Fisher-Yates swaps. Use the extra word for
    // an initial swap, so both halves of all twelve seed words participate.
    const auto aInitial = static_cast<std::size_t>(pShuffleWords[kMaskChoiceCount - 1U]) % kMaskChoiceCount;
    std::swap(cMaskChoiceList[0U], cMaskChoiceList[aInitial]);

    std::size_t aWordIndex = 0U;
    for (std::size_t aRemaining = kMaskChoiceCount; aRemaining > 1U; --aRemaining) {
        const std::size_t aSwapIndex = static_cast<std::size_t>(pShuffleWords[aWordIndex++]) % aRemaining;
        const std::uint8_t aHold = cMaskChoiceList[aSwapIndex];
        cMaskChoiceList[aSwapIndex] = cMaskChoiceList[aRemaining - 1U];
        cMaskChoiceList[aRemaining - 1U] = aHold;
    }
}

bool BitPlane::IsMaskTaken(std::uint8_t pMask, std::size_t pIgnoreCount) {
    for (std::size_t i = 0U; i < pIgnoreCount; ++i) {
        if (pMask == cMaskIgnoreList[i]) {
            return true;
        }
    }
    return false;
}

bool BitPlane::SelectTwoMasksA(std::size_t pIgnoreCount,
                               std::uint8_t *pMaskA,
                               std::uint8_t *pMaskB) {
    for (std::size_t i = 0U; i < kMaskChoiceCount; ++i) {
        const auto aFirst = cMaskChoiceList[i];
        if (IsMaskTaken(aFirst, pIgnoreCount)) {
            continue;
        }
        for (std::size_t j = i + 1U; j < kMaskChoiceCount; ++j) {
            const auto aSecond = cMaskChoiceList[j];
            if ((aFirst & aSecond) != 0U) {
                continue;
            }
            if (IsMaskTaken(aSecond, pIgnoreCount)) {
                continue;
            }
            *pMaskA = aFirst;
            *pMaskB = aSecond;
            return true;
        }
    }
    return false;
}

bool BitPlane::SelectTwoMasksB(std::size_t pIgnoreCount,
                               std::uint8_t *pMaskA,
                               std::uint8_t *pMaskB,
                               std::uint8_t pComplimentMaskA,
                               std::uint8_t pComplimentMaskB) {
    // 156 disjoint candidate pairs; at most 51 fail coverage and six taken
    // masks remove at most 6*13 = 78 more. At least 27 pairs remain.
    const auto aPreviousLayerCoverage = static_cast<std::uint8_t>(pComplimentMaskA | pComplimentMaskB);
    for (std::size_t i = 0U; i < kMaskChoiceCount; ++i) {
        const auto aFirst = cMaskChoiceList[i];
        if (IsMaskTaken(aFirst, pIgnoreCount)) {
            continue;
        }
        for (std::size_t j = i + 1U; j < kMaskChoiceCount; ++j) {
            const auto aSecond = cMaskChoiceList[j];
            if ((aFirst & aSecond) != 0U) {
                continue;
            }
            if (IsMaskTaken(aSecond, pIgnoreCount)) {
                continue;
            }
            const auto aCoverage = static_cast<std::uint8_t>(aFirst | aSecond | aPreviousLayerCoverage);
            if (static_cast<std::size_t>(std::popcount(aCoverage)) < kComplimentMaskBitCountA) {
                continue;
            }
            *pMaskA = aFirst;
            *pMaskB = aSecond;
            return true;
        }
    }
    return false;
}

bool BitPlane::SelectTwoMasksC(std::size_t pIgnoreCount,
                               std::uint8_t *pMaskA,
                               std::uint8_t *pMaskB,
                               std::uint8_t pComplimentMaskAA,
                               std::uint8_t pComplimentMaskAB,
                               std::uint8_t pComplimentMaskBA,
                               std::uint8_t pComplimentMaskBB) {
    // Previous layers cover 6+ bits. Of 156 disjoint candidate pairs, at most
    // 51 fail the adjacent rule, 18 more fail the three-layer rule, and six
    // taken masks exclude at most 6*13 pairs: at least nine pairs remain.
    const auto aPreviousLayerCoverage = static_cast<std::uint8_t>(pComplimentMaskBA | pComplimentMaskBB);
    const auto aPreviousTwoLayersCoverage = static_cast<std::uint8_t>(pComplimentMaskAA | pComplimentMaskAB | aPreviousLayerCoverage);
    for (std::size_t i = 0U; i < kMaskChoiceCount; ++i) {
        const auto aFirst = cMaskChoiceList[i];
        if (IsMaskTaken(aFirst, pIgnoreCount)) {
            continue;
        }
        for (std::size_t j = i + 1U; j < kMaskChoiceCount; ++j) {
            const auto aSecond = cMaskChoiceList[j];
            if ((aFirst & aSecond) != 0U) {
                continue;
            }
            if (IsMaskTaken(aSecond, pIgnoreCount)) {
                continue;
            }
            const auto aCoverageA = static_cast<std::uint8_t>(aFirst | aSecond | aPreviousLayerCoverage);
            if (static_cast<std::size_t>(std::popcount(aCoverageA)) < kComplimentMaskBitCountA) {
                continue;
            }
            const auto aCoverageB = static_cast<std::uint8_t>(aFirst | aSecond | aPreviousTwoLayersCoverage);
            if (static_cast<std::size_t>(std::popcount(aCoverageB)) < kComplimentMaskBitCountB) {
                continue;
            }
            *pMaskA = aFirst;
            *pMaskB = aSecond;
            return true;
        }
    }
    return false;
}

bool BitPlane::SelectTwoMasksD(std::size_t pIgnoreCount,
                               std::uint8_t *pMaskA,
                               std::uint8_t *pMaskB,
                               std::uint8_t pComplimentMaskAA,
                               std::uint8_t pComplimentMaskAB,
                               std::uint8_t pComplimentMaskBA,
                               std::uint8_t pComplimentMaskBB,
                               std::uint8_t pComplimentMaskCA,
                               std::uint8_t pComplimentMaskCB) {
    const auto aPreviousLayerCoverage = static_cast<std::uint8_t>(pComplimentMaskCA | pComplimentMaskCB);
    const auto aPreviousTwoLayersCoverage = static_cast<std::uint8_t>(pComplimentMaskBA | pComplimentMaskBB | aPreviousLayerCoverage);
    const auto aPreviousThreeLayersCoverage = static_cast<std::uint8_t>(pComplimentMaskAA | pComplimentMaskAB | aPreviousTwoLayersCoverage);
    for (std::size_t i = 0U; i < kMaskChoiceCount; ++i) {
        const auto aFirst = cMaskChoiceList[i];
        if (IsMaskTaken(aFirst, pIgnoreCount)) {
            continue;
        }
        for (std::size_t j = i + 1U; j < kMaskChoiceCount; ++j) {
            const auto aSecond = cMaskChoiceList[j];
            if ((aFirst & aSecond) != 0U) {
                continue;
            }
            if (IsMaskTaken(aSecond, pIgnoreCount)) {
                continue;
            }
            const auto aCoverageA = static_cast<std::uint8_t>(aFirst | aSecond | aPreviousLayerCoverage);
            if (static_cast<std::size_t>(std::popcount(aCoverageA)) < kComplimentMaskBitCountA) {
                continue;
            }
            const auto aCoverageB = static_cast<std::uint8_t>(aFirst | aSecond | aPreviousTwoLayersCoverage);
            if (static_cast<std::size_t>(std::popcount(aCoverageB)) < kComplimentMaskBitCountB) {
                continue;
            }
            const auto aCoverageC = static_cast<std::uint8_t>(aFirst | aSecond | aPreviousThreeLayersCoverage);
            if (static_cast<std::size_t>(std::popcount(aCoverageC)) < kComplimentMaskBitCountC) {
                continue;
            }
            *pMaskA = aFirst;
            *pMaskB = aSecond;
            return true;
        }
    }
    return false;
}

void BitPlane::SwapRows(std::uint64_t pSeed) {
    std::size_t aPermutation[4];
    SelectPermutation(aPermutation, pSeed);

    const auto aRowA = GetRow(0U);
    const auto aRowB = GetRow(1U);
    const auto aRowC = GetRow(2U);
    const auto aRowD = GetRow(3U);

    SetRow(aPermutation[0], aRowA);
    SetRow(aPermutation[1], aRowB);
    SetRow(aPermutation[2], aRowC);
    SetRow(aPermutation[3], aRowD);
}

void BitPlane::SwapColumns(std::uint64_t pSeed) {
    std::size_t aPermutation[4];
    SelectPermutation(aPermutation, pSeed);

    const auto aColA = GetCol(0U);
    const auto aColB = GetCol(1U);
    const auto aColC = GetCol(2U);
    const auto aColD = GetCol(3U);

    SetCol(aPermutation[0], aColA);
    SetCol(aPermutation[1], aColB);
    SetCol(aPermutation[2], aColC);
    SetCol(aPermutation[3], aColD);
}

BitPlaneRow BitPlane::GetRow(std::size_t pRowIndex) const {
    assert(pRowIndex < 4U);
    BitPlaneRow aResult;
    aResult.mPairs[0] = mColumns[0].mPairs[pRowIndex];
    aResult.mPairs[1] = mColumns[1].mPairs[pRowIndex];
    aResult.mPairs[2] = mColumns[2].mPairs[pRowIndex];
    aResult.mPairs[3] = mColumns[3].mPairs[pRowIndex];
    return aResult;
}

void BitPlane::SetRow(std::size_t pRowIndex, const BitPlaneRow &pRow) {
    assert(pRowIndex < 4U);
    mColumns[0].mPairs[pRowIndex] = pRow.mPairs[0];
    mColumns[1].mPairs[pRowIndex] = pRow.mPairs[1];
    mColumns[2].mPairs[pRowIndex] = pRow.mPairs[2];
    mColumns[3].mPairs[pRowIndex] = pRow.mPairs[3];
}

BitPlaneColumn BitPlane::GetCol(std::size_t pColumnIndex) const {
    assert(pColumnIndex < 4U);
    return mColumns[pColumnIndex];
}

void BitPlane::SetCol(std::size_t pColumnIndex, const BitPlaneColumn &pColumn) {
    assert(pColumnIndex < 4U);
    mColumns[pColumnIndex] = pColumn;
}

void BitPlane::SelectPermutation(std::size_t pPermutation[4], std::uint64_t pSeed) {
    assert(pPermutation != nullptr);
    // Destination indices for original A, B, C, D. These preserve the
    // previous seed-to-order mapping, including identity at rank 23.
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
    const auto &aPermutation = kPermutations[pSeed % 24U];
    pPermutation[0] = aPermutation[0];
    pPermutation[1] = aPermutation[1];
    pPermutation[2] = aPermutation[2];
    pPermutation[3] = aPermutation[3];
}
