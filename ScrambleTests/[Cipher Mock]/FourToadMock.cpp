//
//  FourToadMock.cpp
//  ScrambleTests
//
//  Created by Icarus Brown on 12/19/26.
//

#include "FourToadMock.hpp"

FourToadMock::FourToadMock(Stage pStageA,
                           Stage pStageB,
                           Stage pStageC,
                           Stage pStageD) {
    
    mStages[0].mRowA =              pStageA.mRowA;
    mStages[0].mRowB =              pStageA.mRowB;
    mStages[0].mWindowRotations =   pStageA.mWindowRotations;
    
    mStages[1].mRowA =              pStageB.mRowA;
    mStages[1].mRowB =              pStageB.mRowB;
    mStages[1].mWindowRotations =   pStageB.mWindowRotations;
    
    mStages[2].mRowA =              pStageC.mRowA;
    mStages[2].mRowB =              pStageC.mRowB;
    mStages[2].mWindowRotations =   pStageC.mWindowRotations;
    
    mStages[3].mRowA =              pStageD.mRowA;
    mStages[3].mRowB =              pStageD.mRowB;
    mStages[3].mWindowRotations =   pStageD.mWindowRotations;
    
}

std::uint8_t FourToadMock::GetPackedByte(const std::uint8_t *pSource,
                                         std::size_t pRowA,
                                         std::size_t pRowB,
                                         std::size_t pWindow,
                                         std::size_t pByteIndexInWindow) const {
    const std::uint8_t aSourceByte = pSource[pWindow * 256 + pByteIndexInWindow];
    const std::uint8_t aBitA = (aSourceByte >> pRowA) & 1U;
    const std::uint8_t aBitB = (aSourceByte >> pRowB) & 1U;
    return static_cast<std::uint8_t>(aBitA | (aBitB << 1));
}

bool FourToadMock::SealData(const std::uint8_t *pSource,
                            std::uint8_t *pWorker,
                            std::uint8_t *pDestination,
                            std::size_t pLength) const {
    if (pLength == 0) {
        return true;
    }
    if (pLength % 256 != 0) {
        return false;
    }
    const std::size_t aWindowCount = pLength / 256;

    for (const Stage &aStage : mStages) {
        if (aStage.mRowA >= 8 || aStage.mRowB >= 8 || aStage.mRowA == aStage.mRowB) {
            return false;
        }
    }

    for (std::size_t aStageIndex=0; aStageIndex<4; aStageIndex++) {
        const Stage &aStage = mStages[aStageIndex];
        auto aRotations = aStage.mWindowRotations;
        for (std::size_t &aRotation : aRotations) {
            aRotation %= aWindowCount;
        }

        // Finish sampling the entire stage before writing any of its results.
        const std::uint8_t *aStageInput = (aStageIndex == 0) ? pSource : pDestination;
        for (std::size_t aWindowIndex=0; aWindowIndex<aWindowCount; aWindowIndex++) {
            const std::size_t aWindowA = (aWindowIndex + aRotations[0]) % aWindowCount;
            const std::size_t aWindowB = (aWindowIndex + aRotations[1]) % aWindowCount;
            const std::size_t aWindowC = (aWindowIndex + aRotations[2]) % aWindowCount;
            const std::size_t aWindowD = (aWindowIndex + aRotations[3]) % aWindowCount;

            for (std::size_t aByteIndexInWindow=0; aByteIndexInWindow<256; aByteIndexInWindow++) {
                std::uint8_t aWordA = GetPackedByte(aStageInput, aStage.mRowA, aStage.mRowB, aWindowA, aByteIndexInWindow);
                std::uint8_t aWordB = GetPackedByte(aStageInput, aStage.mRowA, aStage.mRowB, aWindowB, aByteIndexInWindow);
                std::uint8_t aWordC = GetPackedByte(aStageInput, aStage.mRowA, aStage.mRowB, aWindowC, aByteIndexInWindow);
                std::uint8_t aWordD = GetPackedByte(aStageInput, aStage.mRowA, aStage.mRowB, aWindowD, aByteIndexInWindow);

                std::uint8_t aWord = static_cast<std::uint8_t>(
                    (aWordA << 0) | (aWordB << 2) | (aWordC << 4) | (aWordD << 6));
                
                pWorker[aWindowIndex * 256 + aByteIndexInWindow] = aWord;
            }
        }
        
        /*
        for (std::size_t aWindowIndex=0; aWindowIndex<4096; aWindowIndex++) {
            for (std::size_t aByteIndexInWindow=0; aByteIndexInWindow<256; aByteIndexInWindow++) {
                
                std::uint8_t aMask = ((1 << aStage.mRowA) || (1 << aStage.mRowB));
                std::uint8_t aUnmask = (~aMask);
                
                std::uint8_t aOriginalByte = pSource[aWindowIndex * 256 + aByteIndexInWindow];
                std::uint8_t aOriginalByteKnockedOut = aOriginalByte & aUnmask;
                std::uint8_t aWord = pWorker[aWindowIndex * 256 + aByteIndexInWindow];
                
                std::uint8_t aSummed = aOriginalByte + aWord;
                std::uint8_t aSummedKnockedOut = aSummed & aUnmask;
                
                std::uint8_t aOriginalTwoBytes = (aOriginalByte) & ((1 << aStage.mRowA) || (1 << aStage.mRowB));
                
                pDestination[aWindowIndex * 256 + aByteIndexInWindow] = aSummedKnockedOut | aOriginalTwoBytes;
            }
        }
        */

        const std::uint8_t aRowAMask = static_cast<std::uint8_t>(1U << aStage.mRowA);
        const std::uint8_t aRowBMask = static_cast<std::uint8_t>(1U << aStage.mRowB);
        const std::uint8_t aProtectedMask = aRowAMask | aRowBMask;
        const std::uint8_t aWritableMask = static_cast<std::uint8_t>(~aProtectedMask);
        
        // Below

        for (std::size_t aWindowIndex=0; aWindowIndex<aWindowCount; aWindowIndex++) {
            
            for (std::size_t aByteIndexInWindow=0; aByteIndexInWindow<256; aByteIndexInWindow++) {
            
                const std::size_t aIndex = aWindowIndex * 256 + aByteIndexInWindow;
                
                const std::uint8_t aOriginalByte = aStageInput[aIndex];
                std::uint8_t aWord = pWorker[aIndex];

                // The AND gate reads two positions in the assembled word.
                // For rows 0 and 3, bit 0 came from window A and bit 3 from window B.
                // FourAmphibian tests (aWord & aProtectedMask) == aProtectedMask
                // in one comparison. Here we show each input separately.
                const bool aGateBitAIsOne = (aWord & aRowAMask) != 0;
                const bool aGateBitBIsOne = (aWord & aRowBMask) != 0;
                const bool aBothBitsAreOne = aGateBitAIsOne && aGateBitBIsOne;

                // Only 1 AND 1 flips all six writable bits in one XOR.
                // With rows 0 and 3 protected, the two gate bits stay set.
                //     00111001 XOR 11110110 = 11001111
                if (aBothBitsAreOne) {
                    aWord ^= aWritableMask;
                }

                // Clear both gate bits before adding, whether or not we flipped.
                //     11001111 AND 11110110 = 11000110
                const std::uint8_t aKey = aWord & aWritableMask;

                // At each protected row, 1 + 0 passes an incoming carry through.
                // Swapping the 1 and 0 costs the same OR and AND. We put the 0
                // in the key so the same key also works for subtraction.
                const std::uint8_t aOriginalWithOnes = aOriginalByte | aProtectedMask;
                const std::uint8_t aSummed = static_cast<std::uint8_t>(aOriginalWithOnes + aKey);
                const std::uint8_t aSummedKnockedOut = aSummed & aWritableMask;
                const std::uint8_t aOriginalTwoBits = aOriginalByte & aProtectedMask;
                pDestination[aIndex] = aSummedKnockedOut | aOriginalTwoBits;
            }
        }

        /*
        for (std::size_t aWindowIndex=0; aWindowIndex<aWindowCount; aWindowIndex++) {
            std::size_t aSourceWindows[4];
            for (std::size_t aIndex=0; aIndex<4; aIndex++) {
                const std::size_t aRotation = aStage.mWindowRotations[aIndex] % aWindowCount;
                aSourceWindows[aIndex] = (aWindowIndex + aRotation) % aWindowCount;
            }

            for (std::size_t aByteIndexInWindow=0; aByteIndexInWindow<256; aByteIndexInWindow++) {
                // Bytes 4, 5, 6, 7 use rotation indices 0, 1, 2, 3 respectively.
                // Each reads bytes 4 through 7 from its selected window.
                const std::size_t aSourceWindow = aSourceWindows[aByteIndexInWindow % 4];
                const std::size_t aGroupStart = (aByteIndexInWindow / 4) * 4;

                const std::uint8_t aWordA = GetPackedByte(pSource, aStage.mRowA, aStage.mRowB, aSourceWindow, aGroupStart + 0);
                const std::uint8_t aWordB = GetPackedByte(pSource, aStage.mRowA, aStage.mRowB, aSourceWindow, aGroupStart + 1);
                const std::uint8_t aWordC = GetPackedByte(pSource, aStage.mRowA, aStage.mRowB, aSourceWindow, aGroupStart + 2);
                const std::uint8_t aWordD = GetPackedByte(pSource, aStage.mRowA, aStage.mRowB, aSourceWindow, aGroupStart + 3);

                const std::uint8_t aWord = static_cast<std::uint8_t>(
                    (aWordA << 0) | (aWordB << 2) | (aWordC << 4) | (aWordD << 6));
                pWorker[aWindowIndex * 256 + aByteIndexInWindow] = aWord;
            }
        }
        */
    }
    
    return true;
}

bool FourToadMock::UnsealData(const std::uint8_t *pSource,
                              std::uint8_t *pWorker,
                              std::uint8_t *pDestination,
                              std::size_t pLength) const {
    if (pLength == 0) {
        return true;
    }
    if (pLength % 256 != 0) {
        return false;
    }
    const std::size_t aWindowCount = pLength / 256;

    for (const Stage &aStage : mStages) {
        if (aStage.mRowA >= 8 || aStage.mRowB >= 8 || aStage.mRowA == aStage.mRowB) {
            return false;
        }
    }

    // Undo the stages in order 3, 2, 1, 0.
    for (std::size_t aStep=0; aStep<4; aStep++) {
        const std::size_t aStageIndex = 3 - aStep;
        const Stage &aStage = mStages[aStageIndex];
        auto aRotations = aStage.mWindowRotations;
        for (std::size_t &aRotation : aRotations) {
            aRotation %= aWindowCount;
        }

        // Sealing left both sampled rows unchanged. Reading those rows from
        // this stage's output gives us exactly the same four pairs again.
        const std::uint8_t *aStageInput = (aStep == 0) ? pSource : pDestination;
        for (std::size_t aWindowIndex=0; aWindowIndex<aWindowCount; aWindowIndex++) {
            const std::size_t aWindowA = (aWindowIndex + aRotations[0]) % aWindowCount;
            const std::size_t aWindowB = (aWindowIndex + aRotations[1]) % aWindowCount;
            const std::size_t aWindowC = (aWindowIndex + aRotations[2]) % aWindowCount;
            const std::size_t aWindowD = (aWindowIndex + aRotations[3]) % aWindowCount;

            for (std::size_t aByteIndexInWindow=0; aByteIndexInWindow<256; aByteIndexInWindow++) {
                std::uint8_t aWordA = GetPackedByte(aStageInput, aStage.mRowA, aStage.mRowB, aWindowA, aByteIndexInWindow);
                std::uint8_t aWordB = GetPackedByte(aStageInput, aStage.mRowA, aStage.mRowB, aWindowB, aByteIndexInWindow);
                std::uint8_t aWordC = GetPackedByte(aStageInput, aStage.mRowA, aStage.mRowB, aWindowC, aByteIndexInWindow);
                std::uint8_t aWordD = GetPackedByte(aStageInput, aStage.mRowA, aStage.mRowB, aWindowD, aByteIndexInWindow);

                std::uint8_t aWord = static_cast<std::uint8_t>(
                    (aWordA << 0) | (aWordB << 2) | (aWordC << 4) | (aWordD << 6));

                pWorker[aWindowIndex * 256 + aByteIndexInWindow] = aWord;
            }
        }

        const std::uint8_t aRowAMask = static_cast<std::uint8_t>(1U << aStage.mRowA);
        const std::uint8_t aRowBMask = static_cast<std::uint8_t>(1U << aStage.mRowB);
        const std::uint8_t aProtectedMask = aRowAMask | aRowBMask;
        const std::uint8_t aWritableMask = static_cast<std::uint8_t>(~aProtectedMask);

        for (std::size_t aWindowIndex=0; aWindowIndex<aWindowCount; aWindowIndex++) {
            for (std::size_t aByteIndexInWindow=0; aByteIndexInWindow<256; aByteIndexInWindow++) {
                const std::size_t aIndex = aWindowIndex * 256 + aByteIndexInWindow;
                const std::uint8_t aOriginalByte = aStageInput[aIndex];
                std::uint8_t aWord = pWorker[aIndex];

                // Run the same AND gate on the packed word to recover the key.
                const bool aGateBitAIsOne = (aWord & aRowAMask) != 0;
                const bool aGateBitBIsOne = (aWord & aRowBMask) != 0;
                const bool aBothBitsAreOne = aGateBitAIsOne && aGateBitBIsOne;

                if (aBothBitsAreOne) {
                    aWord ^= aWritableMask;
                }
                const std::uint8_t aKey = aWord & aWritableMask;

                // For subtraction, 0 - 0 passes an incoming borrow through.
                // Restore the original two protected bits after subtracting.
                const std::uint8_t aOriginalWithZeros = aOriginalByte & aWritableMask;
                const std::uint8_t aDifference = static_cast<std::uint8_t>(aOriginalWithZeros - aKey);
                const std::uint8_t aDifferenceKnockedOut = aDifference & aWritableMask;
                const std::uint8_t aOriginalTwoBits = aOriginalByte & aProtectedMask;
                pDestination[aIndex] = aDifferenceKnockedOut | aOriginalTwoBits;
            }
        }
    }

    return true;
}
