#ifndef SOCCER_RBP_LAYER_DATA_HPP_
#define SOCCER_RBP_LAYER_DATA_HPP_

#include <cstddef>
#include <cstdint>

// RBP = rotation and bit plane. This is owned seed/cipher data for one layer.
// A maximal layer contains four Toad stages (four sampled windows apiece)
// and two free byte rotations used by either Crow or Raven. Every layer keeps
// all fields, even when a future schedule leaves some of them unused.
// Toad window seed packs belong to the containing SoccerRBPStackData.
struct SoccerRBPLayerData {
    static constexpr std::size_t kToadStageCount = 4U;
    static constexpr std::size_t kWindowsPerToadStage = 4U;

    struct SeedData {
        // Accumulated words used for the odd intra-window byte offsets.
        std::uint64_t mFreeRotationWordA = 0U;
        std::uint64_t mFreeRotationWordB = 0U;
    };

    struct ToadStageData {
        // Physical bit positions 0..7, as resolved from the stack's plane.
        std::uint8_t mRowA = 0U;
        std::uint8_t mRowB = 0U;
        // Resolved offsets in 16-byte windows, matching FourToadKernel.
        std::uint16_t mWindowRotations[kWindowsPerToadStage]{};
    };

    struct FreeRotationData {
        // Crow/Raven require two set bits per mask, with A and B disjoint.
        std::uint8_t mMask = 0U;
        std::size_t mRotation = 0U; // Final byte rotation, including its offset.
    };

    struct CipherData {
        ToadStageData mToadStages[kToadStageCount]{};
        FreeRotationData mFreeRotationA{};
        FreeRotationData mFreeRotationB{};
    };

    SeedData mSeed{};
    CipherData mCipher{};

    // Clear the layer-specific seed words and resolved rotation/row settings.
    void ResetForSeed();
};

#endif // SOCCER_RBP_LAYER_DATA_HPP_
