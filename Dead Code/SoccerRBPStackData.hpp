#ifndef SOCCER_RBP_STACK_DATA_HPP_
#define SOCCER_RBP_STACK_DATA_HPP_

#include "BitPlane.hpp"
#include "SoccerRBPLayerData.hpp"
#include "SoccerShiftWindowSeedPack.hpp"

// A maximal RBP stack reserves four layers, A-D: sixteen Toad stages with
// sixty-four sampled-window rotations, plus eight Crow/Raven byte rotations.
// One resolved bit plane serves the stack. SeedData reserves four select/row/
// column word triplets for coordinated 2-, 3- or 4-stack plane selection.
// All raw lists/words remain in mSeed;
// mCipher and each layer's mCipher hold the resolved rotation/bit settings.
// One free-window seed pack supplies eight choices, two per layer.
// Six 16-byte seed packs supply 66 Toad choices; Apply uses the first 64.
// Four twelve-word arrays supply the per-layer rotation-mask shuffles.
// Unused capacity is allowed; storage does not prescribe a sampling schedule.
// Kernel choice, XOR material, buffers and bit reversal are execution policy
// and are deliberately outside these rotation-and-bit-plane records.
struct SoccerRBPStackData {
    static constexpr std::size_t kLayerCount = 4U;
    static constexpr std::size_t kRotationListCount = 7U; // One free pack and six Toad packs.
    static constexpr std::size_t kRotationMaskShuffleWordCount = BitPlane::kRotationMaskShuffleWordCount;

    struct SeedData {
        // Keep all four triplets, including those unused by a smaller setup.
        std::uint64_t mPlaneSelectWordA = 0U;
        std::uint64_t mPlaneRowWordA = 0U;
        std::uint64_t mPlaneColumnWordA = 0U;

        std::uint64_t mPlaneSelectWordB = 0U;
        std::uint64_t mPlaneRowWordB = 0U;
        std::uint64_t mPlaneColumnWordB = 0U;

        std::uint64_t mPlaneSelectWordC = 0U;
        std::uint64_t mPlaneRowWordC = 0U;
        std::uint64_t mPlaneColumnWordC = 0U;

        std::uint64_t mPlaneSelectWordD = 0U;
        std::uint64_t mPlaneRowWordD = 0U;
        std::uint64_t mPlaneColumnWordD = 0U;

        // One array per GetRotationMasksA/B/C/D call, passed unchanged to
        // PrepareMaskChoicesForRow, which reads words in index order
        // and splits each into two 32-bit shuffle words (24 total per row).
        std::uint64_t mRotationMaskShuffleWordsA[kRotationMaskShuffleWordCount]{};
        std::uint64_t mRotationMaskShuffleWordsB[kRotationMaskShuffleWordCount]{};
        std::uint64_t mRotationMaskShuffleWordsC[kRotationMaskShuffleWordCount]{};
        std::uint64_t mRotationMaskShuffleWordsD[kRotationMaskShuffleWordCount]{};

        SoccerShiftWindowSeedPack256 mFreeRotationShiftWindowPack{};
        
        SoccerShiftWindowSeedPack16 mToadShiftWindowPackA{};
        SoccerShiftWindowSeedPack16 mToadShiftWindowPackB{};
        SoccerShiftWindowSeedPack16 mToadShiftWindowPackC{};
        SoccerShiftWindowSeedPack16 mToadShiftWindowPackD{};
        SoccerShiftWindowSeedPack16 mToadShiftWindowPackE{};
        SoccerShiftWindowSeedPack16 mToadShiftWindowPackF{};
    };

    struct CipherData {
        BitPlane mBitPlane{};
    };

    SeedData mSeed{};
    CipherData mCipher{};
    SoccerRBPLayerData mLayerA{};
    SoccerRBPLayerData mLayerB{};
    SoccerRBPLayerData mLayerC{};
    SoccerRBPLayerData mLayerD{};

    // Reset all seed packs and words, and clear the selected plane and
    // resolved layer settings.
    void ResetForSeed();

    // The six Toad packs are already shuffled. Select them in A-F order,
    // avoiding earlier packs' exact values, then apply 64 of their 66 choices.
    // Combination collisions are excluded within each pack, not across packs.
    void Apply();

private:
    static void AppendToToadIgnore(const std::size_t (&pWindows)[SoccerShiftWindowSeedPack16::kSelectedCount]);
    static void AppendToFreeIgnore(const std::size_t (&pWindows)[SoccerShiftWindowSeedPack256::kSelectedCount]);
    static void ResetToadIgnore();
    static void ResetFreeIgnore();

    // Shared scratch for sequential selection. Only the counted prefixes are read.
    static constexpr std::size_t kToadIgnoreListCapacity = 96U;
    static constexpr std::size_t kFreeIgnoreListCapacity = SoccerShiftWindowSeedPack256::kSelectedCount;
    static std::size_t cToadIgnoreList[kToadIgnoreListCapacity];
    static std::size_t cToadIgnoreListCount;
    static std::size_t cFreeIgnoreList[kFreeIgnoreListCapacity];
    static std::size_t cFreeIgnoreListCount;
};

#endif // SOCCER_RBP_STACK_DATA_HPP_
