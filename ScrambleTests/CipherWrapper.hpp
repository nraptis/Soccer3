//
//  CipherWrapper.hpp
//  ScrambleTests
//
//  Created by Icarus Cley on 12/16/26.
//

#ifndef CipherWrapper_hpp
#define CipherWrapper_hpp

#include "Kernel.hpp"

#include <cstddef>
#include <cstdint>
#include <vector>

struct CipherWrapperStage {
    std::size_t                             mRowA = 0U;
    std::size_t                             mRowB = 0U;
    std::vector<std::size_t>                mShift;
};

struct CipherWrapper {
    static CipherWrapper                    Capture(const Kernel &pKernel);

    KernelType                              mType = KernelType::kNone;
    std::vector<CipherWrapperStage>         mStages;

    std::uint8_t                            mFreeShiftMaskA = 0U;
    std::size_t                             mFreeShiftRotationA = 0U;
    std::uint8_t                            mFreeShiftMaskB = 0U;
    std::size_t                             mFreeShiftRotationB = 0U;

    // Only Raven borrows a material lane. The wrapper never copies its bytes.
    const std::uint8_t                      *mMaterial = nullptr;

    bool                                    IsValidToad() const;
    bool                                    IsValidCrow() const;
    bool                                    IsValidRaven() const;
    bool                                    IsValidBitReverse() const;
};

#endif /* CipherWrapper_hpp */
