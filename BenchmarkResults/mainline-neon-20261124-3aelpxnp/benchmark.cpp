#include "QBTests.hpp"
#include <FourToad.hpp>
#include <FourCrow.hpp>
#include <FourRaven.hpp>
#include <vector>
#include <cstdint>
int main(int argc, char **argv) {
    constexpr std::size_t n=1048576U;
    std::vector<std::uint8_t> material(n),keys(n/4U);
    std::uint32_t state=20261124U;
    for(auto &b:material){state=state*1664525U+1013904223U;b=static_cast<std::uint8_t>(state>>24U);}
    FourToad toad({0U,3U,{2053U,6151U,10007U,14009U}},
                  {1U,6U,{123U,4917U,13083U,11019U}},
                  {5U,7U,{1555U,8010U,5801U,14221U}},
                  {2U,4U,{339U,7260U,9743U,15877U}},keys);
    FourCrow crow({0x05U,131071U},{0x50U,524321U});
    FourRaven raven({0x05U,131071U},{0x50U,524321U},material.data());
    const QBTests::Entry entries[]={{"Mainline","FourToad",&toad},{"Mainline","FourCrow",&crow},{"Mainline","FourRaven",&raven}};
    return QBTests::Execute(entries,300U,0.1,0.1,argc>1?argv[1]:nullptr)?0:1;
}
