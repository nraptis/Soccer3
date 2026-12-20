//
//  CipherWrapper.cpp
//  ScrambleTests
//
//  Created by Icarus Cley on 12/16/26.
//

#include "CipherWrapper.hpp"
#include "FourToadKernel.hpp"
#include "TwoCrowKernel.hpp"
#include "TwoRavenKernel.hpp"

#include <utility>

CipherWrapper CipherWrapper::Capture(const Kernel &pKernel) {
    CipherWrapper aResult;
    aResult.mType = pKernel.mType;

    if (pKernel.mType == KernelType::kFourToadKernel) {
        const auto *aKernel = dynamic_cast<const FourToadKernel *>(&pKernel);
        if (aKernel == nullptr) {
            return {};
        }
        for (const FourToadKernel::Stage &aStage : aKernel->mStages) {
            CipherWrapperStage aCopy;
            aCopy.mRowA = aStage.mRowA;
            aCopy.mRowB = aStage.mRowB;
            aCopy.mShift.assign(aStage.mWindowRotations.begin(), aStage.mWindowRotations.end());
            aResult.mStages.push_back(std::move(aCopy));
        }
    } else if (pKernel.mType == KernelType::kTwoRavenKernel) {
        const auto *aKernel = dynamic_cast<const TwoRavenKernel *>(&pKernel);
        if (aKernel == nullptr) {
            return {};
        }
        aResult.mFreeShiftMaskA = aKernel->mShifts[0].mMask;
        aResult.mFreeShiftRotationA = aKernel->mShifts[0].mRotation;
        aResult.mFreeShiftMaskB = aKernel->mShifts[1].mMask;
        aResult.mFreeShiftRotationB = aKernel->mShifts[1].mRotation;
        aResult.mMaterial = aKernel->GetMaterial();
    } else if (pKernel.mType == KernelType::kTwoCrowKernel) {
        const auto *aKernel = dynamic_cast<const TwoCrowKernel *>(&pKernel);
        if (aKernel == nullptr) {
            return {};
        }
        aResult.mFreeShiftMaskA = aKernel->mShifts[0].mMask;
        aResult.mFreeShiftRotationA = aKernel->mShifts[0].mRotation;
        aResult.mFreeShiftMaskB = aKernel->mShifts[1].mMask;
        aResult.mFreeShiftRotationB = aKernel->mShifts[1].mRotation;
    }
    return aResult;
}

bool CipherWrapper::IsValidToad() const {
    if (mType != KernelType::kFourToadKernel || mMaterial != nullptr || mStages.size() != 4U) {
        return false;
    }
    for (const CipherWrapperStage &aStage : mStages) {
        if (aStage.mShift.size() != 4U) {
            return false;
        }
    }
    return true;
}

bool CipherWrapper::IsValidCrow() const {
    return mType == KernelType::kTwoCrowKernel && mStages.empty() && mMaterial == nullptr;
}

bool CipherWrapper::IsValidRaven() const {
    return mType == KernelType::kTwoRavenKernel && mStages.empty() && mMaterial != nullptr;
}

bool CipherWrapper::IsValidBitReverse() const {
    return mType == KernelType::kBitReverseKernel && mStages.empty() && mMaterial == nullptr;
}
