#ifndef CrossPoolValidator_hpp
#define CrossPoolValidator_hpp

#include <cstddef>
#include <cstdint>
#include <vector>

class CrossPoolValidator {
public:
    // Each expected pointer must appear exactly once, in any order.
    static bool ValidateCrossPoolExactlyMatches(std::size_t pLaneIndex,
                                                const std::vector<std::uint8_t *> *pExpected);

    // Requires at least four entries, each pointing to a block with byte richness of at least 512.
    // Prints the first validation failure to stderr.
    static bool ValidateCrossPoolContainsHealthyData(std::size_t pLaneIndex);

    // Requires four distinct, non-null selections from this lane's populated pool.
    static bool ValidateCrossSelectionIsUniqueSubsetOfCrossPool(std::size_t pLaneIndex);
};

#endif
