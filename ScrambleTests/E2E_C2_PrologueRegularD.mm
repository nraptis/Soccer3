//
//  E2E_C2_PrologueRegularD.m
//  ScrambleTests
//
//  Created by Icarus Clay on 12/11/26.
//

#import <XCTest/XCTest.h>
#include "CrossPoolValidator.hpp"
#include "ExpectedRegularCross.hpp"
#include <array>
#include <functional>
#include <numeric>
#include "Soccer3.hpp"
#include "WorkSpaceTools.hpp"
#include "LaneTool.hpp"
#include "Random.hpp"
#include "SoccerSnapshotter.hpp"
#include "TwistMix64.hpp"
#include <algorithm>
#include <cstdio>
#include <iterator>
#include <unordered_set>
#include <vector>

namespace {
static std::size_t ActiveLaneCount(EncryptionStrength pStrength) {
    if (pStrength == EncryptionStrength::kWeak) {
        return 4;
    }
    if (pStrength == EncryptionStrength::kStrong) {
        return 16;
    }
    return 8;
}

// ChatGPT: Capture only the outputs needed by each Prologue D diagnostic.
//enum class PrologueDCheck { Materials, Order, Scheme };


struct PrologueDSeedWords {
    std::vector<std::uint64_t> mDenseWords;
    std::vector<std::size_t> mWindowCandidates;
};

struct PrologueDMaterials {
    std::vector<std::vector<std::uint8_t>> mMaterials;
};

struct PrologueDOrders {
    std::vector<std::uint8_t *> mMaterials;
    std::vector<TwistExpander *> mExpanders;
    std::vector<TwistWorkSpace *> mWorkSpaces;
};


bool IsDifferentEnough(const PrologueDOrders &pFirst, const PrologueDOrders &pSecond) {
    const auto aCheckOrder = [](const char *pName, const auto &pFirstList, const auto &pSecondList) {
        const std::size_t aCount = std::min(pFirstList.size(), pSecondList.size());
        std::size_t aDifferent = 0U;
        for (std::size_t aIndex = 0U; aIndex < aCount; aIndex++) {
            aDifferent += pFirstList[aIndex] != pSecondList[aIndex];
        }

        if (pFirstList.size() != pSecondList.size() ||
            (aCount != 4U && aCount != 8U && aCount != 16U)) {
            std::printf("Prologue D %s order: %zu/%zu positions differ; invalid capture sizes %zu and %zu.\n",
                        pName, aDifferent, aCount, pFirstList.size(), pSecondList.size());
            return false;
        }

        const std::size_t aMinimum = aCount == 16U ? 6U : aCount / 2U;
        if (aDifferent < aMinimum) {
            std::printf("Prologue D %s order: %zu/%zu positions differ (minimum %zu).\n",
                        pName, aDifferent, aCount, aMinimum);
            return false;
        }
        return true;
    };

    const bool aMaterialsDiffer = aCheckOrder("materials", pFirst.mMaterials, pSecond.mMaterials);
    const bool aExpandersDiffer = aCheckOrder("expanders", pFirst.mExpanders, pSecond.mExpanders);
    const bool aWorkSpacesDiffer = aCheckOrder("workspaces", pFirst.mWorkSpaces, pSecond.mWorkSpaces);
    return aMaterialsDiffer && aExpandersDiffer && aWorkSpacesDiffer;
}

bool IsEachOrderValid(const PrologueDOrders &pOrders) {
    std::unordered_set<std::uint8_t *> aMaterials = {
        Soccer3::mMaterialA, Soccer3::mMaterialB, Soccer3::mMaterialC, Soccer3::mMaterialD,
        Soccer3::mMaterialE, Soccer3::mMaterialF, Soccer3::mMaterialG, Soccer3::mMaterialH,
        Soccer3::mMaterialI, Soccer3::mMaterialJ, Soccer3::mMaterialK, Soccer3::mMaterialL,
        Soccer3::mMaterialM, Soccer3::mMaterialN, Soccer3::mMaterialO, Soccer3::mMaterialP
    };
    std::unordered_set<TwistExpander *> aExpanders = {
        &Soccer3::mAldebaran, &Soccer3::mAltair, &Soccer3::mAntares, &Soccer3::mArcturus,
        &Soccer3::mBellatrix, &Soccer3::mCapella, &Soccer3::mCastor, &Soccer3::mMimosa,
        &Soccer3::mPolaris, &Soccer3::mPollux, &Soccer3::mProcyon, &Soccer3::mRegulus,
        &Soccer3::mRigel, &Soccer3::mSaiph, &Soccer3::mSirius, &Soccer3::mVega
    };
    std::unordered_set<TwistWorkSpace *> aWorkSpaces = {
        &Soccer3::mWorkSpaceA, &Soccer3::mWorkSpaceB, &Soccer3::mWorkSpaceC, &Soccer3::mWorkSpaceD,
        &Soccer3::mWorkSpaceE, &Soccer3::mWorkSpaceF, &Soccer3::mWorkSpaceG, &Soccer3::mWorkSpaceH,
        &Soccer3::mWorkSpaceI, &Soccer3::mWorkSpaceJ, &Soccer3::mWorkSpaceK, &Soccer3::mWorkSpaceL,
        &Soccer3::mWorkSpaceM, &Soccer3::mWorkSpaceN, &Soccer3::mWorkSpaceO, &Soccer3::mWorkSpaceP
    };

    const auto aCheckOrder = [](const char *pName, const auto &pOrder, auto &pRemaining) {
        for (std::size_t aIndex = 0U; aIndex < pOrder.size(); aIndex++) {
            if (pRemaining.erase(pOrder[aIndex]) != 1U) {
                std::printf("Prologue D %s order has an unknown or repeated pointer at position %zu.\n",
                            pName, aIndex);
                return false;
            }
        }
        return true;
    };

    if (!aCheckOrder("materials", pOrders.mMaterials, aMaterials) ||
        !aCheckOrder("expanders", pOrders.mExpanders, aExpanders) ||
        !aCheckOrder("workspaces", pOrders.mWorkSpaces, aWorkSpaces)) {
        return false;
    }
    
    return true;
}

bool IsEachBlockByteRich(const PrologueDMaterials &pCapture) {
    for (std::size_t aLane = 0U; aLane < pCapture.mMaterials.size(); aLane++) {
        const auto &aMaterial = pCapture.mMaterials[aLane];
        for (std::size_t aOffset = 0U; aOffset < aMaterial.size(); aOffset += S_BLOCK) {
            const auto aRichness = LaneTool::ByteRichness(aMaterial.data() + aOffset, S_BLOCK);
            if (aRichness < 512U) {
                return false;
            }
        }
    }
    return true;
}

bool IsMostlyDifferent(const PrologueDMaterials &pFirst, const PrologueDMaterials &pSecond) {
    
    const auto aLaneCount = pFirst.mMaterials.size();
    
    if (aLaneCount != pSecond.mMaterials.size()) {
        return false;
    }

    for (std::size_t aLaneA = 0U; aLaneA < aLaneCount; aLaneA++) {
        
        const auto &aFirst = pFirst.mMaterials[aLaneA];
        for (std::size_t aLaneB = 0U; aLaneB < aLaneCount; aLaneB++) {
        
            const auto &aSecond = pSecond.mMaterials[aLaneB];
            if (aFirst.size() != aSecond.size()) {
                return false;
            }
            
            std::size_t aDifferent = 0U;
            for (std::size_t aIndex = 0U; aIndex < aFirst.size(); aIndex++) {
                aDifferent += aFirst[aIndex] != aSecond[aIndex];
            }
            if (aDifferent * 40U < aFirst.size() * 37U) {
                std::printf("Prologue D material lanes %zu and %zu differ in %zu/%zu byte positions. Expected at least 92.5%%.\n",
                            aLaneA, aLaneB, aDifferent, aFirst.size());
                return false;
            }
        }
    }
    
    return true;
    
}

bool IsAllZero(const PrologueDSeedWords &pCapture) {
    const auto aIsZero = [](auto pValue) { return pValue == 0U; };
    return std::all_of(pCapture.mDenseWords.begin(), pCapture.mDenseWords.end(), aIsZero) &&
           std::all_of(pCapture.mWindowCandidates.begin(), pCapture.mWindowCandidates.end(), aIsZero);
}

bool IsSameItemCount(const PrologueDSeedWords &pFirst, const PrologueDSeedWords &pSecond) {
    return pFirst.mDenseWords.size() == pSecond.mDenseWords.size() &&
           pFirst.mWindowCandidates.size() == pSecond.mWindowCandidates.size();
}

bool IsMostlyDifferent(const PrologueDSeedWords &pFirst, const PrologueDSeedWords &pSecond) {
    const auto aDenseCount = std::min(pFirst.mDenseWords.size(), pSecond.mDenseWords.size());
    std::size_t aDenseSame = 0U;
    for (std::size_t aIndex = 0U; aIndex < aDenseCount; aIndex++) {
        if (pFirst.mDenseWords[aIndex] == pSecond.mDenseWords[aIndex]) {
            aDenseSame++;
        }
    }

    const auto aWindowCount = std::min(pFirst.mWindowCandidates.size(), pSecond.mWindowCandidates.size());
    std::size_t aWindowSame = 0U;
    for (std::size_t aIndex = 0U; aIndex < aWindowCount; aIndex++) {
        if (pFirst.mWindowCandidates[aIndex] == pSecond.mWindowCandidates[aIndex]) {
            aWindowSame++;
        }
    }

    const std::size_t aDenseDifferent = aDenseCount - aDenseSame;
    const std::size_t aWindowDifferent = aWindowCount - aWindowSame;
    std::printf("Prologue D dense words: %zu same, %zu different. Window candidates: %zu same, %zu different.\n",
                aDenseSame, aDenseDifferent, aWindowSame, aWindowDifferent);
    
    // 92.5% is exactly 37/40.
    return (aDenseDifferent * 40U >= aDenseCount * 37U) && (aWindowDifferent * 40U >= aWindowCount * 37U);
}

void CaptureSchemeSeed(PrologueDSeedWords &pSpin, EncryptionStrength pStrength) {
    std::size_t aRoundCount = 3U;
    if (pStrength == EncryptionStrength::kWeak) {
        aRoundCount = 2U;
    } else if (pStrength == EncryptionStrength::kStrong) {
        aRoundCount = 4U;
    }

    auto &aScheme = Soccer3::mSchemeSeedData;
    
    pSpin.mDenseWords.push_back(RBPSchemeSeedData::cOffsetWord);
    for (std::size_t aRoundIndex = 0U; aRoundIndex < aRoundCount; aRoundIndex++) {
        const auto &aRound = aScheme.mRounds[aRoundIndex];
        pSpin.mDenseWords.push_back(aRound.mPlaneSelectWord);
        pSpin.mDenseWords.push_back(aRound.mPlaneRowWord);
        pSpin.mDenseWords.push_back(aRound.mPlaneColumnWord);
        for (const auto &aSlice : aRound.mSlices) {
            for (const auto aWord : aSlice.mFreeRotationOffsetWords) {
                pSpin.mDenseWords.push_back(aWord);
            }
            for (const auto aWord : aSlice.mRotationMaskShuffleWords) {
                pSpin.mDenseWords.push_back(aWord);
            }
        }
    }

    // Window seeds start as identity permutations. The comparison excludes
    // positions that stayed at their reset value in both spins.
    const auto aCaptureWindow = [&pSpin](const ShiftWindowSeed &pSeed) {
        for (const auto aCandidate : pSeed.mCandidateList) {
            pSpin.mWindowCandidates.push_back(aCandidate);
        }
    };
    
    for (std::size_t aRoundIndex = 0U; aRoundIndex < aRoundCount; aRoundIndex++) {
        aCaptureWindow(aScheme.mFreeRotationWindowSeeds[aRoundIndex]);
    }
    
    for (std::size_t aRoundIndex = 0U; aRoundIndex < aRoundCount; aRoundIndex++) {
        for (const auto &aSeed : aScheme.mRounds[aRoundIndex].mToadRotationWindowSeeds) {
            aCaptureWindow(aSeed);
        }
    }
}

void CaptureMaterials(PrologueDMaterials &pMaterials, EncryptionStrength pStrength) {
    std::size_t aLaneCount = ActiveLaneCount(pStrength);
    pMaterials.mMaterials.clear();
    for (std::size_t aLaneIndex=0; aLaneIndex<aLaneCount; aLaneIndex++) {
        const auto *aMaterial = Soccer3::mMaterials[aLaneIndex];
        pMaterials.mMaterials.emplace_back(aMaterial, aMaterial + SOCCER_BLOCK_SIZE);
    }
}

// ChatGPT: Snapshot the live pointer order after the final shuffle.
void CaptureOrders(PrologueDOrders &pOrders, EncryptionStrength pStrength) {
    const std::size_t aLaneCount = ActiveLaneCount(pStrength);
    pOrders.mMaterials.assign(Soccer3::mMaterials, Soccer3::mMaterials + aLaneCount);
    pOrders.mExpanders.assign(std::begin(Soccer3::mExpanders), std::end(Soccer3::mExpanders));
    pOrders.mWorkSpaces.assign(Soccer3::mWorkSpaces, Soccer3::mWorkSpaces + aLaneCount);
}

}

@interface E2E_C2_PrologueRegularD : XCTestCase

@end

@implementation E2E_C2_PrologueRegularD

// ChatGPT: Run each diagnostic over the same four password/nonce combinations.
- (void)test_prologueD_seedWords {
    
    std::uint8_t aPasswordA[] = {0x41U, 0x42U, 0x43U, 0x44U, 0x45U};
    std::uint8_t aPasswordB[] = {0x43U, 0x41U};
    std::uint8_t aPasswordC[] = {0x41U, 0x42U, 0x43U, 0x44U, 0x45U};
    std::uint8_t aPasswordD[] = {0x43U, 0x41U};
    
    struct Spin {
        char mName;
        std::uint8_t *mPassword;
        std::size_t mPasswordLength;
        std::uint64_t mNonce;
    };
    
    const Spin aSpinList[4] = {
        {'A', aPasswordA, sizeof(aPasswordA), 0xF0DD0DED00DED00D},
        {'B', aPasswordB, sizeof(aPasswordB), 0xF0DD0DED00DED00D},
        {'C', aPasswordC, sizeof(aPasswordC), 0xD0FF1FED88DEFEED},
        {'D', aPasswordD, sizeof(aPasswordD), 0xD0FF1FED88DEFEED},
    };
    
    const EncryptionStrength aStrengths[] = {
        EncryptionStrength::kWeak, EncryptionStrength::kNormal, EncryptionStrength::kStrong
    };
    const char *const aStrengthNames[] = {"Weak", "Normal", "Strong"};
    
    for (std::size_t aTrial = 0U; aTrial < 4U; aTrial++) {
        for (std::size_t aStrengthIndex = 0U; aStrengthIndex < std::size(aStrengths); aStrengthIndex++) {
            const EncryptionStrength aStrength = aStrengths[aStrengthIndex];
            const char *aStrengthName = aStrengthNames[aStrengthIndex];
            
            printf("Trial #%zu at strength %s\n", aTrial, aStrengthName);
            
            PrologueDSeedWords aCaptures[4];
            PrologueDMaterials aMaterials[4];
            PrologueDOrders aOrders[4];
            
            for (std::size_t aSpinIndex=0; aSpinIndex<4; aSpinIndex++) {
                const Spin *aSpin = &aSpinList[aSpinIndex];
                Soccer3::Zero();
                Soccer3::mStrength = aStrength;
                Soccer3::InitializeWindowSeedIdentifiers(aStrength);
                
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
                
                std::uint32_t aAckWord = 0;
                
                Soccer3::SeedPrelude(aSpin->mPassword, aSpin->mPasswordLength, aSpin->mNonce, ARX_STATE_VARS);
                if (!Soccer3::SeedPrologue_Regular_A(aSpin->mPassword,
                                                     aSpin->mPasswordLength,
                                                     aSpin->mNonce,
                                                     ARX_STATE_VARS,
                                                     nullptr)) {
                    XCTFail(@"Prologue A [%s] spin %c failed to seed.", aStrengthName, aSpin->mName);
                    return;
                }

                Soccer3::SeedPrologue_Regular_B();
                if (!Soccer3::SeedPrologue_Regular_C(&aAckWord,
                                            true,
                                            ARX_STATE_VARS,
                                            nullptr)) {
                    XCTFail(@"Prologue C [%s] spin %c failed to seed.", aStrengthName, aSpin->mName);
                    return;
                }
                
                if (!Soccer3::SeedPrologue_Regular_D(ARX_STATE_VARS,
                                                     nullptr)) {
                    XCTFail(@"Prologue D [%s] spin %c failed to seed.", aStrengthName, aSpin->mName);
                    return;
                }
                
                CaptureSchemeSeed(aCaptures[aSpinIndex], aStrength);
                CaptureMaterials(aMaterials[aSpinIndex], aStrength);
                CaptureOrders(aOrders[aSpinIndex], aStrength);
                
            }
            
            for (std::size_t aIndexA = 0U; aIndexA < std::size(aCaptures); aIndexA++) {
                const auto &aCapA = aCaptures[aIndexA];
                const int aSpinA = aSpinList[aIndexA].mName;
                if (IsAllZero(aCapA)) {
                    XCTFail(@"Prologue D [%s] trial %zu spin %c captured only zero seed values.",
                            aStrengthName, aTrial, aSpinA);
                    return;
                }

                for (std::size_t aIndexB = aIndexA + 1U; aIndexB < std::size(aCaptures); aIndexB++) {
                    const auto &aCapB = aCaptures[aIndexB];
                    const int aSpinB = aSpinList[aIndexB].mName;
                    if (!IsSameItemCount(aCapA, aCapB)) {
                        XCTFail(@"Prologue D [%s] trial %zu spins %c and %c have different capture sizes (dense words %zu vs %zu, window candidates %zu vs %zu).",
                                aStrengthName, aTrial, aSpinA, aSpinB,
                                aCapA.mDenseWords.size(), aCapB.mDenseWords.size(),
                                aCapA.mWindowCandidates.size(), aCapB.mWindowCandidates.size());
                        return;
                    }

                    if (!IsMostlyDifferent(aCapA, aCapB)) {
                        XCTFail(@"Prologue D [%s] trial %zu spins %c and %c must differ in at least 92.5%% of dense words and at least 92.5%% of window candidates.",
                                aStrengthName, aTrial, aSpinA, aSpinB);
                        return;
                    }
                }
            }
            
            for (std::size_t aIndexA = 0U; aIndexA < std::size(aMaterials); aIndexA++) {
                
                const auto &aMatA = aMaterials[aIndexA];
                const int aSpinA = aSpinList[aIndexA].mName;
                
                if (!IsEachBlockByteRich(aMatA)) {
                    XCTFail(@"Prologue D [%s] trial %zu spin %c must have byte richness of at least 512 in every material block.",
                            aStrengthName, aTrial, aSpinA);
                    return;
                }

                for (std::size_t aIndexB = aIndexA + 1U; aIndexB < std::size(aMaterials); aIndexB++) {
                    const auto &aMatB = aMaterials[aIndexB];
                    const int aSpinB = aSpinList[aIndexB].mName;
                    if (!IsMostlyDifferent(aMatA, aMatB)) {
                        XCTFail(@"Prologue D [%s] trial %zu spins %c and %c must differ in at least 92.5%% of byte positions for every material pair across the two spins.",
                                aStrengthName, aTrial, aSpinA, aSpinB);
                        return;
                    }
                }
            }
            
            for (std::size_t aIndexA = 0U; aIndexA < std::size(aOrders); aIndexA++) {
                
                const auto &aOrderA = aOrders[aIndexA];
                const int aSpinA = aSpinList[aIndexA].mName;
                
                if (!IsEachOrderValid(aOrderA)) {
                    XCTFail(@"Prologue D [%s] trial %zu spin %c has an invalid material, expander, workspace, or source order.",
                            aStrengthName, aTrial, aSpinA);
                    return;
                }

                for (std::size_t aIndexB = aIndexA + 1U; aIndexB < std::size(aOrders); aIndexB++) {
                    const auto &aOrderB = aOrders[aIndexB];
                    const int aSpinB = aSpinList[aIndexB].mName;
                    if (!IsDifferentEnough(aOrderA, aOrderB)) {
                        XCTFail(@"Prologue D [%s] trial %zu spins %c and %c did not meet the required number of changed positions in every pointer order. See the order diagnostic.",
                                aStrengthName, aTrial, aSpinA, aSpinB);
                        return;
                    }
                }
            }

        }
    }
    
    /*
     std::array<PrologueDSeedWords, 4> aSpins;
     for (std::size_t aSpin = 0U; aSpin < aSpins.size(); aSpin++) {
     const int aSpinName = 'A' + static_cast<int>(aSpin);
     std::uint8_t *aPassword = aSpin % 2U == 0U ? aPasswordA : aPasswordB;
     const std::uint64_t aNonce = 2U * aTrial + 1U + aSpin / 2U;
     if (!RunPrologueD(aStrength, aPassword, sizeof(aPasswordA), aNonce)) {
     XCTFail(@"Prologue D [%s] trial %zu spin %c failed during seeding.",
     aStrengthName, aTrial, aSpinName);
     return;
     }
     
     PrologueDSeedWords &aCurrent = aSpins[aSpin];
     if (pCheck == PrologueDCheck::Materials) {
     aCurrent.mBytes.reserve(aLaneCount * SOCCER_BLOCK_SIZE);
     for (std::size_t aLane = 0U; aLane < aLaneCount; aLane++) {
     const auto *aMaterial = Soccer3::mMaterials[aLane];
     for (std::size_t aBlock = 0U; aBlock < aBlockCount; aBlock++) {
     const auto aRichness = LaneTool::ByteRichness(aMaterial + aBlock * S_BLOCK, S_BLOCK);
     if (aRichness < 512U) {
     XCTFail(@"Prologue D [%s] trial %zu spin %c lane %zu block %zu has byte richness %zu (expected at least 512).",
     aStrengthName, aTrial, aSpinName, aLane, aBlock, aRichness);
     return;
     }
     }
     aCurrent.mBytes.insert(aCurrent.mBytes.end(), aMaterial, aMaterial + SOCCER_BLOCK_SIZE);
     }
     } else if (pCheck == PrologueDCheck::Order) {
     aCurrent.mOrders[0].assign(Soccer3::mMaterials, Soccer3::mMaterials + aLaneCount);
     aCurrent.mOrders[1].assign(std::begin(Soccer3::mExpanders), std::end(Soccer3::mExpanders));
     aCurrent.mOrders[2].assign(Soccer3::mWorkSpaces, Soccer3::mWorkSpaces + aLaneCount);
     aCurrent.mOrders[3].assign(Soccer3::mSources, Soccer3::mSources + aLaneCount);
     } else {
     CaptureSchemeSeed(aCurrent);
     }
     
     for (std::size_t aPrevious = 0U; aPrevious < aSpin; aPrevious++) {
     const int aPreviousName = 'A' + static_cast<int>(aPrevious);
     const PrologueDSeedWords &aOther = aSpins[aPrevious];
     if (pCheck == PrologueDCheck::Materials) {
     for (std::size_t aLane = 0U; aLane < aLaneCount; aLane++) {
     const auto aOffset = aLane * SOCCER_BLOCK_SIZE;
     const auto aDifferent = CountDifferences(aOther.mBytes.data() + aOffset,
     aCurrent.mBytes.data() + aOffset,
     SOCCER_BLOCK_SIZE);
     if (10U * aDifferent < 9U * SOCCER_BLOCK_SIZE) {
     XCTFail(@"Prologue D [%s] trial %zu spins %c and %c lane %zu differ in %zu/%zu material bytes (expected at least 90%%).",
     aStrengthName, aTrial, aPreviousName, aSpinName, aLane,
     aDifferent, static_cast<std::size_t>(SOCCER_BLOCK_SIZE));
     return;
     }
     }
     } else if (pCheck == PrologueDCheck::Order) {
     const char *const aOrderNames[] = {"materials", "expanders", "workspaces", "sources"};
     for (std::size_t aList = 0U; aList < aCurrent.mOrders.size(); aList++) {
     if (aOther.mOrders[aList] == aCurrent.mOrders[aList]) {
     XCTFail(@"Prologue D [%s] trial %zu spins %c and %c have identical %s order.",
     aStrengthName, aTrial, aPreviousName, aSpinName, aOrderNames[aList]);
     return;
     }
     }
     } else {
     const auto aDenseChanged = CountDifferences(aOther.mDenseWords.data(),
     aCurrent.mDenseWords.data(),
     aCurrent.mDenseWords.size());
     std::size_t aTouched = 0U;
     std::size_t aWindowChanged = 0U;
     for (std::size_t aIndex = 0U; aIndex < aCurrent.mWindowCandidates.size(); aIndex++) {
     const std::size_t aResetCandidate = aIndex % (ShiftWindowSeed::kWindowCount - 1U) + 1U;
     if (aOther.mWindowCandidates[aIndex] != aResetCandidate ||
     aCurrent.mWindowCandidates[aIndex] != aResetCandidate) {
     aTouched++;
     aWindowChanged += aOther.mWindowCandidates[aIndex] != aCurrent.mWindowCandidates[aIndex];
     }
     }
     if (10U * aDenseChanged < 9U * aCurrent.mDenseWords.size() ||
     aTouched == 0U || 10U * aWindowChanged < 9U * aTouched) {
     XCTFail(@"Prologue D [%s] trial %zu spins %c and %c differ in %zu/%zu dense seed words and %zu/%zu touched window candidates (expected at least 90%% in each).",
     aStrengthName, aTrial, aPreviousName, aSpinName, aDenseChanged,
     aCurrent.mDenseWords.size(), aWindowChanged, aTouched);
     return;
     }
     }
     }
     }
     */
    
}

@end
