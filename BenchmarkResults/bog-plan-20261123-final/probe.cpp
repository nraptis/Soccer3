#include "ScrambleTests/__CipherMock/TESTBogNEON.hpp"
extern "C" __attribute__((flatten)) void BogAASeal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kA,TESTBog::PackOrder::kABC,false>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogAAUnseal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kA,TESTBog::PackOrder::kABC,true>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogABSeal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kA,TESTBog::PackOrder::kACB,false>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogABUnseal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kA,TESTBog::PackOrder::kACB,true>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogACSeal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kA,TESTBog::PackOrder::kBAC,false>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogACUnseal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kA,TESTBog::PackOrder::kBAC,true>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogADSeal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kA,TESTBog::PackOrder::kBCA,false>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogADUnseal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kA,TESTBog::PackOrder::kBCA,true>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogAESeal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kA,TESTBog::PackOrder::kCAB,false>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogAEUnseal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kA,TESTBog::PackOrder::kCAB,true>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogAFSeal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kA,TESTBog::PackOrder::kCBA,false>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogAFUnseal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kA,TESTBog::PackOrder::kCBA,true>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogBASeal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kB,TESTBog::PackOrder::kABC,false>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogBAUnseal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kB,TESTBog::PackOrder::kABC,true>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogBBSeal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kB,TESTBog::PackOrder::kACB,false>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogBBUnseal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kB,TESTBog::PackOrder::kACB,true>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogBCSeal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kB,TESTBog::PackOrder::kBAC,false>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogBCUnseal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kB,TESTBog::PackOrder::kBAC,true>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogBDSeal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kB,TESTBog::PackOrder::kBCA,false>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogBDUnseal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kB,TESTBog::PackOrder::kBCA,true>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogBESeal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kB,TESTBog::PackOrder::kCAB,false>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogBEUnseal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kB,TESTBog::PackOrder::kCAB,true>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogBFSeal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kB,TESTBog::PackOrder::kCBA,false>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogBFUnseal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kB,TESTBog::PackOrder::kCBA,true>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogCASeal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kC,TESTBog::PackOrder::kABC,false>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogCAUnseal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kC,TESTBog::PackOrder::kABC,true>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogCBSeal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kC,TESTBog::PackOrder::kACB,false>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogCBUnseal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kC,TESTBog::PackOrder::kACB,true>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogCCSeal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kC,TESTBog::PackOrder::kBAC,false>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogCCUnseal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kC,TESTBog::PackOrder::kBAC,true>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogCDSeal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kC,TESTBog::PackOrder::kBCA,false>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogCDUnseal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kC,TESTBog::PackOrder::kBCA,true>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogCESeal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kC,TESTBog::PackOrder::kCAB,false>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogCEUnseal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kC,TESTBog::PackOrder::kCAB,true>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogCFSeal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kC,TESTBog::PackOrder::kCBA,false>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogCFUnseal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kC,TESTBog::PackOrder::kCBA,true>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogDASeal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kD,TESTBog::PackOrder::kABC,false>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogDAUnseal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kD,TESTBog::PackOrder::kABC,true>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogDBSeal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kD,TESTBog::PackOrder::kACB,false>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogDBUnseal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kD,TESTBog::PackOrder::kACB,true>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogDCSeal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kD,TESTBog::PackOrder::kBAC,false>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogDCUnseal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kD,TESTBog::PackOrder::kBAC,true>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogDDSeal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kD,TESTBog::PackOrder::kBCA,false>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogDDUnseal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kD,TESTBog::PackOrder::kBCA,true>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogDESeal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kD,TESTBog::PackOrder::kCAB,false>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogDEUnseal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kD,TESTBog::PackOrder::kCAB,true>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogDFSeal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kD,TESTBog::PackOrder::kCBA,false>(plan,src,dst,len,begin,end);
}
extern "C" __attribute__((flatten)) void BogDFUnseal(const TESTBog &plan,
const std::uint8_t *src,std::uint8_t *dst,std::size_t len,std::size_t begin,std::size_t end) {
TESTBogNEON::Transform<TESTBog::HotPair::kD,TESTBog::PackOrder::kCBA,true>(plan,src,dst,len,begin,end);
}
