#ifndef SOCCER_RBP_SCHEME_DATA_HPP_
#define SOCCER_RBP_SCHEME_DATA_HPP_

#include "BitPlane.hpp"
#include "ShiftWindow.hpp"
#include "TwistWorkSpace.hpp"

#include <cstddef>
#include <cstdint>

// One slice holds the seed words for one VaultPass.
struct RBPRoundSliceSeedData {
    static constexpr std::size_t kFreeRotationCount = 2U;

    std::uint64_t mFreeRotationOffsetWords[kFreeRotationCount]{};
    std::uint64_t mRotationMaskShuffleWords[BitPlane::kRotationMaskShuffleWordCount]{};
};

struct RBPRoundSliceCipherData {
    static constexpr std::size_t kToadStageCount = 4U;
    static constexpr std::size_t kWindowsPerToadStage = 4U;

    struct FreeRotationData {
        std::uint8_t mMask = 0U;
        std::size_t mRotation = 0U; // Final byte rotation, including the intra-window offset.
    };

    BitPlanePair mToadBitPairs[kToadStageCount]{};
    FreeRotationData mFreeRotations[RBPRoundSliceSeedData::kFreeRotationCount]{};
};

// One round holds one four-layer stack.
struct RBPRoundSeedData {
    static constexpr std::size_t kSliceCount = 4U;
    static constexpr std::size_t kDenseWordCount = 3U + kSliceCount *
        (RBPRoundSliceSeedData::kFreeRotationCount + BitPlane::kRotationMaskShuffleWordCount);
    static constexpr std::size_t kToadRotationCount = kSliceCount *
        RBPRoundSliceCipherData::kToadStageCount * RBPRoundSliceCipherData::kWindowsPerToadStage; // 4 * 4 * 4 = 64
    static_assert(kToadRotationCount % ShiftWindowRound::kSelectionCount == 0U);
    static constexpr std::size_t kToadWindowSeedCount = kToadRotationCount / ShiftWindowRound::kSelectionCount; // 64 / 8 = 8

    std::uint64_t mPlaneSelectWord = 0U;
    std::uint64_t mPlaneRowWord = 0U;
    std::uint64_t mPlaneColumnWord = 0U;
    RBPRoundSliceSeedData mSlices[kSliceCount]{};
    ShiftWindowSeed mToadRotationWindowSeeds[kToadWindowSeedCount];
};

struct RBPRoundCipherData {
    BitPlane mBitPlane{};
    RBPRoundSliceCipherData mSlices[RBPRoundSeedData::kSliceCount]{};
};

struct RBPSchemeCipherData;

// One scheme holds four rounds and shares its free-rotation seeds among them.
struct RBPSchemeSeedData {
    static constexpr std::size_t kRoundCount = 4U; // 4 rounds
    // One common offset, three plane words per round, then the two word arrays in each slice.
    static constexpr std::size_t kSeedWordCount = 1U + kRoundCount * RBPRoundSeedData::kDenseWordCount;
    static constexpr std::size_t kFreeRotationCount =
        kRoundCount * RBPRoundSeedData::kSliceCount * RBPRoundSliceSeedData::kFreeRotationCount; // 4 * 4 * 2 = 32
    static_assert(kFreeRotationCount % ShiftWindowRound::kSelectionCount == 0U);
    static constexpr std::size_t kFreeWindowSeedCount = kFreeRotationCount / ShiftWindowRound::kSelectionCount; // 32 / 8 = 4
    static constexpr std::size_t kWindowSeedCount =
        kRoundCount * RBPRoundSeedData::kToadWindowSeedCount + kFreeWindowSeedCount; // 4 * 8 + 4 = 36

    // Flat indices used by GetShiftWindowSeed. Each four-layer round
    // uses one Free seed and eight Toad seeds (round A-D, slot A-H).
    enum class ShiftWindowSeedIdentifier : std::size_t {
        // mFreeRotationWindowSeeds[0..3]
        kWindowSeed_Free_A = 0U,
        kWindowSeed_Free_B = 1U,
        kWindowSeed_Free_C = 2U,
        kWindowSeed_Free_D = 3U,

        // mRounds[0].mToadRotationWindowSeeds[0..7]
        kWindowSeed_Toad_A_A = 4U,
        kWindowSeed_Toad_A_B = 5U,
        kWindowSeed_Toad_A_C = 6U,
        kWindowSeed_Toad_A_D = 7U,
        kWindowSeed_Toad_A_E = 8U,
        kWindowSeed_Toad_A_F = 9U,
        kWindowSeed_Toad_A_G = 10U,
        kWindowSeed_Toad_A_H = 11U,

        // mRounds[1].mToadRotationWindowSeeds[0..7]
        kWindowSeed_Toad_B_A = 12U,
        kWindowSeed_Toad_B_B = 13U,
        kWindowSeed_Toad_B_C = 14U,
        kWindowSeed_Toad_B_D = 15U,
        kWindowSeed_Toad_B_E = 16U,
        kWindowSeed_Toad_B_F = 17U,
        kWindowSeed_Toad_B_G = 18U,
        kWindowSeed_Toad_B_H = 19U,

        // mRounds[2].mToadRotationWindowSeeds[0..7]
        kWindowSeed_Toad_C_A = 20U,
        kWindowSeed_Toad_C_B = 21U,
        kWindowSeed_Toad_C_C = 22U,
        kWindowSeed_Toad_C_D = 23U,
        kWindowSeed_Toad_C_E = 24U,
        kWindowSeed_Toad_C_F = 25U,
        kWindowSeed_Toad_C_G = 26U,
        kWindowSeed_Toad_C_H = 27U,

        // mRounds[3].mToadRotationWindowSeeds[0..7]
        kWindowSeed_Toad_D_A = 28U,
        kWindowSeed_Toad_D_B = 29U,
        kWindowSeed_Toad_D_C = 30U,
        kWindowSeed_Toad_D_D = 31U,
        kWindowSeed_Toad_D_E = 32U,
        kWindowSeed_Toad_D_F = 33U,
        kWindowSeed_Toad_D_G = 34U,
        kWindowSeed_Toad_D_H = 35U,
    };
    static_assert(static_cast<std::size_t>(ShiftWindowSeedIdentifier::kWindowSeed_Toad_A_A) == kFreeWindowSeedCount);
    static_assert(static_cast<std::size_t>(ShiftWindowSeedIdentifier::kWindowSeed_Toad_D_H) + 1U == kWindowSeedCount);

    ShiftWindowSeed mFreeRotationWindowSeeds[kFreeWindowSeedCount];
    RBPRoundSeedData mRounds[kRoundCount];

    static ShiftWindowSeed *GetShiftWindowSeed(RBPSchemeSeedData *pData, ShiftWindowSeedIdentifier pIdentifier);
    bool Derive(RBPSchemeCipherData &pCipherData, std::size_t pNumberOfRounds) const;
    void Reset();

    static std::uint64_t cOffsetWord;
};

struct RBPSchemeCipherData {
    RBPRoundCipherData mRounds[RBPSchemeSeedData::kRoundCount]{};

    // Resolved Toad offsets in 256-byte windows, indexed by round, slice, stage, window.
    std::uint16_t mToadWindowRotations[RBPSchemeSeedData::kRoundCount]
                                      [RBPRoundSeedData::kSliceCount]
                                      [RBPRoundSliceCipherData::kToadStageCount]
                                      [RBPRoundSliceCipherData::kWindowsPerToadStage]{};

    void Reset();
};

#endif // SOCCER_RBP_SCHEME_DATA_HPP_
