#include "Cryptex.hpp"
#include "FourToadKernel.hpp"
#include "PasswordXORKernel.hpp"
#include "TwoCrowKernel.hpp"
#include "TwoRavenKernel.hpp"
#include "BitReverseKernel.hpp"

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

bool Cryptex::Build(EncryptionStrength pStrength, std::span<const std::uint8_t *const> pMaterials,
                    std::span<std::uint8_t> pPackedRows) {
    const std::size_t aMaterialCount = pStrength == EncryptionStrength::kWeak ? 4U :
                                       pStrength == EncryptionStrength::kStrong ? 16U : 8U;
    constexpr auto kPackedBytes = Kernel::kBlockBytes / 4U;
    if (pPackedRows.size() < kPackedBytes || pMaterials.size() < aMaterialCount) {
        return false;
    }
    const auto aCache = reinterpret_cast<std::uintptr_t>(pPackedRows.data());
    for (const auto *aLane : pMaterials.first(aMaterialCount)) {
        if (aLane == nullptr) {
            return false;
        }
        const auto aMaterial = reinterpret_cast<std::uintptr_t>(aLane);
        if (aCache <= aMaterial ? aMaterial - aCache < kPackedBytes
                                : aCache - aMaterial < Kernel::kBlockBytes) {
            return false;
        }
    }
    mStrength = pStrength;
    // Zero-initialize rotation stages and shifts until the scheme supplies them.

    if (mStrength == EncryptionStrength::kWeak) {
        // Layer AA
        mLayerAA.Add(new FourToadKernel({}, {}, {}, {}, pPackedRows.first(kPackedBytes)));
        mLayerAA.Add(new TwoCrowKernel({}, {}));

        // Layer AB
        mLayerAB.Add(new FourToadKernel({}, {}, {}, {}, pPackedRows.first(kPackedBytes)));
        mLayerAB.Add(new TwoRavenKernel({}, {}, pMaterials[0U]));

        // Layer AC
        mLayerAC.Add(new FourToadKernel({}, {}, {}, {}, pPackedRows.first(kPackedBytes)));
        mLayerAC.Add(new TwoCrowKernel({}, {}));

        // Layer AD
        mLayerAD.Add(new FourToadKernel({}, {}, {}, {}, pPackedRows.first(kPackedBytes)));
        mLayerAD.Add(new TwoRavenKernel({}, {}, pMaterials[1U]));
        mLayerAD.Add(new BitReverseKernel{});

        // Layer BA
        mLayerBA.Add(new FourToadKernel({}, {}, {}, {}, pPackedRows.first(kPackedBytes)));
        mLayerBA.Add(new TwoCrowKernel({}, {}));

        // Layer BB
        mLayerBB.Add(new FourToadKernel({}, {}, {}, {}, pPackedRows.first(kPackedBytes)));
        mLayerBB.Add(new TwoRavenKernel({}, {}, pMaterials[2U]));

        // Layer BC
        mLayerBC.Add(new FourToadKernel({}, {}, {}, {}, pPackedRows.first(kPackedBytes)));
        mLayerBC.Add(new TwoCrowKernel({}, {}));

        // Layer BD
        mLayerBD.Add(new FourToadKernel({}, {}, {}, {}, pPackedRows.first(kPackedBytes)));
        mLayerBD.Add(new TwoRavenKernel({}, {}, pMaterials[3U]));

    } else if (mStrength == EncryptionStrength::kStrong) {
        // Layer AA
        mLayerAA.Add(new PasswordXORKernel(pMaterials[0U]));
        mLayerAA.Add(new FourToadKernel({}, {}, {}, {}, pPackedRows.first(kPackedBytes)));
        mLayerAA.Add(new TwoRavenKernel({}, {}, pMaterials[1U]));

        // Layer AB
        mLayerAB.Add(new PasswordXORKernel(pMaterials[2U]));
        mLayerAB.Add(new FourToadKernel({}, {}, {}, {}, pPackedRows.first(kPackedBytes)));
        mLayerAB.Add(new TwoRavenKernel({}, {}, pMaterials[3U]));

        // Layer AC
        mLayerAC.Add(new PasswordXORKernel(pMaterials[4U]));
        mLayerAC.Add(new FourToadKernel({}, {}, {}, {}, pPackedRows.first(kPackedBytes)));
        mLayerAC.Add(new TwoRavenKernel({}, {}, pMaterials[5U]));

        // Layer AD
        mLayerAD.Add(new PasswordXORKernel(pMaterials[6U]));
        mLayerAD.Add(new FourToadKernel({}, {}, {}, {}, pPackedRows.first(kPackedBytes)));
        mLayerAD.Add(new TwoRavenKernel({}, {}, pMaterials[7U]));
        mLayerAD.Add(new BitReverseKernel{});

        // Layer BA
        mLayerBA.Add(new PasswordXORKernel(pMaterials[8U]));
        mLayerBA.Add(new FourToadKernel({}, {}, {}, {}, pPackedRows.first(kPackedBytes)));
        mLayerBA.Add(new TwoRavenKernel({}, {}, pMaterials[9U]));

        // Layer BB
        mLayerBB.Add(new PasswordXORKernel(pMaterials[10U]));
        mLayerBB.Add(new FourToadKernel({}, {}, {}, {}, pPackedRows.first(kPackedBytes)));
        mLayerBB.Add(new TwoRavenKernel({}, {}, pMaterials[11U]));

        // Layer BC
        mLayerBC.Add(new PasswordXORKernel(pMaterials[12U]));
        mLayerBC.Add(new FourToadKernel({}, {}, {}, {}, pPackedRows.first(kPackedBytes)));
        mLayerBC.Add(new TwoRavenKernel({}, {}, pMaterials[13U]));

        // Layer BD
        mLayerBD.Add(new PasswordXORKernel(pMaterials[14U]));
        mLayerBD.Add(new FourToadKernel({}, {}, {}, {}, pPackedRows.first(kPackedBytes)));
        mLayerBD.Add(new TwoRavenKernel({}, {}, pMaterials[15U]));

    } else { // Normal, including unrecognized strength values.
        mStrength = EncryptionStrength::kNormal;
        // Layer AA
        mLayerAA.Add(new FourToadKernel({}, {}, {}, {}, pPackedRows.first(kPackedBytes)));
        mLayerAA.Add(new TwoRavenKernel({}, {}, pMaterials[0U]));

        // Layer AB
        mLayerAB.Add(new FourToadKernel({}, {}, {}, {}, pPackedRows.first(kPackedBytes)));
        mLayerAB.Add(new TwoRavenKernel({}, {}, pMaterials[1U]));

        // Layer AC
        mLayerAC.Add(new FourToadKernel({}, {}, {}, {}, pPackedRows.first(kPackedBytes)));
        mLayerAC.Add(new TwoRavenKernel({}, {}, pMaterials[2U]));

        // Layer AD
        mLayerAD.Add(new FourToadKernel({}, {}, {}, {}, pPackedRows.first(kPackedBytes)));
        mLayerAD.Add(new TwoRavenKernel({}, {}, pMaterials[3U]));
        mLayerAD.Add(new BitReverseKernel{});

        // Layer BA
        mLayerBA.Add(new FourToadKernel({}, {}, {}, {}, pPackedRows.first(kPackedBytes)));
        mLayerBA.Add(new TwoRavenKernel({}, {}, pMaterials[4U]));

        // Layer BB
        mLayerBB.Add(new FourToadKernel({}, {}, {}, {}, pPackedRows.first(kPackedBytes)));
        mLayerBB.Add(new TwoRavenKernel({}, {}, pMaterials[5U]));

        // Layer BC
        mLayerBC.Add(new FourToadKernel({}, {}, {}, {}, pPackedRows.first(kPackedBytes)));
        mLayerBC.Add(new TwoRavenKernel({}, {}, pMaterials[6U]));

        // Layer BD
        mLayerBD.Add(new FourToadKernel({}, {}, {}, {}, pPackedRows.first(kPackedBytes)));
        mLayerBD.Add(new TwoRavenKernel({}, {}, pMaterials[7U]));

    }
    mMaterialCount = aMaterialCount;
    mBuilt = true;
    return true;
}

bool Cryptex::SealData(const std::uint8_t *pSource, std::uint8_t *pWorkerA,
                       std::uint8_t *pWorkerB, std::uint8_t *pDestination,
                       std::size_t pLength, KernelErrorCode *pErrorCode) const {
    return Apply(false, pSource, pWorkerA, pWorkerB, pDestination, pLength, pErrorCode);
}

bool Cryptex::UnsealData(const std::uint8_t *pSource, std::uint8_t *pWorkerA,
                         std::uint8_t *pWorkerB, std::uint8_t *pDestination,
                         std::size_t pLength, KernelErrorCode *pErrorCode) const {
    return Apply(true, pSource, pWorkerA, pWorkerB, pDestination, pLength, pErrorCode);
}

bool Cryptex::Apply(bool pUnseal, const std::uint8_t *pSource, std::uint8_t *pWorkerA,
                    std::uint8_t *pWorkerB, std::uint8_t *pDestination,
                    std::size_t pLength, KernelErrorCode *pErrorCode) const {
    const CryptexLayer *aLayers[kLayerCount] = {
        &mLayerAA, &mLayerAB, &mLayerAC, &mLayerAD,
        &mLayerBA, &mLayerBB, &mLayerBC, &mLayerBD
    };
    if (pLength == 0U) {
        SetKernelErrorCode(pErrorCode, KernelErrorCode::kNone);
        return true;
    }

    const std::uint8_t *aBuffers[] = {pSource, pWorkerA, pWorkerB, pDestination};
    for (const auto *aBuffer : aBuffers) {
        if (aBuffer == nullptr) {
            SetKernelErrorCode(pErrorCode, KernelErrorCode::kNullBuffer);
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
                SetKernelErrorCode(pErrorCode, KernelErrorCode::kAliasedBuffer);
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
    SetKernelErrorCode(pErrorCode, KernelErrorCode::kNone);
    return true;
}
