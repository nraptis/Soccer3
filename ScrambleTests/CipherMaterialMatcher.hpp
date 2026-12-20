//
//  CipherMaterialMatcher.hpp
//  ScrambleTests
//
//  Created by Icarus Clay on 12/17/26.
//

#ifndef CipherMaterialMatcher_hpp
#define CipherMaterialMatcher_hpp

#include "SoccerTypes.hpp"

#include <cstddef>

class CipherMaterialMatcher {
public:
    // Each active material pointer must be used exactly once, in any order.
    static bool Validate(EncryptionStrength pStrength);

private:
    CipherMaterialMatcher() = delete;
    static bool ConsumesEachMaterialExactlyOnce(std::size_t pLaneCount);
};

#endif /* CipherMaterialMatcher_hpp */
