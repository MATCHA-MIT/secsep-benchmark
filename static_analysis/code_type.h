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
        // Note this function may ruin taint status, this should only be used before taint analysis.
        // Bwd propagation
        for (size_t i = code.size() - 1; i > 0; i--) {
            auto &curr_inst = code[i];
            if (curr_inst.is_uncond_jump()) continue; // Block at uncond jump!!! Should not block at label!!!
            auto &curr_type = type[i];
            auto &last_type = type[i - 1];
            uint64_t dest_reg = TOTAL_REG;
            // TODO: We should handle push later.
            if (is_type_gp_register(curr_inst.type(0))) {
                dest_reg = curr_inst.get_operand<R>(0).hash();
            }
            // Bwd propagate types of reg that is not changed by curr_inst
//            std::cout << curr_inst << std::endl;
            for (size_t j = 0; j < TOTAL_REG; j++) {
                if (j == dest_reg || j == rsp.hash()) continue;
                if (determine_data_type(curr_type[j]) != PTR) continue;
                auto t = determine_data_type(last_type[j]);
                if (t == IDX) {
                    std::cerr << curr_inst << " bwd type conflict at reg " << r64s[j] << std::endl;
                } else if (t == PTR) {
                    if (!last_type[j]->update_ptr(curr_type[j], 0, false)) {
                        std::cerr << curr_inst << " bwd ptr obj id conflict at reg " << r64s[j] << std::endl;
                    }
                } else {
                    last_type[j] = std::make_shared<Ptr>(*(std::dynamic_pointer_cast<Ptr>(curr_type[j])), 0, false);
                }
            }
            // Bwd propagate types of dest reg
            if (dest_reg == TOTAL_REG) continue;
            if (determine_data_type(curr_type[dest_reg]) != PTR) continue;
            uint64_t prop_src = TOTAL_REG;
            if (curr_inst.is_lea()) {
                // NOTE: We assume only base can be pointer.
                // TODO: Maybe we need to fix this later.
                assert(is_type_typical_memory(curr_inst.type(1)));
                const auto &src_op = curr_inst.get_operand<Mem>(1);
                prop_src = src_op.get_base().hash();
            } else if (is_type_gp_register(curr_inst.type(1))) {
                auto curr_opcode = curr_inst.get_opcode();
                if (curr_opcode == MOV_R64_R64 || curr_opcode == MOV_R64_R64_1) {
                    prop_src = curr_inst.get_operand<R>(1).hash();
                } else if ((curr_opcode >= ADD_R64_IMM32 && curr_opcode <= ADD_R64_R64_1) ||
                        (curr_opcode >= SUB_R64_IMM32 && curr_opcode <= SUB_R64_R64_1)) {
                    prop_src = curr_inst.get_operand<R>(0).hash();
                }
                // TODO: Any other cases?
            }
            // NOTE: VERY IMPORTANT! We should never udpate rsp from this!!!
            if (prop_src == TOTAL_REG || prop_src == rsp.hash()) continue;

            auto t = determine_data_type(last_type[prop_src]);
            if (t == IDX) {
                std::cerr << curr_inst << " bwd type conflict at reg " << r64s[prop_src] << std::endl;
            } else if (t == PTR) {
                if (!last_type[prop_src]->update_ptr(curr_type[dest_reg], 0, false)) {
                    std::cerr << curr_inst << " bwd ptr obj id conflict at reg " << r64s[prop_src] << std::endl;
                }
            } else {
                last_type[prop_src] = std::make_shared<Ptr>(*(std::dynamic_pointer_cast<Ptr>(curr_type[dest_reg])), 0, false);
            }
        }

        // TODO: Think about whether we could/should have fwd propagation here!
        // Fwd propagation
        for (size_t i = 1; i < code.size(); i++) {
            auto &curr_inst = code[i];
            if (curr_inst.is_uncond_jump()) continue; // Block at uncond jump!!! Should not block at label!!!
            auto &curr_type = type[i];
            auto &last_type = type[i - 1];
            uint64_t dest_reg = TOTAL_REG;
            // TODO: We should handle push later.
            if (is_type_gp_register(curr_inst.type(0))) {
                dest_reg = curr_inst.get_operand<R>(0).hash();
            }
            // Fwd propagate types of reg that is not changed by curr_inst
            for (size_t j = 0; j < TOTAL_REG; j++) {
                if (j == dest_reg || j == rsp.hash()) continue;
                if (determine_data_type(last_type[j]) != PTR) continue;
                auto t = determine_data_type(curr_type[j]);
                if (t == IDX) {
                    std::cerr << curr_inst << " bwd type conflict at reg " << r64s[j] << std::endl;
                } else if (t == PTR) {
                    if (!curr_type[j]->update_ptr(last_type[j], 0, false)) {
                        std::cerr << curr_inst << " bwd ptr obj id conflict at reg " << r64s[j] << std::endl;
                    }
                } else {
                    curr_type[j] = std::make_shared<Ptr>(*(std::dynamic_pointer_cast<Ptr>(last_type[j])), 0, false);
                }
            }
            // Fwd propagate of dest reg
            if (dest_reg == TOTAL_REG || dest_reg == rsp.hash()) continue;
            uint64_t prop_src = TOTAL_REG;
            if (curr_inst.is_lea()) {
                // NOTE: We assume only base can be pointer.
                // TODO: Maybe we need to fix this later.
                assert(is_type_typical_memory(curr_inst.type(1)));
                const auto &src_op = curr_inst.get_operand<Mem>(1);
                prop_src = src_op.get_base().hash();
            } else if (is_type_gp_register(curr_inst.type(1))) {
                auto curr_opcode = curr_inst.get_opcode();
                if (curr_opcode == MOV_R64_R64 || curr_opcode == MOV_R64_R64_1) {
                    prop_src = curr_inst.get_operand<R>(1).hash();
                } else if ((curr_opcode >= ADD_R64_IMM32 && curr_opcode <= ADD_R64_R64_1) ||
                           (curr_opcode >= SUB_R64_IMM32 && curr_opcode <= SUB_R64_R64_1)) {
                    prop_src = curr_inst.get_operand<R>(0).hash();
                }
                // TODO: Any other cases?
            }
            if (prop_src == TOTAL_REG) continue;
            auto src_t = determine_data_type(last_type[prop_src]);
            if (src_t != PTR) continue;
            auto dest_t = determine_data_type(curr_type[dest_reg]);
            if (dest_t == IDX) {
                std::cerr << curr_inst << " bwd type conflict at reg " << r64s[dest_reg] << std::endl;
            } else if (dest_t == PTR) {
                if (!curr_type[dest_reg]->update_ptr(last_type[prop_src], 0, false)) {
                    std::cerr << curr_inst << " bwd ptr obj id conflict at reg " << r64s[dest_reg] << std::endl;
                }
            } else {
                curr_type[dest_reg] = std::make_shared<Ptr>(*(std::dynamic_pointer_cast<Ptr>(last_type[prop_src])), 0, false);
            }
        }
    }

    void type_prop_across_branch() {
        // NOTE: We do not include function call/ret here!
        std::unordered_map<std::string, std::array<std::shared_ptr<Data>, TOTAL_REG>> label_type_map;
        for (size_t i = 0; i < code.size(); i++) {
            auto &curr_inst = code[i];
            if (curr_inst.is_any_jump()) {
                if (curr_inst.type(0) != Type::LABEL) {
                    std::cerr << "Cannot handle " << curr_inst << std::endl;
                    continue;
                }
            } else if (!curr_inst.is_label_defn()) {
                continue;
            }
            auto &label = curr_inst.get_operand<Label>(0).get_text();
            auto curr_type = type[i];
            auto it = label_type_map.find(label);
            if (it == label_type_map.end()) {
                label_type_map.emplace(label, curr_type);
            } else {
                auto &find_type = it->second;
                for (size_t j = 0; j < TOTAL_REG; j++) {
                    // TODO: Add more detailed comparison and propagation later!!!
                    if (determine_data_type(curr_type[j]) != determine_data_type(find_type[j])) {
                        std::cerr << "Type does not match at label " << label << " reg " << r64s[j] << std::endl;
                    } else {

                    }
                }
            }
        }
    }

    void init_static_mem(const std::vector<std::pair<std::string, uint64_t>> &static_var_list) {
        mem.add_static_var(static_var_list);
    }

    void init_para_mem_raw() {
        if (type.empty()) return;
        auto &init_type = type[0];
        for (size_t i = 0; i < TOTAL_REG; i++) {
            if (i == rsp.hash()) continue;
            if (determine_data_type(init_type[i]) == PTR) {
                auto key = mem.add_group();
                auto success = init_type[i]->update_ptr(key, 0, false);
                assert(success);
            }
        }
    }

    void init_func_para(std::unordered_map<GroupKey, std::shared_ptr<Data>> &para_reg_type) {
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

    std::ostream &write_type(std::ostream &os) {
        os << "Inst";
        for (size_t j = 0; j < TOTAL_REG; j++) {
            os << "\t" << r64s[j];
        }
        os << std::endl;
        for (size_t i = 0; i < code.size(); i++) {
            if (!code[i].is_label_defn()) {
                os << "  ";
            }
            os << code[i];
            for (auto & a : type[i]) {
                os << "\t";
                if (a == nullptr) continue;
                os << *a;
            }
            os << std::endl;
        }
        return os;
    }
};

void split_functions(Code &code, std::unordered_map<std::string, CodeType> &function_map) {
    auto function_begin = code.begin();
    auto it = code.begin();
    if (function_begin == code.end()) return;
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
