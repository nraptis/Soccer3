#ifndef SOCCER_VAULT_HPP_
#define SOCCER_VAULT_HPP_

#include "BitPlanePair.hpp"
#include "VaultStack.hpp"

struct RBPRoundCipherData;
struct RBPSchemeCipherData;

class Vault final {
public:
    Vault() = default;
    ~Vault();
    Vault(const Vault &) = delete;
    Vault &operator=(const Vault &) = delete;

    // Supply derived scheme data and 4, 8, or 16 full-block material pointers
    // in lane order for Weak, Normal, or Strong. The material blocks and the
    // quarter-block packed-row scratch must stay alive while the vault is built.
    void Build(EncryptionStrength pStrength, const RBPSchemeCipherData *pScheme,
               std::uint8_t *const *pMaterials, std::uint8_t *pPackedRows);

    static std::size_t RoundCountForStrength(EncryptionStrength pStrength);
    std::size_t GetStackCount() const { return mStackCount; }
    // Zero-based. Use returned views until the next build or clear.
    VaultStack *GetStack(std::size_t pStackIndex);
    const VaultStack *GetStack(std::size_t pStackIndex) const;
    VaultPass *GetPass(std::size_t pStackIndex, std::size_t pPassIndex);

    const VaultPass *GetPass(std::size_t pStackIndex, std::size_t pPassIndex) const;

    bool IsBuilt() const { return mStackCount != 0U; }
    void Clear();
    void Zero();

    // Each nonempty operation processes one full block using four disjoint buffers.
    bool SealData(const std::uint8_t *pSource, std::uint8_t *pWorkerA,
                  std::uint8_t *pWorkerB, std::uint8_t *pDestination,
                  std::size_t pLength, KernelErrorCode *pErrorCode) const;
    bool UnsealData(const std::uint8_t *pSource, std::uint8_t *pWorkerA,
                    std::uint8_t *pWorkerB, std::uint8_t *pDestination,
                    std::size_t pLength, KernelErrorCode *pErrorCode) const;

private:
    static void ReadStackSettings(const RBPRoundCipherData *pRound,
                                  BitPlanePair pToadBitPairs[4][4],
                                  std::uint8_t pFreeRotationMasks[4][2],
                                  std::size_t pFreeRotationAmounts[4][2]);

    void AddStack(const BitPlanePair pToadBitPairs[4][4],
                  const std::uint16_t pToadWindowShifts[4][4][4],
                  const std::uint8_t pFreeRotationMasks[4][2],
                  const std::size_t pFreeRotationAmounts[4][2],
                  std::uint8_t *pPackedRows,
                  std::uint8_t *pMaterialA, std::uint8_t *pMaterialB,
                  bool pIncludeTailReverse);

    void AddStack(const BitPlanePair pToadBitPairs[4][4],
                  const std::uint16_t pToadWindowShifts[4][4][4],
                  const std::uint8_t pFreeRotationMasks[4][2],
                  const std::size_t pFreeRotationAmounts[4][2],
                  std::uint8_t *pPackedRows,
                  std::uint8_t *pMaterialA, std::uint8_t *pMaterialB,
                  std::uint8_t *pMaterialC);

    void AddStack(const BitPlanePair pToadBitPairs[4][4],
                  const std::uint16_t pToadWindowShifts[4][4][4],
                  const std::uint8_t pFreeRotationMasks[4][2],
                  const std::size_t pFreeRotationAmounts[4][2],
                  std::uint8_t *pPackedRows,
                  std::uint8_t *pMaterialA, std::uint8_t *pMaterialB,
                  std::uint8_t *pMaterialC, std::uint8_t *pMaterialD,
                  bool pIncludeTailReverse);

    /*
    bool ValidateBuffers(const std::uint8_t *pSource, const std::uint8_t *pWorkerA,
                         const std::uint8_t *pWorkerB, const std::uint8_t *pDestination,
                         std::size_t pLength, KernelErrorCode *pErrorCode) const;
    */

    static constexpr std::size_t kMaxStackCount = 4U;
    VaultStack **mStackList = nullptr;
    std::size_t mStackCount = 0U;
    std::uint8_t *mPackedRows = nullptr;
};

#endif // SOCCER_VAULT_HPP_
