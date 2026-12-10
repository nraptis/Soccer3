#include "CrossPoolValidator.hpp"
#include "LaneTool.hpp"
#include "Soccer3.hpp"

#include <algorithm>
#include <cstdio>
#include <iterator>
#include <unordered_set>

bool CrossPoolValidator::ValidateCrossPoolExactlyMatches(
    std::size_t pLaneIndex, const std::vector<std::uint8_t *> *pExpected) {
    if (pExpected == nullptr || pLaneIndex >= std::size(Soccer3::mCrossPool)) {
        return false;
    }

    const auto &aPool = Soccer3::mCrossPool[pLaneIndex];
    const std::size_t aPoolCount = Soccer3::mCrossPoolCount[pLaneIndex];
    if (aPoolCount > std::size(aPool) || aPoolCount != pExpected->size()) {
        return false;
    }

    std::unordered_set<std::uint8_t *> aRemaining(pExpected->begin(), pExpected->end());
    for (std::size_t aPoolIndex = 0U; aPoolIndex < aPoolCount; aPoolIndex++) {
        if (aRemaining.erase(aPool[aPoolIndex]) != 1U) {
            return false;
        }
    }

    return aRemaining.empty();
}

bool CrossPoolValidator::ValidateCrossPoolContainsHealthyData(std::size_t pLaneIndex) {
    constexpr std::size_t aLaneCapacity = std::size(Soccer3::mCrossPool);
    constexpr std::size_t aMinimumPoolCount = 4U;
    constexpr std::size_t aMinimumByteRichness = 512U;
    
    if (pLaneIndex >= aLaneCapacity) {
        std::fprintf(stderr, "Cross pool lane %zu is out of range (valid lanes: 0 through %zu).\n",
                     pLaneIndex, aLaneCapacity - 1U);
        return false;
    }

    const auto &aPool = Soccer3::mCrossPool[pLaneIndex];
    const std::size_t aPoolCount = Soccer3::mCrossPoolCount[pLaneIndex];
    if (aPoolCount < aMinimumPoolCount || aPoolCount > std::size(aPool)) {
        std::fprintf(stderr, "Cross pool lane %zu has %zu entries (expected %zu through %zu).\n",
                     pLaneIndex, aPoolCount, aMinimumPoolCount, std::size(aPool));
        return false;
    }

    for (std::size_t aPoolIndex = 0U; aPoolIndex < aPoolCount; aPoolIndex++) {
        const std::uint8_t *aBlock = aPool[aPoolIndex];
        if (aBlock == nullptr) {
            std::fprintf(stderr, "Cross pool lane %zu entry %zu is null.\n",
                         pLaneIndex, aPoolIndex);
            return false;
        }

        const std::size_t aByteRichness = LaneTool::ByteRichness(aBlock, S_BLOCK);
        if (aByteRichness < aMinimumByteRichness) {
            std::fprintf(stderr, "Cross pool lane %zu entry %zu has byte richness %zu (expected at least %zu).\n",
                         pLaneIndex, aPoolIndex, aByteRichness, aMinimumByteRichness);
            return false;
        }
    }

    return true;
}

bool CrossPoolValidator::ValidateCrossSelectionIsUniqueSubsetOfCrossPool(std::size_t pLaneIndex) {
    
    constexpr std::size_t aSelectionCount = 4U;
    static_assert(std::size(Soccer3::mCross) == aSelectionCount);
    if (pLaneIndex >= std::size(Soccer3::mCrossPool)) {
        return false;
    }

    const auto &aPool = Soccer3::mCrossPool[pLaneIndex];
    const std::size_t aPoolCount = Soccer3::mCrossPoolCount[pLaneIndex];
    if (aPoolCount < aSelectionCount || aPoolCount > std::size(aPool)) {
        return false;
    }
    
    const auto aPoolEnd = aPool + aPoolCount;
    for (std::size_t aCrossIndex = 0U; aCrossIndex < aSelectionCount; aCrossIndex++) {
        const std::uint8_t *aCross = Soccer3::mCross[aCrossIndex][pLaneIndex];
        if (aCross == nullptr || std::find(aPool, aPoolEnd, aCross) == aPoolEnd) {
            return false;
        }

        for (std::size_t aPreviousIndex = 0U; aPreviousIndex < aCrossIndex; aPreviousIndex++) {
            if (Soccer3::mCross[aPreviousIndex][pLaneIndex] == aCross) {
                return false;
            }
        }
    }

    return true;
}
