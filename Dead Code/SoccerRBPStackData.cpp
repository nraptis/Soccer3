#include "SoccerRBPStackData.hpp"

#include <algorithm>
#include <cassert>

std::size_t SoccerRBPStackData::cToadIgnoreList[SoccerRBPStackData::kToadIgnoreListCapacity]{};
std::size_t SoccerRBPStackData::cToadIgnoreListCount = 0U;
std::size_t SoccerRBPStackData::cFreeIgnoreList[SoccerRBPStackData::kFreeIgnoreListCapacity]{};
std::size_t SoccerRBPStackData::cFreeIgnoreListCount = 0U;

void SoccerRBPStackData::AppendToToadIgnore(
    const std::size_t (&pWindows)[SoccerShiftWindowSeedPack16::kSelectedCount]) {
    constexpr auto aCount = SoccerShiftWindowSeedPack16::kSelectedCount;
    assert(cToadIgnoreListCount + aCount <= kToadIgnoreListCapacity);
    std::copy_n(pWindows, aCount, cToadIgnoreList + cToadIgnoreListCount);
    cToadIgnoreListCount += aCount;
}

void SoccerRBPStackData::AppendToFreeIgnore(
    const std::size_t (&pWindows)[SoccerShiftWindowSeedPack256::kSelectedCount]) {
    constexpr auto aCount = SoccerShiftWindowSeedPack256::kSelectedCount;
    assert(cFreeIgnoreListCount + aCount <= kFreeIgnoreListCapacity);
    std::copy_n(pWindows, aCount, cFreeIgnoreList + cFreeIgnoreListCount);
    cFreeIgnoreListCount += aCount;
}

void SoccerRBPStackData::ResetToadIgnore() {
    cToadIgnoreListCount = 0U;
}

void SoccerRBPStackData::ResetFreeIgnore() {
    cFreeIgnoreListCount = 0U;
}

void SoccerRBPStackData::ResetForSeed() {
    mSeed.mPlaneSelectWordA = 0U;
    mSeed.mPlaneRowWordA = 0U;
    mSeed.mPlaneColumnWordA = 0U;
    mSeed.mPlaneSelectWordB = 0U;
    mSeed.mPlaneRowWordB = 0U;
    mSeed.mPlaneColumnWordB = 0U;
    mSeed.mPlaneSelectWordC = 0U;
    mSeed.mPlaneRowWordC = 0U;
    mSeed.mPlaneColumnWordC = 0U;
    mSeed.mPlaneSelectWordD = 0U;
    mSeed.mPlaneRowWordD = 0U;
    mSeed.mPlaneColumnWordD = 0U;
    for (auto &aWord : mSeed.mRotationMaskShuffleWordsA) {
        aWord = 0U;
    }
    for (auto &aWord : mSeed.mRotationMaskShuffleWordsB) {
        aWord = 0U;
    }
    for (auto &aWord : mSeed.mRotationMaskShuffleWordsC) {
        aWord = 0U;
    }
    for (auto &aWord : mSeed.mRotationMaskShuffleWordsD) {
        aWord = 0U;
    }
    mSeed.mFreeRotationShiftWindowPack.Reset();
    mSeed.mToadShiftWindowPackA.Reset();
    mSeed.mToadShiftWindowPackB.Reset();
    mSeed.mToadShiftWindowPackC.Reset();
    mSeed.mToadShiftWindowPackD.Reset();
    mSeed.mToadShiftWindowPackE.Reset();
    mSeed.mToadShiftWindowPackF.Reset();
    ResetToadIgnore();
    ResetFreeIgnore();
    mCipher = {};
    mLayerA.ResetForSeed();
    mLayerB.ResetForSeed();
    mLayerC.ResetForSeed();
    mLayerD.ResetForSeed();
}

void SoccerRBPStackData::Apply() {
    ResetToadIgnore();

    // Layer A: pack A[0..10], then B[0..4].
    {
        mSeed.mToadShiftWindowPackA.Select(cToadIgnoreList, cToadIgnoreListCount);
        AppendToToadIgnore(mSeed.mToadShiftWindowPackA.mWindow);
        mSeed.mToadShiftWindowPackB.Select(cToadIgnoreList, cToadIgnoreListCount);
        AppendToToadIgnore(mSeed.mToadShiftWindowPackB.mWindow);
        auto &aStages = mLayerA.mCipher.mToadStages;
        aStages[0U].mWindowRotations[0U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackA.mWindow[0U]);
        aStages[0U].mWindowRotations[1U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackA.mWindow[1U]);
        aStages[0U].mWindowRotations[2U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackA.mWindow[2U]);
        aStages[0U].mWindowRotations[3U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackA.mWindow[3U]);
        aStages[1U].mWindowRotations[0U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackA.mWindow[4U]);
        aStages[1U].mWindowRotations[1U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackA.mWindow[5U]);
        aStages[1U].mWindowRotations[2U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackA.mWindow[6U]);
        aStages[1U].mWindowRotations[3U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackA.mWindow[7U]);
        aStages[2U].mWindowRotations[0U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackA.mWindow[8U]);
        aStages[2U].mWindowRotations[1U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackA.mWindow[9U]);
        aStages[2U].mWindowRotations[2U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackA.mWindow[10U]);
        aStages[2U].mWindowRotations[3U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackB.mWindow[0U]);
        aStages[3U].mWindowRotations[0U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackB.mWindow[1U]);
        aStages[3U].mWindowRotations[1U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackB.mWindow[2U]);
        aStages[3U].mWindowRotations[2U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackB.mWindow[3U]);
        aStages[3U].mWindowRotations[3U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackB.mWindow[4U]);
    }

    // Layer B: pack B[5..10], then C[0..9].
    {
        mSeed.mToadShiftWindowPackC.Select(cToadIgnoreList, cToadIgnoreListCount);
        AppendToToadIgnore(mSeed.mToadShiftWindowPackC.mWindow);
        auto &aStages = mLayerB.mCipher.mToadStages;
        aStages[0U].mWindowRotations[0U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackB.mWindow[5U]);
        aStages[0U].mWindowRotations[1U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackB.mWindow[6U]);
        aStages[0U].mWindowRotations[2U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackB.mWindow[7U]);
        aStages[0U].mWindowRotations[3U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackB.mWindow[8U]);
        aStages[1U].mWindowRotations[0U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackB.mWindow[9U]);
        aStages[1U].mWindowRotations[1U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackB.mWindow[10U]);
        aStages[1U].mWindowRotations[2U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackC.mWindow[0U]);
        aStages[1U].mWindowRotations[3U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackC.mWindow[1U]);
        aStages[2U].mWindowRotations[0U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackC.mWindow[2U]);
        aStages[2U].mWindowRotations[1U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackC.mWindow[3U]);
        aStages[2U].mWindowRotations[2U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackC.mWindow[4U]);
        aStages[2U].mWindowRotations[3U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackC.mWindow[5U]);
        aStages[3U].mWindowRotations[0U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackC.mWindow[6U]);
        aStages[3U].mWindowRotations[1U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackC.mWindow[7U]);
        aStages[3U].mWindowRotations[2U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackC.mWindow[8U]);
        aStages[3U].mWindowRotations[3U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackC.mWindow[9U]);
    }

    // Layer C: pack C[10], then D[0..10] and E[0..3].
    {
        mSeed.mToadShiftWindowPackD.Select(cToadIgnoreList, cToadIgnoreListCount);
        AppendToToadIgnore(mSeed.mToadShiftWindowPackD.mWindow);
        mSeed.mToadShiftWindowPackE.Select(cToadIgnoreList, cToadIgnoreListCount);
        AppendToToadIgnore(mSeed.mToadShiftWindowPackE.mWindow);
        auto &aStages = mLayerC.mCipher.mToadStages;
        aStages[0U].mWindowRotations[0U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackC.mWindow[10U]);
        aStages[0U].mWindowRotations[1U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackD.mWindow[0U]);
        aStages[0U].mWindowRotations[2U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackD.mWindow[1U]);
        aStages[0U].mWindowRotations[3U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackD.mWindow[2U]);
        aStages[1U].mWindowRotations[0U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackD.mWindow[3U]);
        aStages[1U].mWindowRotations[1U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackD.mWindow[4U]);
        aStages[1U].mWindowRotations[2U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackD.mWindow[5U]);
        aStages[1U].mWindowRotations[3U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackD.mWindow[6U]);
        aStages[2U].mWindowRotations[0U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackD.mWindow[7U]);
        aStages[2U].mWindowRotations[1U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackD.mWindow[8U]);
        aStages[2U].mWindowRotations[2U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackD.mWindow[9U]);
        aStages[2U].mWindowRotations[3U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackD.mWindow[10U]);
        aStages[3U].mWindowRotations[0U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackE.mWindow[0U]);
        aStages[3U].mWindowRotations[1U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackE.mWindow[1U]);
        aStages[3U].mWindowRotations[2U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackE.mWindow[2U]);
        aStages[3U].mWindowRotations[3U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackE.mWindow[3U]);
    }

    // Layer D: pack E[4..10], then F[0..8]; F[9..10] remain unused.
    {
        mSeed.mToadShiftWindowPackF.Select(cToadIgnoreList, cToadIgnoreListCount);
        AppendToToadIgnore(mSeed.mToadShiftWindowPackF.mWindow);
        auto &aStages = mLayerD.mCipher.mToadStages;
        aStages[0U].mWindowRotations[0U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackE.mWindow[4U]);
        aStages[0U].mWindowRotations[1U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackE.mWindow[5U]);
        aStages[0U].mWindowRotations[2U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackE.mWindow[6U]);
        aStages[0U].mWindowRotations[3U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackE.mWindow[7U]);
        aStages[1U].mWindowRotations[0U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackE.mWindow[8U]);
        aStages[1U].mWindowRotations[1U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackE.mWindow[9U]);
        aStages[1U].mWindowRotations[2U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackE.mWindow[10U]);
        aStages[1U].mWindowRotations[3U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackF.mWindow[0U]);
        aStages[2U].mWindowRotations[0U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackF.mWindow[1U]);
        aStages[2U].mWindowRotations[1U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackF.mWindow[2U]);
        aStages[2U].mWindowRotations[2U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackF.mWindow[3U]);
        aStages[2U].mWindowRotations[3U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackF.mWindow[4U]);
        aStages[3U].mWindowRotations[0U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackF.mWindow[5U]);
        aStages[3U].mWindowRotations[1U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackF.mWindow[6U]);
        aStages[3U].mWindowRotations[2U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackF.mWindow[7U]);
        aStages[3U].mWindowRotations[3U] = static_cast<std::uint16_t>(mSeed.mToadShiftWindowPackF.mWindow[8U]);
    }
}
