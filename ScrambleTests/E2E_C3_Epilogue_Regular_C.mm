//
//  E2E_C3_Epilogue_Regular_C.m
//  ScrambleTests
//
//  Created by Icarus Clay on 12/12/26.
//

#import <XCTest/XCTest.h>
#include "Soccer3.hpp"
#include "WorkSpaceTools.hpp"
#include "LaneTool.hpp"
#include "Random.hpp"
#include "TwistMix64.hpp"
#include <iterator>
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

struct EpilogueCMaterials {
    std::vector<std::vector<std::uint8_t>> mMaterials;
};

bool IsEachBlockByteRich(const EpilogueCMaterials &pCapture) {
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

bool IsMostlyDifferent(const EpilogueCMaterials &pFirst, const EpilogueCMaterials &pSecond) {
    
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
                std::printf("Epilogue C material lanes %zu and %zu differ in %zu/%zu byte positions. Expected at least 92.5%%.\n",
                            aLaneA, aLaneB, aDifferent, aFirst.size());
                return false;
            }
        }
    }
    
    return true;
    
}

void CaptureMaterials(EpilogueCMaterials &pMaterials, EncryptionStrength pStrength) {
    std::size_t aLaneCount = ActiveLaneCount(pStrength);
    pMaterials.mMaterials.clear();
    for (std::size_t aLaneIndex=0; aLaneIndex<aLaneCount; aLaneIndex++) {
        const auto *aMaterial = Soccer3::mMaterials[aLaneIndex];
        pMaterials.mMaterials.emplace_back(aMaterial, aMaterial + SOCCER_BLOCK_SIZE);
    }
}

}

@interface E2E_C3_Epilogue_Regular_C : XCTestCase

@end

@implementation E2E_C3_Epilogue_Regular_C

- (void)test_EpilogueC_Material_Dist {
    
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
            
            EpilogueCMaterials aMaterials[4];
            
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
                    XCTFail(@"Epilogue C [%s] spin %c failed to seed.", aStrengthName, aSpin->mName);
                    return;
                }
                
                Soccer3::SeedEpilogue_Regular_A();
                Soccer3::SeedEpilogue_Regular_B();
                Soccer3::SeedEpilogue_Regular_C();
                

                CaptureMaterials(aMaterials[aSpinIndex], aStrength);
                
            }
            
            for (std::size_t aIndexA = 0U; aIndexA < std::size(aMaterials); aIndexA++) {
                
                const auto &aMatA = aMaterials[aIndexA];
                const int aSpinA = aSpinList[aIndexA].mName;
                
                if (!IsEachBlockByteRich(aMatA)) {
                    XCTFail(@"Epilogue C [%s] trial %zu spin %c must have byte richness of at least 512 in every material block.",
                            aStrengthName, aTrial, aSpinA);
                    return;
                }

                for (std::size_t aIndexB = aIndexA + 1U; aIndexB < std::size(aMaterials); aIndexB++) {
                    const auto &aMatB = aMaterials[aIndexB];
                    const int aSpinB = aSpinList[aIndexB].mName;
                    if (!IsMostlyDifferent(aMatA, aMatB)) {
                        XCTFail(@"Epilogue C [%s] trial %zu spins %c and %c must differ in at least 92.5%% of byte positions for every material pair across the two spins.",
                                aStrengthName, aTrial, aSpinA, aSpinB);
                        return;
                    }
                }
            }
            
        }
    }
    
}

@end
