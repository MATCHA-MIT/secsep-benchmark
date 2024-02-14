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

    std::ifstream ifs("build/src/salsa20/CMakeFiles/standalone_salsa20.dir/standalone_salsa20.c.s");
    std::ofstream ofs("static_analysis/test/salsa20_block.tsv");

    if (!ifs.is_open()) {
        std::cout << "Cannot open input file" << std::endl;
    }

    ifs >> code;
    split_functions(code, code_type_map);

    ifs.clear();
    ifs.seekg(0);

    std::vector<std::pair<std::string, uint64_t>> static_var_list;
    MemType::get_static_var_list(ifs, static_var_list);

    mem.add_static_var(static_var_list);
    std::cout << mem;

    for (auto &a : code_type_map) {
        a.second.init_static_mem(static_var_list);
    }

    ifs.close();

//    for(auto &a : code_type_map) {
//        std::cout << "Function " << a.first << std::endl;
//        std::cout << a.second.code << std::endl;
//    }

    auto &salsa20_block_type = code_type_map["salsa20_block"];
    std::cout << salsa20_block_type.code << std::endl;
    salsa20_block_type.init_reg_is_para();
    salsa20_block_type.naive_type();
    salsa20_block_type.naive_type_prop();
//    salsa20_block_type.write_label_type(std::cout);
//    salsa20_block_type.type_prop_across_branch();
    salsa20_block_type.init_para_raw();
    salsa20_block_type.mem.write_mem(std::cout);

    salsa20_block_type.fine_type_prop();
    salsa20_block_type.fine_type_bb_prop();

//    salsa20_block_type.gen_type();
//    salsa20_block_type.gen_all_loop_invariance();
//    salsa20_block_type.gen_all_loop_invariance();
//
//    salsa20_block_type.gen_mem_access();

//    salsa20_block_type.final_init();

    if (ofs.is_open()) {
        salsa20_block_type.write_type(ofs);
    } else {
        std::cout << "Cannot open output file" << std::endl;
    }

    ofs.close();

    return 0;
}
