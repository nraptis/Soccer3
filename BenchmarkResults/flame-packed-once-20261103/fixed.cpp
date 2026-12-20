#include "FlameToadCipher.hpp"
#include <array>
namespace { std::array<std::uint8_t,1048576/4> aCache; }
extern "C" Cipher *MakeFixed(unsigned a,unsigned b,const std::size_t *r){return new FlameToadCipher(a,b,r[0],r[1],r[2],r[3],aCache);}
