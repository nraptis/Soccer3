#include "TESTQuirkHighNEON.hpp"
extern "C" bool QuirkNEONProbe(const TESTQuirkHigh *plan, const std::uint8_t *source,
                               std::uint8_t *dest, std::size_t length) {
    return TESTQuirkHighNEON::SealData(*plan, source, dest, length);
}
extern "C" bool QuirkNEONInverseProbe(const TESTQuirkHigh *plan, const std::uint8_t *source,
                                      std::uint8_t *dest, std::size_t length) {
    return TESTQuirkHighNEON::UnsealData(*plan, source, dest, length);
}
