//
//  E2E_C3_Epilogue_Regular_A.m
//  ScrambleTests
//
//  Created by Icarus Clay on 12/12/26.
//

#import <XCTest/XCTest.h>
#include "Soccer3.hpp"
#include "WorkSpaceTools.hpp"
#include "Random.hpp"
#include "ShuffleLayout2.hpp"
#include "SoccerFolding.hpp"
#include "LaneTool.hpp"

#include <vector>

#define STEP_STRONG 4096
#define STEP_NORMAL 2048
#define STEP_WEAK 1024

/*
// ~66 minutes
#define STEP_STRONG 128
#define STEP_NORMAL 64
#define STEP_WEAK 32
*/

namespace {
// FillBytes writes the material lanes in 64-bit words.
alignas(std::uint64_t) static std::uint8_t aLaneA[SOCCER_BLOCK_SIZE];
alignas(std::uint64_t) static std::uint8_t aLaneB[SOCCER_BLOCK_SIZE];
alignas(std::uint64_t) static std::uint8_t aLaneC[SOCCER_BLOCK_SIZE];
alignas(std::uint64_t) static std::uint8_t aLaneD[SOCCER_BLOCK_SIZE];
alignas(std::uint64_t) static std::uint8_t aLaneE[SOCCER_BLOCK_SIZE];
alignas(std::uint64_t) static std::uint8_t aLaneF[SOCCER_BLOCK_SIZE];
alignas(std::uint64_t) static std::uint8_t aLaneG[SOCCER_BLOCK_SIZE];
alignas(std::uint64_t) static std::uint8_t aLaneH[SOCCER_BLOCK_SIZE];
alignas(std::uint64_t) static std::uint8_t aLaneI[SOCCER_BLOCK_SIZE];
alignas(std::uint64_t) static std::uint8_t aLaneJ[SOCCER_BLOCK_SIZE];
alignas(std::uint64_t) static std::uint8_t aLaneK[SOCCER_BLOCK_SIZE];
alignas(std::uint64_t) static std::uint8_t aLaneL[SOCCER_BLOCK_SIZE];
alignas(std::uint64_t) static std::uint8_t aLaneM[SOCCER_BLOCK_SIZE];
alignas(std::uint64_t) static std::uint8_t aLaneN[SOCCER_BLOCK_SIZE];
alignas(std::uint64_t) static std::uint8_t aLaneO[SOCCER_BLOCK_SIZE];
alignas(std::uint64_t) static std::uint8_t aLaneP[SOCCER_BLOCK_SIZE];

bool IsEachBlockByteRich(const std::uint8_t *pArray) {
    
    //
    for (std::size_t aOffset = 0U; aOffset < 65536U; aOffset += S_BLOCK) {
        const auto aRichness = LaneTool::ByteRichness(&(pArray[aOffset]), S_BLOCK);
        if (aRichness < 512U) {
            return false;
        }
    }
    return true;
}

};

@interface E2E_C3_Epilogue_Regular_A : XCTestCase

@end

@implementation E2E_C3_Epilogue_Regular_A

template <std::size_t SizeA, std::size_t SizeB>
bool LanesAreSame(const std::uint8_t (&pLaneAA)[SizeA], const std::uint8_t (&pLaneAB)[SizeA],
                  const std::uint8_t (&pLaneAC)[SizeA], const std::uint8_t (&pLaneAD)[SizeA],
                  const std::uint8_t (&pLaneBA)[SizeB], const std::uint8_t (&pLaneBB)[SizeB],
                  const std::uint8_t (&pLaneBC)[SizeB], const std::uint8_t (&pLaneBD)[SizeB]) {
    return memcmp(pLaneAA, pLaneBA, 65536U) == 0 &&
           memcmp(pLaneAB, pLaneBB, 65536U) == 0 &&
           memcmp(pLaneAC, pLaneBC, 65536U) == 0 &&
           memcmp(pLaneAD, pLaneBD, 65536U) == 0;
}

template <std::size_t SizeA, std::size_t SizeB>
bool LanesAreDifferent(const std::uint8_t (&pLaneAA)[SizeA], const std::uint8_t (&pLaneAB)[SizeA],
                       const std::uint8_t (&pLaneAC)[SizeA], const std::uint8_t (&pLaneAD)[SizeA],
                       const std::uint8_t (&pLaneBA)[SizeB], const std::uint8_t (&pLaneBB)[SizeB],
                       const std::uint8_t (&pLaneBC)[SizeB], const std::uint8_t (&pLaneBD)[SizeB]) {
    return !LanesAreSame(pLaneAA, pLaneAB, pLaneAC, pLaneAD,
                         pLaneBA, pLaneBB, pLaneBC, pLaneBD);
}

- (void)test_EpilogueA_Stage3_Outer_4 {
    
    Soccer3::Zero();
    
    std::uint8_t aFoldedOriginalA[65536U];
    std::uint8_t aFoldedOriginalB[65536U];
    std::uint8_t aFoldedOriginalC[65536U];
    std::uint8_t aFoldedOriginalD[65536U];
    
    std::vector<std::uint8_t *> aOriginalLanes;
    std::vector<std::uint8_t *> aMaterialLanes;
    
    aOriginalLanes.push_back(aLaneA); aOriginalLanes.push_back(aLaneB);
    aOriginalLanes.push_back(aLaneC); aOriginalLanes.push_back(aLaneD);
    
    aMaterialLanes.push_back(Soccer3::mMaterials[0]); aMaterialLanes.push_back(Soccer3::mMaterials[1]);
    aMaterialLanes.push_back(Soccer3::mMaterials[2]); aMaterialLanes.push_back(Soccer3::mMaterials[3]);
    
    for (std::size_t aLaneIndex=0;
         aLaneIndex<aOriginalLanes.size();
         aLaneIndex++) {

        WorkSpaceTools::FillBytes(aOriginalLanes[aLaneIndex], SOCCER_BLOCK_SIZE);
        memcpy(aMaterialLanes[aLaneIndex], aOriginalLanes[aLaneIndex], SOCCER_BLOCK_SIZE);

    }

    SoccerFolding::Collapse_Stage2_4(Soccer3::mMaterials[0], Soccer3::mMaterials[1], Soccer3::mMaterials[2], Soccer3::mMaterials[3],
                                     Soccer3::mCondenseLaneA, Soccer3::mCondenseLaneB, Soccer3::mCondenseLaneC, Soccer3::mCondenseLaneD);

    SoccerFolding::Collapse_Stage1_4(Soccer3::mCondenseLaneA, Soccer3::mCondenseLaneB, Soccer3::mCondenseLaneC, Soccer3::mCondenseLaneD,
                                     Soccer3::mCollapseLaneA, Soccer3::mCollapseLaneB, Soccer3::mCollapseLaneC, Soccer3::mCollapseLaneD);

    memcpy(aFoldedOriginalA, Soccer3::mCollapseLaneA, 65536U);
    memcpy(aFoldedOriginalB, Soccer3::mCollapseLaneB, 65536U);
    memcpy(aFoldedOriginalC, Soccer3::mCollapseLaneC, 65536U);
    memcpy(aFoldedOriginalD, Soccer3::mCollapseLaneD, 65536U);
    
    if (!IsEachBlockByteRich(Soccer3::mCollapseLaneA)) {
        XCTFail(@"Epilogue A [Weak, 4 lanes] found a baseline block with byte richness below 512 in mCollapseLaneA.");
        return;
    }
    if (!IsEachBlockByteRich(Soccer3::mCollapseLaneB)) {
        XCTFail(@"Epilogue A [Weak, 4 lanes] found a baseline block with byte richness below 512 in mCollapseLaneB.");
        return;
    }
    if (!IsEachBlockByteRich(Soccer3::mCollapseLaneC)) {
        XCTFail(@"Epilogue A [Weak, 4 lanes] found a baseline block with byte richness below 512 in mCollapseLaneC.");
        return;
    }
    if (!IsEachBlockByteRich(Soccer3::mCollapseLaneD)) {
        XCTFail(@"Epilogue A [Weak, 4 lanes] found a baseline block with byte richness below 512 in mCollapseLaneD.");
        return;
    }

    for (std::size_t aLaneIndex=0; aLaneIndex<aOriginalLanes.size(); aLaneIndex++) {

        printf("(Outer_4) Executing Lane Test on Lane Index %zu\n", aLaneIndex);
        
        for (std::size_t aByteIndex=0; aByteIndex<SOCCER_BLOCK_SIZE; aByteIndex+=STEP_WEAK) {

            // Take the original value.
            aMaterialLanes[aLaneIndex][aByteIndex] = aOriginalLanes[aLaneIndex][aByteIndex];

            // Execute the fold, we should end up with the same original value in mRandom.
            SoccerFolding::Collapse_Stage2_4(Soccer3::mMaterials[0], Soccer3::mMaterials[1], Soccer3::mMaterials[2], Soccer3::mMaterials[3],
                                             Soccer3::mCondenseLaneA, Soccer3::mCondenseLaneB, Soccer3::mCondenseLaneC, Soccer3::mCondenseLaneD);

            SoccerFolding::Collapse_Stage1_4(Soccer3::mCondenseLaneA, Soccer3::mCondenseLaneB, Soccer3::mCondenseLaneC, Soccer3::mCondenseLaneD,
                                             Soccer3::mCollapseLaneA, Soccer3::mCollapseLaneB, Soccer3::mCollapseLaneC, Soccer3::mCollapseLaneD);

            if (!LanesAreSame(Soccer3::mCollapseLaneA, Soccer3::mCollapseLaneB, Soccer3::mCollapseLaneC, Soccer3::mCollapseLaneD,
                              aFoldedOriginalA, aFoldedOriginalB, aFoldedOriginalC, aFoldedOriginalD)) {
                XCTFail(@"Epilogue A [Weak, 4 lanes] failed to reproduce the baseline before varying material lane %zu, "
                        "byte %zu (original 0x%02X). At least one of the four 64 KiB collapse outputs changed.",
                        aLaneIndex, aByteIndex, static_cast<unsigned>(aOriginalLanes[aLaneIndex][aByteIndex]));
                return;
            }

            bool aByteHasInfluence = false;
            for (std::size_t aValue=0;aValue<256;aValue++) {
                aMaterialLanes[aLaneIndex][aByteIndex] = static_cast<uint8>(aValue);

                SoccerFolding::Collapse_Stage2_4(Soccer3::mMaterials[0], Soccer3::mMaterials[1], Soccer3::mMaterials[2], Soccer3::mMaterials[3],
                                                 Soccer3::mCondenseLaneA, Soccer3::mCondenseLaneB, Soccer3::mCondenseLaneC, Soccer3::mCondenseLaneD);

                SoccerFolding::Collapse_Stage1_4(Soccer3::mCondenseLaneA, Soccer3::mCondenseLaneB, Soccer3::mCondenseLaneC, Soccer3::mCondenseLaneD,
                                                 Soccer3::mCollapseLaneA, Soccer3::mCollapseLaneB, Soccer3::mCollapseLaneC, Soccer3::mCollapseLaneD);

                if (LanesAreDifferent(Soccer3::mCollapseLaneA, Soccer3::mCollapseLaneB, Soccer3::mCollapseLaneC, Soccer3::mCollapseLaneD,
                                      aFoldedOriginalA, aFoldedOriginalB, aFoldedOriginalC, aFoldedOriginalD)) {
                    aByteHasInfluence = true;
                    break;
                }
                
            }
            
            if (!aByteHasInfluence) {
                XCTFail(@"Epilogue A [Weak, 4 lanes] found no influence from material lane %zu, byte %zu (original 0x%02X). "
                        "All 256 byte values produced the same four 64 KiB collapse outputs as the baseline.",
                        aLaneIndex, aByteIndex, static_cast<unsigned>(aOriginalLanes[aLaneIndex][aByteIndex]));
                return;
            }

            aMaterialLanes[aLaneIndex][aByteIndex] = aOriginalLanes[aLaneIndex][aByteIndex];

        }
    }
}

- (void)test_EpilogueA_Stage3_Outer_8 {
    
    Soccer3::Zero();
    
    std::uint8_t aFoldedOriginalA[65536U];
    std::uint8_t aFoldedOriginalB[65536U];
    std::uint8_t aFoldedOriginalC[65536U];
    std::uint8_t aFoldedOriginalD[65536U];
    
    std::vector<std::uint8_t *> aOriginalLanes;
    std::vector<std::uint8_t *> aMaterialLanes;
    
    aOriginalLanes.push_back(aLaneA); aOriginalLanes.push_back(aLaneB);
    aOriginalLanes.push_back(aLaneC); aOriginalLanes.push_back(aLaneD);
    
    aOriginalLanes.push_back(aLaneE); aOriginalLanes.push_back(aLaneF);
    aOriginalLanes.push_back(aLaneG); aOriginalLanes.push_back(aLaneH);
    
    aMaterialLanes.push_back(Soccer3::mMaterials[0]); aMaterialLanes.push_back(Soccer3::mMaterials[1]);
    aMaterialLanes.push_back(Soccer3::mMaterials[2]); aMaterialLanes.push_back(Soccer3::mMaterials[3]);
    
    aMaterialLanes.push_back(Soccer3::mMaterials[4]); aMaterialLanes.push_back(Soccer3::mMaterials[5]);
    aMaterialLanes.push_back(Soccer3::mMaterials[6]); aMaterialLanes.push_back(Soccer3::mMaterials[7]);
    
    for (std::size_t aLaneIndex=0;
         aLaneIndex<aOriginalLanes.size();
         aLaneIndex++) {

        WorkSpaceTools::FillBytes(aOriginalLanes[aLaneIndex], SOCCER_BLOCK_SIZE);
        memcpy(aMaterialLanes[aLaneIndex], aOriginalLanes[aLaneIndex], SOCCER_BLOCK_SIZE);

    }

    SoccerFolding::Collapse_Stage3_Outer_8(Soccer3::mMaterials[0], Soccer3::mMaterials[1], Soccer3::mMaterials[2], Soccer3::mMaterials[3],
                                           Soccer3::mMaterials[4], Soccer3::mMaterials[5], Soccer3::mMaterials[6], Soccer3::mMaterials[7],
                                           Soccer3::mCollapseLaneA, Soccer3::mCollapseLaneB, Soccer3::mCollapseLaneC, Soccer3::mCollapseLaneD);

    SoccerFolding::Collapse_Stage2_4(Soccer3::mCollapseLaneA, Soccer3::mCollapseLaneB, Soccer3::mCollapseLaneC, Soccer3::mCollapseLaneD,
                                     Soccer3::mCondenseLaneA, Soccer3::mCondenseLaneB, Soccer3::mCondenseLaneC, Soccer3::mCondenseLaneD);

    SoccerFolding::Collapse_Stage1_4(Soccer3::mCondenseLaneA, Soccer3::mCondenseLaneB, Soccer3::mCondenseLaneC, Soccer3::mCondenseLaneD,
                                     Soccer3::mCollapseLaneA, Soccer3::mCollapseLaneB, Soccer3::mCollapseLaneC, Soccer3::mCollapseLaneD);

    memcpy(aFoldedOriginalA, Soccer3::mCollapseLaneA, 65536U);
    memcpy(aFoldedOriginalB, Soccer3::mCollapseLaneB, 65536U);
    memcpy(aFoldedOriginalC, Soccer3::mCollapseLaneC, 65536U);
    memcpy(aFoldedOriginalD, Soccer3::mCollapseLaneD, 65536U);
    
    if (!IsEachBlockByteRich(Soccer3::mCollapseLaneA)) {
        XCTFail(@"Epilogue A [Weak, 4 lanes] found a baseline block with byte richness below 512 in mCollapseLaneA.");
        return;
    }
    if (!IsEachBlockByteRich(Soccer3::mCollapseLaneB)) {
        XCTFail(@"Epilogue A [Weak, 4 lanes] found a baseline block with byte richness below 512 in mCollapseLaneB.");
        return;
    }
    if (!IsEachBlockByteRich(Soccer3::mCollapseLaneC)) {
        XCTFail(@"Epilogue A [Weak, 4 lanes] found a baseline block with byte richness below 512 in mCollapseLaneC.");
        return;
    }
    if (!IsEachBlockByteRich(Soccer3::mCollapseLaneD)) {
        XCTFail(@"Epilogue A [Weak, 4 lanes] found a baseline block with byte richness below 512 in mCollapseLaneD.");
        return;
    }

    for (std::size_t aLaneIndex=0; aLaneIndex<aOriginalLanes.size(); aLaneIndex++) {

        printf("(Outer_8) Executing Lane Test on Lane Index %zu\n", aLaneIndex);
        
        for (std::size_t aByteIndex=0; aByteIndex<SOCCER_BLOCK_SIZE; aByteIndex+=STEP_NORMAL) {

            // Take the original value.
            aMaterialLanes[aLaneIndex][aByteIndex] = aOriginalLanes[aLaneIndex][aByteIndex];

            // Execute the fold, we should end up with the same original value in mRandom.
            SoccerFolding::Collapse_Stage3_Outer_8(Soccer3::mMaterials[0], Soccer3::mMaterials[1], Soccer3::mMaterials[2], Soccer3::mMaterials[3],
                                                   Soccer3::mMaterials[4], Soccer3::mMaterials[5], Soccer3::mMaterials[6], Soccer3::mMaterials[7],
                                                   Soccer3::mCollapseLaneA, Soccer3::mCollapseLaneB, Soccer3::mCollapseLaneC, Soccer3::mCollapseLaneD);

            SoccerFolding::Collapse_Stage2_4(Soccer3::mCollapseLaneA, Soccer3::mCollapseLaneB, Soccer3::mCollapseLaneC, Soccer3::mCollapseLaneD,
                                             Soccer3::mCondenseLaneA, Soccer3::mCondenseLaneB, Soccer3::mCondenseLaneC, Soccer3::mCondenseLaneD);

            SoccerFolding::Collapse_Stage1_4(Soccer3::mCondenseLaneA, Soccer3::mCondenseLaneB, Soccer3::mCondenseLaneC, Soccer3::mCondenseLaneD,
                                             Soccer3::mCollapseLaneA, Soccer3::mCollapseLaneB, Soccer3::mCollapseLaneC, Soccer3::mCollapseLaneD);

            if (!LanesAreSame(Soccer3::mCollapseLaneA, Soccer3::mCollapseLaneB, Soccer3::mCollapseLaneC, Soccer3::mCollapseLaneD,
                              aFoldedOriginalA, aFoldedOriginalB, aFoldedOriginalC, aFoldedOriginalD)) {
                XCTFail(@"Epilogue A [Normal, 8 lanes] failed to reproduce the baseline before varying material lane %zu, "
                        "byte %zu (original 0x%02X). At least one of the four 64 KiB collapse outputs changed.",
                        aLaneIndex, aByteIndex, static_cast<unsigned>(aOriginalLanes[aLaneIndex][aByteIndex]));
                return;
            }

            bool aByteHasInfluence = false;
            for (std::size_t aValue=0;aValue<256;aValue++) {
                aMaterialLanes[aLaneIndex][aByteIndex] = static_cast<uint8>(aValue);

                SoccerFolding::Collapse_Stage3_Outer_8(Soccer3::mMaterials[0], Soccer3::mMaterials[1], Soccer3::mMaterials[2], Soccer3::mMaterials[3],
                                                       Soccer3::mMaterials[4], Soccer3::mMaterials[5], Soccer3::mMaterials[6], Soccer3::mMaterials[7],
                                                       Soccer3::mCollapseLaneA, Soccer3::mCollapseLaneB, Soccer3::mCollapseLaneC, Soccer3::mCollapseLaneD);

                SoccerFolding::Collapse_Stage2_4(Soccer3::mCollapseLaneA, Soccer3::mCollapseLaneB, Soccer3::mCollapseLaneC, Soccer3::mCollapseLaneD,
                                                 Soccer3::mCondenseLaneA, Soccer3::mCondenseLaneB, Soccer3::mCondenseLaneC, Soccer3::mCondenseLaneD);

                SoccerFolding::Collapse_Stage1_4(Soccer3::mCondenseLaneA, Soccer3::mCondenseLaneB, Soccer3::mCondenseLaneC, Soccer3::mCondenseLaneD,
                                                 Soccer3::mCollapseLaneA, Soccer3::mCollapseLaneB, Soccer3::mCollapseLaneC, Soccer3::mCollapseLaneD);

                if (LanesAreDifferent(Soccer3::mCollapseLaneA, Soccer3::mCollapseLaneB, Soccer3::mCollapseLaneC, Soccer3::mCollapseLaneD,
                                      aFoldedOriginalA, aFoldedOriginalB, aFoldedOriginalC, aFoldedOriginalD)) {
                    aByteHasInfluence = true;
                    break;
                }
            }

            if (!aByteHasInfluence) {
                XCTFail(@"Epilogue A [Normal, 8 lanes] found no influence from material lane %zu, byte %zu (original 0x%02X). "
                        "All 256 byte values produced the same four 64 KiB collapse outputs as the baseline.",
                        aLaneIndex, aByteIndex, static_cast<unsigned>(aOriginalLanes[aLaneIndex][aByteIndex]));
                return;
            }

            aMaterialLanes[aLaneIndex][aByteIndex] = aOriginalLanes[aLaneIndex][aByteIndex];

        }
    }
}

- (void)test_EpilogueA_Stage3_Outer_16 {
    
    Soccer3::Zero();
    
    std::uint8_t aFoldedOriginalA[65536U];
    std::uint8_t aFoldedOriginalB[65536U];
    std::uint8_t aFoldedOriginalC[65536U];
    std::uint8_t aFoldedOriginalD[65536U];
    
    std::vector<std::uint8_t *> aOriginalLanes;
    std::vector<std::uint8_t *> aMaterialLanes;
    
    aOriginalLanes.push_back(aLaneA); aOriginalLanes.push_back(aLaneB);
    aOriginalLanes.push_back(aLaneC); aOriginalLanes.push_back(aLaneD);
    
    aOriginalLanes.push_back(aLaneE); aOriginalLanes.push_back(aLaneF);
    aOriginalLanes.push_back(aLaneG); aOriginalLanes.push_back(aLaneH);
    
    aOriginalLanes.push_back(aLaneI); aOriginalLanes.push_back(aLaneJ);
    aOriginalLanes.push_back(aLaneK); aOriginalLanes.push_back(aLaneL);
    
    aOriginalLanes.push_back(aLaneM); aOriginalLanes.push_back(aLaneN);
    aOriginalLanes.push_back(aLaneO); aOriginalLanes.push_back(aLaneP);
    
    aMaterialLanes.push_back(Soccer3::mMaterials[0]); aMaterialLanes.push_back(Soccer3::mMaterials[1]);
    aMaterialLanes.push_back(Soccer3::mMaterials[2]); aMaterialLanes.push_back(Soccer3::mMaterials[3]);
    
    aMaterialLanes.push_back(Soccer3::mMaterials[4]); aMaterialLanes.push_back(Soccer3::mMaterials[5]);
    aMaterialLanes.push_back(Soccer3::mMaterials[6]); aMaterialLanes.push_back(Soccer3::mMaterials[7]);
    
    aMaterialLanes.push_back(Soccer3::mMaterials[8]); aMaterialLanes.push_back(Soccer3::mMaterials[9]);
    aMaterialLanes.push_back(Soccer3::mMaterials[10]); aMaterialLanes.push_back(Soccer3::mMaterials[11]);
    
    aMaterialLanes.push_back(Soccer3::mMaterials[12]); aMaterialLanes.push_back(Soccer3::mMaterials[13]);
    aMaterialLanes.push_back(Soccer3::mMaterials[14]); aMaterialLanes.push_back(Soccer3::mMaterials[15]);
    
    for (std::size_t aLaneIndex=0;
         aLaneIndex<aOriginalLanes.size();
         aLaneIndex++) {

        WorkSpaceTools::FillBytes(aOriginalLanes[aLaneIndex], SOCCER_BLOCK_SIZE);
        memcpy(aMaterialLanes[aLaneIndex], aOriginalLanes[aLaneIndex], SOCCER_BLOCK_SIZE);

    }

    SoccerFolding::Collapse_Stage3_Outer_16(Soccer3::mMaterials[0], Soccer3::mMaterials[1], Soccer3::mMaterials[2], Soccer3::mMaterials[3],
                                            Soccer3::mMaterials[4], Soccer3::mMaterials[5], Soccer3::mMaterials[6], Soccer3::mMaterials[7],
                                            Soccer3::mMaterials[8], Soccer3::mMaterials[9], Soccer3::mMaterials[10], Soccer3::mMaterials[11],
                                            Soccer3::mMaterials[12], Soccer3::mMaterials[13], Soccer3::mMaterials[14], Soccer3::mMaterials[15],
                                            Soccer3::mCollapseLaneA, Soccer3::mCollapseLaneB, Soccer3::mCollapseLaneC, Soccer3::mCollapseLaneD);

    SoccerFolding::Collapse_Stage2_4(Soccer3::mCollapseLaneA, Soccer3::mCollapseLaneB, Soccer3::mCollapseLaneC, Soccer3::mCollapseLaneD,
                                     Soccer3::mCondenseLaneA, Soccer3::mCondenseLaneB, Soccer3::mCondenseLaneC, Soccer3::mCondenseLaneD);

    SoccerFolding::Collapse_Stage1_4(Soccer3::mCondenseLaneA, Soccer3::mCondenseLaneB, Soccer3::mCondenseLaneC, Soccer3::mCondenseLaneD,
                                     Soccer3::mCollapseLaneA, Soccer3::mCollapseLaneB, Soccer3::mCollapseLaneC, Soccer3::mCollapseLaneD);

    memcpy(aFoldedOriginalA, Soccer3::mCollapseLaneA, 65536U);
    memcpy(aFoldedOriginalB, Soccer3::mCollapseLaneB, 65536U);
    memcpy(aFoldedOriginalC, Soccer3::mCollapseLaneC, 65536U);
    memcpy(aFoldedOriginalD, Soccer3::mCollapseLaneD, 65536U);
    
    if (!IsEachBlockByteRich(Soccer3::mCollapseLaneA)) {
        XCTFail(@"Epilogue A [Weak, 4 lanes] found a baseline block with byte richness below 512 in mCollapseLaneA.");
        return;
    }
    if (!IsEachBlockByteRich(Soccer3::mCollapseLaneB)) {
        XCTFail(@"Epilogue A [Weak, 4 lanes] found a baseline block with byte richness below 512 in mCollapseLaneB.");
        return;
    }
    if (!IsEachBlockByteRich(Soccer3::mCollapseLaneC)) {
        XCTFail(@"Epilogue A [Weak, 4 lanes] found a baseline block with byte richness below 512 in mCollapseLaneC.");
        return;
    }
    if (!IsEachBlockByteRich(Soccer3::mCollapseLaneD)) {
        XCTFail(@"Epilogue A [Weak, 4 lanes] found a baseline block with byte richness below 512 in mCollapseLaneD.");
        return;
    }

    for (std::size_t aLaneIndex=0; aLaneIndex<aOriginalLanes.size(); aLaneIndex++) {

        printf("(Outer_16) Executing Lane Test on Lane Index %zu\n", aLaneIndex);
        
        for (std::size_t aByteIndex=0; aByteIndex<SOCCER_BLOCK_SIZE; aByteIndex+=STEP_STRONG) {
            
            // Take the original value.
            aMaterialLanes[aLaneIndex][aByteIndex] = aOriginalLanes[aLaneIndex][aByteIndex];

            // Execute the fold, we should end up with the same original value in mRandom.
            SoccerFolding::Collapse_Stage3_Outer_16(Soccer3::mMaterials[0], Soccer3::mMaterials[1], Soccer3::mMaterials[2], Soccer3::mMaterials[3],
                                                    Soccer3::mMaterials[4], Soccer3::mMaterials[5], Soccer3::mMaterials[6], Soccer3::mMaterials[7],
                                                    Soccer3::mMaterials[8], Soccer3::mMaterials[9], Soccer3::mMaterials[10], Soccer3::mMaterials[11],
                                                    Soccer3::mMaterials[12], Soccer3::mMaterials[13], Soccer3::mMaterials[14], Soccer3::mMaterials[15],
                                                    Soccer3::mCollapseLaneA, Soccer3::mCollapseLaneB, Soccer3::mCollapseLaneC, Soccer3::mCollapseLaneD);

            SoccerFolding::Collapse_Stage2_4(Soccer3::mCollapseLaneA, Soccer3::mCollapseLaneB, Soccer3::mCollapseLaneC, Soccer3::mCollapseLaneD,
                                             Soccer3::mCondenseLaneA, Soccer3::mCondenseLaneB, Soccer3::mCondenseLaneC, Soccer3::mCondenseLaneD);

            SoccerFolding::Collapse_Stage1_4(Soccer3::mCondenseLaneA, Soccer3::mCondenseLaneB, Soccer3::mCondenseLaneC, Soccer3::mCondenseLaneD,
                                             Soccer3::mCollapseLaneA, Soccer3::mCollapseLaneB, Soccer3::mCollapseLaneC, Soccer3::mCollapseLaneD);

            if (!LanesAreSame(Soccer3::mCollapseLaneA, Soccer3::mCollapseLaneB, Soccer3::mCollapseLaneC, Soccer3::mCollapseLaneD,
                              aFoldedOriginalA, aFoldedOriginalB, aFoldedOriginalC, aFoldedOriginalD)) {
                XCTFail(@"Epilogue A [Strong, 16 lanes] failed to reproduce the baseline before varying material lane %zu, "
                        "byte %zu (original 0x%02X). At least one of the four 64 KiB collapse outputs changed.",
                        aLaneIndex, aByteIndex, static_cast<unsigned>(aOriginalLanes[aLaneIndex][aByteIndex]));
                return;
            }

            bool aByteHasInfluence = false;
            for (std::size_t aValue=0;aValue<256;aValue++) {
                aMaterialLanes[aLaneIndex][aByteIndex] = static_cast<uint8>(aValue);

                SoccerFolding::Collapse_Stage3_Outer_16(Soccer3::mMaterials[0], Soccer3::mMaterials[1], Soccer3::mMaterials[2], Soccer3::mMaterials[3],
                                                        Soccer3::mMaterials[4], Soccer3::mMaterials[5], Soccer3::mMaterials[6], Soccer3::mMaterials[7],
                                                        Soccer3::mMaterials[8], Soccer3::mMaterials[9], Soccer3::mMaterials[10], Soccer3::mMaterials[11],
                                                        Soccer3::mMaterials[12], Soccer3::mMaterials[13], Soccer3::mMaterials[14], Soccer3::mMaterials[15],
                                                        Soccer3::mCollapseLaneA, Soccer3::mCollapseLaneB, Soccer3::mCollapseLaneC, Soccer3::mCollapseLaneD);

                SoccerFolding::Collapse_Stage2_4(Soccer3::mCollapseLaneA, Soccer3::mCollapseLaneB, Soccer3::mCollapseLaneC, Soccer3::mCollapseLaneD,
                                                 Soccer3::mCondenseLaneA, Soccer3::mCondenseLaneB, Soccer3::mCondenseLaneC, Soccer3::mCondenseLaneD);

                SoccerFolding::Collapse_Stage1_4(Soccer3::mCondenseLaneA, Soccer3::mCondenseLaneB, Soccer3::mCondenseLaneC, Soccer3::mCondenseLaneD,
                                                 Soccer3::mCollapseLaneA, Soccer3::mCollapseLaneB, Soccer3::mCollapseLaneC, Soccer3::mCollapseLaneD);

                if (LanesAreDifferent(Soccer3::mCollapseLaneA, Soccer3::mCollapseLaneB, Soccer3::mCollapseLaneC, Soccer3::mCollapseLaneD,
                                      aFoldedOriginalA, aFoldedOriginalB, aFoldedOriginalC, aFoldedOriginalD)) {
                    aByteHasInfluence = true;
                    break;
                }
            }

            if (!aByteHasInfluence) {
                XCTFail(@"Epilogue A [Strong, 16 lanes] found no influence from material lane %zu, byte %zu (original 0x%02X). "
                        "All 256 byte values produced the same four 64 KiB collapse outputs as the baseline.",
                        aLaneIndex, aByteIndex, static_cast<unsigned>(aOriginalLanes[aLaneIndex][aByteIndex]));
                return;
            }

            aMaterialLanes[aLaneIndex][aByteIndex] = aOriginalLanes[aLaneIndex][aByteIndex];

        }
    }
}

@end
