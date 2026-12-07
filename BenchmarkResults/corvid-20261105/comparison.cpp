#include "FourCrow.hpp"
#include "FourRaven.hpp"
#include "EightRaven.hpp"
#include "FourToad.hpp"
#include "ShiftMaskedCipher.hpp"
#include "PasswordXORCipher.hpp"
#include "BitReverseCipher.hpp"
#include "Cryptex.hpp"
#include <algorithm>
#include <array>
#include <chrono>
#include <cstdio>
#include <cstdlib>
#include <memory>
#include <random>
#include <vector>

using Bytes = std::vector<std::uint8_t>;
constexpr std::size_t kLength = 1048576U;
std::uint64_t gChecksum = 0U;
void Require(bool pResult) { if (!pResult) { std::fputs("correctness failure\n", stderr); std::abort(); } }

int main() {
    std::mt19937_64 aRandom(20261106U);
    Bytes aInputs(8U*kLength), aMaterials(4U*kLength), aScratch(kLength), aWorker(kLength);
    Bytes aOutput(kLength), aReference(kLength), aRestored(kLength), aPacked(kLength/4U);
    for (auto &aByte:aInputs) aByte = aRandom();
    for (auto &aByte:aMaterials) aByte = aRandom();
    const char *aPairs[8][2] = {{"ac","eg"},{"bd","fh"},{"ae","cg"},{"bf","dh"},
                               {"ad","eh"},{"bc","fg"},{"af","ch"},{"be","dg"}};
    const unsigned aPhysicalRows[8] = {0,3,1,6,5,7,2,4};
    CorvidShift aShifts[8][2];
    for (unsigned aLayer=0U;aLayer<8U;++aLayer)
        for (unsigned aPair=0U;aPair<2U;++aPair) {
            const auto *aLetters=aPairs[aLayer][aPair];
            aShifts[aLayer][aPair] = {static_cast<std::uint8_t>(
                (1U<<aPhysicalRows[aLetters[0]-'a'])|(1U<<aPhysicalRows[aLetters[1]-'a'])),
                1U + aRandom()%(kLength-1U)};
        }
    FourToad::Stage aStages[8][4];
    const unsigned aGrid[4][8]={{0,3,1,6,5,7,2,4},{2,7,3,5,0,4,1,6},
                               {4,6,2,7,1,3,0,5},{1,5,0,4,2,6,3,7}};
    for (unsigned aLayer=0U;aLayer<8U;++aLayer)
        for (unsigned aStage=0U;aStage<4U;++aStage) {
            aStages[aLayer][aStage].mRowA = aGrid[aLayer%4U][2U*aStage];
            aStages[aLayer][aStage].mRowB = aGrid[aLayer%4U][2U*aStage+1U];
            for (auto &aRotation:aStages[aLayer][aStage].mWindowRotations) aRotation=1U+aRandom()%16383U;
        }
    Cryptex aPlans[4];
    for (unsigned aVariant=0U;aVariant<4U;++aVariant) {
        auto &aPlan=aPlans[aVariant];
        CryptexLayer *aLayers[]={&aPlan.mLayerAA,&aPlan.mLayerAB,&aPlan.mLayerAC,&aPlan.mLayerAD,
                               &aPlan.mLayerBA,&aPlan.mLayerBB,&aPlan.mLayerBC,&aPlan.mLayerBD};
        for (unsigned aLayer=0U;aLayer<8U;++aLayer) {
            auto *aDestination=aLayers[aLayer];
            auto *aStage=aStages[aLayer];
            aDestination->Add(new FourToad(aStage[0],aStage[1],aStage[2],aStage[3],aPacked));
            const auto *aMaterial=aMaterials.data()+(aLayer/2U)*kLength;
            if (aVariant==0U) {
                for (auto aShift:aShifts[aLayer]) aDestination->Add(new ShiftMaskedCipher(aShift.mMask,aShift.mRotation));
                if (aLayer%2U) aDestination->Add(new PasswordXORCipher(aMaterial));
            } else if (aVariant==1U) {
                if (aLayer%2U) aDestination->Add(new FourRaven(aShifts[aLayer][0],aShifts[aLayer][1],aMaterial));
                else aDestination->Add(new FourCrow(aShifts[aLayer][0],aShifts[aLayer][1]));
            } else if (aLayer%2U) {
                if (aVariant==2U) {
                    aDestination->Add(new EightRaven(aShifts[aLayer-1U][0],aShifts[aLayer-1U][1],
                                                     aShifts[aLayer][0],aShifts[aLayer][1],aMaterial));
                } else {
                    for (unsigned aShiftLayer=aLayer-1U;aShiftLayer<=aLayer;++aShiftLayer)
                        for (auto aShift:aShifts[aShiftLayer]) aDestination->Add(new ShiftMaskedCipher(aShift.mMask,aShift.mRotation));
                    aDestination->Add(new PasswordXORCipher(aMaterial));
                }
            }
            if (aLayer==3U) aDestination->Add(new BitReverseCipher{});
        }
    }
    for (unsigned aInput=0;aInput<8;++aInput) {
        const auto *aSource=aInputs.data()+aInput*kLength;
        for (unsigned aVariant=0;aVariant<4;++aVariant) {
            Require(aPlans[aVariant].SealData(aSource,aScratch.data(),aWorker.data(),aOutput.data(),kLength,nullptr));
            if (aVariant%2U==0U) aReference=aOutput;
            else Require(aReference==aOutput);
            Require(aPlans[aVariant].UnsealData(aOutput.data(),aScratch.data(),aWorker.data(),aRestored.data(),kLength,nullptr));
            Require(std::equal(aRestored.begin(),aRestored.end(),aSource));
        }
    }
    std::puts("PASS all four eight-layer schedules, equivalent fusion/reference and inverse, 8 inputs");
    std::fflush(stdout);
    constexpr unsigned kRounds=5U;
    constexpr unsigned kBlocks=256U;
    double aTimes[3][kRounds]{};
    for (unsigned aRound=0;aRound<kRounds;++aRound) {
        for (unsigned aOrder=0;aOrder<3;++aOrder) {
            const unsigned aVariant=(aOrder+aRound)%3U;
            auto aStart=std::chrono::steady_clock::now();
            for (unsigned aBlock=0;aBlock<kBlocks;++aBlock) {
                Require(aPlans[aVariant].SealData(aInputs.data()+(aBlock%8U)*kLength,aScratch.data(),
                                                 aWorker.data(),aOutput.data(),kLength,nullptr));
                gChecksum ^= aOutput[aBlock];
            }
            const double aElapsed=std::chrono::duration<double,std::micro>(std::chrono::steady_clock::now()-aStart).count()/kBlocks;
            aTimes[aVariant][aRound]=aElapsed;
            std::printf("whole_weak variant=%u repeat=%u us_per_block=%.3f\n",aVariant,aRound,aElapsed);
            std::fflush(stdout);
        }
    }
    for (unsigned aVariant=0;aVariant<3;++aVariant) {
        std::sort(std::begin(aTimes[aVariant]),std::end(aTimes[aVariant]));
        std::printf("MEDIAN whole_weak variant=%u us=%.3f\n",aVariant,aTimes[aVariant][2]);
    }
    CryptexLayer aSeparate[3];
    for (unsigned aVariant=0U;aVariant<3U;++aVariant) {
        const unsigned aPairCount=aVariant==2U?4U:2U;
        for (unsigned aPair=0U;aPair<aPairCount;++aPair) {
            const auto aShift=aShifts[aPair/2U][aPair%2U];
            aSeparate[aVariant].Add(new ShiftMaskedCipher(aShift.mMask,aShift.mRotation));
        }
        if (aVariant) aSeparate[aVariant].Add(new PasswordXORCipher(aMaterials.data()));
    }
    FourCrow aCrow(aShifts[0][0],aShifts[0][1]);
    FourRaven aFour(aShifts[0][0],aShifts[0][1],aMaterials.data());
    EightRaven aEight(aShifts[0][0],aShifts[0][1],aShifts[1][0],aShifts[1][1],aMaterials.data());
    Cipher *aCiphers[]={&aCrow,&aFour,&aEight};
    const char *aNames[]={"FourCrow","FourRaven","EightRaven"};
    for (unsigned aVariant=0;aVariant<3;++aVariant) {
        double aIsolated[2][5]{};
        for (unsigned aRound=0;aRound<5;++aRound) {
            for (unsigned aOrder=0;aOrder<2;++aOrder) {
                const unsigned aFused=(aOrder+aRound)%2U;
                auto aStart=std::chrono::steady_clock::now();
                for (unsigned aBlock=0;aBlock<1000;++aBlock) {
                    const auto *aSource=aInputs.data()+(aBlock%8U)*kLength;
                    Require(aFused?aCiphers[aVariant]->SealData(aSource,nullptr,aOutput.data(),kLength,nullptr)
                                   :aSeparate[aVariant].SealData(aSource,aScratch.data(),aOutput.data(),kLength,nullptr));
                    gChecksum ^= aOutput[aBlock];
                }
                aIsolated[aFused][aRound]=std::chrono::duration<double,std::micro>(std::chrono::steady_clock::now()-aStart).count()/1000.;
            }
        }
        for (auto &aSeries:aIsolated) std::sort(std::begin(aSeries),std::end(aSeries));
        std::printf("MEDIAN isolated name=%s separate_us=%.3f fused_us=%.3f\n",aNames[aVariant],aIsolated[0][2],aIsolated[1][2]);
        std::fflush(stdout);
    }
    std::printf("checksum=%llu\n",static_cast<unsigned long long>(gChecksum));
}
