//
//  SoccerSnapshotter.hpp
//  ScrambleTests
//
//  Created by Icaruz Black on 12/7/26.
//

#ifndef SoccerSnapshotter_hpp
#define SoccerSnapshotter_hpp

#include <cstddef>
#include <cstdint>
#include <vector>

class TwistExpander;
class TwistWorkSpace;

class SoccerSnapshotter {
public:
    // Each snapshot replaces the saved pointer order for that list.
    // DidChange compares against the last snapshot. AllUnique checks the current list.
    static void                         ExpandersSnapshot();
    static bool                         ExpandersDidChange(std::size_t pMinimumChangedPositions = 1U);
    static bool                         ExpandersAllUnique();

    static void                         MaterialsSnapshot();
    static bool                         MaterialsDidChange(std::size_t pMinimumChangedPositions = 1U);
    static bool                         MaterialsAllUnique();

    static void                         WorkSpacesSnapshot();
    static bool                         WorkSpacesDidChange(std::size_t pMinimumChangedPositions = 1U);
    static bool                         WorkSpacesAllUnique();

private:
    static std::vector<TwistExpander *>  mExpanderList;
    static std::vector<std::uint8_t *>   mMaterialList;
    static std::vector<TwistWorkSpace *> mWorkSpaceList;
};

#endif /* SoccerSnapshotter_hpp */
