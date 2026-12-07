#pragma once

#include "Kernel.hpp"
#include <cstddef>
#include <cstdint>

// Two independent two-bit shifts: "Two" counts rotations, moving four bit
// planes altogether. One full-byte material XOR follows the shifts.
class TwoRavenKernel final : public Kernel {
public:
    struct Shift {
        std::uint8_t mMask;
        std::size_t mRotation;
    };

    // Disjoint two-bit masks. Material contains at least pLength immutable
    // bytes and must outlive the cipher; it is read directly on every call.
    TwoRavenKernel(Shift pShiftA, Shift pShiftB, const std::uint8_t *pMaterial);

    template<class ShiftA, class ShiftB>
    TwoRavenKernel(const ShiftA &pShiftA, const ShiftB &pShiftB, const std::uint8_t *pMaterial)
        : TwoRavenKernel(Shift{pShiftA.mMask, pShiftA.mRotation},
                    Shift{pShiftB.mMask, pShiftB.mRotation}, pMaterial) {}

    // Uses four workers at 1 MiB; retains other multiples of 32 bytes.
    // Source/destination and material/destination must not overlap. Worker is unused.
    bool SealData(const std::uint8_t *pSource, std::uint8_t *pWorker,
                  std::uint8_t *pDestination, std::size_t pLength,
                  KernelErrorCode *pErrorCode) const override;
    bool UnsealData(const std::uint8_t *pSource, std::uint8_t *pWorker,
                    std::uint8_t *pDestination, std::size_t pLength,
                    KernelErrorCode *pErrorCode) const override;
    void Zero() override;
    const std::uint8_t *GetMaterial() const { return mMaterial; }

private:
    template<bool Inverse>
    bool Apply(const std::uint8_t *pSource, std::uint8_t *pDestination,
               std::size_t pLength, KernelErrorCode *pErrorCode) const;

    template<bool Inverse, std::size_t FixedLength>
    void Transform(const std::uint8_t *pSource, std::uint8_t *pDestination,
                   std::size_t pLength, std::size_t pBegin, std::size_t pEnd) const;

    Shift mShifts[2];
    const std::uint8_t *mMaterial;
    std::uint8_t mStationaryMask;
    bool mValidMasks;
};
