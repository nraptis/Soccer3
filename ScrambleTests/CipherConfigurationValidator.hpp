//
//  CipherConfigurationValidator.hpp
//  ScrambleTests
//
//  Created by Icarus Cley on 12/16/26.
//

#ifndef CipherConfigurationValidator_hpp
#define CipherConfigurationValidator_hpp

#include "SoccerTypes.hpp"

class CipherConfigurationValidator {
public:
    // Check that each stack, pass and kernel exists with the expected kernel types in order.
    static bool Validate(EncryptionStrength pStrength);

private:
    CipherConfigurationValidator() = delete;
};

#endif /* CipherConfigurationValidator_hpp */
