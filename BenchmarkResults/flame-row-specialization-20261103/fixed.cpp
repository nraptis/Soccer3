#include "FlameToadFixed.hpp"
extern "C" Cipher *MakeFixed(unsigned a,unsigned b,const std::size_t *r) {
 switch(a*8U+b) {
 case 2: return new FlameToadFixed<0,2>(r[0],r[1],r[2],r[3]);
 case 3: return new FlameToadFixed<0,3>(r[0],r[1],r[2],r[3]);
 case 4: return new FlameToadFixed<0,4>(r[0],r[1],r[2],r[3]);
 case 5: return new FlameToadFixed<0,5>(r[0],r[1],r[2],r[3]);
 case 6: return new FlameToadFixed<0,6>(r[0],r[1],r[2],r[3]);
 case 11: return new FlameToadFixed<1,3>(r[0],r[1],r[2],r[3]);
 case 12: return new FlameToadFixed<1,4>(r[0],r[1],r[2],r[3]);
 case 13: return new FlameToadFixed<1,5>(r[0],r[1],r[2],r[3]);
 case 14: return new FlameToadFixed<1,6>(r[0],r[1],r[2],r[3]);
 case 15: return new FlameToadFixed<1,7>(r[0],r[1],r[2],r[3]);
 case 20: return new FlameToadFixed<2,4>(r[0],r[1],r[2],r[3]);
 case 21: return new FlameToadFixed<2,5>(r[0],r[1],r[2],r[3]);
 case 22: return new FlameToadFixed<2,6>(r[0],r[1],r[2],r[3]);
 case 23: return new FlameToadFixed<2,7>(r[0],r[1],r[2],r[3]);
 case 29: return new FlameToadFixed<3,5>(r[0],r[1],r[2],r[3]);
 case 30: return new FlameToadFixed<3,6>(r[0],r[1],r[2],r[3]);
 case 31: return new FlameToadFixed<3,7>(r[0],r[1],r[2],r[3]);
 case 38: return new FlameToadFixed<4,6>(r[0],r[1],r[2],r[3]);
 case 39: return new FlameToadFixed<4,7>(r[0],r[1],r[2],r[3]);
 case 47: return new FlameToadFixed<5,7>(r[0],r[1],r[2],r[3]);
 default:return nullptr;
 }
}
