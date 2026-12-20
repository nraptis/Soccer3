//
//  CipherConfigurationValidator.cpp
//  ScrambleTests
//
//  Created by Icarus Cley on 12/16/26.
//

#include "CipherConfigurationValidator.hpp"
#include "Soccer3.hpp"

#include <cstddef>
#include <cstdio>
#include <initializer_list>
#include <vector>

namespace {

constexpr KernelType kFourToad = KernelType::kFourToadKernel;
constexpr KernelType kRaven    = KernelType::kTwoRavenKernel;
constexpr KernelType kCrow     = KernelType::kTwoCrowKernel;
constexpr KernelType kReverse  = KernelType::kBitReverseKernel;

} // namespace

bool CipherConfigurationValidator::Validate(EncryptionStrength pStrength) {
    struct ExpectedConfigurationPass {
        std::vector<KernelType> mKernelTypes;

        ExpectedConfigurationPass(std::initializer_list<KernelType> pTypes) : mKernelTypes(pTypes) {}
    };

    struct ExpectedConfiguration {
        const char *mName;
        std::vector<std::vector<ExpectedConfigurationPass>> mStacks;
    };

    ExpectedConfiguration aExpected{};
    if (pStrength == EncryptionStrength::kWeak) {
        aExpected.mName = "Weak";
        aExpected.mStacks = {
            {   // Stack A
                {kFourToad, kRaven},           // Pass 0
                {kFourToad, kRaven},           // Pass 1
                {kFourToad, kCrow},            // Pass 2
                {kFourToad, kCrow, kReverse},  // Pass 3
            },
            {   // Stack B
                {kFourToad, kRaven},           // Pass 0
                {kFourToad, kRaven},           // Pass 1
                {kFourToad, kCrow},            // Pass 2
                {kFourToad, kCrow},            // Pass 3
            },
        };
    } else if (pStrength == EncryptionStrength::kStrong) {
        aExpected.mName = "Strong";
        aExpected.mStacks = {
            {   // Stack A
                {kFourToad, kRaven},           // Pass 0
                {kFourToad, kRaven},           // Pass 1
                {kFourToad, kRaven},           // Pass 2
                {kFourToad, kRaven, kReverse}, // Pass 3
            },
            {   // Stack B
                {kFourToad, kRaven},           // Pass 0
                {kFourToad, kRaven},           // Pass 1
                {kFourToad, kRaven},           // Pass 2
                {kFourToad, kRaven, kReverse}, // Pass 3
            },
            {   // Stack C
                {kFourToad, kRaven},           // Pass 0
                {kFourToad, kRaven},           // Pass 1
                {kFourToad, kRaven},           // Pass 2
                {kFourToad, kRaven, kReverse}, // Pass 3
            },
            {   // Stack D
                {kFourToad, kRaven},           // Pass 0
                {kFourToad, kRaven},           // Pass 1
                {kFourToad, kRaven},           // Pass 2
                {kFourToad, kRaven},           // Pass 3
            },
        };
    } else {
        aExpected.mName = "Normal";
        aExpected.mStacks = {
            {   // Stack A
                {kFourToad, kRaven},           // Pass 0
                {kFourToad, kRaven},           // Pass 1
                {kFourToad, kRaven},           // Pass 2
                {kFourToad, kCrow, kReverse},  // Pass 3
            },
            {   // Stack B
                {kFourToad, kRaven},           // Pass 0
                {kFourToad, kRaven},           // Pass 1
                {kFourToad, kRaven},           // Pass 2
                {kFourToad, kCrow, kReverse},  // Pass 3
            },
            {   // Stack C
                {kFourToad, kRaven},           // Pass 0
                {kFourToad, kRaven},           // Pass 1
                {kFourToad, kCrow},            // Pass 2
                {kFourToad, kCrow},            // Pass 3
            },
        };
    }

    const auto aCipherName = [](KernelType pType) {
        switch (pType) {
            case kFourToad: return "FourToad";
            case kRaven:    return "TwoRaven";
            case kCrow:     return "TwoCrow";
            case kReverse:  return "BitReverse";
            default:        return "unknown cipher";
        }
    };

    const Vault &aVault = Soccer3::mVault;
    if (aVault.GetStackCount() != aExpected.mStacks.size()) {
        std::printf("%s expected %zu Vault stacks, got %zu.\n",
                    aExpected.mName, aExpected.mStacks.size(), aVault.GetStackCount());
        return false;
    }

    for (std::size_t aStackIndex = 0U; aStackIndex < aExpected.mStacks.size(); ++aStackIndex) {
        
        const char aStackName = static_cast<char>('A' + aStackIndex);
        
        const auto &aExpectedStack = aExpected.mStacks[aStackIndex];
        const VaultStack *aStack = aVault.GetStack(aStackIndex);
        if (aStack == nullptr) {
            std::printf("%s Vault stack %c is missing.\n", aExpected.mName, aStackName);
            return false;
        }
        if (aStack->GetPassCount() != aExpectedStack.size()) {
            std::printf("%s Vault stack %c expected %zu passes, got %zu.\n",
                        aExpected.mName, aStackName, aExpectedStack.size(), aStack->GetPassCount());
            return false;
        }

        for (std::size_t aPassIndex = 0U; aPassIndex < aExpectedStack.size(); ++aPassIndex) {
            
            const ExpectedConfigurationPass &aExpectedPass = aExpectedStack[aPassIndex];
            const VaultPass *aPass = aStack->GetPass(aPassIndex);
            if (aPass == nullptr) {
                std::printf("%s Vault stack %c is missing pass %zu.\n", aExpected.mName, aStackName, aPassIndex);
                return false;
            }
            if (aPass->GetKernelCount() != aExpectedPass.mKernelTypes.size()) {
                std::printf("%s Vault stack %c, pass %zu expected %zu kernels, got %zu.\n",
                            aExpected.mName, aStackName, aPassIndex, aExpectedPass.mKernelTypes.size(), aPass->GetKernelCount());
                return false;
            }

            for (std::size_t aKernelIndex = 0U; aKernelIndex < aExpectedPass.mKernelTypes.size(); ++aKernelIndex) {
                const KernelType aExpectedType = aExpectedPass.mKernelTypes[aKernelIndex];
                const Kernel *aKernel = aPass->GetKernel(aKernelIndex);
                if (aKernel == nullptr || aKernel->mType != aExpectedType) {
                    std::printf("%s Vault stack %c, pass %zu, kernel %zu expected %s, got %s.\n",
                                aExpected.mName, aStackName, aPassIndex, aKernelIndex,
                                aCipherName(aExpectedType), aKernel == nullptr ? "no kernel" : aCipherName(aKernel->mType));
                    return false;
                }
            }
        }
    }
    return true;
}
