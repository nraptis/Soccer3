#include "Cryptex.hpp"
#include "../Composer/Soccer3.hpp"
#include "FourToad.hpp"
#include "PasswordXORCipher.hpp"
#include "FourCrow.hpp"
#include "FourRaven.hpp"
#include "BitReverseCipher.hpp"

void Cryptex::Clear() {
    mLayerAA.Clear();
    mLayerAB.Clear();
    mLayerAC.Clear();
    mLayerAD.Clear();
    mLayerBA.Clear();
    mLayerBB.Clear();
    mLayerBC.Clear();
    mLayerBD.Clear();
    mMaterialCount = 0U;
    mBuilt = false;
}

void Cryptex::Zero() {
    mLayerAA.Zero();
    mLayerAB.Zero();
    mLayerAC.Zero();
    mLayerAD.Zero();
    mLayerBA.Zero();
    mLayerBB.Zero();
    mLayerBC.Zero();
    mLayerBD.Zero();
    Clear();
    mStrength = EncryptionStrength::kNormal;
}


bool Cryptex::SealData(const std::uint8_t *pSource, std::uint8_t *pWorkerA,
                       std::uint8_t *pWorkerB, std::uint8_t *pDestination,
                       std::size_t pLength, CipherErrorCode *pErrorCode) const {
    return Apply(false, pSource, pWorkerA, pWorkerB, pDestination, pLength, pErrorCode);
}

bool Cryptex::UnsealData(const std::uint8_t *pSource, std::uint8_t *pWorkerA,
                         std::uint8_t *pWorkerB, std::uint8_t *pDestination,
                         std::size_t pLength, CipherErrorCode *pErrorCode) const {
    return Apply(true, pSource, pWorkerA, pWorkerB, pDestination, pLength, pErrorCode);
}

bool Cryptex::Apply(bool pUnseal, const std::uint8_t *pSource, std::uint8_t *pWorkerA,
                    std::uint8_t *pWorkerB, std::uint8_t *pDestination,
                    std::size_t pLength, CipherErrorCode *pErrorCode) const {
    const CryptexLayer *aLayers[kLayerCount] = {
        &mLayerAA, &mLayerAB, &mLayerAC, &mLayerAD,
        &mLayerBA, &mLayerBB, &mLayerBC, &mLayerBD
    };
    if (pLength == 0U) {
        SetCipherErrorCode(pErrorCode, CipherErrorCode::kNone);
        return true;
    }
    
    const std::uint8_t *aBuffers[] = {pSource, pWorkerA, pWorkerB, pDestination};
    for (const auto *aBuffer : aBuffers) {
        if (aBuffer == nullptr) {
            SetCipherErrorCode(pErrorCode, CipherErrorCode::kNullBuffer);
            return false;
        }
    }
    for (std::size_t aFirst = 0U; aFirst < 4U; ++aFirst) {
        for (std::size_t aSecond = aFirst + 1U; aSecond < 4U; ++aSecond) {
            const auto aFirstAddress = reinterpret_cast<std::uintptr_t>(aBuffers[aFirst]);
            const auto aSecondAddress = reinterpret_cast<std::uintptr_t>(aBuffers[aSecond]);
            const auto aDistance = aFirstAddress < aSecondAddress
                ? aSecondAddress - aFirstAddress : aFirstAddress - aSecondAddress;
            if (aDistance < pLength) {
                SetCipherErrorCode(pErrorCode, CipherErrorCode::kAliasedBuffer);
                return false;
            }
        }
    }

    const std::uint8_t *aInput = pSource;
    for (std::size_t aStep = 0U; aStep < kLayerCount; ++aStep) {
        const bool aLast = aStep + 1U == kLayerCount;
        std::uint8_t *aOutput = aLast ? pDestination : ((aStep & 1U) == 0U ? pWorkerA : pWorkerB);
        // Keep three distinct buffers available to each CryptexLayer.
        // Destination is temporary scratch until the final layer writes it.
        std::uint8_t *aScratch = aStep == 0U ? pWorkerB
            : (aLast ? (aInput == pWorkerA ? pWorkerB : pWorkerA) : pDestination);
        const auto *aLayer = aLayers[pUnseal ? kLayerCount - 1U - aStep : aStep];
        const bool aSuccess = pUnseal
            ? aLayer->UnsealData(aInput, aScratch, aOutput, pLength, pErrorCode)
            : aLayer->SealData(aInput, aScratch, aOutput, pLength, pErrorCode);
        if (!aSuccess) return false;
        aInput = aOutput;
    }
    SetCipherErrorCode(pErrorCode, CipherErrorCode::kNone);
    return true;
}
