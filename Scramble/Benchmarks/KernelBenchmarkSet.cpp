#include "KernelBenchmarkSet.hpp"
#include "BitReverseKernel.hpp"
#include "FourToadKernel.hpp"
#include "OldFourToad.hpp"
#include "TwoCrowKernel.hpp"
#include "TwoRavenKernel.hpp"

#include <cstring>
#include <random>
#include <utility>

namespace {
OldFourToad::Stage ToOldStage(FourToadKernel::Stage pStage) {
    // Express the same four byte displacements in FireMage's 16-byte windows.
    static_assert(FourToadKernel::kWindowBytes % OldFourToad::kWindowBytes == 0U);
    for (auto &aRotation : pStage.mWindowRotations) {
        aRotation *= FourToadKernel::kWindowBytes / OldFourToad::kWindowBytes;
    }
    return {pStage.mRowA, pStage.mRowB, pStage.mWindowRotations};
}
} // namespace

KernelBenchmarkSet::KernelBenchmarkSet()
    : mMaterial(Kernel::kBlockBytes), mPackedRows(Kernel::kBlockBytes/4U) {
    // Representative material for standalone timings; no KDF or seed work
    // is part of the executor. The same immutable lane serves all borrowers.
    std::mt19937_64 random(0xB06A017C1F3E2045ULL);
    std::size_t i = 0U;
    for (; mMaterial.size()-i >= sizeof(std::uint64_t); i += sizeof(std::uint64_t)) {
        const auto word = random();
        std::memcpy(mMaterial.data()+i,&word,sizeof(word));
    }
    for (; i < mMaterial.size(); ++i) {
        mMaterial[i] = static_cast<std::uint8_t>(random());
    }

    mOwnedKernels.reserve(5U);
    mKernels.reserve(5U);
    const FourToadKernel::Stage aFirst{0U,3U,{2053U,2055U,1815U,1721U}};
    const FourToadKernel::Stage aSecond{1U,6U,{123U,821U,795U,2827U}};
    const FourToadKernel::Stage aThird{5U,7U,{1555U,3914U,1705U,1933U}};
    const FourToadKernel::Stage aFourth{2U,4U,{339U,3164U,1551U,3589U}};
    const char *group = "FireMage baseline (16-byte windows)";
#define ADD(Type, ...) do { \
    auto kernel = std::make_unique<Type>(__VA_ARGS__); \
    mKernels.push_back({group, #Type, kernel.get()}); \
    mOwnedKernels.push_back(std::move(kernel)); \
} while (false)
    ADD(OldFourToad, ToOldStage(aFirst), ToOldStage(aSecond), ToOldStage(aThird), ToOldStage(aFourth), mPackedRows);
    group = "Mainline";
    ADD(FourToadKernel, aFirst, aSecond, aThird, aFourth, mPackedRows);
    ADD(TwoCrowKernel,TwoCrowKernel::Shift{0x05U,131071U},TwoCrowKernel::Shift{0x50U,524321U});
    ADD(TwoRavenKernel,TwoRavenKernel::Shift{0x05U,131071U},TwoRavenKernel::Shift{0x50U,524321U},mMaterial.data());
    ADD(BitReverseKernel);
#undef ADD
}
