#include "VaultStack.hpp"

VaultStack::~VaultStack() {
    Clear();
}

void VaultStack::Configure(const BitPlanePair pToadBitPairs[4][4],
                           const std::uint16_t pToadWindowShifts[4][4][4],
                           const std::uint8_t pFreeRotationMasks[4][2],
                           const std::size_t pFreeRotationAmounts[4][2],
                           std::uint8_t *pPackedRows,
                           std::uint8_t *pMaterialA, std::uint8_t *pMaterialB,
                           bool pIncludeTailReverse) {
    Clear();
    mPassList = new VaultPass *[kPassCount];

    VaultPass *aPassA = AddPass();
    aPassA->Configure(pToadBitPairs[0], pToadWindowShifts[0],
                      pFreeRotationMasks[0], pFreeRotationAmounts[0],
                      pPackedRows, pMaterialA, false);

    VaultPass *aPassB = AddPass();
    aPassB->Configure(pToadBitPairs[1], pToadWindowShifts[1],
                      pFreeRotationMasks[1], pFreeRotationAmounts[1],
                      pPackedRows, pMaterialB, false);

    VaultPass *aPassC = AddPass();
    aPassC->Configure(pToadBitPairs[2], pToadWindowShifts[2],
                      pFreeRotationMasks[2], pFreeRotationAmounts[2],
                      pPackedRows, false);

    VaultPass *aPassD = AddPass();
    aPassD->Configure(pToadBitPairs[3], pToadWindowShifts[3],
                      pFreeRotationMasks[3], pFreeRotationAmounts[3],
                      pPackedRows, pIncludeTailReverse);
}

void VaultStack::Configure(const BitPlanePair pToadBitPairs[4][4],
                           const std::uint16_t pToadWindowShifts[4][4][4],
                           const std::uint8_t pFreeRotationMasks[4][2],
                           const std::size_t pFreeRotationAmounts[4][2],
                           std::uint8_t *pPackedRows,
                           std::uint8_t *pMaterialA, std::uint8_t *pMaterialB,
                           std::uint8_t *pMaterialC) {
    Clear();
    mPassList = new VaultPass *[kPassCount];

    VaultPass *aPassA = AddPass();
    aPassA->Configure(pToadBitPairs[0], pToadWindowShifts[0],
                      pFreeRotationMasks[0], pFreeRotationAmounts[0],
                      pPackedRows, pMaterialA, false);

    VaultPass *aPassB = AddPass();
    aPassB->Configure(pToadBitPairs[1], pToadWindowShifts[1],
                      pFreeRotationMasks[1], pFreeRotationAmounts[1],
                      pPackedRows, pMaterialB, false);

    VaultPass *aPassC = AddPass();
    aPassC->Configure(pToadBitPairs[2], pToadWindowShifts[2],
                      pFreeRotationMasks[2], pFreeRotationAmounts[2],
                      pPackedRows, pMaterialC, false);

    VaultPass *aPassD = AddPass();
    aPassD->Configure(pToadBitPairs[3], pToadWindowShifts[3],
                      pFreeRotationMasks[3], pFreeRotationAmounts[3],
                      pPackedRows, true);
}

void VaultStack::Configure(const BitPlanePair pToadBitPairs[4][4],
                           const std::uint16_t pToadWindowShifts[4][4][4],
                           const std::uint8_t pFreeRotationMasks[4][2],
                           const std::size_t pFreeRotationAmounts[4][2],
                           std::uint8_t *pPackedRows,
                           std::uint8_t *pMaterialA, std::uint8_t *pMaterialB,
                           std::uint8_t *pMaterialC, std::uint8_t *pMaterialD,
                           bool pIncludeTailReverse) {
    Clear();
    mPassList = new VaultPass *[kPassCount];

    VaultPass *aPassA = AddPass();
    aPassA->Configure(pToadBitPairs[0], pToadWindowShifts[0],
                      pFreeRotationMasks[0], pFreeRotationAmounts[0],
                      pPackedRows, pMaterialA, false);

    VaultPass *aPassB = AddPass();
    aPassB->Configure(pToadBitPairs[1], pToadWindowShifts[1],
                      pFreeRotationMasks[1], pFreeRotationAmounts[1],
                      pPackedRows, pMaterialB, false);

    VaultPass *aPassC = AddPass();
    aPassC->Configure(pToadBitPairs[2], pToadWindowShifts[2],
                      pFreeRotationMasks[2], pFreeRotationAmounts[2],
                      pPackedRows, pMaterialC, false);

    VaultPass *aPassD = AddPass();
    aPassD->Configure(pToadBitPairs[3], pToadWindowShifts[3],
                      pFreeRotationMasks[3], pFreeRotationAmounts[3],
                      pPackedRows, pMaterialD, pIncludeTailReverse);
}

VaultPass *VaultStack::AddPass() {
    VaultPass *aPass = new VaultPass();
    mPassList[mPassListCount++] = aPass;
    return aPass;
}

VaultPass *VaultStack::GetPass(std::size_t pPassIndex) {
    return pPassIndex < mPassListCount ? mPassList[pPassIndex] : nullptr;
}

const VaultPass *VaultStack::GetPass(std::size_t pPassIndex) const {
    return pPassIndex < mPassListCount ? mPassList[pPassIndex] : nullptr;
}

void VaultStack::Clear() {
    for (std::size_t aPassIndex = 0U; aPassIndex < mPassListCount; ++aPassIndex) {
        delete mPassList[aPassIndex];
    }
    delete [] mPassList;
    mPassList = nullptr;
    mPassListCount = 0U;
}

void VaultStack::Zero() {
    for (std::size_t aPassIndex = 0U; aPassIndex < mPassListCount; ++aPassIndex) {
        mPassList[aPassIndex]->Zero();
    }
    Clear();
}

bool VaultStack::SealData(const std::uint8_t *pSource, std::uint8_t *pWorkerA,
                          std::uint8_t *pWorkerB, std::uint8_t *pDestination,
                          std::size_t pLength, KernelErrorCode *pErrorCode) const {
    const std::uint8_t *aInput = pSource;
    for (std::size_t aPassIndex = 0U; aPassIndex < mPassListCount; ++aPassIndex) {
        const VaultPass *aPass = mPassList[aPassIndex];
        if (!aPass->SealData(aInput, pWorkerA, pWorkerB, pDestination, pLength, pErrorCode)) {
            return false;
        }
        aInput = pDestination;
    }
    return true;
}

bool VaultStack::UnsealData(const std::uint8_t *pSource, std::uint8_t *pWorkerA,
                            std::uint8_t *pWorkerB, std::uint8_t *pDestination,
                            std::size_t pLength, KernelErrorCode *pErrorCode) const {
    const std::uint8_t *aInput = pSource;
    for (std::size_t aPassIndex = 0U; aPassIndex < mPassListCount; ++aPassIndex) {
        const VaultPass *aPass = mPassList[mPassListCount - 1U - aPassIndex];
        if (!aPass->UnsealData(aInput, pWorkerA, pWorkerB, pDestination, pLength, pErrorCode)) {
            return false;
        }
        aInput = pDestination;
    }
    return true;
}
