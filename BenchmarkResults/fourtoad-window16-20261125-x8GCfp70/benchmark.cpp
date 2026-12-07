#include "FourToadKernel.hpp"
#include "QBTests.hpp"
#include <array>
#include <cstdio>
#include <cstdlib>
#include <vector>

// Human-facing before/after diagnostic. QBTests owns the timing gates.
// Arguments: new report directory, logical window bytes (64 or 16), fine offsets (0 or 1).
int main(int argc, char **argv) {
    if (argc != 4) {
        return 2;
    }
    const auto windowBytes = static_cast<std::size_t>(std::strtoul(argv[2], nullptr, 10));
    const bool fine = std::strtoul(argv[3], nullptr, 10) != 0U;
    std::array<FourToadKernel::Stage, 4> stages{{
        {0U, 3U, {2053U, 6151U, 10007U, 14009U}},
        {1U, 6U, {123U, 4917U, 13083U, 11019U}},
        {5U, 7U, {1555U, 8010U, 5801U, 14221U}},
        {2U, 4U, {339U, 7260U, 9743U, 15877U}}
    }};
    for (std::size_t stage = 0U; stage < stages.size(); ++stage) {
        for (std::size_t lane = 0U; lane < 4U; ++lane) {
            stages[stage].mWindowRotations[lane] *= 64U / windowBytes;
            if (fine) {
                stages[stage].mWindowRotations[lane] += (stage + lane) % 4U;
            }
        }
    }
    std::vector<std::uint8_t> packed(Kernel::kBlockBytes / 4U);
    FourToadKernel kernel(stages[0], stages[1], stages[2], stages[3], packed);
    const std::array entries{QBTests::Entry{"FourToad windows", "FourToadKernel", &kernel}};
    std::printf("Logical window: %zu bytes | Offsets: %s\n", windowBytes,
                fine ? "new 16-byte granularity" : "same physical offsets as baseline");
    return QBTests::Execute(entries, 1000U, 0.1, 0.1, argv[1]) ? 0 : 1;
}
