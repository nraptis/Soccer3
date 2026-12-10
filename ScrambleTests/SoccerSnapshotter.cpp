//
//  SoccerSnapshotter.cpp
//  ScrambleTests
//
//  Created by Icaruz Black on 12/7/26.
//

#include "SoccerSnapshotter.hpp"
#include "Soccer3.hpp"

std::vector<TwistExpander *> SoccerSnapshotter::mExpanderList;
std::vector<std::uint8_t *> SoccerSnapshotter::mMaterialList;
std::vector<TwistWorkSpace *> SoccerSnapshotter::mWorkSpaceList;

namespace {
template <typename T>
bool DidChange(T *const *pList, std::size_t pListCount, const std::vector<T *> &pSnapshot,
               std::size_t pMinimumChangedPositions) {
    if (pSnapshot.size() != pListCount) {
        return false;
    }
    std::size_t aChangedPositions = 0U;
    for (std::size_t aIndex=0; aIndex<pListCount; aIndex++) {
        if (pList[aIndex] != pSnapshot[aIndex]) {
            aChangedPositions++;
        }
    }
    return aChangedPositions >= pMinimumChangedPositions;
}

template <typename T>
bool AllUnique(T *const *pList, std::size_t pListCount) {
    for (std::size_t aFirst=0; aFirst<pListCount; aFirst++) {
        if (pList[aFirst] == nullptr) {
            return false;
        }
        for (std::size_t aSecond=aFirst+1; aSecond<pListCount; aSecond++) {
            if (pList[aFirst] == pList[aSecond]) {
                return false;
            }
        }
    }
    return true;
}
}

void SoccerSnapshotter::ExpandersSnapshot() {
    mExpanderList.assign(Soccer3::mExpanders, Soccer3::mExpanders + 16);
}

bool SoccerSnapshotter::ExpandersDidChange(std::size_t pMinimumChangedPositions) {
    return DidChange(Soccer3::mExpanders, 16, mExpanderList, pMinimumChangedPositions);
}

bool SoccerSnapshotter::ExpandersAllUnique() {
    return AllUnique(Soccer3::mExpanders, 16);
}

void SoccerSnapshotter::MaterialsSnapshot() {
    mMaterialList.assign(Soccer3::mMaterials, Soccer3::mMaterials + 16);
}

bool SoccerSnapshotter::MaterialsDidChange(std::size_t pMinimumChangedPositions) {
    return DidChange(Soccer3::mMaterials, 16, mMaterialList, pMinimumChangedPositions);
}

bool SoccerSnapshotter::MaterialsAllUnique() {
    return AllUnique(Soccer3::mMaterials, 16);
}

void SoccerSnapshotter::WorkSpacesSnapshot() {
    mWorkSpaceList.assign(Soccer3::mWorkSpaces, Soccer3::mWorkSpaces + 16);
}

bool SoccerSnapshotter::WorkSpacesDidChange(std::size_t pMinimumChangedPositions) {
    return DidChange(Soccer3::mWorkSpaces, 16, mWorkSpaceList, pMinimumChangedPositions);
}

bool SoccerSnapshotter::WorkSpacesAllUnique() {
    return AllUnique(Soccer3::mWorkSpaces, 16);
}
