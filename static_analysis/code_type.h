//
// Created by shixinsong on 1/29/24.
//

#ifndef GEM5_BENCHMARKS_CODE_TYPE_H
#define GEM5_BENCHMARKS_CODE_TYPE_H

#include <fstream>
#include <array>

#include "include/x64asm.h"
#include "type.h"

using namespace x64asm;

class CodeType {
private:
    static const uint64_t TOTAL_REG = 16;

    /** type[i] refers to reg type after executing code[i] */
    std::vector<std::array<std::shared_ptr<Data>, TOTAL_REG>> type;

    void partial_init() {
        // Init type with nullptr
        type.resize(code.size());

        // Init rsp type
        for (auto &type_array : type) {
            type_array[rsp.hash()] = std::make_shared<Ptr>(MemType::STACK_ID, 0, true);
        }
    }

public:
    Code code;

    MemType mem;

    CodeType() = default;

    template <typename InItr>
    CodeType(InItr begin, InItr end) : code(begin, end) {
        partial_init();
    }

    void init(std::ifstream &ifs) {
        // Init code
        ifs >> code;

        // Init type with nullptr
        type.resize(code.size());

        // Init rsp type
        for (auto &type_array : type) {
            type_array[rsp.hash()] = std::make_shared<Ptr>(MemType::STACK_ID, 0, true);
        }
    }

    /** Plan to generate the type
     * 1. For each inst, if ld/st, addr base reg -> ptr (what if two reg in the addr?)
     * 2. Init function para type?
     * 3. For each BB, do simple type propagation in the BB (fwd + bwd should be enough)
     * 4. Use ctrl-flw analysis to connect types of BBs. */
    void naive_type() {
        for (size_t i = 1; i < code.size(); i++) {
            auto &inst = code[i];
            auto &type_array = type[i - 1];
            if (!inst.is_explicit_memory_dereference()) {
             continue;
            }
            for (size_t j = 0; j < 2; j++) {
                if (!is_type_typical_memory(inst.type(j))) continue;
                const auto &mem_op = inst.get_operand<Mem>(j);
                const auto &base_reg_hash = mem_op.get_base().hash();
                const auto &imm = mem_op.get_disp();
                if ((!imm.is_label()) &&
                 base_reg_hash < TOTAL_REG &&
                 type_array[base_reg_hash] == nullptr) {
                 type_array[base_reg_hash] = std::make_shared<Ptr>();
                }
            }
        }
    }

    /** Type prop inside each basic block */
    void type_prop_bb() {
        // Bwd propagation
        for (size_t i = code.size(); i > 0; i--) {
            auto &curr_inst = code[i];
            if (curr_inst.is_label_defn()) continue; // block boundary
            auto &curr_type = type[i];
            auto &last_type = type[i - 1];
            uint64_t dest_reg = TOTAL_REG;
            if (is_type_gp_register(curr_inst.type(0))) {
                dest_reg = curr_inst.get_operand<R>(0).hash();
            }
            // Bwd propagate types of reg that is not changed by curr_inst
            for (size_t j = 0; j < TOTAL_REG; j++) {
                if (j == dest_reg || j == rsp.hash()) continue;
                std::shared_ptr<Ptr> curr_type_ptr = std::dynamic_pointer_cast<Ptr>(curr_type[j]);
                if (curr_type_ptr == nullptr) continue;
                std::shared_ptr<Idx> last_type_idx = std::dynamic_pointer_cast<Idx>(last_type[j]);
                std::shared_ptr<Ptr> last_type_ptr = std::dynamic_pointer_cast<Ptr>(last_type[j]);
                if (last_type_ptr != nullptr) {
                    std::cerr << curr_inst << " bwd type conflict at reg " << r64s[j] << std::endl;
                } else if (last_type_ptr != nullptr) {
                    if (last_type_ptr->obj_id() != MemType::NULL_ID) {
                        if (curr_type_ptr->obj_id() != MemType::NULL_ID && curr_type_ptr->obj_id() != last_type_ptr->obj_id()) {
                            std::cerr << curr_inst << " bwd ptr obj id conflict at reg " << r64s[j] << std::endl;
                        }
                    } else {
                        last_type_ptr->update(*curr_type_ptr, 0, false);
                    }
                } else {
                    last_type[j] = std::make_shared<Ptr>(*curr_type_ptr, 0, false);
                }
            }
            // TODO: Bwd propagate types of dest reg
            if (dest_reg == TOTAL_REG) continue;
            std::shared_ptr<Ptr> curr_type_ptr = std::dynamic_pointer_cast<Ptr>(curr_type[dest_reg]);
            if (curr_type_ptr == nullptr) continue;
            uint64_t prop_src = TOTAL_REG;
            if (curr_inst.is_lea()) {
                // NOTE: We assume only base can be pointer.
                // TODO: Maybe we need to fix this later.
                assert(is_type_typical_memory(curr_inst.type(1)));
                const auto &src_op = curr_inst.get_operand<Mem>(1);
                prop_src = src_op.get_base().hash();
            } else if (is_type_gp_register(curr_inst.type(1))) {
                if (curr_inst.get_opcode() == MOV_R64_R64 || curr_inst.get_opcode() == MOV_R64_R64_1) {
                    prop_src = curr_inst.get_operand<R>(1).hash();
                }
                // TODO: add idx ptr
                //
                // TODO: Any other cases?
            }
            // NOTE: VERY IMPORTANT! We should never udpate rsp from this!!!
            if (prop_src == rsp.hash()) continue;
            // TODO: Change this into a function to make code cleaner
            std::shared_ptr<Idx> last_type_idx = std::dynamic_pointer_cast<Idx>(last_type[prop_src]);
            std::shared_ptr<Ptr> last_type_ptr = std::dynamic_pointer_cast<Ptr>(last_type[prop_src]);
            if (last_type_ptr != nullptr) {
                std::cerr << curr_inst << " bwd type conflict at reg " << r64s[prop_src] << std::endl;
            } else if (last_type_ptr != nullptr) {
                if (last_type_ptr->obj_id() != MemType::NULL_ID) {
                    if (curr_type_ptr->obj_id() != MemType::NULL_ID && curr_type_ptr->obj_id() != last_type_ptr->obj_id()) {
                        std::cerr << curr_inst << " bwd ptr obj id conflict at reg " << r64s[prop_src] << std::endl;
                    }
                } else {
                    last_type_ptr->update(*curr_type_ptr, 0, false);
                }
            } else {
                last_type[prop_src] = std::make_shared<Ptr>(*curr_type_ptr, 0, false);
            }
        }

        // Fwd propagation
        for (size_t i = 1; i < code.size(); i++) {
            auto &curr_inst = code[i];
            if (curr_inst.is_label_defn()) continue; // block boundary
            auto &curr_type = type[i];
            auto &last_type = type[i - 1];
            // TODO: Finish this
        }
    }

    void type_prop_across_bb() {

    }

    void init_func_para(std::unordered_map<uint64_t, std::shared_ptr<Data>> &para_reg_type) {
        for (auto &t : para_reg_type) {

        }
    }

    std::ostream &write_label_type(std::ostream &os) {
        for (size_t i = 0; i < code.size(); i++) {
            if (code[i].is_label_defn()) {
                os << code[i];
                for (size_t j = 0; j < type[i].size(); j++) {
                    auto &a = type[i][j];
                    if (a == nullptr) continue;
                    os << "\t" << r64s[j] << *a;
                }
                os << std::endl;
            }
        }
        return os;
    }
};

void split_functions(Code &code, std::unordered_map<std::string, CodeType> &function_map) {
    auto function_begin = code.begin();
    auto it = code.begin();
    if (!function_begin->is_label_defn()) {
        std::cout << "First inst is not a label stop." << std::endl;
        return;
    }
    auto curr_label = function_begin->get_operand<Label>(0).get_text();
    if (curr_label[0] == '.') {
        std::cout << curr_label << std::endl;
        std::cout << "First inst is not function label,stop." << std::endl;
        return;
    }
    for (it = code.begin() + 1; it != code.end(); it++) {
        if (!it->is_label_defn()) continue;
        auto &label = it->get_operand<Label>(0).get_text();
        if (label[0] == '.') continue;
        function_map.emplace(curr_label, CodeType(function_begin, it));
        function_begin = it;
        curr_label = label;
    }
    function_map.emplace(curr_label, CodeType(function_begin, it));
}

#endif //GEM5_BENCHMARKS_CODE_TYPE_H
