#pragma once

#include "FourToadKernel.hpp"

// Experimental FourToad variant. Each stage reads the same byte offset in
// four rotated windows, with one two-bit contribution per window.
class FourAmphibian final : public Kernel {
public:
    using Stage = FourToadKernel::Stage;
    static constexpr std::size_t kWindowBytes = FourToadKernel::kWindowBytes;
    // Count includes the calling thread. The benchmark sweeps 1 to 16.
    static constexpr std::size_t kDefaultWorkers = 5;

    FourAmphibian(Stage pFirst, Stage pSecond, Stage pThird, Stage pFourth,
                  std::size_t pWorkers = kDefaultWorkers);

    // Supply three non-overlapping buffers, each pLength bytes. The worker
    // buffer holds intermediate data. Length must be a multiple of 256.
    bool SealData(const std::uint8_t *pSource, std::uint8_t *pWorker,
                  std::uint8_t *pDestination, std::size_t pLength,
                  KernelErrorCode *pErrorCode = nullptr) const override;
    bool UnsealData(const std::uint8_t *pSource, std::uint8_t *pWorker,
                    std::uint8_t *pDestination, std::size_t pLength,
                    KernelErrorCode *pErrorCode = nullptr) const override;
    void Zero() override;

private:
    bool Apply(bool pInverse, const std::uint8_t *pSource, std::uint8_t *pWorker,
               std::uint8_t *pDestination, std::size_t pLength,
               KernelErrorCode *pErrorCode) const;

    std::array<Stage, 4> mStages;
    std::size_t mWorkers;
};
