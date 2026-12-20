#include "TwoRavenMock.hpp"

#include <vector>

TwoRavenMock::TwoRavenMock(Shift pShiftA, Shift pShiftB, const std::uint8_t *pMaterial) : TwoCrowMock(pShiftA, pShiftB), mMaterial(pMaterial) {
    
}

bool TwoRavenMock::SealData(const std::uint8_t *pSource,
                            std::uint8_t *pWorker,
                            std::uint8_t *pDestination,
                            std::size_t pLength) const {
    if (pLength == 0) {
        return true;
    }
    if (pSource == nullptr || pDestination == nullptr || mMaterial == nullptr) {
        return false;
    }

    // First let Crow rotate the two pairs of rows.
    if (!TwoCrowMock::SealData(pSource, NULL, pDestination, pLength)) {
        return false;
    }

    // Then XOR all eight bits of each finished byte with its material byte.
    for (std::size_t aIndex=0; aIndex<pLength; aIndex++) {
        pDestination[aIndex] ^= mMaterial[aIndex];
    }

    return true;
}

bool TwoRavenMock::UnsealData(const std::uint8_t *pSource,
                              std::uint8_t *pWorker,
                              std::uint8_t *pDestination,
                              std::size_t pLength) const {
    if (pLength == 0) {
        return true;
    }
    if (pSource == nullptr || pDestination == nullptr || mMaterial == nullptr) {
        return false;
    }

    // XOR a second time to recover Crow's output without changing the source
    for (std::size_t aIndex=0; aIndex<pLength; aIndex++) {
        pWorker[aIndex] = pSource[aIndex] ^ mMaterial[aIndex];
    }

    // Now Crow can undo both rotations.
    return TwoCrowMock::UnsealData(pWorker, NULL, pDestination, pLength);
}
