//
//  TwoCrowMock.hpp
//  ScrambleTests
//
//  Created by Icarus Brown on 12/20/26.
//

#ifndef TwoCrowMock_hpp
#define TwoCrowMock_hpp

#include <cstddef>
#include <cstdint>

// Example: TwoCrowMock aCrow({0b00000101, 3}, {0b01010000, 1});
// Rows 0 and 2 move forward 3 bytes. Rows 4 and 6 move forward 1 byte.
// Rows 1, 3, 5 and 7 stay in their original byte.
class TwoCrowMock {
public:
    struct Shift {
        std::uint8_t mMask;
        std::size_t  mRotation;
    };

    TwoCrowMock(Shift pShiftA, Shift pShiftB);
    virtual ~TwoCrowMock() = default;

    Shift mShifts[2];

    // Use separate source and destination buffers. pWorker can be nullptr.
    virtual bool SealData(const std::uint8_t *pSource,
                          std::uint8_t *pWorker,
                          std::uint8_t *pDestination,
                          std::size_t pLength) const;

    virtual bool UnsealData(const std::uint8_t *pSource,
                            std::uint8_t *pWorker,
                            std::uint8_t *pDestination,
                            std::size_t pLength) const;

private:
    bool HasValidInputs(const std::uint8_t *pSource,
                        const std::uint8_t *pDestination,
                        std::size_t pLength) const;
};

#endif /* TwoCrowMock_hpp */
