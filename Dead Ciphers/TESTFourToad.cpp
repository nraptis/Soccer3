#include "TESTFourToad.hpp"

#include <algorithm>
#include <vector>

namespace {
// Remove the protected positions, keeping the other six bits in order.
// Returns a BYTE containing a SIX-BIT word (0..63), with its high bits zero.
// Example: protected rows 0 and 3, mask 0b00001001:
//   input byte:  0b10110110
//   result:      0b00101111
std::uint8_t GatherWritableBits(std::uint8_t pByte, std::uint8_t pProtectedMask) {
    std::uint8_t aSixBitWord = 0U;
    unsigned aWordBit = 0U;
    for (unsigned aByteBit = 0U; aByteBit < 8U; ++aByteBit) {
        if ((pProtectedMask & (1U << aByteBit)) == 0U) {
            const unsigned aBit = (pByte >> aByteBit) & 1U;
            aSixBitWord |= static_cast<std::uint8_t>(aBit << aWordBit);
            ++aWordBit;
        }
    }
    return aSixBitWord;
}

// Restore the six writable positions, leaving ZERO in both protected positions.
// This returns a BYTE (0..255); the caller restores its original protected bits.
// Using the same mask as above:
//   six-bit word: 0b00101111
//   result:       0b10110110
std::uint8_t ScatterWritableBits(std::uint8_t pSixBitWord, std::uint8_t pProtectedMask) {
    std::uint8_t aByte = 0U;
    unsigned aWordBit = 0U;
    for (unsigned aByteBit = 0U; aByteBit < 8U; ++aByteBit) {
        if ((pProtectedMask & (1U << aByteBit)) == 0U) {
            const unsigned aBit = (pSixBitWord >> aWordBit) & 1U;
            aByte |= static_cast<std::uint8_t>(aBit << aByteBit);
            ++aWordBit;
        }
    }
    return aByte;
}

// At a fixed byte offset, each rotated window contributes a pair of bits.
// Relative to the low end of the packed byte, window i starts at bit 2*i.
std::uint8_t PackSampledRows(const std::array<const std::uint8_t *, 4> &pWindows,
                             std::size_t pOffset, const TESTFourToad::Stage &pStage) {
    std::uint8_t aPackedByte = 0U;
    for (std::size_t i = 0; i < pWindows.size(); ++i) {
        const auto aByte = pWindows[i][pOffset];
        const unsigned aBitA = (aByte >> pStage.mRowA) & 1U;
        const unsigned aBitB = (aByte >> pStage.mRowB) & 1U;
        aPackedByte |= static_cast<std::uint8_t>(aBitA << (2U * i));
        aPackedByte |= static_cast<std::uint8_t>(aBitB << (2U * i + 1U));
    }
    return aPackedByte;
}

// The gate examines the assembled byte. Complementing the six retained
// bits is equivalent to subtracting the compact six-bit value from 63.
std::uint8_t MakeSixBitKey(std::uint8_t pPackedByte, std::uint8_t pProtectedMask) {
    const bool aBothGateBitsAreOne = (pPackedByte & pProtectedMask) == pProtectedMask;
    const auto aKey = GatherWritableBits(pPackedByte, pProtectedMask);
    return aBothGateBitsAreOne ? static_cast<std::uint8_t>(63U - aKey) : aKey;
}

void ApplyStage(const TESTFourToad::Stage &pStage, bool pInverse,
                const std::uint8_t *pInput, std::uint8_t *pOutput,
                std::size_t pLength) {
    const auto aProtectedMask = static_cast<std::uint8_t>(
        (1U << pStage.mRowA) | (1U << pStage.mRowB));
    const std::size_t aWindowCount = pLength / TESTFourToad::kWindowBytes;

    for (std::size_t aWindow = 0; aWindow < aWindowCount; ++aWindow) {
        std::array<const std::uint8_t *, 4> aSamples;
        for (std::size_t i = 0; i < aSamples.size(); ++i) {
            const auto aRotation = pStage.mWindowRotations[i] % aWindowCount;
            const auto aSampleWindow = (aWindow + aRotation) % aWindowCount;
            aSamples[i] = pInput + aSampleWindow * TESTFourToad::kWindowBytes;
        }
        for (std::size_t aByte = 0; aByte < TESTFourToad::kWindowBytes; ++aByte) {
            const auto aPackedByte = PackSampledRows(aSamples, aByte, pStage);
            const auto aKey = MakeSixBitKey(aPackedByte, aProtectedMask);
            const auto aIndex = aWindow * TESTFourToad::kWindowBytes + aByte;
            const auto aCurrentByte = pInput[aIndex];
            const auto aOldWord = GatherWritableBits(aCurrentByte, aProtectedMask);

            // Work explicitly in six-bit space. Adding 64 keeps subtraction
            // nonnegative. The low six bits give the result modulo 64.
            const unsigned aChangedWord = pInverse ? aOldWord + 64U - aKey : aOldWord + aKey;
            const auto aNewWord = static_cast<std::uint8_t>(aChangedWord & 63U);
            const auto aWritableBits = ScatterWritableBits(aNewWord, aProtectedMask);
            const std::uint8_t aPreservedBits = aCurrentByte & aProtectedMask;
            pOutput[aIndex] = aPreservedBits | aWritableBits;
        }
    }

    // The two protected rows remain unchanged across the ENTIRE stage. The key
    // only depends on those rows, so unsealing regenerates exactly the same key
    // from the stage's output. It does not need the original stage input.
}
} // namespace

TESTFourToad::TESTFourToad(Stage pFirst, Stage pSecond, Stage pThird, Stage pFourth)
    : mStages{pFirst, pSecond, pThird, pFourth} {}

bool TESTFourToad::SealData(const std::uint8_t *pSource, std::uint8_t *pWorker,
                           std::uint8_t *pDestination, std::size_t pLength) const {
    (void)pWorker;
    return Apply(false, pSource, pDestination, pLength);
}

bool TESTFourToad::UnsealData(const std::uint8_t *pSource, std::uint8_t *pWorker,
                             std::uint8_t *pDestination, std::size_t pLength) const {
    (void)pWorker;
    return Apply(true, pSource, pDestination, pLength);
}

bool TESTFourToad::Apply(bool pInverse, const std::uint8_t *pSource,
                        std::uint8_t *pDestination, std::size_t pLength) const {
    if (pLength == 0U) {
        return true;
    }
    if (pLength % kWindowBytes != 0U) {
        return false;
    }

    // Deliberately use a complete snapshot instead of a packed-key cache or
    // threads: every sample clearly comes from the current stage's input.
    std::vector<std::uint8_t> aStageInput(pSource, pSource + pLength);
    for (std::size_t aStep = 0U; aStep < mStages.size(); ++aStep) {
        const std::size_t aStageIndex = pInverse ? mStages.size() - 1U - aStep : aStep;
        ApplyStage(mStages[aStageIndex], pInverse, aStageInput.data(), pDestination, pLength);
        if (aStep + 1U < mStages.size()) {
            std::copy_n(pDestination, pLength, aStageInput.data());
        }
    }
    return true;
}
