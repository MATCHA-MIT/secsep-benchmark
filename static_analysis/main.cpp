//
// Created by shixinsong on 1/29/24.
//

#include <fstream>
#include <iostream>

#include "include/x64asm.h"
#include "type.h"
#include "code_type.h"

using namespace x64asm;


int main() {
    MemType mem;
    CodeType code_type;

    std::ifstream ifs("/root/benchmarks/build/src/salsa20/CMakeFiles/standalone_salsa20.dir/standalone_salsa20.c.s");

    code_type.init(ifs);

    ifs.clear();
    ifs.seekg(0);

    mem.add_static_var(ifs);
    std::cout << mem;

    ifs.close();

    code_type.naive_type();


    return 0;
}
