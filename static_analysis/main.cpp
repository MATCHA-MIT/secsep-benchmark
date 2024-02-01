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
    Code code;
    std::unordered_map<std::string, CodeType> code_type_map;

    std::ifstream ifs("/root/benchmarks/build/src/salsa20/CMakeFiles/standalone_salsa20.dir/standalone_salsa20.c.s");

    ifs >> code;
    split_functions(code, code_type_map);

//    for(auto &a : code_type_map) {
//        std::cout << "Function " << a.first << std::endl;
//        std::cout << a.second.code << std::endl;
//    }

    auto &salsa20_block_type = code_type_map["salsa20_block"];
    std::cout << salsa20_block_type.code << std::endl;
    salsa20_block_type.naive_type();
    salsa20_block_type.type_prop_bb();
    salsa20_block_type.write_label_type(std::cout);

    ifs.clear();
    ifs.seekg(0);

    mem.add_static_var(ifs);
    std::cout << mem;

    ifs.close();

//    code_type.naive_type();


    return 0;
}
