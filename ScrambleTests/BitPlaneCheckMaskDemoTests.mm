//
//  BitPlaneCheckMaskDemoTests.m
//  ScrambleTests
//
//  Created by Icarus Black on 11/26/26.
//

#import <XCTest/XCTest.h>
#include "BitPlaneFarm.hpp"
#include "Random.hpp"

#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdio>
#include <vector>

namespace {
bool IsTwoBits(std::uint8_t pMask) {
    return std::popcount(pMask) == 2;
}

bool IsSixorMoreBits(std::uint8_t pMask) {
    return std::popcount(pMask) >= 6;
}

bool IsFromTwoColumnsOnRow(const BitPlane &pPlane, std::size_t pRowIndex,
                           std::uint8_t pMask) {
    if (!IsTwoBits(pMask)) {
        return false;
    }
    // Each pair is one column on this row. Count the columns touched.
    const auto aRow = pPlane.GetRow(pRowIndex);
    std::size_t aColumnCount = 0U;
    for (const auto &aPair : aRow.mPairs) {
        const auto aColumnMask = (1U << aPair.mBitA) | (1U << aPair.mBitB);
        if ((pMask & aColumnMask) != 0U) {
            ++aColumnCount;
        }
    }
    return aColumnCount == 2U;
}
} // namespace


@interface BitPlaneCheckMaskDemoTests : XCTestCase
@end

@implementation BitPlaneCheckMaskDemoTests

- (void)testSomeExampleMasks {
    
    for (std::size_t aPlaneIndex=0; aPlaneIndex<BitPlaneFarm::kBitPlaneCount; aPlaneIndex++) {
        
        BitPlane aPlane = BitPlaneFarm::mBitPlanes[aPlaneIndex];
        
        for (std::size_t aTrial=0; aTrial<1000000; aTrial++) {
            
            std::uint64_t aWordA = Random::Get64();
            std::uint64_t aWordB = Random::Get64();
            
            aPlane.SwapRows(aWordA);
            aPlane.SwapColumns(aWordB);
            
            std::uint8_t aMaskA = 0;
            std::uint8_t aMaskB = 0;
            std::uint8_t aMaskC = 0;
            std::uint8_t aMaskD = 0;
            std::uint8_t aMaskE = 0;
            std::uint8_t aMaskF = 0;
            std::uint8_t aMaskG = 0;
            std::uint8_t aMaskH = 0;
            
            const std::uint64_t aShuffleWordsA[BitPlane::kRotationMaskShuffleWordCount] = {
                Random::Get64(), Random::Get64(), Random::Get64(), Random::Get64(),
                Random::Get64(), Random::Get64(), Random::Get64(), Random::Get64(),
                Random::Get64(), Random::Get64(), Random::Get64(), Random::Get64()
            };
            aPlane.GetRotationMasksA(&aMaskA, &aMaskB, aShuffleWordsA);
            const std::uint64_t aShuffleWordsB[BitPlane::kRotationMaskShuffleWordCount] = {
                Random::Get64(), Random::Get64(), Random::Get64(), Random::Get64(),
                Random::Get64(), Random::Get64(), Random::Get64(), Random::Get64(),
                Random::Get64(), Random::Get64(), Random::Get64(), Random::Get64()
            };
            aPlane.GetRotationMasksB(&aMaskC, &aMaskD, aShuffleWordsB);
            const std::uint64_t aShuffleWordsC[BitPlane::kRotationMaskShuffleWordCount] = {
                Random::Get64(), Random::Get64(), Random::Get64(), Random::Get64(),
                Random::Get64(), Random::Get64(), Random::Get64(), Random::Get64(),
                Random::Get64(), Random::Get64(), Random::Get64(), Random::Get64()
            };
            aPlane.GetRotationMasksC(&aMaskE, &aMaskF, aShuffleWordsC);
            const std::uint64_t aShuffleWordsD[BitPlane::kRotationMaskShuffleWordCount] = {
                Random::Get64(), Random::Get64(), Random::Get64(), Random::Get64(),
                Random::Get64(), Random::Get64(), Random::Get64(), Random::Get64(),
                Random::Get64(), Random::Get64(), Random::Get64(), Random::Get64()
            };
            aPlane.GetRotationMasksD(&aMaskG, &aMaskH, aShuffleWordsD);
            
            
            // Test 1: masks A and B do not overlap.
            if ((aMaskA & aMaskB) != 0U) {
                std::printf("Test 1 failed: plane=%zu, trial=%zu, mask A=0x%02X, mask B=0x%02X, A & B=0x%02X (expected 0).\n",
                            aPlaneIndex, aTrial, static_cast<unsigned>(aMaskA),
                            static_cast<unsigned>(aMaskB), static_cast<unsigned>(aMaskA & aMaskB));
                std::fflush(stdout);
                XCTFail("Test 1: mask A and mask B collide.");
                return;
            }
            
            // Test 2: masks C and D do not overlap.
            if ((aMaskC & aMaskD) != 0U) {
                std::printf("Test 2 failed: plane=%zu, trial=%zu, mask C=0x%02X, mask D=0x%02X, C & D=0x%02X (expected 0).\n",
                            aPlaneIndex, aTrial, static_cast<unsigned>(aMaskC),
                            static_cast<unsigned>(aMaskD), static_cast<unsigned>(aMaskC & aMaskD));
                std::fflush(stdout);
                XCTFail("Test 2: mask C and mask D collide.");
                return;
            }
            
            // Test 3: masks E and F do not overlap.
            if ((aMaskE & aMaskF) != 0U) {
                std::printf("Test 3 failed: plane=%zu, trial=%zu, mask E=0x%02X, mask F=0x%02X, E & F=0x%02X (expected 0).\n",
                            aPlaneIndex, aTrial, static_cast<unsigned>(aMaskE),
                            static_cast<unsigned>(aMaskF), static_cast<unsigned>(aMaskE & aMaskF));
                std::fflush(stdout);
                XCTFail("Test 3: mask E and mask F collide.");
                return;
            }
            
            // Test 4: masks G and H do not overlap.
            if ((aMaskG & aMaskH) != 0U) {
                std::printf("Test 4 failed: plane=%zu, trial=%zu, mask G=0x%02X, mask H=0x%02X, G & H=0x%02X (expected 0).\n",
                            aPlaneIndex, aTrial, static_cast<unsigned>(aMaskG),
                            static_cast<unsigned>(aMaskH), static_cast<unsigned>(aMaskG & aMaskH));
                std::fflush(stdout);
                XCTFail("Test 4: mask G and mask H collide.");
                return;
            }
            
            // Tests 5..12: masks A..H each contain two bits from two columns.
            // A/B -> row 0, C/D -> row 1, E/F -> row 2, G/H -> row 3.
            const std::array aMasks{aMaskA, aMaskB, aMaskC, aMaskD,
                                    aMaskE, aMaskF, aMaskG, aMaskH};
            for (std::size_t aMaskIndex = 0U; aMaskIndex < aMasks.size(); ++aMaskIndex) {
                const auto aMask = aMasks[aMaskIndex];
                const auto aRowIndex = aMaskIndex / 2U;
                const auto aTestNumber = 5U + aMaskIndex;
                const auto aMaskName = static_cast<char>('A' + aMaskIndex);

                if (!IsTwoBits(aMask)) {
                    std::printf("Test %zu failed: plane=%zu, trial=%zu, mask %c=0x%02X, bit count=%d (expected 2).\n",
                                aTestNumber, aPlaneIndex, aTrial, aMaskName,
                                static_cast<unsigned>(aMask), std::popcount(aMask));
                    std::fflush(stdout);
                    XCTFail("Test %zu: mask %c must contain exactly two bits.", aTestNumber, aMaskName);
                    return;
                }

                if (!IsFromTwoColumnsOnRow(aPlane, aRowIndex, aMask)) {
                    std::printf("Test %zu failed: plane=%zu, trial=%zu, mask %c=0x%02X must select two different columns on row %zu (index %zu).\n",
                                aTestNumber, aPlaneIndex, aTrial, aMaskName,
                                static_cast<unsigned>(aMask), aRowIndex + 1U, aRowIndex);
                    const auto aRow = aPlane.GetRow(aRowIndex);
                    for (std::size_t aColumn = 0U; aColumn < 4U; ++aColumn) {
                        const auto &aPair = aRow.mPairs[aColumn];
                        const auto aColumnMask = (1U << aPair.mBitA) | (1U << aPair.mBitB);
                        std::printf("  column %zu: [%u,%u], selected bits=0x%02X\n",
                                    aColumn, static_cast<unsigned>(aPair.mBitA),
                                    static_cast<unsigned>(aPair.mBitB),
                                    static_cast<unsigned>(aMask & aColumnMask));
                    }
                    std::fflush(stdout);
                    XCTFail("Test %zu: mask %c must select two different columns on row %zu.",
                            aTestNumber, aMaskName, aRowIndex + 1U);
                    return;
                }
            }

            // Test 13: (A | B) | (C | D) covers 6+ bits (layers A-B).
            const auto aCoverageAB = static_cast<std::uint8_t>(aMaskA | aMaskB | aMaskC | aMaskD);
            if (!IsSixorMoreBits(aCoverageAB)) {
                std::printf("Test 13 failed: plane=%zu, trial=%zu, masks A-D=%02X %02X %02X %02X, combined=0x%02X, bit count=%d (expected >=6).\n",
                            aPlaneIndex, aTrial, static_cast<unsigned>(aMaskA), static_cast<unsigned>(aMaskB),
                            static_cast<unsigned>(aMaskC), static_cast<unsigned>(aMaskD),
                            static_cast<unsigned>(aCoverageAB), std::popcount(aCoverageAB));
                std::fflush(stdout);
                XCTFail("Test 13: masks A-D must cover at least six bit positions.");
                return;
            }

            // Test 14: (C | D) | (E | F) covers 6+ bits (layers B-C).
            const auto aCoverageBC = static_cast<std::uint8_t>(aMaskC | aMaskD | aMaskE | aMaskF);
            if (!IsSixorMoreBits(aCoverageBC)) {
                std::printf("Test 14 failed: plane=%zu, trial=%zu, masks C-F=%02X %02X %02X %02X, combined=0x%02X, bit count=%d (expected >=6).\n",
                            aPlaneIndex, aTrial, static_cast<unsigned>(aMaskC), static_cast<unsigned>(aMaskD),
                            static_cast<unsigned>(aMaskE), static_cast<unsigned>(aMaskF),
                            static_cast<unsigned>(aCoverageBC), std::popcount(aCoverageBC));
                std::fflush(stdout);
                XCTFail("Test 14: masks C-F must cover at least six bit positions.");
                return;
            }

            // Test 15: (E | F) | (G | H) covers 6+ bits (layers C-D).
            const auto aCoverageCD = static_cast<std::uint8_t>(aMaskE | aMaskF | aMaskG | aMaskH);
            if (!IsSixorMoreBits(aCoverageCD)) {
                std::printf("Test 15 failed: plane=%zu, trial=%zu, masks E-H=%02X %02X %02X %02X, combined=0x%02X, bit count=%d (expected >=6).\n",
                            aPlaneIndex, aTrial, static_cast<unsigned>(aMaskE), static_cast<unsigned>(aMaskF),
                            static_cast<unsigned>(aMaskG), static_cast<unsigned>(aMaskH),
                            static_cast<unsigned>(aCoverageCD), std::popcount(aCoverageCD));
                std::fflush(stdout);
                XCTFail("Test 15: masks E-H must cover at least six bit positions.");
                return;
            }
            
            // Test 16: A | B | C | D | E | F covers 7+ bits (layers A-C).
            const auto aCoverageABC = static_cast<std::uint8_t>(aMaskA | aMaskB | aMaskC | aMaskD | aMaskE | aMaskF);
            if (std::popcount(aCoverageABC) < 7) {
                std::printf("Test 16 failed: plane=%zu, trial=%zu, masks A-F=%02X %02X %02X %02X %02X %02X, combined=0x%02X, bit count=%d (expected >=7).\n",
                            aPlaneIndex, aTrial, static_cast<unsigned>(aMaskA), static_cast<unsigned>(aMaskB),
                            static_cast<unsigned>(aMaskC), static_cast<unsigned>(aMaskD),
                            static_cast<unsigned>(aMaskE), static_cast<unsigned>(aMaskF),
                            static_cast<unsigned>(aCoverageABC), std::popcount(aCoverageABC));
                std::fflush(stdout);
                XCTFail("Test 16: masks A-F must cover at least seven bit positions.");
                return;
            }

            // Test 17: C | D | E | F | G | H covers 7+ bits (layers B-D).
            const auto aCoverageBCD = static_cast<std::uint8_t>(aMaskC | aMaskD | aMaskE | aMaskF | aMaskG | aMaskH);
            if (std::popcount(aCoverageBCD) < 7) {
                std::printf("Test 17 failed: plane=%zu, trial=%zu, masks C-H=%02X %02X %02X %02X %02X %02X, combined=0x%02X, bit count=%d (expected >=7).\n",
                            aPlaneIndex, aTrial, static_cast<unsigned>(aMaskC), static_cast<unsigned>(aMaskD),
                            static_cast<unsigned>(aMaskE), static_cast<unsigned>(aMaskF),
                            static_cast<unsigned>(aMaskG), static_cast<unsigned>(aMaskH),
                            static_cast<unsigned>(aCoverageBCD), std::popcount(aCoverageBCD));
                std::fflush(stdout);
                XCTFail("Test 17: masks C-H must cover at least seven bit positions.");
                return;
            }

            // Test 18 (disabled): A | B | C | D | E | F | G | H == 0xFF.
            
            const auto aCoverageABCD = static_cast<std::uint8_t>(aMaskA | aMaskB | aMaskC | aMaskD | aMaskE | aMaskF | aMaskG | aMaskH);
            if (aCoverageABCD != 0xFFU) {
                const auto aMissingBits = static_cast<std::uint8_t>(~aCoverageABCD);
                std::printf("Test 18 failed: plane=%zu, trial=%zu, masks A-H=%02X %02X %02X %02X %02X %02X %02X %02X, combined=0x%02X (expected 0xFF), missing bits=0x%02X.\n",
                            aPlaneIndex, aTrial, static_cast<unsigned>(aMaskA), static_cast<unsigned>(aMaskB),
                            static_cast<unsigned>(aMaskC), static_cast<unsigned>(aMaskD),
                            static_cast<unsigned>(aMaskE), static_cast<unsigned>(aMaskF),
                            static_cast<unsigned>(aMaskG), static_cast<unsigned>(aMaskH),
                            static_cast<unsigned>(aCoverageABCD), static_cast<unsigned>(aMissingBits));
                std::fflush(stdout);
                XCTFail("Test 18: masks A-H must cover all eight bit positions.");
                return;
            }
            
            
        }
        
        
    }
    
    
}

@end
