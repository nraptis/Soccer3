#ifndef SOCCER_SHUFFLE_LAYOUT_2_HPP_
#define SOCCER_SHUFFLE_LAYOUT_2_HPP_

#include "RBPSchemeData.hpp"

struct ShuffleLayout2 {
    
    static constexpr std::size_t kWindowCount = 2U;
    static constexpr std::size_t kInternalCount = 3U;
    static constexpr std::size_t kDenseLength = RBPSchemeSeedData::kSeedWordCount * sizeof(std::uint64_t);
    static constexpr std::size_t kLaneBytes = 64U;
    static constexpr std::size_t kCrossLength = 800U; // 25 swaps per Strong lane before the middle section's extra bytes

    // Byte offsets relative to each Internal section.
    static constexpr std::size_t kMaterials = 0U;
    static constexpr std::size_t kSources = kMaterials + kLaneBytes;
    static constexpr std::size_t kExpanders = kSources + kLaneBytes;
    static constexpr std::size_t kWorkSpaces = kExpanders + kLaneBytes;
    static constexpr std::size_t kCross = kWorkSpaces + kLaneBytes;
    static constexpr std::size_t kInternalLength = kCross + kCrossLength;

    // Four early passes over three lists, with two bytes per swap.
    static constexpr std::size_t kEarlyPassCount = 4U;
    static constexpr std::size_t kWindowAlignment = kEarlyPassCount * 3U * 2U;
    static constexpr std::size_t kFixedBytes = 4U * kDenseLength + kInternalCount * kInternalLength;
    static_assert(kFixedBytes < S_BLOCK);
    static constexpr std::size_t kWindowBudget = S_BLOCK - kFixedBytes;
    static constexpr std::size_t kWindowLength = kWindowBudget / (kWindowCount * kWindowAlignment) * kWindowAlignment;
    static_assert(kWindowLength > 0U && kWindowLength % 3U == 0U);
    // Use the alignment remainder for cross swaps in Internal B.
    static constexpr std::size_t kCrossLengthB = kCrossLength + (kWindowBudget - kWindowCount * kWindowLength);
    static_assert(kCrossLengthB % 2U == 0U);

    // Section lengths in the folded block. Internal B includes the extra cross bytes.
    static constexpr std::size_t kDenseLengthA = kDenseLength;
    static constexpr std::size_t kDenseLengthB = kDenseLength;
    static constexpr std::size_t kDenseLengthC = kDenseLength;
    static constexpr std::size_t kDenseLengthD = kDenseLength;
    static constexpr std::size_t kWindowLengthA = kWindowLength;
    static constexpr std::size_t kWindowLengthB = kWindowLength;
    static constexpr std::size_t kInternalLengthA = kInternalLength;
    static constexpr std::size_t kInternalLengthB = kCross + kCrossLengthB;
    static constexpr std::size_t kInternalLengthC = kInternalLength;

    // Absolute byte offsets, in the order they occupy the folded block.
    static constexpr std::size_t kDenseStartA = 0U;
    static constexpr std::size_t kInternalStartA = kDenseStartA + kDenseLengthA;
    static constexpr std::size_t kWindowStartA = kInternalStartA + kInternalLengthA;
    static constexpr std::size_t kDenseStartB = kWindowStartA + kWindowLengthA;
    static constexpr std::size_t kInternalStartB = kDenseStartB + kDenseLengthB;
    static constexpr std::size_t kDenseStartC = kInternalStartB + kInternalLengthB;
    static constexpr std::size_t kWindowStartB = kDenseStartC + kDenseLengthC;
    static constexpr std::size_t kInternalStartC = kWindowStartB + kWindowLengthB;
    static constexpr std::size_t kDenseStartD = kInternalStartC + kInternalLengthC;
    static constexpr std::size_t kLayoutBytes = kDenseStartD + kDenseLengthD;
    static_assert(kLayoutBytes == S_BLOCK);

    static constexpr std::size_t kWindowStarts[kWindowCount] = {kWindowStartA, kWindowStartB};
    static constexpr std::size_t kCrossStartA = kInternalStartA + kCross;
    static constexpr std::size_t kCrossStartB = kInternalStartB + kCross;
    static constexpr std::size_t kCrossStartC = kInternalStartC + kCross;
    static constexpr std::size_t kCrossLengthA = kCrossLength;
    static constexpr std::size_t kCrossLengthC = kCrossLength;

    // Absolute ranges used by the three Internal pointer shuffles.
    static constexpr std::size_t kMaterialsStartA = kInternalStartA + kMaterials;
    static constexpr std::size_t kMaterialsLengthA = kSources - kMaterials;
    static constexpr std::size_t kMaterialsStartB = kInternalStartB + kMaterials;
    static constexpr std::size_t kMaterialsLengthB = kMaterialsLengthA;
    static constexpr std::size_t kMaterialsStartC = kInternalStartC + kMaterials;
    static constexpr std::size_t kMaterialsLengthC = kMaterialsLengthA;

    static constexpr std::size_t kSourcesStartA = kInternalStartA + kSources;
    static constexpr std::size_t kSourcesLengthA = kExpanders - kSources;
    static constexpr std::size_t kSourcesStartB = kInternalStartB + kSources;
    static constexpr std::size_t kSourcesLengthB = kSourcesLengthA;
    static constexpr std::size_t kSourcesStartC = kInternalStartC + kSources;
    static constexpr std::size_t kSourcesLengthC = kSourcesLengthA;

    static constexpr std::size_t kExpandersStartA = kInternalStartA + kExpanders;
    static constexpr std::size_t kExpandersLengthA = kWorkSpaces - kExpanders;
    static constexpr std::size_t kExpandersStartB = kInternalStartB + kExpanders;
    static constexpr std::size_t kExpandersLengthB = kExpandersLengthA;
    static constexpr std::size_t kExpandersStartC = kInternalStartC + kExpanders;
    static constexpr std::size_t kExpandersLengthC = kExpandersLengthA;

    static constexpr std::size_t kWorkSpacesStartA = kInternalStartA + kWorkSpaces;
    static constexpr std::size_t kWorkSpacesLengthA = kCross - kWorkSpaces;
    static constexpr std::size_t kWorkSpacesStartB = kInternalStartB + kWorkSpaces;
    static constexpr std::size_t kWorkSpacesLengthB = kWorkSpacesLengthA;
    static constexpr std::size_t kWorkSpacesStartC = kInternalStartC + kWorkSpaces;
    static constexpr std::size_t kWorkSpacesLengthC = kWorkSpacesLengthA;

    // Offsets for the first early EMW pass relative to either window start.
    // Each successive pass advances by kEarlyPassLength bytes.
    static constexpr std::size_t kEarlyExpanderStart = 0U;
    static constexpr std::size_t kEarlyExpanderLength = kWindowLength / (kEarlyPassCount * 3U);
    static constexpr std::size_t kEarlyMaterialStart = kEarlyExpanderStart + kEarlyExpanderLength;
    static constexpr std::size_t kEarlyMaterialLength = kEarlyExpanderLength;
    static constexpr std::size_t kEarlyWorkSpaceStart = kEarlyMaterialStart + kEarlyMaterialLength;
    static constexpr std::size_t kEarlyWorkSpaceLength = kEarlyExpanderLength;
    static constexpr std::size_t kEarlyPassLength = kEarlyWorkSpaceStart + kEarlyWorkSpaceLength;
    static_assert(kEarlyExpanderLength % 2U == 0U && kEarlyMaterialLength % 2U == 0U && kEarlyWorkSpaceLength % 2U == 0U);
    static_assert(kWindowLength == kEarlyPassCount * kEarlyPassLength);

    // Absolute byte ranges for the four early passes in Window A.
    static constexpr std::size_t kEarlyExpanderStartA = kWindowStartA + kEarlyExpanderStart;
    static constexpr std::size_t kEarlyExpanderLengthA = kEarlyExpanderLength;
    static constexpr std::size_t kEarlyMaterialStartA = kWindowStartA + kEarlyMaterialStart;
    static constexpr std::size_t kEarlyMaterialLengthA = kEarlyMaterialLength;
    static constexpr std::size_t kEarlyWorkSpaceStartA = kWindowStartA + kEarlyWorkSpaceStart;
    static constexpr std::size_t kEarlyWorkSpaceLengthA = kEarlyWorkSpaceLength;

    static constexpr std::size_t kEarlyExpanderStartB = kEarlyExpanderStartA + kEarlyPassLength;
    static constexpr std::size_t kEarlyExpanderLengthB = kEarlyExpanderLength;
    static constexpr std::size_t kEarlyMaterialStartB = kEarlyMaterialStartA + kEarlyPassLength;
    static constexpr std::size_t kEarlyMaterialLengthB = kEarlyMaterialLength;
    static constexpr std::size_t kEarlyWorkSpaceStartB = kEarlyWorkSpaceStartA + kEarlyPassLength;
    static constexpr std::size_t kEarlyWorkSpaceLengthB = kEarlyWorkSpaceLength;

    static constexpr std::size_t kEarlyExpanderStartC = kEarlyExpanderStartB + kEarlyPassLength;
    static constexpr std::size_t kEarlyExpanderLengthC = kEarlyExpanderLength;
    static constexpr std::size_t kEarlyMaterialStartC = kEarlyMaterialStartB + kEarlyPassLength;
    static constexpr std::size_t kEarlyMaterialLengthC = kEarlyMaterialLength;
    static constexpr std::size_t kEarlyWorkSpaceStartC = kEarlyWorkSpaceStartB + kEarlyPassLength;
    static constexpr std::size_t kEarlyWorkSpaceLengthC = kEarlyWorkSpaceLength;

    static constexpr std::size_t kEarlyExpanderStartD = kEarlyExpanderStartC + kEarlyPassLength;
    static constexpr std::size_t kEarlyExpanderLengthD = kEarlyExpanderLength;
    static constexpr std::size_t kEarlyMaterialStartD = kEarlyMaterialStartC + kEarlyPassLength;
    static constexpr std::size_t kEarlyMaterialLengthD = kEarlyMaterialLength;
    static constexpr std::size_t kEarlyWorkSpaceStartD = kEarlyWorkSpaceStartC + kEarlyPassLength;
    static constexpr std::size_t kEarlyWorkSpaceLengthD = kEarlyWorkSpaceLength;
    static_assert(kEarlyWorkSpaceStartD + kEarlyWorkSpaceLengthD == kWindowStartA + kWindowLengthA);

    // Absolute byte ranges for the four early passes in Window B.
    static constexpr std::size_t kEarlyExpanderStartE = kWindowStartB + kEarlyExpanderStart;
    static constexpr std::size_t kEarlyExpanderLengthE = kEarlyExpanderLength;
    static constexpr std::size_t kEarlyMaterialStartE = kWindowStartB + kEarlyMaterialStart;
    static constexpr std::size_t kEarlyMaterialLengthE = kEarlyMaterialLength;
    static constexpr std::size_t kEarlyWorkSpaceStartE = kWindowStartB + kEarlyWorkSpaceStart;
    static constexpr std::size_t kEarlyWorkSpaceLengthE = kEarlyWorkSpaceLength;

    static constexpr std::size_t kEarlyExpanderStartF = kEarlyExpanderStartE + kEarlyPassLength;
    static constexpr std::size_t kEarlyExpanderLengthF = kEarlyExpanderLength;
    static constexpr std::size_t kEarlyMaterialStartF = kEarlyMaterialStartE + kEarlyPassLength;
    static constexpr std::size_t kEarlyMaterialLengthF = kEarlyMaterialLength;
    static constexpr std::size_t kEarlyWorkSpaceStartF = kEarlyWorkSpaceStartE + kEarlyPassLength;
    static constexpr std::size_t kEarlyWorkSpaceLengthF = kEarlyWorkSpaceLength;

    static constexpr std::size_t kEarlyExpanderStartG = kEarlyExpanderStartF + kEarlyPassLength;
    static constexpr std::size_t kEarlyExpanderLengthG = kEarlyExpanderLength;
    static constexpr std::size_t kEarlyMaterialStartG = kEarlyMaterialStartF + kEarlyPassLength;
    static constexpr std::size_t kEarlyMaterialLengthG = kEarlyMaterialLength;
    static constexpr std::size_t kEarlyWorkSpaceStartG = kEarlyWorkSpaceStartF + kEarlyPassLength;
    static constexpr std::size_t kEarlyWorkSpaceLengthG = kEarlyWorkSpaceLength;

    static constexpr std::size_t kEarlyExpanderStartH = kEarlyExpanderStartG + kEarlyPassLength;
    static constexpr std::size_t kEarlyExpanderLengthH = kEarlyExpanderLength;
    static constexpr std::size_t kEarlyMaterialStartH = kEarlyMaterialStartG + kEarlyPassLength;
    static constexpr std::size_t kEarlyMaterialLengthH = kEarlyMaterialLength;
    static constexpr std::size_t kEarlyWorkSpaceStartH = kEarlyWorkSpaceStartG + kEarlyPassLength;
    static constexpr std::size_t kEarlyWorkSpaceLengthH = kEarlyWorkSpaceLength;
    static_assert(kEarlyWorkSpaceStartH + kEarlyWorkSpaceLengthH == kWindowStartB + kWindowLengthB);
};

#endif
