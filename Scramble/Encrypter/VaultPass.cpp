#include "VaultPass.hpp"

#include "BitReverseKernel.hpp"
#include "FourToadKernel.hpp"
#include "TwoCrowKernel.hpp"
#include "TwoRavenKernel.hpp"

#include <stdexcept>

namespace {
FourToadKernel::Stage MakeToadStage(const BitPlanePair *pPair, const std::uint16_t *pWindows) {
    return {
        pPair->mBitA,
        pPair->mBitB,
        {
            pWindows[0],
            pWindows[1],
            pWindows[2],
            pWindows[3]
        }
    };
}
} // namespace

VaultPass::~VaultPass() {
    Clear();
}

const std::uint8_t *VaultPass::GetMaterial() const {
    const Kernel *aBirdKernel = GetKernel(1U);
    if (aBirdKernel != nullptr && aBirdKernel->mType == KernelType::kTwoRavenKernel) {
        return static_cast<const TwoRavenKernel *>(aBirdKernel)->GetMaterial();
    }
    return nullptr;
}

void VaultPass::Configure(const BitPlanePair pToadBitPairs[4],
                          const std::uint16_t pToadWindowShifts[4][4],
                          const std::uint8_t pFreeRotationMasks[2],
                          const std::size_t pFreeRotationAmounts[2],
                          std::uint8_t *pPackedRows, std::uint8_t *pMaterial,
                          bool pIncludeTailReverse) {
    Clear();
    AddToad(pToadBitPairs, pToadWindowShifts, pPackedRows);

    TwoRavenKernel *aBirdKernel = new TwoRavenKernel(
        {pFreeRotationMasks[0], pFreeRotationAmounts[0]},
        {pFreeRotationMasks[1], pFreeRotationAmounts[1]}, pMaterial);
    Add(aBirdKernel);

    if (pIncludeTailReverse) {
        BitReverseKernel *aReverseKernel = new BitReverseKernel();
        Add(aReverseKernel);
    }
}

void VaultPass::Configure(const BitPlanePair pToadBitPairs[4],
                          const std::uint16_t pToadWindowShifts[4][4],
                          const std::uint8_t pFreeRotationMasks[2],
                          const std::size_t pFreeRotationAmounts[2],
                          std::uint8_t *pPackedRows, bool pIncludeTailReverse) {
    Clear();
    AddToad(pToadBitPairs, pToadWindowShifts, pPackedRows);

    TwoCrowKernel *aBirdKernel = new TwoCrowKernel(
        {pFreeRotationMasks[0], pFreeRotationAmounts[0]},
        {pFreeRotationMasks[1], pFreeRotationAmounts[1]});
    Add(aBirdKernel);

    if (pIncludeTailReverse) {
        BitReverseKernel *aReverseKernel = new BitReverseKernel();
        Add(aReverseKernel);
    }
}

void VaultPass::AddToad(const BitPlanePair pToadBitPairs[4],
                        const std::uint16_t pToadWindowShifts[4][4],
                        std::uint8_t *pPackedRows) {
    FourToadKernel *aToadKernel = new FourToadKernel(
        MakeToadStage(&pToadBitPairs[0], pToadWindowShifts[0]),
        MakeToadStage(&pToadBitPairs[1], pToadWindowShifts[1]),
        MakeToadStage(&pToadBitPairs[2], pToadWindowShifts[2]),
        MakeToadStage(&pToadBitPairs[3], pToadWindowShifts[3]),
        pPackedRows);
    Add(aToadKernel);
}

void VaultPass::Add(Kernel *pKernel) {
    if (mKernelCount == kMaxKernelCount) {
        delete pKernel;
        throw std::length_error("Vault pass kernel list is full");
    }
    mKernelList[mKernelCount++] = pKernel;
}

void VaultPass::Clear() {
    for (std::size_t i = 0U; i < mKernelCount; ++i) {
        delete mKernelList[i];
        mKernelList[i] = nullptr;
    }
    mKernelCount = 0U;
}

void VaultPass::Zero() {
    for (std::size_t i = 0U; i < mKernelCount; ++i) {
        mKernelList[i]->Zero();
    }
    Clear();
}

bool VaultPass::SealData(const std::uint8_t *pSource,
                         std::uint8_t *pWorkerA,
                         std::uint8_t *pWorkerB,
                         std::uint8_t *pDestination,
                         std::size_t pLength,
                         KernelErrorCode *pErrorCode) const {
    return Apply(false, pSource, pWorkerA, pWorkerB, pDestination, pLength, pErrorCode);
}

bool VaultPass::UnsealData(const std::uint8_t *pSource,
                           std::uint8_t *pWorkerA,
                           std::uint8_t *pWorkerB,
                           std::uint8_t *pDestination,
                           std::size_t pLength,
                           KernelErrorCode *pErrorCode) const {
    return Apply(true, pSource, pWorkerA, pWorkerB, pDestination, pLength, pErrorCode);
}

bool VaultPass::Apply(bool pUnseal,
                      const std::uint8_t *pSource,
                      std::uint8_t *pWorkerA,
                      std::uint8_t *pWorkerB,
                      std::uint8_t *pDestination,
                      std::size_t pLength,
                      KernelErrorCode *pErrorCode) const {
    
    const std::uint8_t *aInput = pSource;
    for (std::size_t i = 0U; i < mKernelCount; ++i) {
        std::uint8_t *aOutput = pWorkerA;
        std::uint8_t *aScratch = pWorkerB;
        
        if (i + 1U == mKernelCount) {
            aOutput = pDestination;
            aScratch = (aInput == pWorkerA) ? pWorkerB : pWorkerA;
        } else if (i == 1U) {
            aOutput = pWorkerB;
            aScratch = pDestination;
        }

        if (pUnseal) {
            const Kernel *aKernel = mKernelList[mKernelCount - 1U - i];
            if (!aKernel->UnsealData(aInput, aScratch, aOutput, pLength, pErrorCode)) {
                return false;
            }
        } else {
            const Kernel *aKernel = mKernelList[i];
            if (!aKernel->SealData(aInput, aScratch, aOutput, pLength, pErrorCode)) {
                return false;
            }
        }
        aInput = aOutput;
    }
    return true;
}
