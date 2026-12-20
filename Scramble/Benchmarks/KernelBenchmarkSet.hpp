#ifndef SOCCER_KERNEL_BENCHMARK_SET_HPP_
#define SOCCER_KERNEL_BENCHMARK_SET_HPP_

#include "QBTests.hpp"
#include "FourToadKernel.hpp"
#include "OldFourToadKernel.hpp"
#include <array>
#include <cstdint>
#include <vector>

// QBTests runs the two kernels sequentially, so they can share scratch.
// Each kernel packs its own rows inside the timed calls.
class KernelBenchmarkSet {
public:
    KernelBenchmarkSet();
    KernelBenchmarkSet(const KernelBenchmarkSet &) = delete;
    KernelBenchmarkSet &operator=(const KernelBenchmarkSet &) = delete;

    std::span<const QBTests::Entry> GetKernels() const { return mKernels; }

private:
    std::vector<std::uint8_t> mPackedRows;
    OldFourToadKernel mOldFourToad;
    FourToadKernel mFourToad;
    std::array<QBTests::Entry, 2> mKernels;
};

#endif // SOCCER_KERNEL_BENCHMARK_SET_HPP_
