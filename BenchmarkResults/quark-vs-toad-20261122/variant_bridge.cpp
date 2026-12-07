#include "FourToad.hpp"
extern "C" Cipher *TOAD_FACTORY(const std::size_t *rows, const std::size_t *offsets,
                                std::uint8_t *cache, std::size_t length) {
    std::array<FourToad::Stage, 4> stages;
    for (std::size_t i = 0; i < 4; ++i)
        stages[i] = {rows[2*i], rows[2*i+1], {offsets[4*i], offsets[4*i+1], offsets[4*i+2], offsets[4*i+3]}};
    return new FourToad(stages[0], stages[1], stages[2], stages[3], {cache, length});
}
