//
//  EightRotationValidator.cpp
//  ScrambleTests
//
//  Created by Icarus Black on 11/4/26.
//

#include "EightRotationValidator.hpp"
#include <cstdio>
#include <cstring>
#include <unordered_set>

// For a VALID n-rotation list, the next rotation is banned if it equals
// the difference of two subset sums. There are 3^n signed expressions,
// but only 4,096 possible residues. Different expressions can overlap.
// Counts below include zero and apply to this validator alone.
//
//   n     Expressions     Minimum banned     Maximum banned
//   1               3                  2                  3
//   2               9                  4                  9
//   3              27                  8                 27
//   4              81                 16                 81
//   5             243                 32                243
//   6             729                 64                729
//   7           2,187                128              2,187
//   8           6,561                256              4,096
//   9          19,683                512              4,096
//  10          59,049              1,024              4,096
//  11         177,147              2,048              4,096
//  12         531,441              4,096              4,096
//
// [2048, 1024, ...] makes subset sums a subgroup of size 2^n.
// [1, 3, 9, ...] reaches the full pool of 4,096 residues at n=8.

namespace {
// Store the first subset's bit mask plus one so zero means unseen.
// Bit i selects rotation i in the original array.
unsigned cEightRotationScratch[RWIN_SIZE];

constexpr std::size_t kMaximumRotationCount = 12U;
static_assert((std::size_t{1U} << kMaximumRotationCount) == RWIN_SIZE);

// Each rotation is omitted, added or subtracted. At 12 rotations this is 531,441 entries.
constexpr std::size_t kRotationListCapacity = [] {
    std::size_t aCount = 1U;
    for (std::size_t i = 0U; i < kMaximumRotationCount; ++i) {
        aCount *= 3U;
    }
    return aCount;
}();
unsigned cEightRotationList[kRotationListCapacity];
}; // namespace


bool EightRotationValidator::Valid(std::size_t *pRotationArray, std::size_t pRotationArrayCount) {
    if (pRotationArrayCount > kMaximumRotationCount) {
        return false;
    }

    std::unordered_set<unsigned> aBlocked{0U};
    unsigned *aEnd = cEightRotationList;
    *aEnd++ = 0U;

    for (std::size_t i = 0U; i < pRotationArrayCount; ++i) {
        const unsigned aRotation = static_cast<unsigned>(pRotationArray[i] % RWIN_SIZE);
        if (aBlocked.contains(aRotation)) {
            return false;
        }
        const unsigned aComplement = RWIN_SIZE - aRotation;

        // Keep the previous entries and expand each one exactly once in both directions.
        unsigned *const aPreviousEnd = aEnd;
        for (const unsigned *aValue = cEightRotationList; aValue < aPreviousEnd; ++aValue) {
            *aEnd = (*aValue + aRotation) % RWIN_SIZE;
            aBlocked.insert(*aEnd);
            aEnd++;
            
            *aEnd = (*aValue + aComplement) % RWIN_SIZE;
            aBlocked.insert(*aEnd);
            aEnd++;
        }
    }
    return true;
}
