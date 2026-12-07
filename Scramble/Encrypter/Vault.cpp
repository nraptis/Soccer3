#include "Vault.hpp"

#include "RBPSchemeData.hpp"

#include <stdexcept>

namespace {
constexpr std::size_t kPackedRowBytes = Kernel::kBlockBytes / 4U;

bool Overlaps(const std::uint8_t *pFirst, std::size_t pFirstLength,
              const std::uint8_t *pSecond, std::size_t pSecondLength) {
    const std::uintptr_t aFirst = reinterpret_cast<std::uintptr_t>(pFirst);
    const std::uintptr_t aSecond = reinterpret_cast<std::uintptr_t>(pSecond);
    if (aFirst <= aSecond) {
        return aSecond - aFirst < pFirstLength;
    }
    return aFirst - aSecond < pSecondLength;
}

} // namespace

Vault::~Vault() {
    Clear();
}

std::size_t Vault::RoundCountForStrength(EncryptionStrength pStrength) {
    switch (pStrength) {
        case EncryptionStrength::kWeak:   return 2U;
        case EncryptionStrength::kNormal: return 3U;
        case EncryptionStrength::kStrong: return 4U;
    }
    return 0U;
}

VaultStack *Vault::GetStack(std::size_t pStackIndex) {
    return pStackIndex < mStackCount ? mStackList[pStackIndex] : nullptr;
}

VaultPass *Vault::GetPass(std::size_t pStackIndex, std::size_t pPassIndex) {
    VaultStack *aStack = GetStack(pStackIndex);
    return aStack != nullptr ? aStack->GetPass(pPassIndex) : nullptr;
}

const VaultStack *Vault::GetStack(std::size_t pStackIndex) const {
    return pStackIndex < mStackCount ? mStackList[pStackIndex] : nullptr;
}

const VaultPass *Vault::GetPass(std::size_t pStackIndex, std::size_t pPassIndex) const {
    const VaultStack *aStack = GetStack(pStackIndex);
    return aStack != nullptr ? aStack->GetPass(pPassIndex) : nullptr;
}

void Vault::Build(EncryptionStrength pStrength, const RBPSchemeCipherData *pScheme,
                  std::uint8_t *const *pMaterials, std::uint8_t *pPackedRows) {
    const std::size_t aStackCount = RoundCountForStrength(pStrength);
    if (aStackCount == 0U || pScheme == nullptr || pMaterials == nullptr || pPackedRows == nullptr) {
        throw std::invalid_argument("Invalid Vault build input");
    }

    BitPlanePair aToadBitPairs[kMaxStackCount][4][4];
    std::uint8_t aFreeRotationMasks[kMaxStackCount][4][2];
    std::size_t aFreeRotationAmounts[kMaxStackCount][4][2];
    for (std::size_t aStack = 0U; aStack < aStackCount; ++aStack) {
        ReadStackSettings(&pScheme->mRounds[aStack], aToadBitPairs[aStack],
                          aFreeRotationMasks[aStack], aFreeRotationAmounts[aStack]);
    }

    Zero();
    try {
        std::size_t aMaterialCount = 8U;
        if (pStrength == EncryptionStrength::kWeak) {
            aMaterialCount = 4U;
        } else if (pStrength == EncryptionStrength::kStrong) {
            aMaterialCount = 16U;
        }
        for (std::size_t i = 0U; i < aMaterialCount; ++i) {
            if (pMaterials[i] == nullptr ||
                Overlaps(pMaterials[i], Kernel::kBlockBytes, pPackedRows, kPackedRowBytes)) {
                throw std::invalid_argument("Invalid Vault material buffer");
            }
        }

        mStackList = new VaultStack *[aStackCount];
        if (pStrength == EncryptionStrength::kWeak) {
            AddStack(aToadBitPairs[0], pScheme->mToadWindowRotations[0],
                     aFreeRotationMasks[0], aFreeRotationAmounts[0],
                     pPackedRows,
                     pMaterials[0], pMaterials[1], true);

            AddStack(aToadBitPairs[1], pScheme->mToadWindowRotations[1],
                     aFreeRotationMasks[1], aFreeRotationAmounts[1],
                     pPackedRows,
                     pMaterials[2], pMaterials[3], false);
        } else if (pStrength == EncryptionStrength::kNormal) {
            AddStack(aToadBitPairs[0], pScheme->mToadWindowRotations[0],
                     aFreeRotationMasks[0], aFreeRotationAmounts[0],
                     pPackedRows,
                     pMaterials[0], pMaterials[1], pMaterials[2]);

            AddStack(aToadBitPairs[1], pScheme->mToadWindowRotations[1],
                     aFreeRotationMasks[1], aFreeRotationAmounts[1],
                     pPackedRows,
                     pMaterials[3], pMaterials[4], pMaterials[5]);

            AddStack(aToadBitPairs[2], pScheme->mToadWindowRotations[2],
                     aFreeRotationMasks[2], aFreeRotationAmounts[2],
                     pPackedRows,
                     pMaterials[6], pMaterials[7], false);
        } else {
            AddStack(aToadBitPairs[0], pScheme->mToadWindowRotations[0],
                     aFreeRotationMasks[0], aFreeRotationAmounts[0],
                     pPackedRows,
                     pMaterials[0], pMaterials[1], pMaterials[2], pMaterials[3], true);

            AddStack(aToadBitPairs[1], pScheme->mToadWindowRotations[1],
                     aFreeRotationMasks[1], aFreeRotationAmounts[1],
                     pPackedRows,
                     pMaterials[4], pMaterials[5], pMaterials[6], pMaterials[7], true);

            AddStack(aToadBitPairs[2], pScheme->mToadWindowRotations[2],
                     aFreeRotationMasks[2], aFreeRotationAmounts[2],
                     pPackedRows,
                     pMaterials[8], pMaterials[9], pMaterials[10], pMaterials[11], true);

            AddStack(aToadBitPairs[3], pScheme->mToadWindowRotations[3],
                     aFreeRotationMasks[3], aFreeRotationAmounts[3],
                     pPackedRows,
                     pMaterials[12], pMaterials[13], pMaterials[14], pMaterials[15], false);
        }
        mPackedRows = pPackedRows;
    } catch (...) {
        Zero();
        throw;
    }
}

void Vault::ReadStackSettings(const RBPRoundCipherData *pRound,
                              BitPlanePair pToadBitPairs[4][4],
                              std::uint8_t pFreeRotationMasks[4][2],
                              std::size_t pFreeRotationAmounts[4][2]) {
    for (std::size_t aLayer = 0U; aLayer < 4U; ++aLayer) {
        const RBPRoundSliceCipherData *aSlice = &pRound->mSlices[aLayer];
        for (std::size_t aStage = 0U; aStage < 4U; ++aStage) {
            pToadBitPairs[aLayer][aStage] = aSlice->mToadBitPairs[aStage];
        }
        for (std::size_t aShift = 0U; aShift < 2U; ++aShift) {
            pFreeRotationMasks[aLayer][aShift] = aSlice->mFreeRotations[aShift].mMask;
            pFreeRotationAmounts[aLayer][aShift] = aSlice->mFreeRotations[aShift].mRotation;
        }
    }
}

void Vault::AddStack(const BitPlanePair pToadBitPairs[4][4],
                     const std::uint16_t pToadWindowShifts[4][4][4],
                     const std::uint8_t pFreeRotationMasks[4][2],
                     const std::size_t pFreeRotationAmounts[4][2],
                     std::uint8_t *pPackedRows,
                     std::uint8_t *pMaterialA, std::uint8_t *pMaterialB,
                     bool pIncludeTailReverse) {
    VaultStack *aStack = new VaultStack();
    mStackList[mStackCount++] = aStack;
    aStack->Configure(pToadBitPairs, pToadWindowShifts,
                      pFreeRotationMasks, pFreeRotationAmounts,
                      pPackedRows, pMaterialA, pMaterialB, pIncludeTailReverse);
}

void Vault::AddStack(const BitPlanePair pToadBitPairs[4][4],
                     const std::uint16_t pToadWindowShifts[4][4][4],
                     const std::uint8_t pFreeRotationMasks[4][2],
                     const std::size_t pFreeRotationAmounts[4][2],
                     std::uint8_t *pPackedRows,
                     std::uint8_t *pMaterialA, std::uint8_t *pMaterialB,
                     std::uint8_t *pMaterialC) {
    VaultStack *aStack = new VaultStack();
    mStackList[mStackCount++] = aStack;
    aStack->Configure(pToadBitPairs, pToadWindowShifts,
                      pFreeRotationMasks, pFreeRotationAmounts,
                      pPackedRows, pMaterialA, pMaterialB, pMaterialC);
}

void Vault::AddStack(const BitPlanePair pToadBitPairs[4][4],
                     const std::uint16_t pToadWindowShifts[4][4][4],
                     const std::uint8_t pFreeRotationMasks[4][2],
                     const std::size_t pFreeRotationAmounts[4][2],
                     std::uint8_t *pPackedRows,
                     std::uint8_t *pMaterialA, std::uint8_t *pMaterialB,
                     std::uint8_t *pMaterialC, std::uint8_t *pMaterialD,
                     bool pIncludeTailReverse) {
    VaultStack *aStack = new VaultStack();
    mStackList[mStackCount++] = aStack;
    aStack->Configure(pToadBitPairs, pToadWindowShifts,
                      pFreeRotationMasks, pFreeRotationAmounts,
                      pPackedRows, pMaterialA, pMaterialB, pMaterialC, pMaterialD, pIncludeTailReverse);
}

void Vault::Clear() {
    for (std::size_t aStackIndex = 0U; aStackIndex < mStackCount; ++aStackIndex) {
        delete mStackList[aStackIndex];
    }
    delete [] mStackList;
    mStackList = nullptr;
    mStackCount = 0U;
    mPackedRows = nullptr;
}

void Vault::Zero() {
    for (std::size_t aStackIndex = 0U; aStackIndex < mStackCount; ++aStackIndex) {
        mStackList[aStackIndex]->Zero();
    }
    Clear();
}

bool Vault::SealData(const std::uint8_t *pSource, std::uint8_t *pWorkerA,
                     std::uint8_t *pWorkerB, std::uint8_t *pDestination,
                     std::size_t pLength, KernelErrorCode *pErrorCode) const {
    if (pLength == 0U) {
        SetKernelErrorCode(pErrorCode, KernelErrorCode::kNone);
        return true;
    }
    if (!ValidateBuffers(pSource, pWorkerA, pWorkerB, pDestination, pLength, pErrorCode)) {
        return false;
    }

    const std::uint8_t *aInput = pSource;
    for (std::size_t aStackIndex = 0U; aStackIndex < mStackCount; ++aStackIndex) {
        const VaultStack *aStack = mStackList[aStackIndex];
        if (!aStack->SealData(aInput, pWorkerA, pWorkerB, pDestination, pLength, pErrorCode)) {
            return false;
        }
        aInput = pDestination;
    }
    SetKernelErrorCode(pErrorCode, KernelErrorCode::kNone);
    return true;
}

bool Vault::UnsealData(const std::uint8_t *pSource, std::uint8_t *pWorkerA,
                       std::uint8_t *pWorkerB, std::uint8_t *pDestination,
                       std::size_t pLength, KernelErrorCode *pErrorCode) const {
    if (pLength == 0U) {
        SetKernelErrorCode(pErrorCode, KernelErrorCode::kNone);
        return true;
    }
    if (!ValidateBuffers(pSource, pWorkerA, pWorkerB, pDestination, pLength, pErrorCode)) {
        return false;
    }

    const std::uint8_t *aInput = pSource;
    for (std::size_t aStackIndex = 0U; aStackIndex < mStackCount; ++aStackIndex) {
        const VaultStack *aStack = mStackList[mStackCount - 1U - aStackIndex];
        if (!aStack->UnsealData(aInput, pWorkerA, pWorkerB, pDestination, pLength, pErrorCode)) {
            return false;
        }
        aInput = pDestination;
    }
    SetKernelErrorCode(pErrorCode, KernelErrorCode::kNone);
    return true;
}

bool Vault::ValidateBuffers(const std::uint8_t *pSource, const std::uint8_t *pWorkerA,
                            const std::uint8_t *pWorkerB, const std::uint8_t *pDestination,
                            std::size_t pLength, KernelErrorCode *pErrorCode) const {
    if (pLength != Kernel::kBlockBytes) {
        SetKernelErrorCode(pErrorCode, KernelErrorCode::kInvalidLength);
        return false;
    }
    if (!IsBuilt()) {
        SetKernelErrorCode(pErrorCode, KernelErrorCode::kInvalidParameter);
        return false;
    }

    constexpr std::size_t kBufferCount = 4U;
    const std::uint8_t *const aBuffers[kBufferCount] = {pSource, pWorkerA, pWorkerB, pDestination};
    for (const std::uint8_t *aBuffer : aBuffers) {
        if (aBuffer == nullptr) {
            SetKernelErrorCode(pErrorCode, KernelErrorCode::kNullBuffer);
            return false;
        }
    }
    for (std::size_t i = 0U; i < kBufferCount; ++i) {
        if (Overlaps(aBuffers[i], pLength, mPackedRows, kPackedRowBytes)) {
            SetKernelErrorCode(pErrorCode, KernelErrorCode::kAliasedBuffer);
            return false;
        }
        for (std::size_t j = i + 1U; j < kBufferCount; ++j) {
            if (Overlaps(aBuffers[i], pLength, aBuffers[j], pLength)) {
                SetKernelErrorCode(pErrorCode, KernelErrorCode::kAliasedBuffer);
                return false;
            }
        }
    }

    for (std::size_t i = 0U; i < mStackCount; ++i) {
        const VaultStack *aStack = mStackList[i];
        for (std::size_t j = 0U; j < aStack->GetPassCount(); ++j) {
            const std::uint8_t *aMaterial = aStack->GetPass(j)->GetMaterial();
            if (aMaterial != nullptr &&
                (Overlaps(aMaterial, Kernel::kBlockBytes, pWorkerA, pLength) ||
                 Overlaps(aMaterial, Kernel::kBlockBytes, pWorkerB, pLength) ||
                 Overlaps(aMaterial, Kernel::kBlockBytes, pDestination, pLength))) {
                SetKernelErrorCode(pErrorCode, KernelErrorCode::kAliasedBuffer);
                return false;
            }
        }
    }
    return true;
}
