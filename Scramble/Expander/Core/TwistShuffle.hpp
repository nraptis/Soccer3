//
//  TwistShuffle.hpp
//  MeanMachine
//
//  Created by Dragon on 5/11/26.
//

#ifndef TwistShuffle_hpp
#define TwistShuffle_hpp

#include "TwistFunctional.hpp"

#include <cstddef>
#include <cstdint>
#include <utility>

class TwistExpander;
class TwistWorkSpace;

class TwistShuffle {
public:
    // One Fisher-Yates pass, using little-endian 16-bit choices.
    // Even calls fix positions from the front; odd calls fix them from the
    // back. Entropy is read forwards in either case. Rejected choices do
    // not advance the destination position.
    // Rejection avoids modulo bias. pBytesRead is an input/output cursor so
    // the remaining entropy can supply the pack's intra-window offsets.
    // A short source returns false, leaving a valid partial permutation.
    // Callers requiring a complete pass must discard that partial result.
    template <typename T>
    static bool ShuffleList16384(T *pList, const std::uint8_t *pEntropy,
                                 std::size_t pLength, std::size_t &pBytesRead,
                                 bool pOdd = false, std::size_t *pSwapsCompleted = nullptr) {
        if (pSwapsCompleted != nullptr) *pSwapsCompleted = 0U;
        if (pList == nullptr || pEntropy == nullptr || pBytesRead > pLength) return false;
        std::size_t aMask = 16383U;
        for (std::size_t aRemaining = 16384U; aRemaining > 1U; --aRemaining) {
            std::size_t aSwap;
            do {
                if (pLength - pBytesRead < 2U) return false;
                aSwap = (static_cast<std::size_t>(pEntropy[pBytesRead]) |
                         (static_cast<std::size_t>(pEntropy[pBytesRead + 1U]) << 8U)) & aMask;
                pBytesRead += 2U;
            } while (aSwap >= aRemaining);
            const std::size_t aPosition = pOdd ? aRemaining - 1U : 16384U - aRemaining;
            const std::size_t aOtherPosition = pOdd ? aPosition - aSwap : aPosition + aSwap;
            const T aHold = pList[aPosition];
            pList[aPosition] = pList[aOtherPosition];
            pList[aOtherPosition] = aHold;
            if (pSwapsCompleted != nullptr) ++*pSwapsCompleted;
            if (((aRemaining - 1U) & (aRemaining - 2U)) == 0U) aMask = aRemaining - 2U;
        }
        return true;
    }

    template <typename T>
    static void                         MoveClaimedToEnd16(bool *pClaimed,
                                                           T *pArray) {
        if ((pClaimed == nullptr) || (pArray == nullptr)) {
            return;
        }

        std::size_t aFrontIndex = 0U;
        std::size_t aUnclaimedCount = 16U;

        while (aFrontIndex < aUnclaimedCount) {
            while ((aFrontIndex < aUnclaimedCount) && (!pClaimed[aFrontIndex])) {
                aFrontIndex++;
            }
            while ((aFrontIndex < aUnclaimedCount) && (pClaimed[aUnclaimedCount - 1U])) {
                aUnclaimedCount--;
            }

            if (aFrontIndex < aUnclaimedCount) {
                aUnclaimedCount--;

                T aHold = pArray[aFrontIndex];
                pArray[aFrontIndex] = pArray[aUnclaimedCount];
                pArray[aUnclaimedCount] = aHold;

                pClaimed[aFrontIndex] = false;
                pClaimed[aUnclaimedCount] = true;
                aFrontIndex++;
            }
        }
    }

    template <typename T>
    static void                         MoveClaimedToEnd32(bool *pClaimed,
                                                           T *pArray) {
        if ((pClaimed == nullptr) || (pArray == nullptr)) {
            return;
        }

        std::size_t aFrontIndex = 0U;
        std::size_t aUnclaimedCount = 32U;

        while (aFrontIndex < aUnclaimedCount) {
            while ((aFrontIndex < aUnclaimedCount) && (!pClaimed[aFrontIndex])) {
                aFrontIndex++;
            }
            while ((aFrontIndex < aUnclaimedCount) && (pClaimed[aUnclaimedCount - 1U])) {
                aUnclaimedCount--;
            }

            if (aFrontIndex < aUnclaimedCount) {
                aUnclaimedCount--;

                T aHold = pArray[aFrontIndex];
                pArray[aFrontIndex] = pArray[aUnclaimedCount];
                pArray[aUnclaimedCount] = aHold;

                pClaimed[aFrontIndex] = false;
                pClaimed[aUnclaimedCount] = true;
                aFrontIndex++;
            }
        }
    }

    //
    // Each supported size intentionally owns a complete loop body. Keep these
    // separate: their constant bounds let the optimizer specialize each hot
    // path independently.
    //
    template <typename T>
    static void                         ShuffleList2(T *pList,
                                                       const std::uint8_t *pEntropy,
                                                       std::size_t pStartIndex,
                                                       std::size_t pCeiling,
                                                       std::size_t pMaxIterations) {
        if ((pList == nullptr) ||
            (pEntropy == nullptr) ||
            (pStartIndex > pCeiling)) {
            return;
        }

        const std::uint8_t *const aEntropyBegin = pEntropy + pStartIndex;
        const std::uint8_t *aEntropyCursor = pEntropy + pCeiling;

        for (std::size_t aIteration = 0U;
             aIteration < pMaxIterations;
             ++aIteration) {
            T *aDestination = pList;
            std::size_t aRemaining = 2U;
            std::size_t aMask = 1U;

            while (aRemaining > 1U) {
                std::size_t aSwapOffset = 0U;

                for (;;) {
                    if (aEntropyCursor <= aEntropyBegin) {
                        return;
                    }

                    --aEntropyCursor;
                    aSwapOffset =
                        static_cast<std::size_t>(*aEntropyCursor) & aMask;

                    if (aSwapOffset < aRemaining) {
                        break;
                    }
                }

                T *const aSwap = aDestination + aSwapOffset;
                T aHold = *aDestination;
                *aDestination = *aSwap;
                *aSwap = aHold;

                ++aDestination;
                --aRemaining;

                if ((aRemaining & (aRemaining - 1U)) == 0U) {
                    aMask = aRemaining - 1U;
                }
            }
        }
    }

    template <typename T>
    static void                         ShuffleList4(T *pList,
                                                       const std::uint8_t *pEntropy,
                                                       std::size_t pStartIndex,
                                                       std::size_t pCeiling,
                                                       std::size_t pMaxIterations) {
        if ((pList == nullptr) ||
            (pEntropy == nullptr) ||
            (pStartIndex > pCeiling)) {
            return;
        }

        const std::uint8_t *const aEntropyBegin = pEntropy + pStartIndex;
        const std::uint8_t *aEntropyCursor = pEntropy + pCeiling;

        for (std::size_t aIteration = 0U;
             aIteration < pMaxIterations;
             ++aIteration) {
            T *aDestination = pList;
            std::size_t aRemaining = 4U;
            std::size_t aMask = 3U;

            while (aRemaining > 1U) {
                std::size_t aSwapOffset = 0U;

                for (;;) {
                    if (aEntropyCursor <= aEntropyBegin) {
                        return;
                    }

                    --aEntropyCursor;
                    aSwapOffset =
                        static_cast<std::size_t>(*aEntropyCursor) & aMask;

                    if (aSwapOffset < aRemaining) {
                        break;
                    }
                }

                T *const aSwap = aDestination + aSwapOffset;
                T aHold = *aDestination;
                *aDestination = *aSwap;
                *aSwap = aHold;

                ++aDestination;
                --aRemaining;

                if ((aRemaining & (aRemaining - 1U)) == 0U) {
                    aMask = aRemaining - 1U;
                }
            }
        }
    }

    template <typename T>
    static void                         ShuffleList8(T *pList,
                                                       const std::uint8_t *pEntropy,
                                                       std::size_t pStartIndex,
                                                       std::size_t pCeiling,
                                                       std::size_t pMaxIterations) {
        if ((pList == nullptr) ||
            (pEntropy == nullptr) ||
            (pStartIndex > pCeiling)) {
            return;
        }

        const std::uint8_t *const aEntropyBegin = pEntropy + pStartIndex;
        const std::uint8_t *aEntropyCursor = pEntropy + pCeiling;

        for (std::size_t aIteration = 0U;
             aIteration < pMaxIterations;
             ++aIteration) {
            T *aDestination = pList;
            std::size_t aRemaining = 8U;
            std::size_t aMask = 7U;

            while (aRemaining > 1U) {
                std::size_t aSwapOffset = 0U;

                for (;;) {
                    if (aEntropyCursor <= aEntropyBegin) {
                        return;
                    }

                    --aEntropyCursor;
                    aSwapOffset =
                        static_cast<std::size_t>(*aEntropyCursor) & aMask;

                    if (aSwapOffset < aRemaining) {
                        break;
                    }
                }

                T *const aSwap = aDestination + aSwapOffset;
                T aHold = *aDestination;
                *aDestination = *aSwap;
                *aSwap = aHold;

                ++aDestination;
                --aRemaining;

                if ((aRemaining & (aRemaining - 1U)) == 0U) {
                    aMask = aRemaining - 1U;
                }
            }
        }
    }

    // SwapShuffle8(list, 4, 12, entropy, 32, 48) makes eight swaps within list[4..11].
    // Read two consecutive bytes per swap. Each byte modulo the list range length
    // selects one position. Both ceilings are exclusive. An unpaired final byte is skipped.
    template <typename T>
    static void SwapShuffle8(T *pList, std::size_t pListStartIndex, std::size_t pListCeiling,
                             const std::uint8_t *pEntropy, std::size_t pEntropyStartIndex, std::size_t pEntropyCeiling) {
        if (pList == nullptr || pEntropy == nullptr ||
            pListStartIndex >= pListCeiling || pEntropyStartIndex >= pEntropyCeiling) {
            return;
        }

        const std::size_t aListLength = pListCeiling - pListStartIndex;
        for (std::size_t aEntropyIndex = pEntropyStartIndex;
             pEntropyCeiling - aEntropyIndex >= 2U; aEntropyIndex += 2U) {
            const std::size_t aFirstListIndex = pListStartIndex + pEntropy[aEntropyIndex] % aListLength;
            const std::size_t aSecondListIndex = pListStartIndex + pEntropy[aEntropyIndex + 1U] % aListLength;
            std::swap(pList[aFirstListIndex], pList[aSecondListIndex]);
        }
    }

    // SwapShuffle32(list, 4, 12, entropy, 32, 48) makes two swaps within list[4..11].
    // Read two little-endian 32-bit words per swap, in ascending byte order.
    // Each word modulo the list range length selects one of the two positions.
    // Both ceilings are exclusive. A trailing group of fewer than eight bytes is ignored.
    template <typename T>
    static void SwapShuffle32(T *pList, std::size_t pListStartIndex, std::size_t pListCeiling,
                              const std::uint8_t *pEntropy, std::size_t pEntropyStartIndex, std::size_t pEntropyCeiling) {
        if (pList == nullptr || pEntropy == nullptr ||
            pListStartIndex >= pListCeiling || pEntropyStartIndex >= pEntropyCeiling) {
            return;
        }

        const std::size_t aListLength = pListCeiling - pListStartIndex;
        constexpr std::size_t aBytesPerSwap = 2U * sizeof(std::uint32_t);
        for (std::size_t aEntropyIndex = pEntropyStartIndex;
             pEntropyCeiling - aEntropyIndex >= aBytesPerSwap;
             aEntropyIndex += aBytesPerSwap) {
            const std::uint32_t aFirstWord = Load32LE(pEntropy + aEntropyIndex);
            const std::uint32_t aSecondWord = Load32LE(pEntropy + aEntropyIndex + sizeof(std::uint32_t));
            const std::size_t aFirstListIndex = pListStartIndex + aFirstWord % aListLength;
            const std::size_t aSecondListIndex = pListStartIndex + aSecondWord % aListLength;
            std::swap(pList[aFirstListIndex], pList[aSecondListIndex]);
        }
    }

    template <typename T>
    static void                         ShuffleList16(T *pList,
                                                       const std::uint8_t *pEntropy,
                                                       std::size_t pStartIndex,
                                                       std::size_t pCeiling,
                                                       std::size_t pMaxIterations) {
        if ((pList == nullptr) ||
            (pEntropy == nullptr) ||
            (pStartIndex > pCeiling)) {
            return;
        }

        const std::uint8_t *const aEntropyBegin = pEntropy + pStartIndex;
        const std::uint8_t *aEntropyCursor = pEntropy + pCeiling;

        for (std::size_t aIteration = 0U;
             aIteration < pMaxIterations;
             ++aIteration) {
            T *aDestination = pList;
            std::size_t aRemaining = 16U;
            std::size_t aMask = 15U;

            while (aRemaining > 1U) {
                std::size_t aSwapOffset = 0U;

                for (;;) {
                    if (aEntropyCursor <= aEntropyBegin) {
                        return;
                    }

                    --aEntropyCursor;
                    aSwapOffset =
                        static_cast<std::size_t>(*aEntropyCursor) & aMask;

                    if (aSwapOffset < aRemaining) {
                        break;
                    }
                }

                T *const aSwap = aDestination + aSwapOffset;
                T aHold = *aDestination;
                *aDestination = *aSwap;
                *aSwap = aHold;

                ++aDestination;
                --aRemaining;

                if ((aRemaining & (aRemaining - 1U)) == 0U) {
                    aMask = aRemaining - 1U;
                }
            }
        }
    }

    template <typename T>
    static void                         ShuffleList32(T *pList,
                                                       const std::uint8_t *pEntropy,
                                                       std::size_t pStartIndex,
                                                       std::size_t pCeiling,
                                                       std::size_t pMaxIterations) {
        if ((pList == nullptr) ||
            (pEntropy == nullptr) ||
            (pStartIndex > pCeiling)) {
            return;
        }

        const std::uint8_t *const aEntropyBegin = pEntropy + pStartIndex;
        const std::uint8_t *aEntropyCursor = pEntropy + pCeiling;

        for (std::size_t aIteration = 0U;
             aIteration < pMaxIterations;
             ++aIteration) {
            T *aDestination = pList;
            std::size_t aRemaining = 32U;
            std::size_t aMask = 31U;

            while (aRemaining > 1U) {
                std::size_t aSwapOffset = 0U;

                for (;;) {
                    if (aEntropyCursor <= aEntropyBegin) {
                        return;
                    }

                    --aEntropyCursor;
                    aSwapOffset =
                        static_cast<std::size_t>(*aEntropyCursor) & aMask;

                    if (aSwapOffset < aRemaining) {
                        break;
                    }
                }

                T *const aSwap = aDestination + aSwapOffset;
                T aHold = *aDestination;
                *aDestination = *aSwap;
                *aSwap = aHold;

                ++aDestination;
                --aRemaining;

                if ((aRemaining & (aRemaining - 1U)) == 0U) {
                    aMask = aRemaining - 1U;
                }
            }
        }
    }

    template <typename T>
    static void                         ShuffleList64(T *pList,
                                                       const std::uint8_t *pEntropy,
                                                       std::size_t pStartIndex,
                                                       std::size_t pCeiling,
                                                       std::size_t pMaxIterations) {
        if ((pList == nullptr) ||
            (pEntropy == nullptr) ||
            (pStartIndex > pCeiling)) {
            return;
        }

        const std::uint8_t *const aEntropyBegin = pEntropy + pStartIndex;
        const std::uint8_t *aEntropyCursor = pEntropy + pCeiling;

        for (std::size_t aIteration = 0U;
             aIteration < pMaxIterations;
             ++aIteration) {
            T *aDestination = pList;
            std::size_t aRemaining = 64U;
            std::size_t aMask = 63U;

            while (aRemaining > 1U) {
                std::size_t aSwapOffset = 0U;

                for (;;) {
                    if (aEntropyCursor <= aEntropyBegin) {
                        return;
                    }

                    --aEntropyCursor;
                    aSwapOffset =
                        static_cast<std::size_t>(*aEntropyCursor) & aMask;

                    if (aSwapOffset < aRemaining) {
                        break;
                    }
                }

                T *const aSwap = aDestination + aSwapOffset;
                T aHold = *aDestination;
                *aDestination = *aSwap;
                *aSwap = aHold;

                ++aDestination;
                --aRemaining;

                if ((aRemaining & (aRemaining - 1U)) == 0U) {
                    aMask = aRemaining - 1U;
                }
            }
        }
    }

    template <typename T>
    static void                         ShuffleList128(T *pList,
                                                       const std::uint8_t *pEntropy,
                                                       std::size_t pStartIndex,
                                                       std::size_t pCeiling,
                                                       std::size_t pMaxIterations) {
        if ((pList == nullptr) ||
            (pEntropy == nullptr) ||
            (pStartIndex > pCeiling)) {
            return;
        }

        const std::uint8_t *const aEntropyBegin = pEntropy + pStartIndex;
        const std::uint8_t *aEntropyCursor = pEntropy + pCeiling;

        for (std::size_t aIteration = 0U;
             aIteration < pMaxIterations;
             ++aIteration) {
            T *aDestination = pList;
            std::size_t aRemaining = 128U;
            std::size_t aMask = 127U;

            while (aRemaining > 1U) {
                std::size_t aSwapOffset = 0U;

                for (;;) {
                    if (aEntropyCursor <= aEntropyBegin) {
                        return;
                    }

                    --aEntropyCursor;
                    aSwapOffset =
                        static_cast<std::size_t>(*aEntropyCursor) & aMask;

                    if (aSwapOffset < aRemaining) {
                        break;
                    }
                }

                T *const aSwap = aDestination + aSwapOffset;
                T aHold = *aDestination;
                *aDestination = *aSwap;
                *aSwap = aHold;

                ++aDestination;
                --aRemaining;

                if ((aRemaining & (aRemaining - 1U)) == 0U) {
                    aMask = aRemaining - 1U;
                }
            }
        }
    }

    template <typename T>
    static void                         ShuffleList256(T *pList,
                                                       const std::uint8_t *pEntropy,
                                                       std::size_t pStartIndex,
                                                       std::size_t pCeiling,
                                                       std::size_t pMaxIterations) {
        if ((pList == nullptr) ||
            (pEntropy == nullptr) ||
            (pStartIndex > pCeiling)) {
            return;
        }

        const std::uint8_t *const aEntropyBegin = pEntropy + pStartIndex;
        const std::uint8_t *aEntropyCursor = pEntropy + pCeiling;

        for (std::size_t aIteration = 0U;
             aIteration < pMaxIterations;
             ++aIteration) {
            T *aDestination = pList;
            std::size_t aRemaining = 256U;
            std::size_t aMask = 255U;

            while (aRemaining > 1U) {
                std::size_t aSwapOffset = 0U;

                for (;;) {
                    if (aEntropyCursor <= aEntropyBegin) {
                        return;
                    }

                    --aEntropyCursor;
                    aSwapOffset =
                        static_cast<std::size_t>(*aEntropyCursor) & aMask;

                    if (aSwapOffset < aRemaining) {
                        break;
                    }
                }

                T *const aSwap = aDestination + aSwapOffset;
                T aHold = *aDestination;
                *aDestination = *aSwap;
                *aSwap = aHold;

                ++aDestination;
                --aRemaining;

                if ((aRemaining & (aRemaining - 1U)) == 0U) {
                    aMask = aRemaining - 1U;
                }
            }
        }
    }
    
};

#endif /* TwistShuffle_hpp */
