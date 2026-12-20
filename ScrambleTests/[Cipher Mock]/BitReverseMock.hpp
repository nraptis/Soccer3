#ifndef BitReverseMock_hpp
#define BitReverseMock_hpp

#include <cstddef>
#include <cstdint>

class BitReverseMock {
public:
    // Reverse the bits within each byte. The bytes stay in the same order.
    bool SealData(const std::uint8_t *pSource,
                  std::uint8_t *pWorker,
                  std::uint8_t *pDestination,
                  std::size_t pLength) const;

    bool UnsealData(const std::uint8_t *pSource,
                    std::uint8_t *pWorker,
                    std::uint8_t *pDestination,
                    std::size_t pLength) const;
};

#endif /* BitReverseMock_hpp */
