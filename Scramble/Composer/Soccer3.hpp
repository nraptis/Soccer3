//
//  Soccer3.hpp
//  Scramble
//
//  Created by Icarus Black on 8/1/26.
//

// Shuffle_EarlyEMW visits both ShuffleLayout2 windows, four passes per window.
// SeedPrelude supplies the starter output. Shuffle_MEWBlockZero supplies a claimed material block.
// Each list uses two bytes per swap and an equal share of each window.
// Epilogue material swaps use 262,080 collapse-lane bytes plus 16 / 32 / 64 bytes for reversal choices.

#ifndef Soccer3_hpp
#define Soccer3_hpp

#include "TwistWorkSpace.hpp"
#include "TwistShuffle.hpp"
#include "TwistFunctional.hpp"
#include "SoccerTypes.hpp"
#include "Vault.hpp"
#include "BitPlaneFarm.hpp"
#include "RBPSchemeData.hpp"
#include "SoccerDelegate.hpp"

#ifndef IGNORE_SIMD
#define IGNORE_SIMD 0
#endif

#if !IGNORE_SIMD && (defined(__ARM_NEON) || defined(__ARM_NEON__))
#define SOCCER_USE_NEON 1
#else
#define SOCCER_USE_NEON 0
#endif

#if !IGNORE_SIMD && (defined(__AVX2__) || defined(__SSSE3__))
#define SOCCER_USE_SIMD 1
#else
#define SOCCER_USE_SIMD 0
#endif

#if SOCCER_USE_NEON
#include <arm_neon.h>
#endif

#if SOCCER_USE_SIMD
#include <immintrin.h>
#endif

#define SOCCER_BLOCK_SIZE 1048576
#define SOCCER_BLOCK_QUARTER 262144

#include "TwistExpander_Aldebaran.hpp"
#include "TwistExpander_Altair.hpp"
#include "TwistExpander_Antares.hpp"
#include "TwistExpander_Arcturus.hpp"
#include "TwistExpander_Bellatrix.hpp"
#include "TwistExpander_Betelgeuse.hpp"
#include "TwistExpander_Capella.hpp"
#include "TwistExpander_Castor.hpp"
#include "TwistExpander_Mimosa.hpp"
#include "TwistExpander_Polaris.hpp"
#include "TwistExpander_Pollux.hpp"
#include "TwistExpander_Procyon.hpp"
#include "TwistExpander_Regulus.hpp"
#include "TwistExpander_Rigel.hpp"
#include "TwistExpander_Saiph.hpp"
#include "TwistExpander_Sirius.hpp"
#include "TwistExpander_Vega.hpp"

#include <atomic>
#include <cstddef>
#include <cstdint>

#define SOCCER_EXPANDER_COUNT 16

#define SOCCER_PRELUDE_RAND mCollapseLaneB
#define SOCCER_SCRATCH_WORKER_A mCollapseLaneB
#define SOCCER_WORKER_B mCollapseLaneD

static_assert(SOCCER_BLOCK_SIZE == Kernel::kBlockBytes);

class Soccer3Internal {
public:
    // Optional caller-owned flag; keep alive until return and only set true
    // during an attempt. Polls use relaxed loads and never modify the flag.
    static bool                                             AttemptSeed_Encrypt(EncryptionStrength pStrength,
                                                                                std::uint8_t *pPassword,
                                                                                std::size_t pPasswordByteLength,
                                                                                std::uint64_t pNonce,
                                                                                std::uint32_t *pAckWord,
                                                                                std::uint64_t pVersion,
                                                                                const std::atomic<bool> *pCancelled);
    
    static bool                                             AttemptSeed_Decrypt(EncryptionStrength pStrength,
                                                                                std::uint8_t *pPassword,
                                                                                std::size_t pPasswordByteLength,
                                                                                std::uint64_t pNonce,
                                                                                std::uint32_t pAckWord,
                                                                                std::uint64_t pVersion,
                                                                                const std::atomic<bool> *pCancelled);
    
    static bool                                             AttemptSeed(bool pEncrypt,
                                                                        EncryptionStrength pStrength,
                                                                        std::uint8_t *pPassword,
                                                                        std::size_t pPasswordByteLength,
                                                                        std::uint64_t pNonce,
                                                                        std::uint32_t *pAckWord,
                                                                        std::uint64_t pVersion,
                                                                        const std::atomic<bool> *pCancelled);
    
    static void                                             SetDelegate(SoccerDelegate *pDelegate);
    
    static std::size_t                                      mSeedProgressCompleted;
    static std::size_t                                      mSeedProgressTotal;
    
    static void                                             InitializeWindowSeedIdentifiers(EncryptionStrength pStrength);
    static void                                             BeginSeedProgress(EncryptionStrength pStrength);
    static void                                             AdvanceSeedProgress(std::size_t pCost);
    static bool                                             FinishSeedProgress(bool pSuccess);
    
    static void                                             SeedPrelude(std::uint8_t *pPassword,
                                                                        std::size_t pPasswordByteLength,
                                                                        std::uint64_t pNonce,
                                                                        MUTABLE_PARAMS);
    
    static void                                             Shuffle_EarlyEMW();
    static void                                             Shuffle_EarlyEMW(const std::uint8_t *pEntropyBlock,
                                                                             TwistExpander *(&pExpanders)[16],
                                                                             std::uint8_t *(&pMaterials)[16],
                                                                             TwistWorkSpace *(&pWorkSpaces)[16],
                                                                             std::size_t pMaterialAndWorkSpaceCount = 16U);
    
    static bool                                             SeedPrologue_Regular_A(std::uint8_t *pPassword,
                                                                                   std::size_t pPasswordByteLength,
                                                                                   std::uint64_t pNonce,
                                                                                   MUTABLE_PARAMS,
                                                                                   const std::atomic<bool> *pCancelled);
    static void                                             SeedPrologue_Regular_A_Step(std::size_t pLaneIndex,
                                                                                        std::uint8_t *pPassword,
                                                                                        std::size_t pPasswordByteLength,
                                                                                        std::uint64_t pNonce,
                                                                                        MUTABLE_PARAMS);
    
    
    
    static void                                             SeedPrologue_Regular_B();
    
    static bool                                             SeedPrologue_Regular_C(std::uint32_t *pAckWord,
                                                                                   bool pForwardDeploy,
                                                                                   MUTABLE_PARAMS,
                                                                                   const std::atomic<bool> *pCancelled);
    
    static bool                                             SeedPrologue_Regular_D(MUTABLE_PARAMS,
                                                                                   const std::atomic<bool> *pCancelled);
    
    static void                                             Shuffle_MEWBlockZero(std::uint8_t *pMaterial);
    
    static void                                             FoldMaterialsIntoRandomForBlock_4(std::size_t pBlockIndex);
    static void                                             FoldMaterialsIntoRandomForBlock_8(std::size_t pBlockIndex);
    static void                                             FoldMaterialsIntoRandomForBlock_16(std::size_t pBlockIndex);
    
    static void                                             Shuffle_Round(std::size_t pRoundIndex);
    static void                                             Shuffle_Dense(std::size_t pOffset);
    static void                                             Shuffle_Internal(std::size_t pOffset);
    
    using WindowSeedIdentifier = RBPSchemeSeedData::ShiftWindowSeedIdentifier;
    static void                                             Shuffle_Window(WindowSeedIdentifier pWindowSeedIdentifier,
                                                                           std::size_t pOffset);

    static void                                             BuildCrossPool_WarmUp1(std::size_t pComplexity,
                                                                                   std::size_t pCurrentByteIndex);
    
    static void                                             BuildCrossPool_WarmUp2(std::size_t pComplexity,
                                                                                   std::size_t pPreviousByteIndex,
                                                                                   std::size_t pCurrentByteIndex);
    
    static void                                             BuildCrossPool_WarmUp3(std::size_t pComplexity,
                                                                                   std::size_t pPreviousByteIndex,
                                                                                   std::size_t pCurrentByteIndex);
    
    static void                                             BuildCrossPool_WarmUp4(std::size_t pComplexity,
                                                                                   std::size_t pThreeRoundsBackByteIndex,
                                                                                   std::size_t pTwoRoundsBackByteIndex,
                                                                                   std::size_t pOneRoundBackByteIndex);
    
    static void                                             BuildCrossPool_Regular(std::size_t pComplexity,
                                                                                   std::size_t pFourRoundsBackByteIndex,
                                                                                   std::size_t pThreeRoundsBackByteIndex,
                                                                                   std::size_t pTwoRoundsBackByteIndex,
                                                                                   std::size_t pOneRoundBackByteIndex);
    
    // Reinitialized for every cross-pool rebuild, including warm-up rounds.
    static void                                             InitializeCrossPermutations();
    
    static void                                             Shuffle_CROPER(std::size_t pStartIndex, std::size_t pEndIndex);
    
    // Apply the three cross ranges to the rebuilt pool, then select each lane's four inputs.
    static void                                             ShuffleAndArrangeCross(std::size_t pComplexity);
    
    static bool                                             TwistRound(std::size_t pBlockIndex,
                                                                       bool pIsWarmUpRound,
                                                                       MUTABLE_PARAMS,
                                                                       const std::atomic<bool> *pCancelled);
    
    static void                                             SeedEpilogue_Regular_A();
    static void                                             SeedEpilogue_Regular_B();
    static void                                             SeedEpilogue_Regular_C();
    static bool                                             SeedEpilogue_Regular_D();
    
    //static std::uint64_t                                    ReadShuffleWord(std::size_t pIndex);
    
    static bool                                             EncryptBlock(std::uint8_t *pSource,
                                                                         std::uint8_t *pDestination);
    static bool                                             DecryptBlock(std::uint8_t *pSource,
                                                                         std::uint8_t *pDestination);
    
    static SoccerDelegate                                   *mDelegate;
    
    static std::uint8_t                                     mMaterialA[SOCCER_BLOCK_SIZE];
    static std::uint8_t                                     mMaterialB[SOCCER_BLOCK_SIZE];
    static std::uint8_t                                     mMaterialC[SOCCER_BLOCK_SIZE];
    static std::uint8_t                                     mMaterialD[SOCCER_BLOCK_SIZE];
    static std::uint8_t                                     mMaterialE[SOCCER_BLOCK_SIZE];
    static std::uint8_t                                     mMaterialF[SOCCER_BLOCK_SIZE];
    static std::uint8_t                                     mMaterialG[SOCCER_BLOCK_SIZE];
    static std::uint8_t                                     mMaterialH[SOCCER_BLOCK_SIZE];
    static std::uint8_t                                     mMaterialI[SOCCER_BLOCK_SIZE];
    static std::uint8_t                                     mMaterialJ[SOCCER_BLOCK_SIZE];
    static std::uint8_t                                     mMaterialK[SOCCER_BLOCK_SIZE];
    static std::uint8_t                                     mMaterialL[SOCCER_BLOCK_SIZE];
    static std::uint8_t                                     mMaterialM[SOCCER_BLOCK_SIZE];
    static std::uint8_t                                     mMaterialN[SOCCER_BLOCK_SIZE];
    static std::uint8_t                                     mMaterialO[SOCCER_BLOCK_SIZE];
    static std::uint8_t                                     mMaterialP[SOCCER_BLOCK_SIZE];
    static std::uint8_t                                     *mMaterials[16];
    
    static std::uint8_t                                     *mClaimedMaterials[16];
    static std::size_t                                      mClaimedMaterialCount;
    
    static TwistWorkSpace                                   mWorkSpaceA;
    static TwistWorkSpace                                   mWorkSpaceB;
    static TwistWorkSpace                                   mWorkSpaceC;
    static TwistWorkSpace                                   mWorkSpaceD;
    static TwistWorkSpace                                   mWorkSpaceE;
    static TwistWorkSpace                                   mWorkSpaceF;
    static TwistWorkSpace                                   mWorkSpaceG;
    static TwistWorkSpace                                   mWorkSpaceH;
    static TwistWorkSpace                                   mWorkSpaceI;
    static TwistWorkSpace                                   mWorkSpaceJ;
    static TwistWorkSpace                                   mWorkSpaceK;
    static TwistWorkSpace                                   mWorkSpaceL;
    static TwistWorkSpace                                   mWorkSpaceM;
    static TwistWorkSpace                                   mWorkSpaceN;
    static TwistWorkSpace                                   mWorkSpaceO;
    static TwistWorkSpace                                   mWorkSpaceP;
    static TwistWorkSpace                                   *mWorkSpaces[16];
    static TwistWorkSpace                                   *mClaimedWorkSpaces[16];
    static std::size_t                                      mClaimedWorkSpaceCount;
    
    static TwistExpander_Betelgeuse                         mStarter;
    static TwistExpander_Aldebaran                          mAldebaran; // 1
    static TwistExpander_Altair                             mAltair; // 2
    static TwistExpander_Antares                            mAntares; // 3
    static TwistExpander_Arcturus                           mArcturus; // 4
    static TwistExpander_Bellatrix                          mBellatrix; // 5
    static TwistExpander_Capella                            mCapella; // 6
    static TwistExpander_Castor                             mCastor; // 7
    static TwistExpander_Mimosa                             mMimosa; // 8
    static TwistExpander_Polaris                            mPolaris; // 9
    static TwistExpander_Pollux                             mPollux; // 10
    static TwistExpander_Procyon                            mProcyon; // 11
    static TwistExpander_Regulus                            mRegulus; // 12
    static TwistExpander_Rigel                              mRigel; // 13
    static TwistExpander_Saiph                              mSaiph; // 14
    static TwistExpander_Sirius                             mSirius; // 15
    static TwistExpander_Vega                               mVega; // 16
    
    static TwistExpander                                    *mExpanders[SOCCER_EXPANDER_COUNT];
    static TwistExpander                                    *mClaimedExpanders[16];
    static std::size_t                                      mClaimedExpanderCount;
    
    static std::uint8_t                                     mRandom[S_BLOCK];
    
    static std::uint8_t                                     mCollapseLaneA[SOCCER_BLOCK_SIZE];
    static std::uint8_t                                     mCollapseLaneB[SOCCER_BLOCK_SIZE];
    static std::uint8_t                                     mCollapseLaneC[SOCCER_BLOCK_SIZE];
    static std::uint8_t                                     mCollapseLaneD[SOCCER_BLOCK_SIZE];
    
    static std::uint8_t                                     mCondenseLaneA[SOCCER_BLOCK_QUARTER];
    static std::uint8_t                                     mCondenseLaneB[SOCCER_BLOCK_QUARTER];
    static std::uint8_t                                     mCondenseLaneC[SOCCER_BLOCK_QUARTER];
    static std::uint8_t                                     mCondenseLaneD[SOCCER_BLOCK_QUARTER];
    
    static std::uint8_t                                     *mSources[16];
    
    static std::uint8_t                                     *mCross[4][16];
    static std::uint8_t                                     *mCrossPool[16][64];
    static std::size_t                                      mCrossPoolCount[16];
    static std::uint8_t                                     mCrossPermutations[16][64];
    
    static bool                                             mClaimed[SOCCER_EXPANDER_COUNT];
    
    static Vault                                            mVault;
    static RBPSchemeSeedData                                mSchemeSeedData;
    static RBPSchemeSeedData::ShiftWindowSeedIdentifier     mWindowSeedIdentifierList[RBPSchemeSeedData::kWindowSeedCount];
    static std::size_t                                      mWindowSeedIdentifierCount;
    static RBPSchemeCipherData                              mSchemeCipherData;
    static bool                                             mEncryptionReady;
    
    static std::uint8_t                                     *mShuffleMaterials[16];
    static TwistExpander                                    *mShuffleExpanders[SOCCER_EXPANDER_COUNT];
    static TwistWorkSpace                                   *mShuffleWorkSpaces[16];
    
    static EncryptionStrength                               mStrength;
    
    static void                                             Zero();
};

#ifndef SOCCER3_DISABLE_COMPAT_ALIAS
using Soccer3 = Soccer3Internal;
#endif

#endif /* Soccer3_hpp */
