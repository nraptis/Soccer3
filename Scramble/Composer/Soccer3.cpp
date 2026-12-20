//
//  Soccer3.cpp
//  Scramble
//
//  Created by Icarus Black on 8/1/26.
//

#include "Soccer3.hpp"
#include "SoccerFolding.hpp"
#include "ShuffleLayout2.hpp"
#include "TwistMix32.hpp"
#include "TwistMix64.hpp"

#include <cstdio>
#include <cstdlib>
#include <cassert>

#include <algorithm>
#include <bit>
#include <iterator>
#include <cstring>
#include <exception>

#define BLOCK_COUNT (SOCCER_BLOCK_SIZE / S_BLOCK)

#define COMPLEXITY_STRONG 16
#define COMPLEXITY_NORMAL 8
#define COMPLEXITY_WEAK 4

#define WARM_UP_ROUNDS 5
#define WARM_UP_BLOCKS (WARM_UP_ROUNDS + 1)

#define READ_IN_MUTABLE_PARAMS_INTERNAL \
    std::uint64_t aIngress = *pIngress; \
    std::uint64_t aCarry = *pCarry; \
    std::uint64_t aWandererA = *pWandererA; \
    std::uint64_t aWandererB = *pWandererB; \
    std::uint64_t aWandererC = *pWandererC; \
    std::uint64_t aWandererD = *pWandererD; \
    std::uint64_t aWandererE = *pWandererE; \
    std::uint64_t aWandererF = *pWandererF; \
    std::uint64_t aWandererG = *pWandererG; \
    std::uint64_t aWandererH = *pWandererH; \
    std::uint64_t aWandererI = *pWandererI; \
    std::uint64_t aWandererJ = *pWandererJ; \
    std::uint64_t aWandererK = *pWandererK

namespace {
constexpr std::size_t kExpanderSeedCost = 3U;
constexpr std::size_t kExpanderTwistCost = 1U;
constexpr std::size_t kSeedEpilogueCost = 1U;

} // namespace

static_assert((SOCCER_BLOCK_SIZE % S_BLOCK) == 0U);
static_assert(BLOCK_COUNT >= WARM_UP_BLOCKS);

bool Soccer3::AttemptSeed_Encrypt(EncryptionStrength pStrength,
                                  std::uint8_t *pPassword,
                                  std::size_t pPasswordByteLength,
                                  std::uint64_t pNonce,
                                  std::uint32_t *pAckWord,
                                  std::uint64_t pVersion,
                                  const std::atomic<bool> *pCancelled) {
    return AttemptSeed(true, pStrength, pPassword, pPasswordByteLength, pNonce, pAckWord, pVersion, pCancelled);
}

bool Soccer3::AttemptSeed_Decrypt(EncryptionStrength pStrength,
                                  std::uint8_t *pPassword,
                                  std::size_t pPasswordByteLength,
                                  std::uint64_t pNonce,
                                  std::uint32_t pAckWord,
                                  std::uint64_t pVersion,
                                  const std::atomic<bool> *pCancelled) {
    return AttemptSeed(false, pStrength, pPassword, pPasswordByteLength, pNonce, &pAckWord, pVersion, pCancelled);
}

bool Soccer3::AttemptSeed(bool pEncrypt,
                          EncryptionStrength pStrength,
                          std::uint8_t *pPassword,
                          std::size_t pPasswordByteLength,
                          std::uint64_t pNonce,
                          std::uint32_t *pAckWord,
                          [[maybe_unused]] std::uint64_t pVersion,
                          const std::atomic<bool> *pCancelled) {
    
    Zero();
    
    if (pStrength == EncryptionStrength::kWeak) {
        mStrength = EncryptionStrength::kWeak;
    } else if (pStrength == EncryptionStrength::kStrong) {
        mStrength = EncryptionStrength::kStrong;
    } else {
        mStrength = EncryptionStrength::kNormal;
    }
    
    BeginSeedProgress(pStrength);

    if (pPassword == nullptr || pPasswordByteLength == 0U || pAckWord == nullptr) {
        return FinishSeedProgress(false);
    }

    InitializeWindowSeedIdentifiers(pStrength);

    std::uint64_t aIngress = 0xE025CAEA83AB99CFULL;
    std::uint64_t aCarry = 0x6530BC4A53A443B8ULL;
    std::uint64_t aWandererA = 0x4E06885276D20E3DULL;
    std::uint64_t aWandererB = 0xEBF1E1AB6DF26920ULL;
    std::uint64_t aWandererC = 0x99478E05E833FBB1ULL;
    std::uint64_t aWandererD = 0x73A9F7B5B01778B2ULL;
    std::uint64_t aWandererE = 0xB9AB363EA936D1EDULL;
    std::uint64_t aWandererF = 0x847430D62AD62F79ULL;
    std::uint64_t aWandererG = 0x0D6FE89E3169B0E1ULL;
    std::uint64_t aWandererH = 0xD22934C37E3EE9B7ULL;
    std::uint64_t aWandererI = 0x648E293C4DCD6ED1ULL;
    std::uint64_t aWandererJ = 0xA31C40A884CAD927ULL;
    std::uint64_t aWandererK = 0x183169CC43C8BCE3ULL;
    
    // Chapter I - Prelude
    SeedPrelude(pPassword, pPasswordByteLength, pNonce, ARX_STATE_VARS);

    if (pCancelled != nullptr && pCancelled->load(std::memory_order_relaxed)) {
        return FinishSeedProgress(false);
    }

    // Chapter II - Prologue
    if (!SeedPrologue_Regular_A(pPassword,
                                pPasswordByteLength,
                                pNonce,
                                ARX_STATE_VARS,
                                pCancelled)) {
        return FinishSeedProgress(false);
    }
    SeedPrologue_Regular_B();
    if (!SeedPrologue_Regular_C(pAckWord,
                                pEncrypt,
                                ARX_STATE_VARS,
                                pCancelled)) {
        return FinishSeedProgress(false);
    }
    if (!SeedPrologue_Regular_D(ARX_STATE_VARS,
                                pCancelled)) {
        return FinishSeedProgress(false);
    }
    
    // Chapter III - Epilogue
    SeedEpilogue_Regular_A();
    SeedEpilogue_Regular_B();
    SeedEpilogue_Regular_C();
    
    // Finished with all collapsed material.
    // Clear the entire lanes, including intermediate folding data.
    std::memset(mCollapseLaneA, 0, sizeof(mCollapseLaneA));
    std::memset(mCollapseLaneB, 0, sizeof(mCollapseLaneB));
    std::memset(mCollapseLaneC, 0, sizeof(mCollapseLaneC));
    std::memset(mCollapseLaneD, 0, sizeof(mCollapseLaneD));
    
    if (!SeedEpilogue_Regular_D()) {
        return FinishSeedProgress(false);
    }
    
    if (pCancelled != nullptr && pCancelled->load(std::memory_order_relaxed)) {
        mVault.Zero();
        return FinishSeedProgress(false);
    }
    mEncryptionReady = true;
    return FinishSeedProgress(true);
}

void Soccer3::InitializeWindowSeedIdentifiers(EncryptionStrength pStrength) {
    
    mWindowSeedIdentifierCount = 0U;
    using Identifier = RBPSchemeSeedData::ShiftWindowSeedIdentifier;
    const auto appendIdentifiers = [](Identifier pFirst, Identifier pLast) {
        for (std::size_t aIndex = static_cast<std::size_t>(pFirst); aIndex <= static_cast<std::size_t>(pLast); ++aIndex) {
            mWindowSeedIdentifierList[mWindowSeedIdentifierCount++] = static_cast<Identifier>(aIndex);
        }
    };
    
    if (pStrength == EncryptionStrength::kWeak) {
        // 18
        appendIdentifiers(Identifier::kWindowSeed_Free_A, Identifier::kWindowSeed_Free_B);
        appendIdentifiers(Identifier::kWindowSeed_Toad_A_A, Identifier::kWindowSeed_Toad_B_H);
    } else if (pStrength == EncryptionStrength::kStrong) {
        // 36
        appendIdentifiers(Identifier::kWindowSeed_Free_A, Identifier::kWindowSeed_Free_D);
        appendIdentifiers(Identifier::kWindowSeed_Toad_A_A, Identifier::kWindowSeed_Toad_D_H);
    } else {
        // 27
        appendIdentifiers(Identifier::kWindowSeed_Free_A, Identifier::kWindowSeed_Free_C);
        appendIdentifiers(Identifier::kWindowSeed_Toad_A_A, Identifier::kWindowSeed_Toad_C_H);
    }
}

void Soccer3::SetDelegate(SoccerDelegate *pDelegate) {
    mDelegate = pDelegate;
}

namespace {
std::size_t ActiveLaneCount(EncryptionStrength pStrength) {
    if (pStrength == EncryptionStrength::kWeak) { return COMPLEXITY_WEAK; }
    if (pStrength == EncryptionStrength::kStrong) { return COMPLEXITY_STRONG; }
    return COMPLEXITY_NORMAL;
}
} // namespace

void Soccer3::BeginSeedProgress(EncryptionStrength pStrength) {
    const auto aLaneCount = ActiveLaneCount(pStrength);
    const auto aSeedCount = 1U + aLaneCount;
    const auto aTwistCount = aLaneCount * (WARM_UP_ROUNDS + BLOCK_COUNT);
    mSeedProgressTotal = aSeedCount * kExpanderSeedCost + aTwistCount * kExpanderTwistCost + kSeedEpilogueCost;

    if (mDelegate != nullptr) {
        mDelegate->SeedProgress(0.0);
    }
}

void Soccer3::AdvanceSeedProgress(std::size_t pCost) {
    if (mSeedProgressTotal == 0U) {
        return;
    }
    
    mSeedProgressCompleted += pCost;
    if (mDelegate != nullptr) {
        const double aPercent = 100.0 * static_cast<double>(mSeedProgressCompleted) / static_cast<double>(mSeedProgressTotal);
        mDelegate->SeedProgress(aPercent);
    }
}

bool Soccer3::FinishSeedProgress(bool pSuccess) {
    if (mDelegate != nullptr) {
        mDelegate->SeedProgress(100.0);
    }
    return pSuccess;
}

// DONE. Do not change SeedPrelude.
// Fills the first 32 KiB of SOCCER_SCRATCH_WORKER_A with starter output derived from the password and nonce.
// Uses that block for the initial shuffle of all 16 entries in each of mExpanders, mMaterials, and mWorkSpaces.
void Soccer3::SeedPrelude(std::uint8_t *pPassword,
                          std::size_t pPasswordByteLength,
                          std::uint64_t pNonce,
                          MUTABLE_PARAMS) {
    std::uint8_t aNonceTransformedBytes[96];
    std::uint8_t aPasswordTransformedBytes[96];
    std::uint64_t aPasswordWords[12];
    
    Store64LE(aNonceTransformedBytes +  0, TwistMix64::DiffuseA(pNonce * 0x42F3EDD18B8E1CB9ULL + 0x4A0E1392EFA3D4C2ULL));
    Store64LE(aNonceTransformedBytes +  8, TwistMix64::DiffuseA(pNonce * 0x376C93BE2857C2C1ULL + 0xB2D534E8925E4F90ULL));
    Store64LE(aNonceTransformedBytes + 16, TwistMix64::DiffuseA(pNonce * 0xB1A2348D61DE4413ULL + 0x360A6A43A9614610ULL));
    Store64LE(aNonceTransformedBytes + 24, TwistMix64::DiffuseA(pNonce * 0xDD96899B4A04AA6FULL + 0xE2D6C9FD1A850620ULL));
    Store64LE(aNonceTransformedBytes + 32, TwistMix64::DiffuseA(pNonce * 0xA687E293A65E4117ULL + 0xED89BF752E1F778CULL));
    Store64LE(aNonceTransformedBytes + 40, TwistMix64::DiffuseA(pNonce * 0x2E3BE7E48863DB07ULL + 0x8A349A9EB588B8F6ULL));
    Store64LE(aNonceTransformedBytes + 48, TwistMix64::DiffuseA(pNonce * 0x2DF90412FCF91459ULL + 0x3A6BF956BB25EED6ULL));
    Store64LE(aNonceTransformedBytes + 56, TwistMix64::DiffuseA(pNonce * 0x0EFE219EAB5C2C85ULL + 0x922ECDA5F0C5F23EULL));
    Store64LE(aNonceTransformedBytes + 64, TwistMix64::DiffuseA(pNonce * 0x84E5EB5021BA9DAFULL + 0x6C512CA4C5B3398AULL));
    Store64LE(aNonceTransformedBytes + 72, TwistMix64::DiffuseA(pNonce * 0x05138AC864170BB9ULL + 0x6E966EC27473AF66ULL));
    Store64LE(aNonceTransformedBytes + 80, TwistMix64::DiffuseA(pNonce * 0x06A1D29216AA530FULL + 0x0EB67974C2EE7748ULL));
    Store64LE(aNonceTransformedBytes + 88, TwistMix64::DiffuseA(pNonce * 0x3B4625A25508BBE3ULL + 0xC5A06F824A94C7A2ULL));
    
    std::size_t aScratchOffset = 0U;
    std::size_t aPasswordOffset = 0U;
    while (aScratchOffset < S_BLOCK) {
        // Read 12 little-endian words per group. The next group restarts after the zero-padded tail.
        for (std::size_t aWordIndex = 0U; aWordIndex < std::size(aPasswordWords); ++aWordIndex) {
            const std::size_t aByteIndex = aPasswordOffset + aWordIndex * sizeof(std::uint64_t);
            aPasswordWords[aWordIndex] = Load64LESafe(pPassword, aByteIndex, pPasswordByteLength);
        }
        aPasswordOffset += sizeof(aPasswordWords);
        if (aPasswordOffset >= pPasswordByteLength) {
            aPasswordOffset = 0U;
        }
        
        Store64LE(aPasswordTransformedBytes +  0, TwistMix64::DiffuseA(aPasswordWords[ 0] * 0x4E1DA47A6FC1382DULL + 0x38F6674EC62EECB2ULL));
        Store64LE(aPasswordTransformedBytes +  8, TwistMix64::DiffuseA(aPasswordWords[ 1] * 0xD49BE43779D1C3C1ULL + 0x84ECF481D66B04F2ULL));
        Store64LE(aPasswordTransformedBytes + 16, TwistMix64::DiffuseA(aPasswordWords[ 2] * 0xF0FBC2D8CB4F5237ULL + 0xB67CDD7C4418296CULL));
        Store64LE(aPasswordTransformedBytes + 24, TwistMix64::DiffuseA(aPasswordWords[ 3] * 0x70A238FD047F54F5ULL + 0x58ACA51C6643B142ULL));
        Store64LE(aPasswordTransformedBytes + 32, TwistMix64::DiffuseA(aPasswordWords[ 4] * 0x251D8B8F94DF7067ULL + 0x044924F9D2535C1CULL));
        Store64LE(aPasswordTransformedBytes + 40, TwistMix64::DiffuseA(aPasswordWords[ 5] * 0xAFC66D8C40DE11AFULL + 0xEF297B94CB987770ULL));
        Store64LE(aPasswordTransformedBytes + 48, TwistMix64::DiffuseA(aPasswordWords[ 6] * 0xB9F257CEC1CAB649ULL + 0xB359E92162B0D7C6ULL));
        Store64LE(aPasswordTransformedBytes + 56, TwistMix64::DiffuseA(aPasswordWords[ 7] * 0x7A35AE51809F07AFULL + 0xE8466CE880C95968ULL));
        Store64LE(aPasswordTransformedBytes + 64, TwistMix64::DiffuseA(aPasswordWords[ 8] * 0x6230D7E2E1FA7B7BULL + 0x49617EEC178B3E48ULL));
        Store64LE(aPasswordTransformedBytes + 72, TwistMix64::DiffuseA(aPasswordWords[ 9] * 0xF6A77B1D10D6A9E9ULL + 0xDC0FC5FCAA0F8878ULL));
        Store64LE(aPasswordTransformedBytes + 80, TwistMix64::DiffuseA(aPasswordWords[10] * 0x2C175DC764F2A3B3ULL + 0x0A212B8ABCC4283AULL));
        Store64LE(aPasswordTransformedBytes + 88, TwistMix64::DiffuseA(aPasswordWords[11] * 0x599F7EEF6F6C876BULL + 0xEEEABE05AB3DC53AULL));

        const std::size_t aPasswordBytesToCopy = std::min(sizeof(aPasswordTransformedBytes), S_BLOCK - aScratchOffset);
        std::memcpy(SOCCER_SCRATCH_WORKER_A + aScratchOffset, aPasswordTransformedBytes, aPasswordBytesToCopy);
        aScratchOffset += aPasswordBytesToCopy;

        const std::size_t aNonceBytesToCopy = std::min(sizeof(aNonceTransformedBytes), S_BLOCK - aScratchOffset);
        std::memcpy(SOCCER_SCRATCH_WORKER_A + aScratchOffset, aNonceTransformedBytes, aNonceBytesToCopy);
        aScratchOffset += aNonceBytesToCopy;
    }

    READ_IN_MUTABLE_PARAMS_INTERNAL;
    mStarter.Seed(&mWorkSpaceA, pNonce, SOCCER_SCRATCH_WORKER_A, S_BLOCK, mCollapseLaneB, ARX_STATE_VARS);
    AdvanceSeedProgress(kExpanderSeedCost);
    WRITE_OUT_MUTABLE_PARAMS;

    Shuffle_EarlyEMW(mCollapseLaneB, mExpanders, mMaterials, mWorkSpaces);
}

// Pass 0 uses the block that SeedPrologue_Regular_B folded from the claimed materials.
void Soccer3::Shuffle_EarlyEMW() {
    Shuffle_EarlyEMW(mRandom, mExpanders, mMaterials, mWorkSpaces, ActiveLaneCount(mStrength));
}

void Soccer3::Shuffle_EarlyEMW(const std::uint8_t *pEntropyBlock,
                               TwistExpander *(&pExpanders)[16],
                               std::uint8_t *(&pMaterials)[16],
                               TwistWorkSpace *(&pWorkSpaces)[16],
                               std::size_t pMaterialAndWorkSpaceCount) {
    if (pEntropyBlock == nullptr) {
        return;
    }

    using Layout = ShuffleLayout2;
    assert(pMaterialAndWorkSpaceCount == 4U || pMaterialAndWorkSpaceCount == 8U || pMaterialAndWorkSpaceCount == 16U);
    const auto Shuffle = [](auto (&pList)[16], std::size_t pListCount,
                            const std::uint8_t *pEntropy, std::size_t pEntropyByteCount) {
        const std::size_t aIndexMask = pListCount - 1U;
        for (std::size_t aByte = 0U; aByte + 1U < pEntropyByteCount; aByte += 2U) {
            const std::size_t aFirstIndex = pEntropy[aByte] & aIndexMask;
            const std::size_t aSecondIndex = pEntropy[aByte + 1U] & aIndexMask;
            std::swap(pList[aFirstIndex], pList[aSecondIndex]);
        }
    };

    for (const std::size_t aWindowStart : Layout::kWindowStarts) {
        for (std::size_t aOffset = 0U; aOffset < Layout::kWindowLength; aOffset += Layout::kEarlyPassLength) {
            const auto *aPass = pEntropyBlock + aWindowStart + aOffset;
            Shuffle(pExpanders, std::size(pExpanders), aPass + Layout::kEarlyExpanderStart, Layout::kEarlyExpanderLength);
            Shuffle(pMaterials, pMaterialAndWorkSpaceCount, aPass + Layout::kEarlyMaterialStart, Layout::kEarlyMaterialLength);
            Shuffle(pWorkSpaces, pMaterialAndWorkSpaceCount, aPass + Layout::kEarlyWorkSpaceStart, Layout::kEarlyWorkSpaceLength);
        }
    }
}

void Soccer3::SeedPrologue_Regular_A_Step(std::size_t pLaneIndex,
                                          std::uint8_t *pPassword,
                                          std::size_t pPasswordByteLength,
                                          std::uint64_t pNonce,
                                          MUTABLE_PARAMS) {
    
    const std::size_t aWarmUpStartIndex = (BLOCK_COUNT - WARM_UP_BLOCKS) * S_BLOCK;
    
    READ_IN_MUTABLE_PARAMS_INTERNAL;
    
    const std::size_t aClaimedIndex = mClaimedMaterialCount;

    mClaimedExpanders[aClaimedIndex] = mExpanders[pLaneIndex];
    mClaimedExpanderCount++;

    mClaimedMaterials[aClaimedIndex] = mMaterials[pLaneIndex];
    mClaimedMaterialCount++;

    mClaimedWorkSpaces[aClaimedIndex] = mWorkSpaces[pLaneIndex];
    mClaimedWorkSpaceCount++;

    mClaimedExpanders[aClaimedIndex]->Seed(mClaimedWorkSpaces[aClaimedIndex],
                                           pNonce,
                                           pPassword,
                                           pPasswordByteLength,
                                           &mClaimedMaterials[aClaimedIndex][aWarmUpStartIndex],
                                           ARX_STATE_VARS);
    
    WRITE_OUT_MUTABLE_PARAMS;
    
}

bool Soccer3::SeedPrologue_Regular_A(std::uint8_t *pPassword,
                                     std::size_t pPasswordByteLength,
                                     std::uint64_t pNonce,
                                     MUTABLE_PARAMS,
                                     const std::atomic<bool> *pCancelled) {
    
    std::size_t aLanesPerBatch = 0U;
    if (mStrength == EncryptionStrength::kWeak) {
        aLanesPerBatch = 1U;
    } else if (mStrength == EncryptionStrength::kStrong) {
        aLanesPerBatch = 4U;
    } else {
        aLanesPerBatch = 2U;
    }

    const std::size_t aWarmUpStartIndex = (BLOCK_COUNT - WARM_UP_BLOCKS) * S_BLOCK;

    READ_IN_MUTABLE_PARAMS_INTERNAL;

    constexpr std::size_t kBatchCount = 4U;
    
    for (std::size_t aBatchIndex = 0U; aBatchIndex < kBatchCount; ++aBatchIndex) {
        
        for (std::size_t aLaneIndex = 0U; aLaneIndex < aLanesPerBatch; ++aLaneIndex) {
            
            SeedPrologue_Regular_A_Step(aLaneIndex, pPassword, pPasswordByteLength, pNonce, ARX_STATE_VARS);
            
            AdvanceSeedProgress(kExpanderSeedCost);
            
            if (pCancelled != nullptr) {
                if (pCancelled->load(std::memory_order_relaxed)) {
                    return false;
                }
            }
        }

        if (aBatchIndex + 1U < kBatchCount) {
            Shuffle_MEWBlockZero(&mClaimedMaterials[mClaimedMaterialCount - 1U][aWarmUpStartIndex]);
        }
    }

    WRITE_OUT_MUTABLE_PARAMS;

    return true;
}

void Soccer3::SeedPrologue_Regular_B() {
    
    for (std::size_t aIndex=0U; aIndex<mClaimedMaterialCount; aIndex++) {
        mMaterials[aIndex] = mClaimedMaterials[aIndex];
    }

    std::size_t aMaterialWriteIndex = mClaimedMaterialCount;
    for (std::size_t aShuffledIndex=0U; aShuffledIndex<16U; aShuffledIndex++) {
        bool aIsClaimed = false;
        for (std::size_t aClaimedIndex=0U; aClaimedIndex<mClaimedMaterialCount; aClaimedIndex++) {
            if (mShuffleMaterials[aShuffledIndex] == mClaimedMaterials[aClaimedIndex]) {
                aIsClaimed = true;
                break;
            }
        }
        if (!aIsClaimed) {
            mMaterials[aMaterialWriteIndex] = mShuffleMaterials[aShuffledIndex];
            aMaterialWriteIndex++;
        }
    }

    for (std::size_t aIndex=0U; aIndex<mClaimedExpanderCount; aIndex++) {
        mExpanders[aIndex] = mClaimedExpanders[aIndex];
    }

    std::size_t aExpanderWriteIndex = mClaimedExpanderCount;
    for (std::size_t aShuffledIndex=0U; aShuffledIndex<SOCCER_EXPANDER_COUNT; aShuffledIndex++) {
        bool aIsClaimed = false;
        for (std::size_t aClaimedIndex=0U; aClaimedIndex<mClaimedExpanderCount; aClaimedIndex++) {
            if (mShuffleExpanders[aShuffledIndex] == mClaimedExpanders[aClaimedIndex]) {
                aIsClaimed = true;
                break;
            }
        }
        if (!aIsClaimed) {
            mExpanders[aExpanderWriteIndex] = mShuffleExpanders[aShuffledIndex];
            aExpanderWriteIndex++;
        }
    }

    for (std::size_t aIndex=0U; aIndex<mClaimedWorkSpaceCount; aIndex++) {
        mWorkSpaces[aIndex] = mClaimedWorkSpaces[aIndex];
    }

    std::size_t aWorkSpaceWriteIndex = mClaimedWorkSpaceCount;
    for (std::size_t aShuffledIndex=0U; aShuffledIndex<16U; aShuffledIndex++) {
        bool aIsClaimed = false;
        for (std::size_t aClaimedIndex=0U; aClaimedIndex<mClaimedWorkSpaceCount; aClaimedIndex++) {
            if (mShuffleWorkSpaces[aShuffledIndex] == mClaimedWorkSpaces[aClaimedIndex]) {
                aIsClaimed = true;
                break;
            }
        }
        if (!aIsClaimed) {
            mWorkSpaces[aWorkSpaceWriteIndex] = mShuffleWorkSpaces[aShuffledIndex];
            aWorkSpaceWriteIndex++;
        }
    }

    const std::size_t aFirstWarmUpBlockIndex = BLOCK_COUNT - WARM_UP_BLOCKS;
    const std::size_t aFirstWarmUpByteIndex = aFirstWarmUpBlockIndex * S_BLOCK;
    
    if (mStrength == EncryptionStrength::kWeak) {
        FoldMaterialsIntoRandomForBlock_4(aFirstWarmUpBlockIndex);
        
        for (std::size_t aIndex=0U; aIndex<COMPLEXITY_WEAK; aIndex++) {
            mSources[aIndex] = &mMaterials[aIndex][aFirstWarmUpByteIndex];
        }
        
    } else if (mStrength == EncryptionStrength::kStrong) {
        FoldMaterialsIntoRandomForBlock_16(aFirstWarmUpBlockIndex);
        
        for (std::size_t aIndex=0U; aIndex<COMPLEXITY_STRONG; aIndex++) {
            mSources[aIndex] = &mMaterials[aIndex][aFirstWarmUpByteIndex];
        }
    } else {
        FoldMaterialsIntoRandomForBlock_8(aFirstWarmUpBlockIndex);
        
        for (std::size_t aIndex=0U; aIndex<COMPLEXITY_NORMAL; aIndex++) {
            mSources[aIndex] = &mMaterials[aIndex][aFirstWarmUpByteIndex];
        }
    }
}

bool Soccer3::SeedPrologue_Regular_C(std::uint32_t *pAckWord,
                                     bool pForwardDeploy,
                                     MUTABLE_PARAMS,
                                     const std::atomic<bool> *pCancelled) {
    
    std::size_t aComplexity = COMPLEXITY_NORMAL;
    if (mStrength == EncryptionStrength::kWeak) {
        aComplexity = COMPLEXITY_WEAK;
    } else if (mStrength == EncryptionStrength::kStrong) {
        aComplexity = COMPLEXITY_STRONG;
    }

    static_assert(WARM_UP_ROUNDS == 5U);
    static_assert(WARM_UP_BLOCKS == 6U);

    const std::size_t aWarmUpSeedBlockIndex = BLOCK_COUNT - WARM_UP_BLOCKS;
    const std::size_t aWarmUpSeedByteIndex = aWarmUpSeedBlockIndex * S_BLOCK;
    const std::size_t aWarmUp1ByteIndex = (aWarmUpSeedBlockIndex + 1U) * S_BLOCK;
    const std::size_t aWarmUp2ByteIndex = (aWarmUpSeedBlockIndex + 2U) * S_BLOCK;
    const std::size_t aWarmUp3ByteIndex = (aWarmUpSeedBlockIndex + 3U) * S_BLOCK;

    READ_IN_MUTABLE_PARAMS_INTERNAL;

    Shuffle_EarlyEMW();

    BuildCrossPool_WarmUp1(aComplexity,
                           aWarmUpSeedByteIndex);
    ShuffleAndArrangeCross(aComplexity);
    if (!TwistRound(aWarmUpSeedBlockIndex + 1U, true, ARX_STATE_VARS, pCancelled)) {
        return false;
    }

    BuildCrossPool_WarmUp2(aComplexity,
                           aWarmUpSeedByteIndex,
                           aWarmUp1ByteIndex);
    ShuffleAndArrangeCross(aComplexity);
    if (!TwistRound(aWarmUpSeedBlockIndex + 2U, true, ARX_STATE_VARS, pCancelled)) {
        return false;
    }

    BuildCrossPool_WarmUp3(aComplexity,
                           aWarmUp1ByteIndex,
                           aWarmUp2ByteIndex);
    ShuffleAndArrangeCross(aComplexity);
    if (!TwistRound(aWarmUpSeedBlockIndex + 3U, true, ARX_STATE_VARS, pCancelled)) {
        return false;
    }

    BuildCrossPool_WarmUp4(aComplexity,
                           aWarmUpSeedByteIndex,
                           aWarmUp1ByteIndex,
                           aWarmUp2ByteIndex);
    ShuffleAndArrangeCross(aComplexity);
    if (!TwistRound(aWarmUpSeedBlockIndex + 4U, true, ARX_STATE_VARS, pCancelled)) {
        return false;
    }

    BuildCrossPool_Regular(aComplexity,
                           aWarmUpSeedByteIndex,
                           aWarmUp1ByteIndex,
                           aWarmUp2ByteIndex,
                           aWarmUp3ByteIndex);
    ShuffleAndArrangeCross(aComplexity);
    if (!TwistRound(aWarmUpSeedBlockIndex + 5U, true, ARX_STATE_VARS, pCancelled)) {
        return false;
    }

    WRITE_OUT_MUTABLE_PARAMS;

    const std::size_t aAckByteIndex = SOCCER_BLOCK_SIZE - 1U;
    std::uint32_t aGeneratedAckWord = 0U;
    if (mStrength == EncryptionStrength::kWeak) {
        aGeneratedAckWord |= static_cast<std::uint32_t>(mMaterials[0][aAckByteIndex]) <<  0U;
        aGeneratedAckWord |= static_cast<std::uint32_t>(mMaterials[1][aAckByteIndex]) <<  8U;
        aGeneratedAckWord |= static_cast<std::uint32_t>(mMaterials[2][aAckByteIndex]) << 16U;
        aGeneratedAckWord |= static_cast<std::uint32_t>(mMaterials[3][aAckByteIndex]) << 24U;
    } else if (mStrength == EncryptionStrength::kStrong) {
        aGeneratedAckWord |= static_cast<std::uint32_t>(mMaterials[ 3][aAckByteIndex]) <<  0U;
        aGeneratedAckWord |= static_cast<std::uint32_t>(mMaterials[ 7][aAckByteIndex]) <<  8U;
        aGeneratedAckWord |= static_cast<std::uint32_t>(mMaterials[11][aAckByteIndex]) << 16U;
        aGeneratedAckWord |= static_cast<std::uint32_t>(mMaterials[15][aAckByteIndex]) << 24U;
    } else {
        aGeneratedAckWord |= static_cast<std::uint32_t>(mMaterials[1][aAckByteIndex]) <<  0U;
        aGeneratedAckWord |= static_cast<std::uint32_t>(mMaterials[3][aAckByteIndex]) <<  8U;
        aGeneratedAckWord |= static_cast<std::uint32_t>(mMaterials[5][aAckByteIndex]) << 16U;
        aGeneratedAckWord |= static_cast<std::uint32_t>(mMaterials[7][aAckByteIndex]) << 24U;
    }

    if (pForwardDeploy) {
        *pAckWord = aGeneratedAckWord;
        return true;
    }

    return aGeneratedAckWord == *pAckWord;
}

bool Soccer3::SeedPrologue_Regular_D(MUTABLE_PARAMS,
                                     const std::atomic<bool> *pCancelled) {
    std::size_t aComplexity = COMPLEXITY_NORMAL;
    if (mStrength == EncryptionStrength::kWeak) {
        aComplexity = COMPLEXITY_WEAK;
    } else if (mStrength == EncryptionStrength::kStrong) {
        aComplexity = COMPLEXITY_STRONG;
    }
    
    READ_IN_MUTABLE_PARAMS_INTERNAL;

    for (std::size_t aRoundIndex=0U; aRoundIndex<BLOCK_COUNT; aRoundIndex++) {
        const std::size_t aFourRoundsBackBlockIndex = (aRoundIndex + BLOCK_COUNT - 5U) % BLOCK_COUNT;
        const std::size_t aThreeRoundsBackBlockIndex = (aRoundIndex + BLOCK_COUNT - 4U) % BLOCK_COUNT;
        const std::size_t aTwoRoundsBackBlockIndex = (aRoundIndex + BLOCK_COUNT - 3U) % BLOCK_COUNT;
        const std::size_t aOneRoundBackBlockIndex = (aRoundIndex + BLOCK_COUNT - 2U) % BLOCK_COUNT;
        BuildCrossPool_Regular(aComplexity,
                               aFourRoundsBackBlockIndex * S_BLOCK,
                               aThreeRoundsBackBlockIndex * S_BLOCK,
                               aTwoRoundsBackBlockIndex * S_BLOCK,
                               aOneRoundBackBlockIndex * S_BLOCK);
        ShuffleAndArrangeCross(aComplexity);
        if (!TwistRound(aRoundIndex, false, ARX_STATE_VARS, pCancelled)) {
            return false;
        }
    }
    
    WRITE_OUT_MUTABLE_PARAMS;
    
    return true;
}

void Soccer3::Shuffle_MEWBlockZero(std::uint8_t *pMaterial) {
    
    for (std::size_t aIndex=0; aIndex<16; aIndex++) {
        mShuffleMaterials[aIndex] = mMaterials[aIndex];
    }
    for (std::size_t aIndex=0; aIndex<SOCCER_EXPANDER_COUNT; aIndex++) {
        mShuffleExpanders[aIndex] = mExpanders[aIndex];
    }
    for (std::size_t aIndex=0; aIndex<16; aIndex++) {
        mShuffleWorkSpaces[aIndex] = mWorkSpaces[aIndex];
    }
    
    // Shuffle, then move claimed to the back of array.
    Shuffle_EarlyEMW(pMaterial, mShuffleExpanders, mShuffleMaterials, mShuffleWorkSpaces);
    
    // Move claimed to the back of array.
    for (std::size_t aIndex=0; aIndex<16; aIndex++) {
        mClaimed[aIndex] = false;
        for (std::size_t aClaimedIndex=0; aClaimedIndex<mClaimedMaterialCount; aClaimedIndex++) {
            if (mShuffleMaterials[aIndex] == mClaimedMaterials[aClaimedIndex]) {
                mClaimed[aIndex] = true;
                break;
            }
        }
    }
    TwistShuffle::MoveClaimedToEnd16(mClaimed, mShuffleMaterials);
    
    
    for (std::size_t aIndex=0; aIndex<SOCCER_EXPANDER_COUNT; aIndex++) {
        mClaimed[aIndex] = false;
        for (std::size_t aClaimedIndex=0; aClaimedIndex<mClaimedExpanderCount; aClaimedIndex++) {
            if (mShuffleExpanders[aIndex] == mClaimedExpanders[aClaimedIndex]) {
                mClaimed[aIndex] = true;
                break;
            }
        }
    }
    TwistShuffle::MoveClaimedToEnd16(mClaimed, mShuffleExpanders);
    
    // Move claimed to the back of array.
    for (std::size_t aIndex=0; aIndex<16; aIndex++) {
        mClaimed[aIndex] = false;
        for (std::size_t aClaimedIndex=0; aClaimedIndex<mClaimedWorkSpaceCount; aClaimedIndex++) {
            if (mShuffleWorkSpaces[aIndex] == mClaimedWorkSpaces[aClaimedIndex]) {
                mClaimed[aIndex] = true;
                break;
            }
        }
    }
    TwistShuffle::MoveClaimedToEnd16(mClaimed, mShuffleWorkSpaces);

    for (std::size_t aIndex=0; aIndex<16; aIndex++) { mMaterials[aIndex] = mShuffleMaterials[aIndex]; }
    for (std::size_t aIndex=0; aIndex<SOCCER_EXPANDER_COUNT; aIndex++) { mExpanders[aIndex] = mShuffleExpanders[aIndex]; }
    for (std::size_t aIndex=0; aIndex<16; aIndex++) { mWorkSpaces[aIndex] = mShuffleWorkSpaces[aIndex]; }
    
}

void Soccer3::FoldMaterialsIntoRandomForBlock_4(std::size_t pBlockIndex) {
    const std::size_t aStartIndex = pBlockIndex * S_BLOCK;
    for (std::size_t aByteIndex=0U; aByteIndex<S_BLOCK; aByteIndex++) {
        const std::size_t aMaterialIndex = aStartIndex + aByteIndex;
        const std::uint32_t aRandomIngress =
            (static_cast<std::uint32_t>(mMaterials[0][aMaterialIndex]) <<  0U) |
            (static_cast<std::uint32_t>(mMaterials[1][aMaterialIndex]) <<  8U) |
            (static_cast<std::uint32_t>(mMaterials[2][aMaterialIndex]) << 16U) |
            (static_cast<std::uint32_t>(mMaterials[3][aMaterialIndex]) << 24U);

        mRandom[aByteIndex] = static_cast<std::uint8_t>(TwistMix32::DiffuseA(aRandomIngress));
    }
}

void Soccer3::FoldMaterialsIntoRandomForBlock_8(std::size_t pBlockIndex) {
    const std::size_t aStartIndex = pBlockIndex * S_BLOCK;
    for (std::size_t aByteIndex=0U; aByteIndex<S_BLOCK; aByteIndex++) {
        const std::size_t aMaterialIndex = aStartIndex + aByteIndex;
        const std::uint64_t aRandomIngress =
            (static_cast<std::uint64_t>(mMaterials[0][aMaterialIndex]) <<  0U) |
            (static_cast<std::uint64_t>(mMaterials[1][aMaterialIndex]) <<  8U) |
            (static_cast<std::uint64_t>(mMaterials[2][aMaterialIndex]) << 16U) |
            (static_cast<std::uint64_t>(mMaterials[3][aMaterialIndex]) << 24U) |
            (static_cast<std::uint64_t>(mMaterials[4][aMaterialIndex]) << 32U) |
            (static_cast<std::uint64_t>(mMaterials[5][aMaterialIndex]) << 40U) |
            (static_cast<std::uint64_t>(mMaterials[6][aMaterialIndex]) << 48U) |
            (static_cast<std::uint64_t>(mMaterials[7][aMaterialIndex]) << 56U);

        mRandom[aByteIndex] = static_cast<std::uint8_t>(TwistMix64::DiffuseA(aRandomIngress));
    }
}

void Soccer3::FoldMaterialsIntoRandomForBlock_16(std::size_t pBlockIndex) {
    const std::size_t aStartIndex = pBlockIndex * S_BLOCK;
    for (std::size_t aByteIndex=0U; aByteIndex<S_BLOCK; aByteIndex++) {
        const std::size_t aMaterialIndex = aStartIndex + aByteIndex;

        const std::uint32_t aCrushIngressA =
            (static_cast<std::uint32_t>(mMaterials[ 0][aMaterialIndex]) <<  0U) |
            (static_cast<std::uint32_t>(mMaterials[ 1][aMaterialIndex]) <<  8U) |
            (static_cast<std::uint32_t>(mMaterials[ 2][aMaterialIndex]) << 16U) |
            (static_cast<std::uint32_t>(mMaterials[ 3][aMaterialIndex]) << 24U);
        const std::uint8_t aCrushA = static_cast<std::uint8_t>(TwistMix32::DiffuseA(aCrushIngressA));

        const std::uint32_t aCrushIngressB =
            (static_cast<std::uint32_t>(mMaterials[ 4][aMaterialIndex]) <<  0U) |
            (static_cast<std::uint32_t>(mMaterials[ 5][aMaterialIndex]) <<  8U) |
            (static_cast<std::uint32_t>(mMaterials[ 6][aMaterialIndex]) << 16U) |
            (static_cast<std::uint32_t>(mMaterials[ 7][aMaterialIndex]) << 24U);
        const std::uint8_t aCrushB = static_cast<std::uint8_t>(TwistMix32::DiffuseA(aCrushIngressB));

        const std::uint32_t aCrushIngressC =
            (static_cast<std::uint32_t>(mMaterials[ 8][aMaterialIndex]) <<  0U) |
            (static_cast<std::uint32_t>(mMaterials[ 9][aMaterialIndex]) <<  8U) |
            (static_cast<std::uint32_t>(mMaterials[10][aMaterialIndex]) << 16U) |
            (static_cast<std::uint32_t>(mMaterials[11][aMaterialIndex]) << 24U);
        const std::uint8_t aCrushC = static_cast<std::uint8_t>(TwistMix32::DiffuseA(aCrushIngressC));

        const std::uint32_t aCrushIngressD =
            (static_cast<std::uint32_t>(mMaterials[12][aMaterialIndex]) <<  0U) |
            (static_cast<std::uint32_t>(mMaterials[13][aMaterialIndex]) <<  8U) |
            (static_cast<std::uint32_t>(mMaterials[14][aMaterialIndex]) << 16U) |
            (static_cast<std::uint32_t>(mMaterials[15][aMaterialIndex]) << 24U);
        const std::uint8_t aCrushD = static_cast<std::uint8_t>(TwistMix32::DiffuseA(aCrushIngressD));

        const std::uint32_t aRandomIngress =
            (static_cast<std::uint32_t>(aCrushA) <<  0U) |
            (static_cast<std::uint32_t>(aCrushB) <<  8U) |
            (static_cast<std::uint32_t>(aCrushC) << 16U) |
            (static_cast<std::uint32_t>(aCrushD) << 24U);

        mRandom[aByteIndex] = static_cast<std::uint8_t>(TwistMix32::DiffuseA(aRandomIngress));
    }
}

void Soccer3::Shuffle_Round(std::size_t pRoundIndex) {
    using Layout = ShuffleLayout2;
    
    if (mWindowSeedIdentifierCount == 0U) {
        InitializeWindowSeedIdentifiers(mStrength);
    }
    
    const std::size_t aFirstVisit = (pRoundIndex % mWindowSeedIdentifierCount) * Layout::kWindowCount;
    const auto aWindowA = mWindowSeedIdentifierList[aFirstVisit % mWindowSeedIdentifierCount];
    const auto aWindowB = mWindowSeedIdentifierList[(aFirstVisit + 1U) % mWindowSeedIdentifierCount];
    
    //------------------------------------------
    //------------------------------------------
    
    Shuffle_Dense(Layout::kDenseStartA);
    Shuffle_Internal(Layout::kInternalStartA);

    //--------

    Shuffle_Window(aWindowA, Layout::kWindowStartA);

    //------

    Shuffle_Dense(Layout::kDenseStartB);
    Shuffle_Internal(Layout::kInternalStartB);
    Shuffle_Dense(Layout::kDenseStartC);

    //------

    Shuffle_Window(aWindowB, Layout::kWindowStartB);

    //--------

    Shuffle_Internal(Layout::kInternalStartC);
    Shuffle_Dense(Layout::kDenseStartD);
    
    //------------------------------------------
    //------------------------------------------
}

void Soccer3::Shuffle_Dense(std::size_t pOffset) {
    if (pOffset > sizeof(mRandom) - ShuffleLayout2::kDenseLength) {
        std::fprintf(stderr, "Dense shuffle failed: offset %zu exceeds the folded block budget\n", pOffset);
        std::exit(0);
    }

    std::size_t aByte = pOffset;
    const auto nextWord = [&]() {
        const auto aWord = Load64LE(mRandom + aByte);
        aByte += sizeof(std::uint64_t);
        return aWord;
    };

    RBPSchemeSeedData::cOffsetWord += nextWord();
    for (auto &aRound : mSchemeSeedData.mRounds) {
        aRound.mPlaneSelectWord += nextWord();
        aRound.mPlaneRowWord += nextWord();
        aRound.mPlaneColumnWord += nextWord();
        for (auto &aSlice : aRound.mSlices) {
            for (auto &aWord : aSlice.mFreeRotationOffsetWords) {
                aWord += nextWord();
            }
            for (auto &aWord : aSlice.mRotationMaskShuffleWords) {
                aWord += nextWord();
            }
        }
    }
    assert(aByte - pOffset == ShuffleLayout2::kDenseLength);
}

void Soccer3::Shuffle_Internal(std::size_t pOffset) {
    using Layout = ShuffleLayout2;
    // ShuffleAndArrangeCross consumes the rest of this section after the next pool rebuild.
    if (pOffset > sizeof(mRandom) - Layout::kCross) {
        std::fprintf(stderr, "Shuffle_Internal failed: offset %zu exceeds the folded block budget\n", pOffset);
        std::exit(0);
    }

    std::size_t aByte = 0;
    const std::size_t aLaneMask = ActiveLaneCount(mStrength) - 1U;
    const std::size_t aExpanderMask = std::size(mExpanders) - 1U;
    const std::size_t aEnd = pOffset + Layout::kLaneBytes;
    
    aByte = pOffset;
    while (aByte < aEnd) {
        const auto aMaterialWord = mRandom[aByte + Layout::kMaterials];
        std::swap(mMaterials[aMaterialWord & aLaneMask], mMaterials[(aMaterialWord >> 4U) & aLaneMask]);
        ++aByte;
    }
    
    aByte = pOffset;
    while (aByte < aEnd) {
        const auto aSourceWord = mRandom[aByte + Layout::kSources];
        std::swap(mSources[aSourceWord & aLaneMask], mSources[(aSourceWord >> 4U) & aLaneMask]);
        ++aByte;
    }
    
    aByte = pOffset;
    while (aByte < aEnd) {
        const auto aExpanderWord = mRandom[aByte + Layout::kExpanders];
        std::swap(mExpanders[aExpanderWord & aExpanderMask], mExpanders[(aExpanderWord >> 4U) & aExpanderMask]);
        ++aByte;
    }
    
    aByte = pOffset;
    while (aByte < aEnd) {
        const auto aWorkSpaceWord = mRandom[aByte + Layout::kWorkSpaces];
        std::swap(mWorkSpaces[aWorkSpaceWord & aLaneMask], mWorkSpaces[(aWorkSpaceWord >> 4U) & aLaneMask]);
        ++aByte;
    }
}

void Soccer3::Shuffle_Window(WindowSeedIdentifier pWindowSeedIdentifier, std::size_t pOffset) {
    
    auto *aSeed = RBPSchemeSeedData::GetShiftWindowSeed(&mSchemeSeedData, pWindowSeedIdentifier);
    
    const std::size_t aCandidateCount = std::size(aSeed->mCandidateList);
    const std::size_t aEnd = pOffset + ShuffleLayout2::kWindowLength;
    std::size_t aFirstByte = pOffset;
    while (aFirstByte < aEnd) {
        const std::uint32_t aWord = static_cast<std::uint32_t>(mRandom[aFirstByte])
                                  | (static_cast<std::uint32_t>(mRandom[aFirstByte + 1U]) << 8U)
                                  | (static_cast<std::uint32_t>(mRandom[aFirstByte + 2U]) << 16U);
        
        const std::size_t aFirst = aWord & 0xFFFU;
        const std::size_t aSecond = aWord >> 12U;
        
        if (aFirst < aCandidateCount && aSecond < aCandidateCount) {
            std::swap(aSeed->mCandidateList[aFirst], aSeed->mCandidateList[aSecond]);
        }
        
        aFirstByte += 3U;
    }
}

void Soccer3::BuildCrossPool_WarmUp1(std::size_t pComplexity, std::size_t pCurrentByteIndex) {
    
    InitializeCrossPermutations();
    for (std::size_t aLaneIndex=0U; aLaneIndex<pComplexity; aLaneIndex++) {
        
        mCrossPoolCount[aLaneIndex] = 0U;
        
        for (std::size_t aMaterialIndex=0U; aMaterialIndex<pComplexity; aMaterialIndex++) {
            std::uint8_t *aCandidate = &mMaterials[aMaterialIndex][pCurrentByteIndex];
            if (aCandidate != mSources[aLaneIndex]) {
                mCrossPool[aLaneIndex][mCrossPoolCount[aLaneIndex]] = aCandidate;
                mCrossPoolCount[aLaneIndex]++;
            }
        }

        mCrossPool[aLaneIndex][mCrossPoolCount[aLaneIndex]] = SOCCER_PRELUDE_RAND;
        mCrossPoolCount[aLaneIndex]++;
    }
}

void Soccer3::BuildCrossPool_WarmUp2(std::size_t pComplexity,
                                     std::size_t pPreviousByteIndex,
                                     std::size_t pCurrentByteIndex) {
    
    InitializeCrossPermutations();
    for (std::size_t aLaneIndex=0U; aLaneIndex<pComplexity; aLaneIndex++) {
        
        mCrossPoolCount[aLaneIndex] = 0U;
        
        for (std::size_t aMaterialIndex=0U; aMaterialIndex<pComplexity; aMaterialIndex++) {
            mCrossPool[aLaneIndex][mCrossPoolCount[aLaneIndex]] = &mMaterials[aMaterialIndex][pPreviousByteIndex];
            mCrossPoolCount[aLaneIndex]++;
        }

        for (std::size_t aMaterialIndex=0U; aMaterialIndex<pComplexity; aMaterialIndex++) {
            std::uint8_t *aCandidate = &mMaterials[aMaterialIndex][pCurrentByteIndex];
            if (aCandidate != mSources[aLaneIndex]) {
                mCrossPool[aLaneIndex][mCrossPoolCount[aLaneIndex]] = aCandidate;
                mCrossPoolCount[aLaneIndex]++;
            }
        }

        mCrossPool[aLaneIndex][mCrossPoolCount[aLaneIndex]] = SOCCER_PRELUDE_RAND;
        mCrossPoolCount[aLaneIndex]++;
    }
}

void Soccer3::BuildCrossPool_WarmUp3(std::size_t pComplexity,
                                     std::size_t pPreviousByteIndex,
                                     std::size_t pCurrentByteIndex) {
    
    InitializeCrossPermutations();
    for (std::size_t aLaneIndex=0U; aLaneIndex<pComplexity; aLaneIndex++) {
        
        mCrossPoolCount[aLaneIndex] = 0U;
        //for (std::size_t aPoolIndex=0U; aPoolIndex<64U; aPoolIndex++) { mCrossPool[aLaneIndex][aPoolIndex] = nullptr; }
        
        for (std::size_t aMaterialIndex=0U; aMaterialIndex<pComplexity; aMaterialIndex++) {
            mCrossPool[aLaneIndex][mCrossPoolCount[aLaneIndex]] = &mMaterials[aMaterialIndex][pPreviousByteIndex];
            mCrossPoolCount[aLaneIndex]++;
        }

        for (std::size_t aMaterialIndex=0U; aMaterialIndex<pComplexity; aMaterialIndex++) {
            
            std::uint8_t *aCandidate = &mMaterials[aMaterialIndex][pCurrentByteIndex];
            if (aCandidate != mSources[aLaneIndex]) {
                mCrossPool[aLaneIndex][mCrossPoolCount[aLaneIndex]] = aCandidate;
                mCrossPoolCount[aLaneIndex]++;
            }
        }

        mCrossPool[aLaneIndex][mCrossPoolCount[aLaneIndex]] = SOCCER_PRELUDE_RAND;
        mCrossPoolCount[aLaneIndex]++;
    }
}

void Soccer3::BuildCrossPool_WarmUp4(std::size_t pComplexity,
                                     std::size_t pThreeRoundsBackByteIndex,
                                     std::size_t pTwoRoundsBackByteIndex,
                                     std::size_t pOneRoundBackByteIndex) {
    
    InitializeCrossPermutations();

    for (std::size_t aLaneIndex=0U; aLaneIndex<pComplexity; aLaneIndex++) {
        
        mCrossPoolCount[aLaneIndex] = 0U;
        //for (std::size_t aPoolIndex=0U; aPoolIndex<64U; aPoolIndex++) { mCrossPool[aLaneIndex][aPoolIndex] = nullptr; }
        
        for (std::size_t aMaterialIndex=0U; aMaterialIndex<pComplexity; aMaterialIndex++) {
            
            if (mSources[aMaterialIndex] != mSources[aLaneIndex]) {
                mCrossPool[aLaneIndex][mCrossPoolCount[aLaneIndex]] =
                    mSources[aMaterialIndex];
                mCrossPoolCount[aLaneIndex]++;
            }
        }

        mCrossPool[aLaneIndex][mCrossPoolCount[aLaneIndex]] = SOCCER_PRELUDE_RAND;
        mCrossPoolCount[aLaneIndex]++;

        for (std::size_t aMaterialIndex=0U; aMaterialIndex<pComplexity; aMaterialIndex++) {
            mCrossPool[aLaneIndex][mCrossPoolCount[aLaneIndex]] = &mMaterials[aMaterialIndex][pThreeRoundsBackByteIndex];
            mCrossPoolCount[aLaneIndex]++;
        }

        for (std::size_t aMaterialIndex=0U; aMaterialIndex<pComplexity; aMaterialIndex++) {
            mCrossPool[aLaneIndex][mCrossPoolCount[aLaneIndex]] = &mMaterials[aMaterialIndex][pTwoRoundsBackByteIndex];
            mCrossPoolCount[aLaneIndex]++;
        }

        for (std::size_t aMaterialIndex=0U; aMaterialIndex<pComplexity; aMaterialIndex++) {
            mCrossPool[aLaneIndex][mCrossPoolCount[aLaneIndex]] = &mMaterials[aMaterialIndex][pOneRoundBackByteIndex];
            mCrossPoolCount[aLaneIndex]++;
        }
    }
}

void Soccer3::BuildCrossPool_Regular(std::size_t pComplexity,
                                     std::size_t pFourRoundsBackByteIndex,
                                     std::size_t pThreeRoundsBackByteIndex,
                                     std::size_t pTwoRoundsBackByteIndex,
                                     std::size_t pOneRoundBackByteIndex) {
    
    InitializeCrossPermutations();

    for (std::size_t aLaneIndex=0U; aLaneIndex<pComplexity; aLaneIndex++) {
        
        mCrossPoolCount[aLaneIndex] = 0U;
        //for (std::size_t aPoolIndex=0U; aPoolIndex<64U; aPoolIndex++) { mCrossPool[aLaneIndex][aPoolIndex] = nullptr; }
        
        for (std::size_t aMaterialIndex=0U; aMaterialIndex<pComplexity; aMaterialIndex++) {
            if (mSources[aMaterialIndex] != mSources[aLaneIndex]) {
                
                mCrossPool[aLaneIndex][mCrossPoolCount[aLaneIndex]] = mSources[aMaterialIndex];
                mCrossPoolCount[aLaneIndex]++;
            }
        }

        mCrossPool[aLaneIndex][mCrossPoolCount[aLaneIndex]] = &mMaterials[aLaneIndex][pFourRoundsBackByteIndex];
        mCrossPoolCount[aLaneIndex]++;

        for (std::size_t aMaterialIndex=0U; aMaterialIndex<pComplexity; aMaterialIndex++) {
            mCrossPool[aLaneIndex][mCrossPoolCount[aLaneIndex]] = &mMaterials[aMaterialIndex][pThreeRoundsBackByteIndex];
            mCrossPoolCount[aLaneIndex]++;
        }

        for (std::size_t aMaterialIndex=0U; aMaterialIndex<pComplexity; aMaterialIndex++) {
            mCrossPool[aLaneIndex][mCrossPoolCount[aLaneIndex]] = &mMaterials[aMaterialIndex][pTwoRoundsBackByteIndex];
            mCrossPoolCount[aLaneIndex]++;
        }

        for (std::size_t aMaterialIndex=0U; aMaterialIndex<pComplexity; aMaterialIndex++) {
            mCrossPool[aLaneIndex][mCrossPoolCount[aLaneIndex]] = &mMaterials[aMaterialIndex][pOneRoundBackByteIndex];
            mCrossPoolCount[aLaneIndex]++;
        }
    }
}

void Soccer3::InitializeCrossPermutations() {
    for (std::size_t aLaneIndex=0U; aLaneIndex<16U; aLaneIndex++) {
        for (std::size_t aPoolIndex=0U; aPoolIndex<64U; aPoolIndex++) {
            mCrossPermutations[aLaneIndex][aPoolIndex] = aPoolIndex;
        }
    }
}

void Soccer3::Shuffle_CROPER(std::size_t pStartIndex, std::size_t pEndIndex) {
    
    if (pStartIndex > pEndIndex || pEndIndex > sizeof(mRandom) || (pEndIndex - pStartIndex) % 2U != 0U) {
        std::fprintf(stderr, "Shuffle_CROPER failed: invalid two-byte range [%zu, %zu) in mRandom\n",
                     pStartIndex, pEndIndex);
        std::exit(0);
    }

    // Each permutation has 64 slots. The pool builder sets the active count.
    // ShuffleAndArrangeCross takes the first four entries after shuffling.
    const std::size_t aLaneCount = ActiveLaneCount(mStrength);
    const std::size_t aSwapCount = (pEndIndex - pStartIndex) / 2U;
    const std::size_t aUsedLaneCount = std::min(aLaneCount, aSwapCount);
    /*
    for (std::size_t aLane = 0U; aLane < aUsedLaneCount; ++aLane) {
        const std::size_t aPoolCount = mCrossPoolCount[aLane];
        if (aPoolCount < 4U || aPoolCount > std::size(mCrossPermutations[aLane]) || !std::has_single_bit(aPoolCount)) {
            std::fprintf(stderr, "Shuffle_CROPER failed: invalid pool size %zu for lane %zu\n", aPoolCount, aLane);
            std::exit(0);
        }
    }
    */
     
    // Deal consecutive byte pairs to lanes in round-robin order. Each byte
    // selects one active slot (mask 63 when all 64 slots are active).
    std::size_t aFirstByte = pStartIndex;
    std::size_t aLane = 0U;
    while (aFirstByte < pEndIndex) {
        const std::size_t aMask = mCrossPoolCount[aLane] - 1U;
        const std::size_t aFirstIndex = mRandom[aFirstByte] & aMask;
        const std::size_t aSecondIndex = mRandom[aFirstByte + 1U] & aMask;
        auto &aPermutation = mCrossPermutations[aLane];
        std::swap(aPermutation[aFirstIndex], aPermutation[aSecondIndex]);
        aFirstByte += 2U;
        ++aLane;
        if (aLane == aLaneCount) {
            aLane = 0U;
        }
    }
}

void Soccer3::ShuffleAndArrangeCross(std::size_t pComplexity) {
    
    using Layout = ShuffleLayout2;
    
    Shuffle_CROPER(Layout::kCrossStartA, Layout::kCrossStartA + Layout::kCrossLength);
    Shuffle_CROPER(Layout::kCrossStartB, Layout::kCrossStartB + Layout::kCrossLengthB);
    Shuffle_CROPER(Layout::kCrossStartC, Layout::kCrossStartC + Layout::kCrossLength);

    constexpr std::size_t aCrossCount = 4U;
    for (std::size_t aLaneIndex=0U; aLaneIndex<pComplexity; aLaneIndex++) {
        for (std::size_t aCrossIndex=0U; aCrossIndex<aCrossCount; aCrossIndex++) {
            const std::size_t aPoolIndex = mCrossPermutations[aLaneIndex][aCrossIndex];
            mCross[aCrossIndex][aLaneIndex] = mCrossPool[aLaneIndex][aPoolIndex];
        }
    }
}

bool Soccer3::TwistRound(std::size_t pBlockIndex,
                         bool pIsWarmUpRound,
                         MUTABLE_PARAMS,
                         const std::atomic<bool> *pCancelled) {
    
    std::size_t aComplexity = COMPLEXITY_NORMAL;
    std::size_t aReverseCount = 2U;
    if (mStrength == EncryptionStrength::kWeak) {
        aComplexity = COMPLEXITY_WEAK;
        aReverseCount = 1U;
    } else if (mStrength == EncryptionStrength::kStrong) {
        aComplexity = COMPLEXITY_STRONG;
        aReverseCount = 4U;
    }
    
    //static_assert(BLOCK_COUNT >= H_KEY);
    const bool aStifleKey = (!pIsWarmUpRound) && (pBlockIndex >= (BLOCK_COUNT - H_KEY));
    
    READ_IN_MUTABLE_PARAMS_INTERNAL;
    const std::size_t aDestinationByteIndex = pBlockIndex * S_BLOCK;
    for (std::size_t aLaneIndex=0U; aLaneIndex<aComplexity; aLaneIndex++) {
        mExpanders[aLaneIndex]->TwistBlock(mWorkSpaces[aLaneIndex],
                                           mSources[aLaneIndex],
                                           mCross[0][aLaneIndex],
                                           mCross[1][aLaneIndex],
                                           mCross[2][aLaneIndex],
                                           mCross[3][aLaneIndex],
                                           &mMaterials[aLaneIndex][aDestinationByteIndex],
                                           aStifleKey,
                                           ARX_STATE_VARS);
        
        if (pCancelled != nullptr) { if (pCancelled->load(std::memory_order_relaxed)) { return false; } }
        
        AdvanceSeedProgress(kExpanderTwistCost);
    }

    for (std::size_t aLaneIndex=0U; aLaneIndex<aComplexity; aLaneIndex++) {
        mSources[aLaneIndex] = &mMaterials[aLaneIndex][aDestinationByteIndex];
    }
    
    if (mStrength == EncryptionStrength::kWeak) {
        FoldMaterialsIntoRandomForBlock_4(pBlockIndex);
    } else if (mStrength == EncryptionStrength::kStrong) {
        FoldMaterialsIntoRandomForBlock_16(pBlockIndex);
    } else {
        FoldMaterialsIntoRandomForBlock_8(pBlockIndex);
    }
    
    for (std::size_t aMaterialIndex=0U; aMaterialIndex<aReverseCount; aMaterialIndex++) {
        std::reverse(mMaterials[aMaterialIndex] + aDestinationByteIndex,
                     mMaterials[aMaterialIndex] + aDestinationByteIndex + S_BLOCK);
    }
    
    if (pIsWarmUpRound) {
        Shuffle_Round(pBlockIndex - (BLOCK_COUNT - WARM_UP_ROUNDS));
    } else {
        Shuffle_Round(pBlockIndex + WARM_UP_ROUNDS);
    }

    WRITE_OUT_MUTABLE_PARAMS;
    
    return true;
}

void Soccer3::SeedEpilogue_Regular_A() {
    const std::uint8_t *aShrinkSourceA = nullptr;
    const std::uint8_t *aShrinkSourceB = nullptr;
    const std::uint8_t *aShrinkSourceC = nullptr;
    const std::uint8_t *aShrinkSourceD = nullptr;
    
    if (mStrength == EncryptionStrength::kWeak) {
        aShrinkSourceA = mMaterials[0];
        aShrinkSourceB = mMaterials[1];
        aShrinkSourceC = mMaterials[2];
        aShrinkSourceD = mMaterials[3];
    } else if (mStrength == EncryptionStrength::kStrong) {
        SoccerFolding::Collapse_Stage3_Outer_16(mMaterials[0], mMaterials[1], mMaterials[2], mMaterials[3],
                                                mMaterials[4], mMaterials[5], mMaterials[6], mMaterials[7],
                                                mMaterials[8], mMaterials[9], mMaterials[10], mMaterials[11],
                                                mMaterials[12], mMaterials[13], mMaterials[14], mMaterials[15],
                                                mCollapseLaneA, mCollapseLaneB, mCollapseLaneC, mCollapseLaneD);
        
        aShrinkSourceA = mCollapseLaneA;
        aShrinkSourceB = mCollapseLaneB;
        aShrinkSourceC = mCollapseLaneC;
        aShrinkSourceD = mCollapseLaneD;
    } else {
        SoccerFolding::Collapse_Stage3_Outer_8(mMaterials[0], mMaterials[1], mMaterials[2], mMaterials[3],
                                               mMaterials[4], mMaterials[5], mMaterials[6], mMaterials[7],
                                               mCollapseLaneA, mCollapseLaneB, mCollapseLaneC, mCollapseLaneD);
        
        aShrinkSourceA = mCollapseLaneA;
        aShrinkSourceB = mCollapseLaneB;
        aShrinkSourceC = mCollapseLaneC;
        aShrinkSourceD = mCollapseLaneD;
    }
    
    SoccerFolding::Collapse_Stage2_4(aShrinkSourceA, aShrinkSourceB, aShrinkSourceC, aShrinkSourceD,
                                     mCondenseLaneA, mCondenseLaneB, mCondenseLaneC, mCondenseLaneD);
    
    SoccerFolding::Collapse_Stage1_4(mCondenseLaneA, mCondenseLaneB, mCondenseLaneC, mCondenseLaneD,
                                     mCollapseLaneA, mCollapseLaneB, mCollapseLaneC, mCollapseLaneD);
}

void Soccer3::SeedEpilogue_Regular_B() {

    const std::size_t aMaterialCount = ActiveLaneCount(mStrength);
    const std::size_t aMaterialIndexMask = aMaterialCount - 1U;

    std::size_t aShuffleWordIndex = 0U;

    const auto GetShuffleWord = [&aShuffleWordIndex]() -> std::uint64_t {

        assert(aShuffleWordIndex < 4096U);

        std::uint64_t aResult = 0U;
        const std::size_t aStart = 16U * aShuffleWordIndex++;

        for (std::size_t i = 0U; i < 8U; ++i) {
            const std::size_t aOffset = aStart + 2U * i;

            const std::uint8_t aBytes[8] = {
                mCollapseLaneA[aOffset], mCollapseLaneA[aOffset + 1U],
                mCollapseLaneB[aOffset], mCollapseLaneB[aOffset + 1U],
                mCollapseLaneC[aOffset], mCollapseLaneC[aOffset + 1U],
                mCollapseLaneD[aOffset], mCollapseLaneD[aOffset + 1U]
            };

            aResult += Load64LE(aBytes);
        }

        return TwistMix64::DiffuseA(aResult);
    };

    // Each shuffle word consumes 16 bytes from each collapse lane.
    //
    // 1,920 material pointer swaps consume 3,840 words.
    // 8 rounds of 16 reversal words consume 128 words.
    // 8 rounds of 16 rotation amounts consume 128 words.
    //
    // 4,096 total words at every strength.
    // Exactly 65,536 bytes consumed from each collapse lane.
    // All 262,144 bytes of collapsed material are consumed.

    for (std::size_t i = 0U; i < 1920U; ++i) {

        const std::uint64_t aWordA = GetShuffleWord();
        const std::uint64_t aWordB = GetShuffleWord();

        std::swap(mMaterials[aWordA & aMaterialIndexMask],
                  mMaterials[aWordB & aMaterialIndexMask]);
    }

    std::uint64_t aReverse[8][16] = {};
    std::size_t aShift[8][16] = {};

    // Generate all reversal words and rotation amounts
    // regardless of encryption strength.

    for (std::size_t aRound = 0U; aRound < 8U; ++aRound) {
        for (std::size_t i = 0U; i < 16U; ++i) {
            aReverse[aRound][i] = GetShuffleWord();
        }
    }

    for (std::size_t aRound = 0U; aRound < 8U; ++aRound) {
        for (std::size_t i = 0U; i < 16U; ++i) {
            aShift[aRound][i] = static_cast<std::size_t>(
                GetShuffleWord() % 1048576U);
        }
    }

    assert(aShuffleWordIndex == 4096U);

    // Eight cumulative rounds of reversals and rotations.
    //
    // Divide each active material into 64 blocks of 16,384 bytes.
    // Each bit of the reversal word controls one block.
    //
    // A clear bit leaves the block unchanged.
    // A set bit reverses the entire block.
    //
    // Rotate the entire material after each round of reversals,
    // changing the block membership for the following round.

    for (std::size_t aRound = 0U; aRound < 8U; ++aRound) {

        for (std::size_t i = 0U; i < aMaterialCount; ++i) {

            std::uint8_t *aMaterial = mMaterials[i];

            const std::uint64_t aChoices = aReverse[aRound][i];

            for (std::size_t aBlock = 0U; aBlock < 64U; ++aBlock) {

                if (((aChoices >> aBlock) & 1U) != 0U) {

                    std::uint8_t *aStart = aMaterial + aBlock * 16384U;

                    std::reverse(aStart, aStart + 16384U);
                }
            }

            std::rotate(aMaterial,
                        aMaterial + aShift[aRound][i],
                        aMaterial + 1048576U);
        }
    }
}

void Soccer3::SeedEpilogue_Regular_C() {

    const std::size_t aNumberOfRounds = Vault::RoundCountForStrength(mStrength);
    
    std::uint64_t aCarry = 0U;

    const std::size_t aMaterialCount = ActiveLaneCount(mStrength);

    for (std::size_t aOffset = 0U; aOffset < 1048576U; ++aOffset) {
        for (std::size_t i = 0U; i < aMaterialCount; ++i) {
            aCarry += mMaterials[i][aOffset];
            aCarry = RotL64(aCarry, 1U);
        }
    }
    
    const std::size_t aLaneByteCount = 16384U * aNumberOfRounds;

    std::uint8_t *aLanes[4] = {
        mCollapseLaneA, mCollapseLaneB, mCollapseLaneC, mCollapseLaneD
    };
    
    for (std::size_t i = 0U; i < 4U; ++i) {
        const std::uint16_t aRotation = static_cast<std::uint16_t>(RBPSchemeSeedData::cOffsetWord >> (16U * i));
        const std::size_t aOffset = aRotation % aLaneByteCount;
        std::rotate(aLanes[i], aLanes[i] + aOffset, aLanes[i] + aLaneByteCount);
    }
    
    std::size_t aByteIndex = 0U;
    const auto NextWord = [&]() -> std::uint64_t {
        
        const std::uint8_t aBytes[4] = {
            mCollapseLaneA[aByteIndex],
            mCollapseLaneB[aByteIndex],
            mCollapseLaneC[aByteIndex],
            mCollapseLaneD[aByteIndex]
        };

        ++aByteIndex;

        const std::uint64_t aWord = Load32LE(aBytes);
        aCarry = TwistMix64::DiffuseA(aCarry + aWord);
        return aCarry;
    };
    
    const auto ShuffleWindow = [&NextWord](ShiftWindowSeed &pSeed,
                                           std::size_t pFrontCount) {
        std::size_t *aList = pSeed.mCandidateList;
        std::size_t aFrontIndex = 0U;

        for (std::size_t j = 0U; j < pFrontCount; ++j) {
            std::uint64_t aNext = NextWord();

            const std::uint32_t aSwapWordA = static_cast<std::uint32_t>(aNext >> 0U);
            const std::size_t aSwapIndexA = aSwapWordA % 4095U;
            std::swap(aList[aFrontIndex], aList[aSwapIndexA]);
            ++aFrontIndex;
            
            const std::uint32_t aSwapWordB = static_cast<std::uint32_t>(aNext >> 32U);
            const std::size_t aSwapIndexB = aSwapWordB % 4095U;
            std::swap(aList[aFrontIndex], aList[aSwapIndexB]);
            ++aFrontIndex;
        }
    };
    
    for (std::size_t aPass = 0U; aPass < 4U; ++aPass) {

        for (std::size_t i = aNumberOfRounds; i > 0U; --i) {
            RBPRoundSeedData &aRound = mSchemeSeedData.mRounds[i - 1U];

            aRound.mPlaneSelectWord += NextWord();
            aRound.mPlaneRowWord += NextWord();
            aRound.mPlaneColumnWord += NextWord();

            for (RBPRoundSliceSeedData &aSlice : aRound.mSlices) {
                for (std::uint64_t &aWord : aSlice.mFreeRotationOffsetWords) {
                    aWord += NextWord();
                }

                for (std::uint64_t &aWord : aSlice.mRotationMaskShuffleWords) {
                    aWord += NextWord();
                }
            }

            ShuffleWindow(mSchemeSeedData.mFreeRotationWindowSeeds[i - 1U], 448U);

            for (ShiftWindowSeed &aSeed : aRound.mToadRotationWindowSeeds) {
                ShuffleWindow(aSeed, 448U);
            }
        }
    }
    
    printf("final aByteIndex was %zu\n", aByteIndex);
    
}

bool Soccer3::SeedEpilogue_Regular_D() {
    const std::size_t aNumberOfRounds = Vault::RoundCountForStrength(mStrength);
    if (!mSchemeSeedData.Derive(mSchemeCipherData, aNumberOfRounds)) {
        return false;
    }
    try {
        mVault.Build(mStrength, &mSchemeCipherData, mMaterials, mCollapseLaneC);
    } catch (const std::exception &) {
        return false;
    }
    return true;
}

bool Soccer3::EncryptBlock(std::uint8_t *pSource,
                           std::uint8_t *pDestination) {
    
    if ((pSource == nullptr) || (pDestination == nullptr)) {
        return false;
    }

    if (!mEncryptionReady || !mVault.IsBuilt()) {
        return false;
    }
    
    return mVault.SealData(pSource,
                           SOCCER_SCRATCH_WORKER_A,
                           SOCCER_WORKER_B,
                           pDestination,
                           SOCCER_BLOCK_SIZE,
                           nullptr);
}

bool Soccer3::DecryptBlock(std::uint8_t *pSource,
                           std::uint8_t *pDestination) {
    
    if ((pSource == nullptr) || (pDestination == nullptr)) {
        return false;
    }

    if (!mEncryptionReady || !mVault.IsBuilt()) {
        return false;
    }
    
    return mVault.UnsealData(pSource,
                             SOCCER_SCRATCH_WORKER_A,
                             SOCCER_WORKER_B,
                             pDestination,
                             SOCCER_BLOCK_SIZE,
                             nullptr);
}

SoccerDelegate                                  *Soccer3::mDelegate = nullptr;
std::size_t                                     Soccer3::mSeedProgressCompleted = 0U;
std::size_t                                     Soccer3::mSeedProgressTotal = 0U;

std::uint8_t                                    Soccer3::mMaterialA[SOCCER_BLOCK_SIZE];
std::uint8_t                                    Soccer3::mMaterialB[SOCCER_BLOCK_SIZE];
std::uint8_t                                    Soccer3::mMaterialC[SOCCER_BLOCK_SIZE];
std::uint8_t                                    Soccer3::mMaterialD[SOCCER_BLOCK_SIZE];
std::uint8_t                                    Soccer3::mMaterialE[SOCCER_BLOCK_SIZE];
std::uint8_t                                    Soccer3::mMaterialF[SOCCER_BLOCK_SIZE];
std::uint8_t                                    Soccer3::mMaterialG[SOCCER_BLOCK_SIZE];
std::uint8_t                                    Soccer3::mMaterialH[SOCCER_BLOCK_SIZE];
std::uint8_t                                    Soccer3::mMaterialI[SOCCER_BLOCK_SIZE];
std::uint8_t                                    Soccer3::mMaterialJ[SOCCER_BLOCK_SIZE];
std::uint8_t                                    Soccer3::mMaterialK[SOCCER_BLOCK_SIZE];
std::uint8_t                                    Soccer3::mMaterialL[SOCCER_BLOCK_SIZE];
std::uint8_t                                    Soccer3::mMaterialM[SOCCER_BLOCK_SIZE];
std::uint8_t                                    Soccer3::mMaterialN[SOCCER_BLOCK_SIZE];
std::uint8_t                                    Soccer3::mMaterialO[SOCCER_BLOCK_SIZE];
std::uint8_t                                    Soccer3::mMaterialP[SOCCER_BLOCK_SIZE];

TwistExpander_Betelgeuse                        Soccer3::mStarter;

TwistExpander_Aldebaran                         Soccer3::mAldebaran; // 1
TwistExpander_Altair                            Soccer3::mAltair; // 2
TwistExpander_Antares                           Soccer3::mAntares; // 3
TwistExpander_Arcturus                          Soccer3::mArcturus; // 4
TwistExpander_Bellatrix                         Soccer3::mBellatrix; // 5
TwistExpander_Capella                           Soccer3::mCapella; // 6
TwistExpander_Castor                            Soccer3::mCastor; // 7
TwistExpander_Mimosa                            Soccer3::mMimosa; // 8
TwistExpander_Polaris                           Soccer3::mPolaris; // 9
TwistExpander_Pollux                            Soccer3::mPollux; // 10
TwistExpander_Procyon                           Soccer3::mProcyon; // 11
TwistExpander_Regulus                           Soccer3::mRegulus; // 12
TwistExpander_Rigel                             Soccer3::mRigel; // 13
TwistExpander_Saiph                             Soccer3::mSaiph; // 14
TwistExpander_Sirius                            Soccer3::mSirius; // 15
TwistExpander_Vega                              Soccer3::mVega; // 16

TwistWorkSpace                                  Soccer3::mWorkSpaceA;
TwistWorkSpace                                  Soccer3::mWorkSpaceB;
TwistWorkSpace                                  Soccer3::mWorkSpaceC;
TwistWorkSpace                                  Soccer3::mWorkSpaceD;
TwistWorkSpace                                  Soccer3::mWorkSpaceE;
TwistWorkSpace                                  Soccer3::mWorkSpaceF;
TwistWorkSpace                                  Soccer3::mWorkSpaceG;
TwistWorkSpace                                  Soccer3::mWorkSpaceH;
TwistWorkSpace                                  Soccer3::mWorkSpaceI;
TwistWorkSpace                                  Soccer3::mWorkSpaceJ;
TwistWorkSpace                                  Soccer3::mWorkSpaceK;
TwistWorkSpace                                  Soccer3::mWorkSpaceL;
TwistWorkSpace                                  Soccer3::mWorkSpaceM;
TwistWorkSpace                                  Soccer3::mWorkSpaceN;
TwistWorkSpace                                  Soccer3::mWorkSpaceO;
TwistWorkSpace                                  Soccer3::mWorkSpaceP;

std::uint8_t                                    Soccer3::mRandom[S_BLOCK];
Vault                                           Soccer3::mVault{};
bool                                            Soccer3::mEncryptionReady = false;
RBPSchemeSeedData                               Soccer3::mSchemeSeedData{};
RBPSchemeSeedData::ShiftWindowSeedIdentifier    Soccer3::mWindowSeedIdentifierList[RBPSchemeSeedData::kWindowSeedCount]{};
std::size_t                                     Soccer3::mWindowSeedIdentifierCount = 0U;
RBPSchemeCipherData                             Soccer3::mSchemeCipherData{};

std::uint8_t                                    Soccer3::mCollapseLaneA[SOCCER_BLOCK_SIZE];
std::uint8_t                                    Soccer3::mCollapseLaneB[SOCCER_BLOCK_SIZE];
std::uint8_t                                    Soccer3::mCollapseLaneC[SOCCER_BLOCK_SIZE];
std::uint8_t                                    Soccer3::mCollapseLaneD[SOCCER_BLOCK_SIZE];

std::uint8_t                                    Soccer3::mCondenseLaneA[SOCCER_BLOCK_QUARTER];
std::uint8_t                                    Soccer3::mCondenseLaneB[SOCCER_BLOCK_QUARTER];
std::uint8_t                                    Soccer3::mCondenseLaneC[SOCCER_BLOCK_QUARTER];
std::uint8_t                                    Soccer3::mCondenseLaneD[SOCCER_BLOCK_QUARTER];

std::uint8_t                                    *Soccer3::mMaterials[16];
TwistExpander                                   *Soccer3::mExpanders[SOCCER_EXPANDER_COUNT];
TwistWorkSpace                                  *Soccer3::mWorkSpaces[16];
std::uint8_t                                    *Soccer3::mSources[16];
std::uint8_t                                    *Soccer3::mCross[4][16];

std::uint8_t                                    *Soccer3::mCrossPool[16][64];
std::size_t                                     Soccer3::mCrossPoolCount[16];
std::uint8_t                                    Soccer3::mCrossPermutations[16][64];

bool                                            Soccer3::mClaimed[SOCCER_EXPANDER_COUNT];

TwistExpander                                   *Soccer3::mClaimedExpanders[16];
std::size_t                                     Soccer3::mClaimedExpanderCount;

std::uint8_t                                    *Soccer3::mClaimedMaterials[16];
std::size_t                                     Soccer3::mClaimedMaterialCount;

TwistWorkSpace                                  *Soccer3::mClaimedWorkSpaces[16];
std::size_t                                     Soccer3::mClaimedWorkSpaceCount;

std::uint8_t                                    *Soccer3::mShuffleMaterials[16];
TwistExpander                                   *Soccer3::mShuffleExpanders[SOCCER_EXPANDER_COUNT];
TwistWorkSpace                                  *Soccer3::mShuffleWorkSpaces[16];

EncryptionStrength                              Soccer3::mStrength = EncryptionStrength::kNormal;

void Soccer3::Zero() {
    mVault.Zero();
    mSchemeSeedData.Reset();
    mWindowSeedIdentifierCount = 0U;
    mSchemeCipherData.Reset();
    mEncryptionReady = false;

    std::memset(mMaterialA, 0, sizeof(mMaterialA));
    std::memset(mMaterialB, 0, sizeof(mMaterialB));
    std::memset(mMaterialC, 0, sizeof(mMaterialC));
    std::memset(mMaterialD, 0, sizeof(mMaterialD));
    std::memset(mMaterialE, 0, sizeof(mMaterialE));
    std::memset(mMaterialF, 0, sizeof(mMaterialF));
    std::memset(mMaterialG, 0, sizeof(mMaterialG));
    std::memset(mMaterialH, 0, sizeof(mMaterialH));
    std::memset(mMaterialI, 0, sizeof(mMaterialI));
    std::memset(mMaterialJ, 0, sizeof(mMaterialJ));
    std::memset(mMaterialK, 0, sizeof(mMaterialK));
    std::memset(mMaterialL, 0, sizeof(mMaterialL));
    std::memset(mMaterialM, 0, sizeof(mMaterialM));
    std::memset(mMaterialN, 0, sizeof(mMaterialN));
    std::memset(mMaterialO, 0, sizeof(mMaterialO));
    std::memset(mMaterialP, 0, sizeof(mMaterialP));

    std::memset(mRandom, 0, sizeof(mRandom));
    std::memset(mCollapseLaneA, 0, sizeof(mCollapseLaneA));
    std::memset(mCollapseLaneB, 0, sizeof(mCollapseLaneB));
    std::memset(mCollapseLaneC, 0, sizeof(mCollapseLaneC));
    std::memset(mCollapseLaneD, 0, sizeof(mCollapseLaneD));
    std::memset(mCondenseLaneA, 0, sizeof(mCondenseLaneA));
    std::memset(mCondenseLaneB, 0, sizeof(mCondenseLaneB));
    std::memset(mCondenseLaneC, 0, sizeof(mCondenseLaneC));
    std::memset(mCondenseLaneD, 0, sizeof(mCondenseLaneD));

    mWorkSpaceA.Zero();
    mWorkSpaceB.Zero();
    mWorkSpaceC.Zero();
    mWorkSpaceD.Zero();
    mWorkSpaceE.Zero();
    mWorkSpaceF.Zero();
    mWorkSpaceG.Zero();
    mWorkSpaceH.Zero();
    mWorkSpaceI.Zero();
    mWorkSpaceJ.Zero();
    mWorkSpaceK.Zero();
    mWorkSpaceL.Zero();
    mWorkSpaceM.Zero();
    mWorkSpaceN.Zero();
    mWorkSpaceO.Zero();
    mWorkSpaceP.Zero();
    
    mStarter.Zero();
    
    mAldebaran.Zero();
    mAltair.Zero();
    mAntares.Zero();
    mArcturus.Zero();
    mBellatrix.Zero();
    mCapella.Zero();
    mCastor.Zero();
    mMimosa.Zero();
    mPolaris.Zero();
    mPollux.Zero();
    mProcyon.Zero();
    mRegulus.Zero();
    mRigel.Zero();
    mSaiph.Zero();
    mSirius.Zero();
    mVega.Zero();
    
    for (std::size_t aIndex=0U; aIndex<SOCCER_EXPANDER_COUNT; aIndex++) {
        mClaimed[aIndex] = false;
        mShuffleExpanders[aIndex] = nullptr;
    }

    for (std::size_t aIndex=0U; aIndex<16U; aIndex++) {
        mSources[aIndex] = nullptr;

        mClaimedExpanders[aIndex] = nullptr;
        mClaimedMaterials[aIndex] = nullptr;
        mClaimedWorkSpaces[aIndex] = nullptr;

        mShuffleMaterials[aIndex] = nullptr;
        mShuffleWorkSpaces[aIndex] = nullptr;
    }

    for (std::size_t aCrossIndex=0U; aCrossIndex<4U; aCrossIndex++) {
        for (std::size_t aLaneIndex=0U; aLaneIndex<16U; aLaneIndex++) {
            mCross[aCrossIndex][aLaneIndex] = nullptr;
        }
    }

    for (std::size_t aLaneIndex=0U; aLaneIndex<16U; aLaneIndex++) {
        mCrossPoolCount[aLaneIndex] = 0U;
        for (std::size_t aPoolIndex=0U; aPoolIndex<64U; aPoolIndex++) {
            mCrossPool[aLaneIndex][aPoolIndex] = nullptr;
            mCrossPermutations[aLaneIndex][aPoolIndex] = static_cast<std::uint8_t>(aPoolIndex);
        }
    }

    mClaimedExpanderCount = 0U;
    mClaimedMaterialCount = 0U;
    mClaimedWorkSpaceCount = 0U;

    mSeedProgressCompleted = 0U;
    mSeedProgressTotal = 0U;

    mStrength = EncryptionStrength::kNormal;

    // Baseline order for a new seed.
    mExpanders[ 0] = &mAldebaran; mExpanders[ 1] = &mAltair;   mExpanders[ 2] = &mAntares;  mExpanders[ 3] = &mArcturus;
    mExpanders[ 4] = &mBellatrix; mExpanders[ 5] = &mCapella;  mExpanders[ 6] = &mCastor;   mExpanders[ 7] = &mMimosa;
    mExpanders[ 8] = &mPolaris;   mExpanders[ 9] = &mPollux;   mExpanders[10] = &mProcyon;  mExpanders[11] = &mRegulus;
    mExpanders[12] = &mRigel;     mExpanders[13] = &mSaiph;    mExpanders[14] = &mSirius;   mExpanders[15] = &mVega;

    mWorkSpaces[ 0] = &mWorkSpaceA; mWorkSpaces[ 1] = &mWorkSpaceB; mWorkSpaces[ 2] = &mWorkSpaceC; mWorkSpaces[ 3] = &mWorkSpaceD;
    mWorkSpaces[ 4] = &mWorkSpaceE; mWorkSpaces[ 5] = &mWorkSpaceF; mWorkSpaces[ 6] = &mWorkSpaceG; mWorkSpaces[ 7] = &mWorkSpaceH;
    mWorkSpaces[ 8] = &mWorkSpaceI; mWorkSpaces[ 9] = &mWorkSpaceJ; mWorkSpaces[10] = &mWorkSpaceK; mWorkSpaces[11] = &mWorkSpaceL;
    mWorkSpaces[12] = &mWorkSpaceM; mWorkSpaces[13] = &mWorkSpaceN; mWorkSpaces[14] = &mWorkSpaceO; mWorkSpaces[15] = &mWorkSpaceP;

    mMaterials[ 0] = mMaterialA; mMaterials[ 1] = mMaterialB; mMaterials[ 2] = mMaterialC; mMaterials[ 3] = mMaterialD;
    mMaterials[ 4] = mMaterialE; mMaterials[ 5] = mMaterialF; mMaterials[ 6] = mMaterialG; mMaterials[ 7] = mMaterialH;
    mMaterials[ 8] = mMaterialI; mMaterials[ 9] = mMaterialJ; mMaterials[10] = mMaterialK; mMaterials[11] = mMaterialL;
    mMaterials[12] = mMaterialM; mMaterials[13] = mMaterialN; mMaterials[14] = mMaterialO; mMaterials[15] = mMaterialP;
}
