#include "KernelBenchmarkSet.hpp"

namespace {
static_assert(OldFourToadKernel::kWindowBytes == FourToadKernel::kWindowBytes);

// Both versions use the same row pairs and rotations in 256-byte windows.
template<class T>
T MakeFourToad(std::span<std::uint8_t> pPackedRows) {
    return T({0U, 3U, {2053U, 2055U, 1815U, 1721U}},
             {1U, 6U, {123U, 821U, 795U, 2827U}},
             {5U, 7U, {1555U, 3914U, 1705U, 1933U}},
             {2U, 4U, {339U, 3164U, 1551U, 3589U}},
             pPackedRows);
}
} // namespace

KernelBenchmarkSet::KernelBenchmarkSet()
    : mPackedRows(Kernel::kBlockBytes / 4U),
      mOldFourToad(MakeFourToad<OldFourToadKernel>(mPackedRows)),
      mFourToad(MakeFourToad<FourToadKernel>(mPackedRows)),
      mKernels{{{"FourToad", "OldFourToadKernel", &mOldFourToad},
                {"FourToad", "FourToadKernel", &mFourToad}}} {}
