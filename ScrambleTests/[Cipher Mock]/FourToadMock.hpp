//
//  FourToadMock.hpp
//  ScrambleTests
//
//  Created by Icarus Brown on 12/19/26.
//

#ifndef FourToadMock_hpp
#define FourToadMock_hpp

#include <array>
#include <cstddef>
#include <cstdint>


// Readable scalar reference for FourToadKernel. Each of four successive stages:
//   1. Preserves two bit positions (rows) in EVERY byte of the block.
//   2. Samples those rows at the same offset in four rotated 256-byte windows.
//   3. Packs the pairs and flips all six writable bits if both gate bits are set.
//   4. Adds that six-bit key to the current byte's six writable bits mod 64.
//
// Unseal subtracts instead of adding and runs stages 4, 3, 2, 1.
// The row numbers refer to bit positions: row 0 is 0b00000001, row 7 is
// 0b10000000.
class FourToadMock {
public:
    
    // Same parameter layout and meaning as FourToadKernel::Stage.
    struct Stage {
        std::size_t                     mRowA;
        std::size_t                     mRowB;
        std::array<std::size_t, 4>      mWindowRotations;
    };
    
    FourToadMock(Stage pStageA,
                 Stage pStageB,
                 Stage pStageC,
                 Stage pStageD);
    
    // Stored in encryption order. Different stages can protect different rows.
    Stage                               mStages[4];
    
    // Read one byte from the selected source window and return 0b000000BA.
    std::uint8_t                        GetPackedByte(const std::uint8_t *pSource,
                                                      std::size_t pRowA,
                                                      std::size_t pRowB,
                                                      std::size_t pWindow,
                                                      std::size_t pByteIndexInWindow) const;
    
    std::uint8_t                        ZeroRows(std::uint8_t pSourceByte,
                                                             std::size_t pRowA,
                                                             std::size_t pRowB);
    
    bool                                SealData(const std::uint8_t *pSource,
                                                 std::uint8_t *pWorker,
                                                 std::uint8_t *pDestination,
                                                 std::size_t pLength) const;
    bool                                UnsealData(const std::uint8_t *pSource,
                                                   std::uint8_t *pWorker,
                                                   std::uint8_t *pDestination,
                                                   std::size_t pLength) const;
    
};

#endif /* FourToadMock_hpp */
