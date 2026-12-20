//
//  BitPlaneDataValidator.hpp
//  ScrambleTests
//
//  Created by Icarus Cley on 12/15/26.
//

#ifndef BitPlaneDataValidator_hpp
#define BitPlaneDataValidator_hpp

#include "BitPlaneData.hpp"

#include <cstddef>

class BitPlaneDataValidator {
public:
    BitPlaneDataValidator() = delete;

    // Each check prints its first failure to stderr and returns false.
    static bool Validate(const BitPlaneData &pData, EncryptionStrength pStrength);

    static bool LayerCount(const BitPlaneData &pData, EncryptionStrength pStrength);
    static bool ValidPairs(const BitPlaneData &pData);
    static bool NoAdjacentPairs(const BitPlaneData &pData);
    static bool NoDuplicateRow(const BitPlaneData &pData);
    static bool NoDuplicateCol(const BitPlaneData &pData);
    static bool EachRowCoversAllBits(const BitPlaneData &pData);
    static bool EachColCoversAllBits(const BitPlaneData &pData);
    static bool NoRepeatedPlane(const BitPlaneData &pData);

    // Compare all 16 row combinations for each active pair of layers.
    static bool IsDynamicRowSeparationLegit(const BitPlaneData &pData);

private:
    using OrientedRow = BitPlaneData::OrientedRow;
    static std::size_t SharedPairCount(const OrientedRow &pFirst, const OrientedRow &pSecond);
};

#endif /* BitPlaneDataValidator_hpp */
