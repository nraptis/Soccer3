#ifndef SOCCER_VAULT_PASS_HPP_
#define SOCCER_VAULT_PASS_HPP_

#include "Kernel.hpp"
#include "BitPlanePair.hpp"

class VaultPass {
public:
    VaultPass() = default;
    ~VaultPass();
    VaultPass(const VaultPass &) = delete;
    VaultPass &operator=(const VaultPass &) = delete;

    std::size_t GetKernelCount() const { return mKernelCount; }
    const Kernel *GetKernel(std::size_t pIndex) const {
        return pIndex < mKernelCount ? mKernelList[pIndex] : nullptr;
    }
    const std::uint8_t *GetMaterial() const;

private:
    friend class VaultStack;

    void Configure(const BitPlanePair pToadBitPairs[4],
                   const std::uint16_t pToadWindowShifts[4][4],
                   const std::uint8_t pFreeRotationMasks[2],
                   const std::size_t pFreeRotationAmounts[2],
                   std::uint8_t *pPackedRows, std::uint8_t *pMaterial,
                   bool pIncludeTailReverse);

    void Configure(const BitPlanePair pToadBitPairs[4],
                   const std::uint16_t pToadWindowShifts[4][4],
                   const std::uint8_t pFreeRotationMasks[2],
                   const std::size_t pFreeRotationAmounts[2],
                   std::uint8_t *pPackedRows, bool pIncludeTailReverse);

    void AddToad(const BitPlanePair pToadBitPairs[4],
                 const std::uint16_t pToadWindowShifts[4][4],
                 std::uint8_t *pPackedRows);
    void Add(Kernel *pKernel);
    void Clear();
    void Zero();
    bool SealData(const std::uint8_t *pSource, std::uint8_t *pWorkerA,
                  std::uint8_t *pWorkerB, std::uint8_t *pDestination,
                  std::size_t pLength, KernelErrorCode *pErrorCode) const;
    bool UnsealData(const std::uint8_t *pSource, std::uint8_t *pWorkerA,
                    std::uint8_t *pWorkerB, std::uint8_t *pDestination,
                    std::size_t pLength, KernelErrorCode *pErrorCode) const;
    bool Apply(bool pUnseal, const std::uint8_t *pSource, std::uint8_t *pWorkerA,
               std::uint8_t *pWorkerB, std::uint8_t *pDestination,
               std::size_t pLength, KernelErrorCode *pErrorCode) const;

    static constexpr std::size_t kMaxKernelCount = 3U;
    Kernel *mKernelList[kMaxKernelCount]{};
    std::size_t mKernelCount = 0U;
};

#endif // SOCCER_VAULT_PASS_HPP_
