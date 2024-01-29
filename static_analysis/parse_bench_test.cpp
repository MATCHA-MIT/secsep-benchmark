//
// Created by liu on 24-1-17.
//

#include <fstream>
#include <iostream>

#include "include/x64asm.h"
#include "type.h"

using namespace std;
using namespace x64asm;


int main() {
    Assembler assm;
    Code c;

    ifstream ifs("/root/benchmarks/build/src/salsa20/CMakeFiles/standalone_salsa20.dir/standalone_salsa20.c.s");
    ifs >> c;

    if (c.check()) {
        std::cout << "Code is well-formed" << std::endl;
    } else {
        std::cout << "Code is not well-formed" << std::endl;
    }

    std::cout << c;

//    std::cout << c << std::endl;
}
