#include "BitReverseMock.hpp"

bool BitReverseMock::SealData(const std::uint8_t *pSource,
                              std::uint8_t *pWorker,
                              std::uint8_t *pDestination,
                              std::size_t pLength) const {
    (void)pWorker;
    if (pLength == 0) {
        return true;
    }
    if (pSource == nullptr || pDestination == nullptr) {
        return false;
    }

    for (std::size_t aIndex=0; aIndex<pLength; aIndex++) {
        const std::uint8_t aByte = pSource[aIndex];
        std::uint8_t aWord = 0;

        aWord |= ((aByte >> 0) & 1U) << 7;
        aWord |= ((aByte >> 1) & 1U) << 6;
        aWord |= ((aByte >> 2) & 1U) << 5;
        aWord |= ((aByte >> 3) & 1U) << 4;
        aWord |= ((aByte >> 4) & 1U) << 3;
        aWord |= ((aByte >> 5) & 1U) << 2;
        aWord |= ((aByte >> 6) & 1U) << 1;
        aWord |= ((aByte >> 7) & 1U) << 0;

        pDestination[aIndex] = aWord;
    }

    return true;
}

bool BitReverseMock::UnsealData(const std::uint8_t *pSource,
                                std::uint8_t *pWorker,
                                std::uint8_t *pDestination,
                                std::size_t pLength) const {
    // Reversing the same eight bits again restores the original byte.
    return SealData(pSource, pWorker, pDestination, pLength);
}
