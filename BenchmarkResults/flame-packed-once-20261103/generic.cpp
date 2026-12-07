#include "OriginalFlameToadCipher.hpp"
extern "C" Cipher *MakeGeneric(unsigned a,unsigned b,const std::size_t *r){return new OriginalFlameToadCipher(a,b,r[0],r[1],r[2],r[3]);}
