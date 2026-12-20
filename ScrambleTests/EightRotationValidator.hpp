//
//  EightRotationValidator.hpp
//  ScrambleTests
//
//  Created by Icarus Black on 11/4/26.
//

#ifndef EightRotationValidator_hpp
#define EightRotationValidator_hpp

#define RWIN_SIZE 4096U

#include <cstddef>

class EightRotationValidator {
public:
    
    static bool                     Valid(std::size_t *pRotationArray, std::size_t pRotationArrayCount);
    
    
};

#endif /* EightRotationValidator_hpp */
