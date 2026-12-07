#ifndef SOCCER_BIT_PLANE_HPP_
#define SOCCER_BIT_PLANE_HPP_

#include "BitPlaneColumn.hpp"
#include "BitPlaneRow.hpp"
#include <cstddef>
#include <cstdint>

struct BitPlane {
    static constexpr std::size_t kRotationMaskShuffleWordCount = 12U;

    // Left to right: columns A, B, C, D. A grid cell is mColumns[column].mPairs[row].
    // Every complete row AND column covers bits 0..7 exactly once.
    BitPlaneColumn mColumns[4];

    // Indices are 0..3. Getters return copies, so all four rows/columns can
    // be saved before writing them back in a different order.
    BitPlaneRow GetRow(std::size_t pRowIndex) const;
    void SetRow(std::size_t pRowIndex, const BitPlaneRow &pRow);
    BitPlaneColumn GetCol(std::size_t pColumnIndex) const;
    void SetCol(std::size_t pColumnIndex, const BitPlaneColumn &pColumn);

    // Shared by SwapRows/SwapColumns. Output entry i is the DESTINATION of
    // original row/column i. pPermutation points to four writable entries.
    static void SelectPermutation(std::size_t pPermutation[4], std::uint64_t pSeed);

    // pSeed % 24 chooses a permutation (23 is identity). Every 64-bit value
    // is accepted; modulo reduction has a tiny remainder bias. These operate
    // on the current ordering, so repeated calls compose. Pairs stay intact.
    void SwapRows(std::uint64_t pSeed);
    void SwapColumns(std::uint64_t pSeed);

    bool IsValid() const;

    // Adjust for bit reversal inside every byte: bit r becomes 7-r.
    // Example: [0,2] becomes [7,5]. Grid positions and pair-member roles stay
    // intact; Flip() twice restores the exact original plane.
    void Flip();

    // A/B/C/D select GetRow(0/1/2/3): two masks per call, eight per stack.
    // Row [a b] [c d] [e f] [g h] gives all 24 unique cross-pair masks:
    //   for a: [a c] [a d] [a e] [a f] [a g] [a h] (never [a b]).
    // [a c] and [c a] are the same mask; each is listed only once.
    // Split pSeedWords[0..11] into 24 words: low 32 bits, then high 32 bits.
    // Word 23 makes an initial swap; words 0..22 drive one Fisher-Yates pass.
    // Pick the first unused mask, then the next unused disjoint one:
    //   00000011 & 00110000 = 0. All eight selected masks are distinct.
    // B/C/D also require 6+ bits covered together with the previous layer.
    // C/D require 7+ bits across themselves and the two previous layers.
    // D also requires all 8 bits covered across the complete four-layer stack.
    // Each call shuffles once, then tries its selector and weaker fallbacks.
    // Call A, B, C, D in order. Only entries written earlier in this sequence
    // are checked, so the ignore list never needs clearing.
    // Shared scratch is used sequentially. Masks may equal another row's Toad
    // pair; bit overlap across DIFFERENT layers is allowed.
    // Requires a valid plane and two distinct writable output bytes.
    void GetRotationMasksA(std::uint8_t *pMaskA,
                           std::uint8_t *pMaskB,
                           const std::uint64_t pSeedWords[kRotationMaskShuffleWordCount]) const;

    void GetRotationMasksB(std::uint8_t *pMaskA,
                           std::uint8_t *pMaskB,
                           const std::uint64_t pSeedWords[kRotationMaskShuffleWordCount]) const;

    void GetRotationMasksC(std::uint8_t *pMaskA,
                           std::uint8_t *pMaskB,
                           const std::uint64_t pSeedWords[kRotationMaskShuffleWordCount]) const;

    void GetRotationMasksD(std::uint8_t *pMaskA,
                           std::uint8_t *pMaskB,
                           const std::uint64_t pSeedWords[kRotationMaskShuffleWordCount]) const;

    // 0..4: how many unordered pairs in row A do not occur in row B.
    // Pair order and pair-member order do not affect the result.
    // Both planes are valid; row indices are 0..3.
    static std::size_t RowDiff(const BitPlane *pBitPlaneA, std::size_t pRowA,
                               const BitPlane *pBitPlaneB, std::size_t pRowB);

    bool operator==(const BitPlane &) const = default;

private:
    // C(8,2) - 4 original pairs = 24 unique two-bit masks per valid row.
    static constexpr std::size_t kMaskChoiceCount = 24U;
    static std::uint8_t cMaskChoiceList[kMaskChoiceCount];
    // Two selections per layer, four layers per sequence.
    static constexpr std::size_t kMaskIgnoreCount = 8U;
    static std::uint8_t cMaskIgnoreList[kMaskIgnoreCount];
    static constexpr std::size_t kComplimentMaskBitCountA = 6U;
    static constexpr std::size_t kComplimentMaskBitCountB = 7U;
    static constexpr std::size_t kComplimentMaskBitCountC = 8U;

    void PrepareMaskChoicesForRow(std::size_t pRow,
                                  const std::uint64_t pSeedWords[kRotationMaskShuffleWordCount]) const;
    static void ShuffleMaskChoiceList(const std::uint32_t pShuffleWords[kMaskChoiceCount]);

    // Compare against only the 0, 2, 4 or 6 masks already selected.
    static bool IsMaskTaken(std::uint8_t pMask, std::size_t pIgnoreCount);

    // A: unused, disjoint masks. B: also 6+ bits with the previous layer.
    // C: both B's rule and 7+ bits across three layers.
    // D: all three rules, adding 8 bits across four layers; used only by D.
    static bool SelectTwoMasksA(std::size_t pIgnoreCount,
                                std::uint8_t *pMaskA,
                                std::uint8_t *pMaskB);
    static bool SelectTwoMasksB(std::size_t pIgnoreCount,
                                std::uint8_t *pMaskA,
                                std::uint8_t *pMaskB,
                                std::uint8_t pComplimentMaskA,
                                std::uint8_t pComplimentMaskB);
    static bool SelectTwoMasksC(std::size_t pIgnoreCount,
                                std::uint8_t *pMaskA,
                                std::uint8_t *pMaskB,
                                std::uint8_t pComplimentMaskAA,
                                std::uint8_t pComplimentMaskAB,
                                std::uint8_t pComplimentMaskBA,
                                std::uint8_t pComplimentMaskBB);
    static bool SelectTwoMasksD(std::size_t pIgnoreCount,
                                std::uint8_t *pMaskA,
                                std::uint8_t *pMaskB,
                                std::uint8_t pComplimentMaskAA,
                                std::uint8_t pComplimentMaskAB,
                                std::uint8_t pComplimentMaskBA,
                                std::uint8_t pComplimentMaskBB,
                                std::uint8_t pComplimentMaskCA,
                                std::uint8_t pComplimentMaskCB);
};

static_assert(sizeof(BitPlane) == 32U);

#endif // SOCCER_BIT_PLANE_HPP_
