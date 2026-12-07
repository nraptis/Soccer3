#ifndef SOCCER_VAULT_STACK_HPP_
#define SOCCER_VAULT_STACK_HPP_

#include "BitPlanePair.hpp"
#include "VaultPass.hpp"

class VaultStack {
public:
    VaultStack() = default;
    ~VaultStack();
    VaultStack(const VaultStack &) = delete;
    VaultStack &operator=(const VaultStack &) = delete;

    static constexpr std::size_t kPassCount = 4U;
    std::size_t GetPassCount() const { return mPassListCount; }
    VaultPass *GetPass(std::size_t pPassIndex);
    const VaultPass *GetPass(std::size_t pPassIndex) const;

private:
    friend class Vault;

    void Configure(const BitPlanePair pToadBitPairs[4][4],
                   const std::uint16_t pToadWindowShifts[4][4][4],
                   const std::uint8_t pFreeRotationMasks[4][2],
                   const std::size_t pFreeRotationAmounts[4][2],
                   std::uint8_t *pPackedRows,
                   std::uint8_t *pMaterialA, std::uint8_t *pMaterialB,
                   bool pIncludeTailReverse);

    void Configure(const BitPlanePair pToadBitPairs[4][4],
                   const std::uint16_t pToadWindowShifts[4][4][4],
                   const std::uint8_t pFreeRotationMasks[4][2],
                   const std::size_t pFreeRotationAmounts[4][2],
                   std::uint8_t *pPackedRows,
                   std::uint8_t *pMaterialA, std::uint8_t *pMaterialB,
                   std::uint8_t *pMaterialC);

    void Configure(const BitPlanePair pToadBitPairs[4][4],
                   const std::uint16_t pToadWindowShifts[4][4][4],
                   const std::uint8_t pFreeRotationMasks[4][2],
                   const std::size_t pFreeRotationAmounts[4][2],
                   std::uint8_t *pPackedRows,
                   std::uint8_t *pMaterialA, std::uint8_t *pMaterialB,
                   std::uint8_t *pMaterialC, std::uint8_t *pMaterialD,
                   bool pIncludeTailReverse);

    VaultPass *AddPass();

    void Clear();
    void Zero();
    bool SealData(const std::uint8_t *pSource, std::uint8_t *pWorkerA,
                  std::uint8_t *pWorkerB, std::uint8_t *pDestination,
                  std::size_t pLength, KernelErrorCode *pErrorCode) const;
    bool UnsealData(const std::uint8_t *pSource, std::uint8_t *pWorkerA,
                    std::uint8_t *pWorkerB, std::uint8_t *pDestination,
                    std::size_t pLength, KernelErrorCode *pErrorCode) const;

    VaultPass **mPassList = nullptr;
    std::size_t mPassListCount = 0U;
};

#endif // SOCCER_VAULT_STACK_HPP_
