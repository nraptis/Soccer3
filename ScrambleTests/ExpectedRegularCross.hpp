#ifndef ExpectedRegularCross_hpp
#define ExpectedRegularCross_hpp

#include "Soccer3.hpp"
#include <vector>

// ChatGPT: Share the same regular-pool expectation between Prologue C and D.
inline void GetExpectedCross_Regular(std::size_t pLaneIndex,
                                     std::size_t aLaneCount,
                                     std::size_t pFourRoundsBackByteIndex,
                                     std::size_t pThreeRoundsBackByteIndex,
                                     std::size_t pTwoRoundsBackByteIndex,
                                     std::size_t pOneRoundBackByteIndex,
                                     std::vector<std::uint8_t *> *pList) {
    
    pList->clear();
    
    const std::uint8_t *aSource = Soccer3::mSources[pLaneIndex];
    
    for (std::size_t aSourceIndex = 0U; aSourceIndex < aLaneCount; aSourceIndex++) {
        std::uint8_t *aCandidate = Soccer3::mSources[aSourceIndex];
        if (aCandidate != aSource) {
            pList->push_back(aCandidate);
        }
    }

    pList->push_back(&Soccer3::mMaterials[pLaneIndex][pFourRoundsBackByteIndex]);
    
    for (std::size_t aMaterialIndex = 0U; aMaterialIndex < aLaneCount; aMaterialIndex++) {
        pList->push_back(&Soccer3::mMaterials[aMaterialIndex][pThreeRoundsBackByteIndex]);
    }
    
    for (std::size_t aMaterialIndex = 0U; aMaterialIndex < aLaneCount; aMaterialIndex++) {
        pList->push_back(&Soccer3::mMaterials[aMaterialIndex][pTwoRoundsBackByteIndex]);
    }
    
    for (std::size_t aMaterialIndex = 0U; aMaterialIndex < aLaneCount; aMaterialIndex++) {
        pList->push_back(&Soccer3::mMaterials[aMaterialIndex][pOneRoundBackByteIndex]);
    }
}

#endif
