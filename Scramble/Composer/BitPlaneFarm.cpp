#include "BitPlaneFarm.hpp"

const BitPlane *BitPlaneFarm::mTemp[BitPlaneFarm::kBitPlaneCount]{};

void BitPlaneFarm::Select(std::uint64_t pPlaneSelectWord,
                          std::uint64_t pRowWord,
                          std::uint64_t pColumnWord,
                          BitPlane *pResultBitPlane) {
    *pResultBitPlane = mBitPlanes[pPlaneSelectWord % kBitPlaneCount];
    pResultBitPlane->SwapRows(pRowWord);
    pResultBitPlane->SwapColumns(pColumnWord);
}

void BitPlaneFarm::Select2(std::uint64_t pPlaneSelectWordA,
                           std::uint64_t pRowWordA,
                           std::uint64_t pColumnWordA,
                           std::uint64_t pPlaneSelectWordB,
                           std::uint64_t pRowWordB,
                           std::uint64_t pColumnWordB,
                           BitPlane *pResultBitPlaneA,
                           BitPlane *pResultBitPlaneB) {
    const auto aPlaneIndexA = pPlaneSelectWordA % kBitPlaneCount;
    *pResultBitPlaneA = mBitPlanes[aPlaneIndexA];
    BitPlane aBitPlaneFlippedA = *pResultBitPlaneA;
    aBitPlaneFlippedA.Flip();

    std::size_t aCount = 0U;
    for (std::size_t aPlaneIndexB = 0U; aPlaneIndexB < kBitPlaneCount; ++aPlaneIndexB) {
        if (aPlaneIndexB == aPlaneIndexA) {
            continue;
        }
        const BitPlane *aPlaneB = &mBitPlanes[aPlaneIndexB];
        bool aAllRowsDifferentEnough = true;

        for (std::size_t aRowA = 0U; aRowA < 4U && aAllRowsDifferentEnough; ++aRowA) {
            for (std::size_t aRowB = 0U; aRowB < 4U; ++aRowB) {
                if (aBitPlaneFlippedA.RowDiff(&aBitPlaneFlippedA, aRowA, aPlaneB, aRowB) < kMinimumDifferentPairsPerRowHi) {
                    aAllRowsDifferentEnough = false;
                    break;
                }
            }
        }
        if (aAllRowsDifferentEnough) {
            mTemp[aCount++] = aPlaneB;
        }
    }
    // Exhaustive exploration found >=50 choices for every A in this farm.
    if (aCount == 0U) {
        mTemp[0U] = &mBitPlanes[0U];
        aCount = 1U;
    }
    *pResultBitPlaneB = *mTemp[pPlaneSelectWordB % aCount];

    pResultBitPlaneA->SwapRows(pRowWordA);
    pResultBitPlaneA->SwapColumns(pColumnWordA);
    pResultBitPlaneB->SwapRows(pRowWordB);
    pResultBitPlaneB->SwapColumns(pColumnWordB);
}

void BitPlaneFarm::Select3(std::uint64_t pPlaneSelectWordA,
                           std::uint64_t pRowWordA,
                           std::uint64_t pColumnWordA,
                           std::uint64_t pPlaneSelectWordB,
                           std::uint64_t pRowWordB,
                           std::uint64_t pColumnWordB,
                           std::uint64_t pPlaneSelectWordC,
                           std::uint64_t pRowWordC,
                           std::uint64_t pColumnWordC,
                           BitPlane *pResultBitPlaneA,
                           BitPlane *pResultBitPlaneB,
                           BitPlane *pResultBitPlaneC) {
    const auto aPlaneIndexA = pPlaneSelectWordA % kBitPlaneCount;
    *pResultBitPlaneA = mBitPlanes[aPlaneIndexA];
    BitPlane aBitPlaneFlippedA = *pResultBitPlaneA;
    aBitPlaneFlippedA.Flip();

    std::size_t aCount = 0U;
    for (std::size_t aPlaneIndexB = 0U; aPlaneIndexB < kBitPlaneCount; ++aPlaneIndexB) {
        if (aPlaneIndexB == aPlaneIndexA) {
            continue;
        }
        const BitPlane *aPlaneB = &mBitPlanes[aPlaneIndexB];
        bool aAllRowsDifferentEnough = true;

        for (std::size_t aRowA = 0U; aRowA < 4U && aAllRowsDifferentEnough; ++aRowA) {
            for (std::size_t aRowB = 0U; aRowB < 4U; ++aRowB) {
                if (aBitPlaneFlippedA.RowDiff(&aBitPlaneFlippedA, aRowA, aPlaneB, aRowB) < kMinimumDifferentPairsPerRowHi) {
                    aAllRowsDifferentEnough = false;
                    break;
                }
            }
        }
        if (aAllRowsDifferentEnough) {
            mTemp[aCount++] = aPlaneB;
        }
    }
    if (aCount == 0U) {
        mTemp[0U] = &mBitPlanes[0U];
        aCount = 1U;
    }
    const BitPlane *aSelectedPlaneB = mTemp[pPlaneSelectWordB % aCount];
    *pResultBitPlaneB = *aSelectedPlaneB;

    // Before C, A is back to its original orientation and B is flipped.
    // B is already copied, so reuse the same populated prefix of mTemp.
    BitPlane aBitPlaneFlippedB = *pResultBitPlaneB;
    aBitPlaneFlippedB.Flip();
    aCount = 0U;
    for (std::size_t aPlaneIndexC = 0U; aPlaneIndexC < kBitPlaneCount; ++aPlaneIndexC) {
        const BitPlane *aPlaneC = &mBitPlanes[aPlaneIndexC];
        if (aPlaneIndexC == aPlaneIndexA || aPlaneC == aSelectedPlaneB) {
            continue;
        }
        bool aAllRowsDifferentEnough = true;

        for (std::size_t aPreviousRow = 0U; aPreviousRow < 4U && aAllRowsDifferentEnough; ++aPreviousRow) {
            for (std::size_t aRowC = 0U; aRowC < 4U; ++aRowC) {
                if (pResultBitPlaneA->RowDiff(pResultBitPlaneA, aPreviousRow, aPlaneC, aRowC) < kMinimumDifferentPairsPerRowLo ||
                    aBitPlaneFlippedB.RowDiff(&aBitPlaneFlippedB, aPreviousRow, aPlaneC, aRowC) < kMinimumDifferentPairsPerRowLo) {
                    aAllRowsDifferentEnough = false;
                    break;
                }
            }
        }
        if (aAllRowsDifferentEnough) {
            mTemp[aCount++] = aPlaneC;
        }
    }
    if (aCount == 0U) {
        mTemp[0U] = &mBitPlanes[0U];
        aCount = 1U;
    }
    *pResultBitPlaneC = *mTemp[pPlaneSelectWordC % aCount];

    pResultBitPlaneA->SwapRows(pRowWordA);
    pResultBitPlaneA->SwapColumns(pColumnWordA);
    pResultBitPlaneB->SwapRows(pRowWordB);
    pResultBitPlaneB->SwapColumns(pColumnWordB);
    pResultBitPlaneC->SwapRows(pRowWordC);
    pResultBitPlaneC->SwapColumns(pColumnWordC);
}

void BitPlaneFarm::Select4(std::uint64_t pPlaneSelectWordA,
                           std::uint64_t pRowWordA,
                           std::uint64_t pColumnWordA,
                           std::uint64_t pPlaneSelectWordB,
                           std::uint64_t pRowWordB,
                           std::uint64_t pColumnWordB,
                           std::uint64_t pPlaneSelectWordC,
                           std::uint64_t pRowWordC,
                           std::uint64_t pColumnWordC,
                           std::uint64_t pPlaneSelectWordD,
                           std::uint64_t pRowWordD,
                           std::uint64_t pColumnWordD,
                           BitPlane *pResultBitPlaneA,
                           BitPlane *pResultBitPlaneB,
                           BitPlane *pResultBitPlaneC,
                           BitPlane *pResultBitPlaneD) {
    
    const auto aPlaneIndexA = pPlaneSelectWordA % kBitPlaneCount;
    *pResultBitPlaneA = mBitPlanes[aPlaneIndexA];
    BitPlane aBitPlaneFlippedA = *pResultBitPlaneA;
    aBitPlaneFlippedA.Flip();
    
    std::size_t aCount = 0U;
    for (std::size_t aPlaneIndexB = 0U; aPlaneIndexB < kBitPlaneCount; ++aPlaneIndexB) {
        if (aPlaneIndexB == aPlaneIndexA) {
            continue;
        }
        const BitPlane *aPlaneB = &mBitPlanes[aPlaneIndexB];
        bool aAllRowsDifferentEnough = true;

        for (std::size_t aRowA = 0U; aRowA < 4U && aAllRowsDifferentEnough; ++aRowA) {
            for (std::size_t aRowB = 0U; aRowB < 4U; ++aRowB) {
                if (aBitPlaneFlippedA.RowDiff(&aBitPlaneFlippedA, aRowA, aPlaneB, aRowB) < kMinimumDifferentPairsPerRowHi) {
                    aAllRowsDifferentEnough = false;
                    break;
                }
            }
        }
        if (aAllRowsDifferentEnough) {
            mTemp[aCount++] = aPlaneB;
        }
    }
    if (aCount == 0U) {
        mTemp[0U] = &mBitPlanes[0U];
        aCount = 1U;
    }

    const BitPlane *aSelectedPlaneB = mTemp[pPlaneSelectWordB % aCount];
    *pResultBitPlaneB = *aSelectedPlaneB;

    // C: compare unflipped A and flipped B, requiring >=2 against BOTH.
    BitPlane aBitPlaneFlippedB = *pResultBitPlaneB;
    aBitPlaneFlippedB.Flip();
    aCount = 0U;
    for (std::size_t aPlaneIndexC = 0U; aPlaneIndexC < kBitPlaneCount; ++aPlaneIndexC) {
        const BitPlane *aPlaneC = &mBitPlanes[aPlaneIndexC];
        if (aPlaneIndexC == aPlaneIndexA || aPlaneC == aSelectedPlaneB) {
            continue;
        }
        bool aAllRowsDifferentEnough = true;

        for (std::size_t aPreviousRow = 0U; aPreviousRow < 4U && aAllRowsDifferentEnough; ++aPreviousRow) {
            for (std::size_t aRowC = 0U; aRowC < 4U; ++aRowC) {
                if (pResultBitPlaneA->RowDiff(pResultBitPlaneA, aPreviousRow, aPlaneC, aRowC) < kMinimumDifferentPairsPerRowLo ||
                    aBitPlaneFlippedB.RowDiff(&aBitPlaneFlippedB, aPreviousRow, aPlaneC, aRowC) < kMinimumDifferentPairsPerRowLo) {
                    aAllRowsDifferentEnough = false;
                    break;
                }
            }
        }
        if (aAllRowsDifferentEnough) {
            mTemp[aCount++] = aPlaneC;
        }
    }
    if (aCount == 0U) {
        mTemp[0U] = &mBitPlanes[0U];
        aCount = 1U;
    }
    
    const BitPlane *aSelectedPlaneC = mTemp[pPlaneSelectWordC % aCount];
    *pResultBitPlaneC = *aSelectedPlaneC;

    // D: compare flipped A, unflipped B and flipped C. All three checks
    // must pass for every row combination before adding D to mTemp.
    BitPlane aBitPlaneFlippedC = *pResultBitPlaneC;
    aBitPlaneFlippedC.Flip();
    aCount = 0U;
    for (std::size_t aPlaneIndexD = 0U; aPlaneIndexD < kBitPlaneCount; ++aPlaneIndexD) {
        const BitPlane *aPlaneD = &mBitPlanes[aPlaneIndexD];
        if (aPlaneIndexD == aPlaneIndexA || aPlaneD == aSelectedPlaneB || aPlaneD == aSelectedPlaneC) {
            continue;
        }
        bool aAllRowsDifferentEnough = true;

        for (std::size_t aPreviousRow = 0U; aPreviousRow < 4U && aAllRowsDifferentEnough; ++aPreviousRow) {
            for (std::size_t aRowD = 0U; aRowD < 4U; ++aRowD) {
                if (aBitPlaneFlippedA.RowDiff(&aBitPlaneFlippedA, aPreviousRow, aPlaneD, aRowD) < kMinimumDifferentPairsPerRowLo ||
                    pResultBitPlaneB->RowDiff(pResultBitPlaneB, aPreviousRow, aPlaneD, aRowD) < kMinimumDifferentPairsPerRowLo ||
                    aBitPlaneFlippedC.RowDiff(&aBitPlaneFlippedC, aPreviousRow, aPlaneD, aRowD) < kMinimumDifferentPairsPerRowLo) {
                    aAllRowsDifferentEnough = false;
                    break;
                }
            }
        }
        if (aAllRowsDifferentEnough) {
            mTemp[aCount++] = aPlaneD;
        }
    }
    if (aCount == 0U) {
        mTemp[0U] = &mBitPlanes[0U];
        aCount = 1U;
    }
    *pResultBitPlaneD = *mTemp[pPlaneSelectWordD % aCount];

    pResultBitPlaneA->SwapRows(pRowWordA);
    pResultBitPlaneA->SwapColumns(pColumnWordA);
    pResultBitPlaneB->SwapRows(pRowWordB);
    pResultBitPlaneB->SwapColumns(pColumnWordB);
    pResultBitPlaneC->SwapRows(pRowWordC);
    pResultBitPlaneC->SwapColumns(pColumnWordC);
    pResultBitPlaneD->SwapRows(pRowWordD);
    pResultBitPlaneD->SwapColumns(pColumnWordD);
}
