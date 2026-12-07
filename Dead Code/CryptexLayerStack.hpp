#ifndef SOCCER_CRYPTEX_LAYER_STACK_HPP_
#define SOCCER_CRYPTEX_LAYER_STACK_HPP_

#include "CryptexLayer.hpp"

// Four full-block layers: A, B, C, D forward; D, C, B, A inverse.
// Built independently for now; the active Cryptex still owns its eight layers.
class CryptexLayerStack {
public:
    static constexpr std::size_t kLayerCount = 4U;
    CryptexLayerStack() = default;
    ~CryptexLayerStack() = default;
    CryptexLayerStack(const CryptexLayerStack &) = delete;
    CryptexLayerStack &operator=(const CryptexLayerStack &) = delete;
    CryptexLayerStack(CryptexLayerStack &&) = delete;
    CryptexLayerStack &operator=(CryptexLayerStack &&) = delete;

    // Kernel construction will be wired separately from the RBP seed/cipher
    // data. For now, callers can populate these four owned layers directly.
    void Clear();
    void Zero();

    // Nonzero lengths are multiples of 64. All four buffers cover pLength
    // and must not overlap.
    // Routing allocates nothing; kernels retain their lazy worker setup.
    // Zero-length calls succeed without inspecting buffers or layers.
    bool SealData(const std::uint8_t *pSource, std::uint8_t *pWorkerA,
                  std::uint8_t *pWorkerB, std::uint8_t *pDestination,
                  std::size_t pLength, KernelErrorCode *pErrorCode) const;
    bool UnsealData(const std::uint8_t *pSource, std::uint8_t *pWorkerA,
                    std::uint8_t *pWorkerB, std::uint8_t *pDestination,
                    std::size_t pLength, KernelErrorCode *pErrorCode) const;

    CryptexLayer mLayerA;
    CryptexLayer mLayerB;
    CryptexLayer mLayerC;
    CryptexLayer mLayerD;

private:
    bool Apply(bool pUnseal, const std::uint8_t *pSource, std::uint8_t *pWorkerA,
               std::uint8_t *pWorkerB, std::uint8_t *pDestination,
               std::size_t pLength, KernelErrorCode *pErrorCode) const;
};

#endif // SOCCER_CRYPTEX_LAYER_STACK_HPP_
