#include "CryptexLayerStack.hpp"

namespace {
bool Overlaps(const std::uint8_t *pA, std::size_t pLengthA,
              const std::uint8_t *pB, std::size_t pLengthB) {
    const auto a = reinterpret_cast<std::uintptr_t>(pA);
    const auto b = reinterpret_cast<std::uintptr_t>(pB);
    return a <= b ? b - a < pLengthA : a - b < pLengthB;
}
} // namespace

void CryptexLayerStack::Clear() {
    mLayerA.Clear(); mLayerB.Clear(); mLayerC.Clear(); mLayerD.Clear();
}

void CryptexLayerStack::Zero() {
    mLayerA.Zero(); mLayerB.Zero(); mLayerC.Zero(); mLayerD.Zero();
    Clear();
}

bool CryptexLayerStack::SealData(const std::uint8_t *pSource, std::uint8_t *pWorkerA,
                                std::uint8_t *pWorkerB, std::uint8_t *pDestination,
                                std::size_t pLength, KernelErrorCode *pErrorCode) const {
    return Apply(false, pSource, pWorkerA, pWorkerB, pDestination, pLength, pErrorCode);
}

bool CryptexLayerStack::UnsealData(const std::uint8_t *pSource, std::uint8_t *pWorkerA,
                                  std::uint8_t *pWorkerB, std::uint8_t *pDestination,
                                  std::size_t pLength, KernelErrorCode *pErrorCode) const {
    return Apply(true, pSource, pWorkerA, pWorkerB, pDestination, pLength, pErrorCode);
}

bool CryptexLayerStack::Apply(bool pUnseal, const std::uint8_t *pSource, std::uint8_t *pWorkerA,
                             std::uint8_t *pWorkerB, std::uint8_t *pDestination,
                             std::size_t pLength, KernelErrorCode *pErrorCode) const {
    if (pLength == 0U) {
        SetKernelErrorCode(pErrorCode, KernelErrorCode::kNone);
        return true;
    }
    if (pLength % 64U != 0U) {
        SetKernelErrorCode(pErrorCode, KernelErrorCode::kInvalidLength);
        return false;
    }
    const std::uint8_t *aBuffers[] = {pSource, pWorkerA, pWorkerB, pDestination};
    for (const auto *aBuffer : aBuffers) {
        if (!aBuffer) {
            SetKernelErrorCode(pErrorCode, KernelErrorCode::kNullBuffer);
            return false;
        }
    }
    for (std::size_t i = 0U; i < 4U; ++i) {
        for (std::size_t j = i + 1U; j < 4U; ++j) {
            if (Overlaps(aBuffers[i], pLength, aBuffers[j], pLength)) {
                SetKernelErrorCode(pErrorCode, KernelErrorCode::kAliasedBuffer);
                return false;
            }
        }
    }
    const CryptexLayer *aLayers[] = {&mLayerA, &mLayerB, &mLayerC, &mLayerD};
    const auto *aInput = pSource;
    for (std::size_t aStep = 0U; aStep < kLayerCount; ++aStep) {
        const bool aLast = aStep + 1U == kLayerCount;
        auto *aOutput = aLast ? pDestination : ((aStep & 1U) == 0U ? pWorkerA : pWorkerB);
        auto *aScratch = aStep == 0U ? pWorkerB
            : (aLast ? (aInput == pWorkerA ? pWorkerB : pWorkerA) : pDestination);
        const auto *aLayer = aLayers[pUnseal ? kLayerCount - 1U - aStep : aStep];
        const bool aSuccess = pUnseal
            ? aLayer->UnsealData(aInput, aScratch, aOutput, pLength, pErrorCode)
            : aLayer->SealData(aInput, aScratch, aOutput, pLength, pErrorCode);
        if (!aSuccess) return false;
        aInput = aOutput;
    }
    SetKernelErrorCode(pErrorCode, KernelErrorCode::kNone);
    return true;
}
