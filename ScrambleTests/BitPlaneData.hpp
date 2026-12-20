//
//  BitPlaneData.hpp
//  ScrambleTests
//
//  Created by Icarus Cley on 12/15/26.
//

#ifndef BitPlaneData_hpp
#define BitPlaneData_hpp

#include "BitPlanePair.hpp"
#include "SoccerTypes.hpp"

#include <array>
#include <cstddef>
#include <cstdint>
#include <vector>

class BitPlaneData {
public:
    using BitLine = std::array<std::uint8_t, 8>;
    using PairRow = std::array<BitPlanePair, 4>;
    using PairGrid = std::array<PairRow, 4>;

    struct OrientedRow {
        std::size_t mLayer;
        std::size_t mRow;
        bool mFlipped;
        PairRow mPairs;
    };

    // Copy the active planes after a successful seed. Indices are zero-based.
    static BitPlaneData Capture(EncryptionStrength pStrength);

    BitLine RowBits(std::size_t pLayer, std::size_t pRow) const;
    BitLine ColumnBits(std::size_t pLayer, std::size_t pColumn) const;

    // Flip each bit index for an odd number of boundaries. Keep the pair order for diagnostics.
    OrientedRow GetRow(std::size_t pLayer, std::size_t pRow, bool pFlipped) const;

    // Farm identity uses the original bit indices and ignores the order within each pair.
    PairGrid UnorderedPairs(std::size_t pLayer) const;
    bool SameFarmEntry(std::size_t pFirstLayer, std::size_t pSecondLayer) const;

    std::vector<PairGrid> mLayers; // [layer][row][column]
};

#endif /* BitPlaneData_hpp */
