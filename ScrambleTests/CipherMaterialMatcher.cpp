//
//  CipherMaterialMatcher.cpp
//  ScrambleTests
//
//  Created by Icarus Clay on 12/17/26.
//

#include "CipherMaterialMatcher.hpp"
#include "Soccer3.hpp"
#include "TwoRavenKernel.hpp"

#include <cstdint>
#include <cstdio>
#include <unordered_map>

bool CipherMaterialMatcher::Validate(EncryptionStrength pStrength) {
    if (pStrength != Soccer3::mStrength) {
        std::printf("Requested strength does not match Soccer3::mStrength.\n");
        return false;
    }

    const std::size_t aStackCount = Vault::RoundCountForStrength(pStrength);
    if (Soccer3::mVault.GetStackCount() != aStackCount) {
        std::printf("Expected %zu Vault stacks, got %zu.\n", aStackCount, Soccer3::mVault.GetStackCount());
        return false;
    }

    if (pStrength == EncryptionStrength::kWeak) {
        return ConsumesEachMaterialExactlyOnce(4U);
    } else if (pStrength == EncryptionStrength::kStrong) {
        return ConsumesEachMaterialExactlyOnce(16U);
    } else {
        return ConsumesEachMaterialExactlyOnce(8U);
    }
}

bool CipherMaterialMatcher::ConsumesEachMaterialExactlyOnce(std::size_t pLaneCount) {
    std::unordered_map<const std::uint8_t *, std::size_t> aUseCounts;
    for (std::size_t aLane = 0U; aLane < pLaneCount; ++aLane) {
        const std::uint8_t *aMaterial = Soccer3::mMaterials[aLane];
        if (aMaterial == nullptr) {
            std::printf("Material lane %zu is null.\n", aLane);
            return false;
        }
        if (!aUseCounts.emplace(aMaterial, 0U).second) {
            std::printf("Material lane %zu duplicates another active lane.\n", aLane);
            return false;
        }
    }

    const Vault &aVault = Soccer3::mVault;
    for (std::size_t aLayer = 0U; aLayer < aVault.GetStackCount(); ++aLayer) {
        const VaultStack *aStack = aVault.GetStack(aLayer);
        if (aStack == nullptr || aStack->GetPassCount() != VaultStack::kPassCount) {
            std::printf("Cannot read passes for Vault stack %zu.\n", aLayer);
            return false;
        }
        for (std::size_t aPassIndex = 0U; aPassIndex < VaultStack::kPassCount; ++aPassIndex) {
            const VaultPass *aPass = aStack->GetPass(aPassIndex);
            if (aPass == nullptr || aPass->GetKernelCount() < 2U || aPass->GetKernelCount() > 3U) {
                std::printf("Cannot read kernels for stack %zu, pass %zu.\n", aLayer, aPassIndex);
                return false;
            }
            for (std::size_t i = 0U; i < aPass->GetKernelCount(); ++i) {
                const Kernel *aKernel = aPass->GetKernel(i);
                if (aKernel == nullptr) {
                    std::printf("Stack %zu, pass %zu is missing kernel %zu.\n", aLayer, aPassIndex, i);
                    return false;
                }
                if (aKernel->mType != KernelType::kTwoRavenKernel) {
                    continue;
                }

                const auto *aRaven = dynamic_cast<const TwoRavenKernel *>(aKernel);
                if (aRaven == nullptr || aRaven->GetMaterial() == nullptr) {
                    std::printf("Stack %zu, pass %zu has no Raven material.\n", aLayer, aPassIndex);
                    return false;
                }
                const auto aUse = aUseCounts.find(aRaven->GetMaterial());
                if (aUse == aUseCounts.end()) {
                    std::printf("Stack %zu, pass %zu uses material outside the active lanes.\n", aLayer, aPassIndex);
                    return false;
                }
                ++aUse->second;
            }
        }
    }

    for (std::size_t aLane = 0U; aLane < pLaneCount; ++aLane) {
        const std::size_t aCount = aUseCounts.at(Soccer3::mMaterials[aLane]);
        if (aCount != 1U) {
            std::printf("Material lane %zu was used %zu times, expected once.\n", aLane, aCount);
            return false;
        }
    }
    return true;
}
