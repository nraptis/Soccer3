#include "QuirkCipher.hpp"
extern "C" __attribute__((flatten)) void QuirkHighASeal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<true, false, false, false, false>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkHighAUnseal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<true, true, false, false, false>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkHighBSeal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<true, false, false, false, true>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkHighBUnseal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<true, true, false, false, true>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkHighCSeal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<true, false, false, true, false>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkHighCUnseal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<true, true, false, true, false>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkHighDSeal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<true, false, false, true, true>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkHighDUnseal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<true, true, false, true, true>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkHighESeal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<true, false, true, false, false>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkHighEUnseal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<true, true, true, false, false>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkHighFSeal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<true, false, true, false, true>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkHighFUnseal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<true, true, true, false, true>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkHighGSeal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<true, false, true, true, false>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkHighGUnseal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<true, true, true, true, false>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkHighHSeal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<true, false, true, true, true>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkHighHUnseal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<true, true, true, true, true>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkLowASeal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<false, false, false, false, false>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkLowAUnseal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<false, true, false, false, false>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkLowBSeal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<false, false, false, false, true>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkLowBUnseal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<false, true, false, false, true>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkLowCSeal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<false, false, false, true, false>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkLowCUnseal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<false, true, false, true, false>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkLowDSeal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<false, false, false, true, true>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkLowDUnseal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<false, true, false, true, true>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkLowESeal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<false, false, true, false, false>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkLowEUnseal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<false, true, true, false, false>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkLowFSeal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<false, false, true, false, true>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkLowFUnseal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<false, true, true, false, true>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkLowGSeal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<false, false, true, true, false>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkLowGUnseal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<false, true, true, true, false>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkLowHSeal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<false, false, true, true, true>(windows,source,dest,length);
}
extern "C" __attribute__((flatten)) void QuirkLowHUnseal(
    const std::array<std::size_t,3> &windows, const std::uint8_t *source,
    std::uint8_t *dest, std::size_t length) {
    QuirkDetail::Transform<false, true, true, true, true>(windows,source,dest,length);
}
