#include "FlameToadCipher.hpp"
extern "C" Cipher *MakeGeneric(unsigned a,unsigned b,const std::size_t *r) {
 return new FlameToadCipher(a,b,r[0],r[1],r[2],r[3]);
}
