//
//  TwoCrowMock.cpp
//  ScrambleTests
//
//  Created by Icarus Brown on 12/20/26.
//

#include "TwoCrowMock.hpp"

#include <cstring>

TwoCrowMock::TwoCrowMock(Shift pShiftA, Shift pShiftB) {
    mShifts[0] = pShiftA;
    mShifts[1] = pShiftB;
}

bool TwoCrowMock::SealData(const std::uint8_t *pSource,
                           std::uint8_t *pWorker,
                           std::uint8_t *pDestination,
                           std::size_t pLength) const {
    (void)pWorker;
    if (pLength == 0) {
        return true;
    }
    if (!HasValidInputs(pSource, pDestination, pLength)) {
        return false;
    }
    
    std::memcpy(pDestination, pSource, pLength);

    // Move each pair forward by reading from the byte behind us.
    for (std::size_t aDestIndex=0; aDestIndex<pLength; aDestIndex++) {
        std::uint8_t aMask = mShifts[0].mMask;
        std::uint8_t aAntiMask = static_cast<std::uint8_t>(~aMask);
        std::size_t aRotation = mShifts[0].mRotation % pLength;
        std::size_t aSourceIndex = (aDestIndex + pLength - aRotation) % pLength;
        pDestination[aDestIndex] &= aAntiMask;
        pDestination[aDestIndex] |= (pSource[aSourceIndex] & aMask);
    }
    
    for (std::size_t aDestIndex=0; aDestIndex<pLength; aDestIndex++) {
        std::uint8_t aMask = mShifts[1].mMask;
        std::uint8_t aAntiMask = static_cast<std::uint8_t>(~aMask);
        std::size_t aRotation = mShifts[1].mRotation % pLength;
        std::size_t aSourceIndex = (aDestIndex + pLength - aRotation) % pLength;
        pDestination[aDestIndex] &= aAntiMask;
        pDestination[aDestIndex] |= (pSource[aSourceIndex] & aMask);
    }

    return true;
}

bool TwoCrowMock::UnsealData(const std::uint8_t *pSource,
                             std::uint8_t *pWorker,
                             std::uint8_t *pDestination,
                             std::size_t pLength) const {
    (void)pWorker;
    if (pLength == 0) {
        return true;
    }
    if (!HasValidInputs(pSource, pDestination, pLength)) {
        return false;
    }

    std::memcpy(pDestination, pSource, pLength);

    // Undo shift 1 first, then shift 0. Look ahead to where each pair landed.
    for (std::size_t aDestIndex=0; aDestIndex<pLength; aDestIndex++) {
        std::uint8_t aMask = mShifts[1].mMask;
        std::uint8_t aAntiMask = static_cast<std::uint8_t>(~aMask);
        std::size_t aRotation = mShifts[1].mRotation % pLength;
        std::size_t aSourceIndex = (aDestIndex + aRotation) % pLength;
        pDestination[aDestIndex] &= aAntiMask;
        pDestination[aDestIndex] |= (pSource[aSourceIndex] & aMask);
    }

    for (std::size_t aDestIndex=0; aDestIndex<pLength; aDestIndex++) {
        std::uint8_t aMask = mShifts[0].mMask;
        std::uint8_t aAntiMask = static_cast<std::uint8_t>(~aMask);
        std::size_t aRotation = mShifts[0].mRotation % pLength;
        std::size_t aSourceIndex = (aDestIndex + aRotation) % pLength;
        pDestination[aDestIndex] &= aAntiMask;
        pDestination[aDestIndex] |= (pSource[aSourceIndex] & aMask);
    }

    return true;
}

bool TwoCrowMock::HasValidInputs(const std::uint8_t *pSource,
                                 const std::uint8_t *pDestination,
                                 std::size_t pLength) const {
    
    const std::uint8_t aMaskA = mShifts[0].mMask;
    const std::uint8_t aMaskB = mShifts[1].mMask;
    if ((aMaskA & aMaskB) != 0) {
        return false;
    }

    return true;
}
