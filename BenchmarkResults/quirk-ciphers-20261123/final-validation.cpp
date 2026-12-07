#include "ScrambleTests/Cipher_Classics/QuirkCipherChecks.hpp"
#include "Tools/SweepCipherNames.hpp"
#include <cstdio>
int main() {
    TESTQuirkLowChecks::CheckValidation();
    QuirkCipherChecks::CheckValidationAndZero();
    std::puts("PASS: final Low validation (including invalid NEON operator), production error codes and Zero.");
}
