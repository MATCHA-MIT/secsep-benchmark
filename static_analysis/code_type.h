//
// Created by shixinsong on 1/29/24.
//

#ifndef GEM5_BENCHMARKS_CODE_TYPE_H
#define GEM5_BENCHMARKS_CODE_TYPE_H

#include <fstream>
#include <array>
#include <set>
#include <cstdlib>
#include <boost/graph/adjacency_list.hpp>
#include <boost/graph/breadth_first_search.hpp>
#include <boost/graph/depth_first_search.hpp>
#include <boost/graph/dominator_tree.hpp>
#include <boost/graph/subgraph.hpp>
#include <boost/graph/reverse_graph.hpp>
#include <boost/graph/copy.hpp>
#include <boost/graph/graphviz.hpp>

#include "include/x64asm.h"
#include "type.h"
#include "mem_type.h"

using namespace x64asm;

class CodeType {
private:
    static constexpr uint64_t TOTAL_REG = 16;

    /** type[i] refers to reg type after executing code[i] */
    std::vector<std::array<std::shared_ptr<Data>, TOTAL_REG>> type;
    std::vector<std::array<std::shared_ptr<Data>, 2>> load_type;
    std::vector<std::shared_ptr<Data>> store_type;

    std::vector<MemTypeMap> mem_type;

    class ObjKey : public std::pair<GroupKey, std::pair<GroupOffset, size_t>> {
    public:
        [[nodiscard]] GroupKey obj_key() const {
            return first;
        }
        [[nodiscard]] GroupOffset start() const {
            return second.first;
        }
        [[nodiscard]] size_t size() const {
            return second.second;
        }
        [[nodiscard]] GroupOffset end() const {
            return start() + (GroupOffset) size();
        }

        bool overlap(ObjKey &other) const {
            return (obj_key() == other.obj_key() &&
                    ((start() <= other.start() && end() > other.start()) ||
                     (start() < other.end() && end() >= other.end())));
        }

        bool covered_by(std::vector<ObjKey> &key_vec) const {
            if (key_vec.empty()) return false;
            // TODO: Check whether this sort is correct
            std::sort(key_vec.begin(), key_vec.end());
            if (key_vec.front().start() > start()) return false;
            auto curr_end = key_vec.front().end();
            for (auto &a : key_vec) {
                if (curr_end >= end()) return true;
                if (a.start() > end()) return false;
                if (a.end() > end()) curr_end = a.end();
            }
            return curr_end >= end();
        }
    };

//    std::vector<std::map<ObjKey, std::shared_ptr<Data>>> mem_type;

    std::array<bool, TOTAL_REG> reg_is_para{};

    void partial_init() {
        // Init type with nullptr
        type.resize(code.size());
        load_type.resize(code.size());
        store_type.resize(code.size());

        mem_type.resize(code.size());

        // Init control flow graph
        control_flow_init();

        dom_tree_init();
        loop_init();

        init_rsp();
    }

    /** Control flow graph */
    typedef boost::adjacency_list<
                boost::vecS, boost::vecS,
                boost::bidirectionalS,
                boost::property<boost::vertex_index_t, std::size_t>,
                boost::property<boost::edge_index_t, std::size_t>>
            SingleGraph;
    typedef boost::subgraph<SingleGraph> Graph;
    typedef boost::graph_traits<Graph>::vertex_descriptor Vertex;
    typedef boost::property_map<Graph, boost::vertex_index_t>::type
            IndexMap;
    typedef boost::iterator_property_map<std::vector<Vertex>::iterator, IndexMap>
            PredMap;
    Graph control_flow_graph;
    std::vector<Vertex> control_flow_dom_vec;
    Graph control_flow_dom_tree;
    std::unordered_map<std::string, uint64_t> label_map;
    std::unordered_map<std::string, std::vector<uint64_t>> jump_map;
    std::unordered_map<uint64_t, std::vector<uint64_t>> label_dom_map;

    struct Loop {
        uint64_t head;
        uint64_t back;
        std::set<uint64_t> body;

        Loop(uint64_t h, uint64_t b) : head(h), back(b) {}
    };
    std::unordered_map<uint64_t, std::vector<Loop>> label_loop;

    void control_flow_init() {
        for (size_t i = 0; i < code.size(); i++) {
            if (code[i].is_label_defn()) {
                auto &label = code[i].get_operand<Label>(0).get_text();
                label_map.emplace(label, i);
            }
            if (code[i].is_any_jump()) {
                auto &label = code[i].get_operand<Label>(0).get_text();
                auto it = jump_map.find(label);
                if (it == jump_map.end()) {
                    jump_map.emplace(label, std::vector<uint64_t>({i}));
                } else {
                    it->second.push_back(i);
                }
            }
        }

        for (auto &a : jump_map) {
            std::cout << a.first;
            for (auto b : a.second) {
                std::cout << " " << code[b];
            }
            std::cout << std::endl;
        }

        control_flow_graph = Graph(code.size());
        for (size_t i = 0; i < code.size(); i++) {
            if (i + 1 < code.size() && !code[i].is_uncond_jump() && !code[i].is_return()) {
                boost::add_edge(i, i + 1, control_flow_graph);
            }
            if (code[i].is_any_jump()) {
                auto &label = code[i].get_operand<Label>(0).get_text();
                auto it = label_map.find(label);
                if (it == label_map.end()) {
                    std::cerr << "Cannot find jump destination\n" << std::endl;
                    continue;
                }
                boost::add_edge(i, it->second, control_flow_graph);
            }
        }
    }

    void dom_tree_init() {
        control_flow_dom_vec =
                std::vector<Vertex>(num_vertices(control_flow_graph), boost::graph_traits<Graph>::null_vertex());
        IndexMap indexMap(get(boost::vertex_index, control_flow_graph));
        PredMap domTreePredMap =
                make_iterator_property_map(control_flow_dom_vec.begin(), indexMap);
        boost::lengauer_tarjan_dominator_tree(control_flow_graph, boost::vertex(0, control_flow_graph), domTreePredMap);
        std::vector<std::set<uint64_t>> dom_set(num_vertices(control_flow_graph));
        control_flow_dom_tree = Graph(num_vertices(control_flow_graph));
        for (size_t i = 0; i < num_vertices(control_flow_graph); i++) {
            if (domTreePredMap[i] != boost::graph_traits<Graph>::null_vertex()) {
                boost::add_edge(domTreePredMap[i], i, control_flow_dom_tree);
            }
        }
    }

    class RspInitBFSVisitor : public boost::default_bfs_visitor {
    public:
        Code &code;
        std::vector<std::array<std::shared_ptr<Data>, TOTAL_REG>> &type;
        std::set<uint64_t> &cannot_handle;

        RspInitBFSVisitor(Code &c,
                          std::vector<std::array<std::shared_ptr<Data>, TOTAL_REG>> &t,
                          std::set<uint64_t> &e) : code(c), type(t), cannot_handle(e) {}

        void examine_edge(const Graph::edge_descriptor &v, const Graph &g) {
            auto start = (uint64_t) v.m_source;
            auto end = (uint64_t) v.m_target;
            auto start_type = std::dynamic_pointer_cast<Ptr>(type[start][rsp.hash()]);
            auto end_type = std::dynamic_pointer_cast<Ptr>(type[end][rsp.hash()]);
            if (start_type == nullptr) {
                cannot_handle.insert(start);
                return;
            }
            auto &inst = code[end];
            GroupOffset rsp_change = 0;
            if (inst.is_push()) {
                rsp_change = -inst.mem_dereference_size() / 8;
            } else if (inst.is_pop()) {
                rsp_change = inst.mem_dereference_size() / 8;
            } else if (inst.arity() >= 1 && is_type_gp_register(inst.type(0)) &&
                        inst.get_operand<R>(0).hash() == rsp.hash() && inst.maybe_write(0)) {
                if (!(inst.is_add() || inst.is_sub()) || !is_type_immediate(inst.type(1))) {
                    cannot_handle.insert(end);
                    return;
                }
                auto &imm_op = inst.get_operand<Imm>(1);
                uint16_t w = bit_width_of_type(inst.type(1));
                auto se_bits = (GroupOffset) imm_op.hash();
                if (w != 64) se_bits = (se_bits << (64-w)) >> (64-w);
                if (inst.is_add()) rsp_change = se_bits;
                else if (inst.is_sub()) rsp_change = -se_bits;
            }
            if (end_type == nullptr) {
                type[end][rsp.hash()] = std::make_shared<Ptr>((*start_type) + rsp_change);
            } else {
                if ((*end_type) != ((*start_type) + rsp_change)) {
                    cannot_handle.insert(end);
                }
            }
        }
    };

    void init_rsp() {
        assert(!code.empty());
        assert(!type.empty());
        type[0][rsp.hash()] = std::make_shared<Ptr>(STACK_ID, 0, true);
        std::set<uint64_t> cannot_handle;
        RspInitBFSVisitor visitor(code, type, cannot_handle);
        boost::breadth_first_search(control_flow_graph, 0, boost::visitor(visitor));
        if (!cannot_handle.empty()) {
            std::cerr << "Error: Init rsp cannot handle the following insts:" << std::endl;
            for (auto i : cannot_handle) {
                std::cerr << code[i] << std::endl;
            }
            std::cerr << "Init rsp cannot handle end." << std::endl;
        }
    }

    class RegInitBFSVisitor : public boost::default_bfs_visitor {
    public:
        std::array<bool, TOTAL_REG> reg_init{};
        std::array<bool, TOTAL_REG> &access_without_init;
        Code &code;

        RegInitBFSVisitor(Code &c, std::array<bool, TOTAL_REG> &a) : code(c), access_without_init(a) {
            reg_init.fill(false);
            access_without_init.fill(false);
        }

        void discover_vertex(const Graph::vertex_descriptor &v, const Graph &g) {
            auto idx = (uint64_t) v;
            assert(idx >= 0 && idx < code.size());
            auto &inst = code[idx];
            std::array<bool, TOTAL_REG> read{}, write{};
            auto success = inst.gen_inst_rw_reg(read, write);
            if (!success) {
                std::cerr << "Error: gen_inst_rw_reg does not support " << inst << std::endl;
            }
            for (size_t i = 0; i < TOTAL_REG; i++) {
                if (!reg_init[i] & read[i]) {
                    access_without_init[i] = true;
                }
                if (write[i]) {
                    reg_init[i] = true;
                }
            }
        }
    };

    class TypePropBFSVisitor : public boost::default_bfs_visitor {
    public:
        CodeType &code_type;
        std::set<uint64_t> reached_inst;
        std::set<std::pair<uint64_t, uint64_t>> &cannot_handle;

        TypePropBFSVisitor(CodeType &ct, std::set<std::pair<uint64_t, uint64_t>> &e) :
                code_type(ct), cannot_handle(e) {}

        void examine_edge(const Graph::edge_descriptor &v, const Graph &g) {
            // TODO: In first round of prop, read/write mem fail is fine, but later is not fine. Handle this later!
            auto start = (uint64_t) v.m_source;
            auto end = (uint64_t) v.m_target;

            bool merge_type = reached_inst.find(end) != reached_inst.end();
            reached_inst.insert(end);

            // If loop, derive loop invariance
            auto it = code_type.label_loop.find(end);
            if (it != code_type.label_loop.end()) {
                for (auto &loop : it->second) {
                    assert(end == loop.head);
                    if (start == loop.back) {
                        assert(merge_type);
                        auto success = code_type.gen_loop_invariance_one_loop(loop);
                        if (!success) {
                            cannot_handle.emplace(start, end);
                        }
                        return;
                    }
                }
            }

            bool success = code_type.inst_type_prop(start, end, merge_type);

            if (!success) {
                cannot_handle.emplace(start, end);
            }
        }
    };

    bool inst_type_prop(uint64_t start, uint64_t end, bool merge_type) {
        auto &last_inst = code[start];
//        if (last_inst.is_cond_jump() && end != start + 1)

        auto &start_type = type[start];
        auto &end_type = type[end];
        auto &start_mem_type = mem_type[start];
        auto &end_mem_type = mem_type[end];

        auto &inst = code[end];

        // Find dest reg
        uint64_t dest_reg = TOTAL_REG;
        if (inst.arity() >= 1 && is_type_gp_register(inst.type(0)) && inst.maybe_write(0)) {
            dest_reg = inst.get_operand<R>(0).hash();
        }

        // Find dest mem write
        bool write_mem = false;
        std::shared_ptr<Ptr> write_ptr;
        if (inst.arity() >= 1 && is_type_typical_memory(inst.type(0)) && inst.maybe_write_memory()) {
            write_ptr = std::dynamic_pointer_cast<Ptr>(get_op_type(start_type, inst, 0));
            if (write_ptr == nullptr) {
                return false;
            }
            write_mem = true;
        }

        // Unchanged reg propagate
        for (size_t j = 0; j < TOTAL_REG; j++) {
            if (j == dest_reg || j == rsp.hash()) continue;
            auto &st = start_type[j];
            auto &et = end_type[j];
            if (st == nullptr) continue;
            if (!merge_type) {
                et = st->copy();
            } else {
                assert(et != nullptr);
                auto new_taint = st->taint() | et->taint();
                auto start_type_type = determine_data_type(start_type[j]);
                auto end_type_type = determine_data_type(end_type[j]);
                if (start_type_type == PTR) {
                    if (end_type_type == IDX) {
                        et = std::make_shared<Data>();
                    } else {
                        // TODO: implement merge ptr later
                    }
                } else if (start_type_type == IDX) {
                    if (end_type_type == PTR) {
                        et = std::make_shared<Data>();
                    } else {
                        // TODO: implement merge idx later
                    }
                }
                et->taint(new_taint);
            }
        }
        // Unchanged mem_propagate
        if (!merge_type) {
            end_mem_type = start_mem_type;
        } else {
            // TODO: Implement merge mem later
        }

        auto old_rsp_ptr = std::dynamic_pointer_cast<Ptr>(start_type[rsp.hash()]);
        auto new_rsp_ptr = std::dynamic_pointer_cast<Ptr>(end_type[rsp.hash()]);
        assert(new_rsp_ptr != nullptr);
        if (inst.is_push()) {
            auto size = inst.mem_dereference_size() / 8;
            assert(is_type_gp_register(inst.type(0)));
            auto reg_idx = inst.get_operand<R>(0).hash();
            if (start_type[reg_idx] == nullptr) {
                auto data = std::make_shared<Data>(size);
                data->taint(STaint(true));
                end_mem_type.write(*new_rsp_ptr, size, data);
            } else {
                end_mem_type.write(*new_rsp_ptr, size, start_type[reg_idx]);
            }
        } else if (inst.is_pop()) {
            auto size = inst.mem_dereference_size() / 8;
            assert(is_type_gp_register(inst.type(0)));
            auto reg_idx = inst.get_operand<R>(0).hash();
            end_type[reg_idx] = start_mem_type.read(*old_rsp_ptr, size);
        } else if (inst.is_mov() || inst.is_movs()) {
            std::shared_ptr<Data> src_type;
            if (is_type_typical_memory(inst.type(1))) {
                auto ptr_type = std::dynamic_pointer_cast<Ptr>(get_op_type(start_type, inst, 1));
                if (ptr_type == nullptr) {
                    return false;
                }
                src_type = start_mem_type.read(*ptr_type, inst.mem_dereference_size() / 8);
            } else {
                src_type = get_op_type(start_type, inst, 1);
            }
            if (src_type == nullptr) {
                src_type = std::make_shared<Data>();
                src_type->taint(STaint(true));
            }
            if (dest_reg != TOTAL_REG && dest_reg != rsp.hash()) {
                end_type[dest_reg] = src_type->copy();
            } else if (write_mem) {
                end_mem_type.write(*write_ptr, inst.mem_dereference_size() / 8, src_type);
            }
        } else if (inst.is_lea()) {
            assert(is_type_typical_memory(inst.type(1)));
            auto src_type = get_op_type(start_type, inst, 1);
            if (src_type == nullptr) {
                src_type = std::make_shared<Data>();
                src_type->taint(STaint(true));
            }
            if (dest_reg != TOTAL_REG && dest_reg != rsp.hash()) {
                end_type[dest_reg] = src_type->copy();
            } else if (write_mem) {
                end_mem_type.write(*write_ptr, inst.mem_dereference_size() / 8, src_type);
            }
        } else if (inst.is_xor_reg_reg()) {
            assert(dest_reg != TOTAL_REG && dest_reg != rsp.hash());
            end_type[dest_reg] = std::make_shared<Idx>(0);
            end_type[dest_reg]->taint(STaint(false));
        } else if (inst.is_sval_op()) {
            SVal::MathOp op;
            if (inst.is_add()) {
                op = SVal::ADD;
            } else if (inst.is_sub()) {
                op = SVal::SUB;
            } else if (inst.is_sal()) {
                op = SVal::SAL;
            } else if (inst.is_sar()) {
                op = SVal::SAR;
            } else {
                assert(false);
            }
            std::shared_ptr<Data> op_type[2];
            STaint new_taint(false);
            for (size_t k = 0; k < 2; k++) {
                if (is_type_typical_memory(inst.type(k))) {
                    auto ptr_type = std::dynamic_pointer_cast<Ptr>(get_op_type(start_type, inst, k));
                    if (ptr_type == nullptr) {
                        return false;
                    }
                    op_type[k] = start_mem_type.read(*ptr_type, inst.mem_dereference_size() / 8);
                } else {
                    op_type[k] = get_op_type(start_type, inst, k);
                }
                if (op_type[k] == nullptr) {
                    op_type[k] = std::make_shared<Data>();
                    op_type[k]->taint(STaint(true));
                }
                new_taint = new_taint | op_type[k]->taint();
            }
            auto dest_type_type = determine_data_type(op_type[0]);
            auto src_type_type = determine_data_type(op_type[1]);
            std::shared_ptr<Data> dest_type;
            if (dest_type_type == PTR && src_type_type == IDX) {
                if (op == SVal::ADD || op == SVal::SUB) {
                    dest_type =
                            std::make_shared<Ptr>(
                                    *(std::dynamic_pointer_cast<Ptr>(op_type[0])),
                                    *(std::dynamic_pointer_cast<Idx>(op_type[1])),
                                    op, dest_reg == rsp.hash());
                } else {
                    std::cerr << "Error: apply op " << op << " to PTR" << std::endl;
                }
            } else if (dest_type_type == IDX && src_type_type == IDX) {
                dest_type =
                        std::make_shared<Idx>(
                                *(std::dynamic_pointer_cast<Idx>(op_type[0])),
                                *(std::dynamic_pointer_cast<Idx>(op_type[1])),
                                op);
            } else {
                // TODO: Handle this later
                dest_type = std::make_shared<Data>();
            }
            dest_type->taint(new_taint);
            if (dest_reg != TOTAL_REG && dest_reg != rsp.hash()) {
                end_type[dest_reg] = dest_type;
            } else if (write_mem) {
                end_mem_type.write(*write_ptr, inst.mem_dereference_size() / 8, dest_type);
            }
        } else {
            std::vector<std::shared_ptr<Data>> op_type(inst.arity());
            STaint new_taint(false);
            for (size_t k = 0; k < inst.arity(); k++) {
                if (is_type_typical_memory(inst.type(k))) {
                    auto ptr_type = std::dynamic_pointer_cast<Ptr>(get_op_type(start_type, inst, k));
                    if (ptr_type == nullptr) {
                        return false;
                    }
                    op_type[k] = start_mem_type.read(*ptr_type, inst.mem_dereference_size() / 8);
                } else {
                    op_type[k] = get_op_type(start_type, inst, k);
                }
                if (op_type[k] == nullptr) {
                    op_type[k] = std::make_shared<Data>();
                    op_type[k]->taint(STaint(true));
                }
                if (inst.maybe_read(k)) {
                    new_taint = new_taint | op_type[k]->taint();
                }
            }
            auto dest_type = std::make_shared<Data>();
            dest_type->taint(new_taint);
            if (dest_reg != TOTAL_REG && dest_reg != rsp.hash()) {
                end_type[dest_reg] = dest_type;
            } else if (write_mem) {
                end_mem_type.write(*write_ptr, inst.mem_dereference_size() / 8, dest_type);
            }
        }
        return true;
    }

    class BFSVisitor : public boost::default_bfs_visitor {
    public:
        uint64_t exclude;
        std::vector<uint64_t> &path;

        explicit BFSVisitor(uint64_t e, std::vector<uint64_t> &p) : exclude(e), path(p) {}

        void discover_vertex(const Graph::vertex_descriptor &v, const Graph &g) {
            if (exclude != (uint64_t) v)
                path.emplace_back((uint64_t) v);
        }
    };

    void label_find_loop(uint64_t label_idx, const std::vector<uint64_t> &dom, std::vector<Loop> &loop_vec) {
        Graph sub_graph = control_flow_graph.create_subgraph();
        for (auto dom_idx : dom) {
            add_vertex(dom_idx, sub_graph);
        }
        Graph reverse_sub_graph;
        boost::copy_graph(boost::make_reverse_graph(sub_graph), reverse_sub_graph);
        for (uint64_t sub_idx = 0; sub_idx < dom.size(); sub_idx++) {
            uint64_t global_idx = dom[sub_idx];
            auto back_edge = boost::edge(global_idx, label_idx, control_flow_graph);
            if (back_edge.second) {
                std::cout << "Found loop " << label_idx << " " << global_idx << " " << sub_idx << std::endl;
                loop_vec.emplace_back(label_idx, global_idx);
                std::vector<uint64_t> loop_body;
                BFSVisitor visitor(sub_idx, loop_body);
                boost::breadth_first_search(reverse_sub_graph, sub_idx, boost::visitor(visitor));
                for (auto i : loop_body) {
                    assert(i < dom.size());
                    loop_vec.back().body.emplace(dom[i]);
                }
            }
        }
    }

    void loop_init() {
        for (auto &a : label_map) {
            auto label_idx = a.second;
            label_dom_map.emplace(label_idx, std::vector<uint64_t>());
            auto &dom_vec = label_dom_map[label_idx];
            auto visitor = BFSVisitor(label_idx, dom_vec);
            boost::breadth_first_search(control_flow_dom_tree, label_idx, boost::visitor(visitor));

            std::cout << label_idx << "[" << code[label_idx] << "]";
            for (auto i : dom_vec) {
                std::cout << " " << i;
            }
            std::cout << std::endl;

            label_loop.emplace(label_idx, std::vector<Loop>());
            label_find_loop(label_idx, dom_vec, label_loop[label_idx]);
            for (auto &loop : label_loop[label_idx]) {
                std::cout << "Loop " << loop.head << "[" << code[loop.head] << "] " << loop.back << "[" << code[loop.back] << "]" << std::endl;
                for (auto i : loop.body) {
                    std::cout << "\t" << code[i] << std::endl;
                }
                std::cout << std::endl;
            }
        }
    }

    enum LoopCounterChange {
        NO_CHANGE,
        INCREASE,
        DECREASE,
        CHANGE_NOT_IMPL
    };

    std::pair<LoopCounterChange, GroupOffset> check_change(uint64_t reg_idx, std::set<uint64_t> &body) {
        // TODO: Currently we cannot handle the case where
        bool changed = false;
        auto result = NO_CHANGE;
        GroupOffset step = 1;
        for (auto idx : body) {
            assert(idx >= 1 && idx < code.size());
            auto &inst = code[idx];
            if (is_type_gp_register(inst.type(0)) && !inst.is_cmp() && !inst.is_test()) {
                auto dest_reg = inst.get_operand<R>(0).hash();
                if (dest_reg != reg_idx) continue;
                if (changed) {
                    std::cerr << "We cannot handle change loop cond more than once at inst " << inst << std::endl;
                    return {CHANGE_NOT_IMPL, 0};
                }
                changed = true;
                auto last_type0 = get_op_type(type[idx - 1], inst, 0);
                auto last_type1 = get_op_type(type[idx - 1], inst, 1);
                if (determine_data_type(last_type0) != PTR && determine_data_type(last_type0) != IDX) {
                    std::cerr << "We cannot handle loop cond change at inst " << inst << std::endl;
                    return {CHANGE_NOT_IMPL, 0};
                }
                auto last_idx1 = std::dynamic_pointer_cast<Idx>(last_type1);
                if (!last_idx1) {
                    std::cerr << "We cannot handle loop cond change at inst " << inst << std::endl;
                    return {CHANGE_NOT_IMPL, 0};
                }
                auto &val = last_idx1->val();
                if (val.is_symbolic()) {
                    std::cerr << "We cannot handle loop cond change at inst " << inst << " with type " << last_idx1 << std::endl;
                    return {CHANGE_NOT_IMPL, 0};
                }
                auto min = val.get_min();
                auto max = val.get_max();
                bool is_negative;
                if (min <= 0 && max <= 0) {
                    is_negative = true;
                } else if (min >= 0 && max >= 0) {
                    is_negative = false;
                } else {
                    std::cerr << "We cannot handle loop cond change at inst " << inst << " with type " << last_idx1 << std::endl;
                    return {CHANGE_NOT_IMPL, 0};
                }
                if (inst.is_add()) {
                    result = is_negative ? DECREASE : INCREASE;
                    if (min == max) step = std::abs(min);
                } else if (inst.is_sub()) {
                    result = is_negative ? INCREASE : DECREASE;
                    if (min == max) step = std::abs(min);
                } else if (inst.is_sal()) {
                    if (is_negative) {
                        std::cerr << "We cannot handle loop cond change at inst " << inst << " with type " << last_idx1 << std::endl;
                        return {CHANGE_NOT_IMPL, 0};
                    }
                    result = INCREASE;
                } else if (inst.is_sar()) {
                    if (is_negative) {
                        std::cerr << "We cannot handle loop cond change at inst " << inst << " with type " << last_idx1 << std::endl;
                        return {CHANGE_NOT_IMPL, 0};
                    }
                    result = DECREASE;
                } else {
                    std::cerr << "We cannot handle loop cond change at inst " << inst << std::endl;
                    return {CHANGE_NOT_IMPL, 0};
                }
            }
        }
        return {result, step};
    }

    bool gen_loop_invariance_one_loop(Loop &loop) {
        auto left_idx = TOTAL_REG;
        auto left_change = std::make_pair(NO_CHANGE, 0);
        auto right_idx = TOTAL_REG;
        auto right_change = std::make_pair(NO_CHANGE, 0);
        assert(loop.head >= 0 && loop.head < code.size());
        auto head_type = type[loop.head];
        assert(loop.back >= 2 && loop.back < code.size());
        auto back_inst = code[loop.back];
        auto cmp_idx = loop.back - 1;
        auto cmp_inst = code[cmp_idx];
        if (loop.body.find(cmp_idx) == loop.body.end() || (!code[cmp_idx].is_cmp() && !code[cmp_idx].is_test())) {
            std::cerr << "Error: cannot find cmp inst!" << std::endl;
            return false;
        }
        if (is_type_gp_register(cmp_inst.type(0))) {
            left_idx = cmp_inst.get_operand<R>(0).hash();
            left_change = check_change(left_idx, loop.body);
        } else if (is_type_typical_memory(cmp_inst.type(0))) {
            // TODO
            left_change = {CHANGE_NOT_IMPL, 0};
        } else if (is_type_immediate(cmp_inst.type(0))) {
            // Nothing need to do
        } else {
            assert(false);
        }
        if (left_change.first == CHANGE_NOT_IMPL) return false;

        bool right_is_zero = false;
        if ((!cmp_inst.is_test()) && is_type_gp_register(cmp_inst.type(1))) {
            right_idx = cmp_inst.get_operand<R>(1).hash();
            right_change = check_change(right_idx, loop.body);
        } else if ((!cmp_inst.is_test()) && is_type_typical_memory(cmp_inst.type(1))) {
            // TODO
            right_change = {CHANGE_NOT_IMPL, 0};
        } else if ((!cmp_inst.is_test()) && is_type_immediate(cmp_inst.type(1))) {
            // Nothing need to do
        } else if (cmp_inst.is_test() && is_type_gp_register(cmp_inst.type(1))) {
            right_idx = cmp_inst.get_operand<R>(1).hash();
            if (right_idx != left_idx) {
                // TODO: Consider more types of branch later
                right_change = {CHANGE_NOT_IMPL, 0};
            } else {
                // test reg reg is equivalent to cmp 0 reg
                right_is_zero = true;
            }
        } else {
            right_change = {CHANGE_NOT_IMPL, 0};
        }
        if (right_change.first == CHANGE_NOT_IMPL) return false;
        if (left_change.first != NO_CHANGE && right_change.first != NO_CHANGE) {
            std::cerr << "Error: both sides changed on cmp/test instruction" << std::endl;
            return false;
        }
        assert(loop.head >= 0 && loop.head < code.size());
        if (left_change.first != NO_CHANGE) {
            // TODO: Consider more types of branch later
            if (left_change.first == INCREASE && !back_inst.is_jne() && !back_inst.is_jl() && !back_inst.is_jle()) {
                return false;
            }
            if (left_change.first == DECREASE && !back_inst.is_jne() && !back_inst.is_jg() && !back_inst.is_jge()) {
                return false;
            }
            GroupOffset step = (back_inst.is_jle() || back_inst.is_jge()) ? 0 : left_change.second;

            auto label_type = type[loop.head][left_idx];
            auto bound_type = right_is_zero ? std::make_shared<Idx>(0) : get_op_type(type[cmp_idx - 1], cmp_inst, 1);
            return label_type->update_bound(bound_type, left_change.first == INCREASE, step);
        } else if (right_change.first != NO_CHANGE) {
            assert(!right_is_zero);

            // TODO: Consider more types of branch later
            if (right_change.first == DECREASE && !back_inst.is_jne() && !back_inst.is_jl() && !back_inst.is_jle()) {
                return false;
            }
            if (right_change.first == INCREASE && !back_inst.is_jne() && !back_inst.is_jg() && !back_inst.is_jge()) {
                return false;
            }
            GroupOffset step = (back_inst.is_jle() || back_inst.is_jge()) ? 0 : right_change.second;

            auto label_type = type[loop.head][right_idx];
            auto bound_type = get_op_type(type[cmp_idx - 1], cmp_inst, 0);
            return label_type->update_bound(bound_type, right_change.first == INCREASE, step);
        } else {
            return true;
        }
    }

    bool gen_loop_invariance_one_label(std::vector<Loop> &loop_vec) {
        if (loop_vec.empty()) return true;

        bool success = true;
        auto head = loop_vec.front().head;
        for (auto &l : loop_vec) {
            assert(head == l.head);
            success &= gen_loop_invariance_one_loop(l);
        }
        return success;
    }

/*    class DFSVisitor : public boost::default_dfs_visitor {
    public:
        struct done {
        };

        std::vector<uint64_t> path;

        explicit DFSVisitor(const Graph::vertex_descriptor &v) : goal(v) {}

        void discover_vertex(const Graph::vertex_descriptor &v, const Graph &g) {
            path.emplace_back((uint64_t) v);
            if (v == goal) {
                std::cout << "path: ";
                for (auto &vv : path) {
                    std::cout << vv << " ";
                }
                std::cout << std::endl;
                throw done{};
            }
        }

    protected:
        const Graph::vertex_descriptor goal;
    };

    bool find_loop(uint64_t label_idx, uint64_t jump_idx) {
        auto visitor = DFSVisitor(jump_idx);
        try {
            boost::depth_first_search(control_flow_graph,
                                      boost::root_vertex(label_idx).
                                      visitor(visitor));
        } catch (...) {
            return true;
        }
        return false;
    }*/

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

        partial_init();
    }

    void init_reg_is_para() {
        auto visitor = RegInitBFSVisitor(code, reg_is_para);
        boost::breadth_first_search(control_flow_dom_tree, 0, boost::visitor(visitor));
        std::set<size_t> argument_set = {rdi.hash(), rsi.hash(), rdx.hash(), rcx.hash(), r8.hash(), r9.hash()};
        for (size_t i = 0; i < TOTAL_REG; i++) {
            if (!argument_set.count(i)) {
                reg_is_para[i] = false;
            }
        }
    }

    // TODO: Rewrite the following dirty code with inst.arity(), must_read(), must_write(), etc.
    /** Plan to generate the type
     * 1. For each inst, if ld/st, addr base reg -> ptr (what if two reg in the addr?)
     * 2. Init function para type?
     * 3. For each BB, do simple type propagation in the BB (fwd + bwd should be enough)
     * 4. Use ctrl-flw analysis to connect types of BBs. */
    void naive_type() {
        for (size_t i = 1; i < code.size(); i++) {
            auto &inst = code[i];
            auto &type_array = type[i - 1];
            auto &m_type = mem_type[i - 1];
            if (inst.is_explicit_memory_dereference()) {
                for (size_t j = 0; j < inst.arity(); j++) {
                    if (!is_type_typical_memory(inst.type(j))) continue;
                    const auto &mem_op = inst.get_operand<Mem>(j);
                    if (mem_op.contains_base()) {
                        const auto &base_reg_hash = mem_op.get_base().hash();
                        const auto &imm = mem_op.get_disp();
                        assert(base_reg_hash < TOTAL_REG);
                        if ((!imm.is_label()) &&
                            type_array[base_reg_hash] == nullptr) {
                            type_array[base_reg_hash] = std::make_shared<Ptr>();
                        }
                    }
                    if (mem_op.contains_index()) {
                        const auto &idx_reg_hash = mem_op.get_index().hash();
                        assert(idx_reg_hash < TOTAL_REG);
                        if (type_array[idx_reg_hash] == nullptr) {
                            type_array[idx_reg_hash] = std::make_shared<Idx>();
                        }
                    }
                }
            }
            if (inst.is_cmp() || inst.is_test()) {
                for (size_t j = 0; j < inst.arity(); j++) {
                    if (is_type_gp_register(inst.type(j))) {
                        auto reg_idx = inst.get_operand<R>(j).hash();
                        assert(reg_idx < TOTAL_REG);
                        if (type_array[reg_idx] == nullptr) {
                            type_array[reg_idx] = std::make_shared<Idx>();
                        }
                    } else if (is_type_typical_memory(inst.type(j))) {
                        auto &mem_op = inst.get_operand<Mem>(j);
                        if (mem_op.contains_index()) continue;
                        auto base_idx = TOTAL_REG;
                        if (mem_op.contains_base()) base_idx = mem_op.get_base().hash();
                        const auto &imm = mem_op.get_disp();
                        if (imm.is_label()) continue;
                        if (base_idx == rsp.hash()) {
                            auto &rsp_type = type_array[rsp.hash()];
                            auto rsp_ptr = std::dynamic_pointer_cast<Ptr>(rsp_type);
                            assert(rsp_ptr != nullptr);
                            auto d = (int32_t)(imm & 0x00000000ffffffff);
                            m_type.write((*rsp_ptr) + d, inst.mem_dereference_size() / 8, std::make_shared<Idx>());
                        }
                    }
                }
            }
        }
    }

    /** Type prop inside each basic block */
    void naive_type_prop() {
        // Note this function may ruin taint status, this should only be used before taint analysis.
        // Bwd propagation
        for (size_t i = code.size() - 1; i > 0; i--) {
            auto &curr_inst = code[i];
            auto &curr_type = type[i];
            auto &curr_mem_type = mem_type[i];
            for (auto e : boost::make_iterator_range(boost::in_edges(i, control_flow_graph))) {
                auto last_idx = (uint64_t) boost::source(e, control_flow_graph);
                auto &last_type = type[last_idx];
                auto &last_mem_type = mem_type[last_idx];
                auto last_rsp_type = std::dynamic_pointer_cast<Ptr>(last_type[rsp.hash()]);
                assert(last_rsp_type != nullptr);

                // Find dest reg
                uint64_t dest_reg = TOTAL_REG;
                // TODO: We should handle push later.
                if (curr_inst.arity() >= 1 && is_type_gp_register(curr_inst.type(0)) && curr_inst.maybe_write(0)) {
                    dest_reg = curr_inst.get_operand<R>(0).hash();
                }

                // Find dest mem write on stack
                bool curr_write_mem = false;
                SVal curr_write_sval;
                if (curr_inst.arity() >= 1 && is_type_typical_memory(curr_inst.type(0)) && curr_inst.maybe_write_memory()) {
                    auto &mem_op = curr_inst.get_operand<Mem>(0);
                    if (mem_op.contains_base() && mem_op.get_base().hash() == rsp.hash() && !mem_op.contains_index() && !mem_op.get_disp().is_label()) {
                        auto d = (int32_t)(mem_op.get_disp() & 0x00000000ffffffff);
                        curr_write_sval = (*last_rsp_type + d).get_range(curr_inst.mem_dereference_size() / 8);
                        curr_write_mem = true;
                    }
                }

                // Bwd propagate types of reg that is not changed by curr_inst
                // NOTE: Maybe we can also propagate types that is changed by curr_inst and overwrite it later.
                for (size_t j = 0; j < TOTAL_REG; j++) {
                    if (j == dest_reg || j == rsp.hash()) continue;
                    auto curr_type_type = determine_data_type(curr_type[j]);
                    auto last_type_type = determine_data_type(last_type[j]);
                    if (curr_type_type == PTR) {
                        if (last_type_type == IDX) {
                            std::cerr << curr_inst << " bwd type conflict at reg " << r64s[j] << std::endl;
                        } else if (last_type_type != PTR) {
                            last_type[j] = std::make_shared<Ptr>();
                        }
                    } else if (curr_type_type == IDX) {
                        if (last_type_type == PTR) {
                            std::cerr << curr_inst << " bwd type conflict at reg " << r64s[j] << std::endl;
                        } else if (last_type_type != IDX) {
                            last_type[j] = std::make_shared<Idx>();
                        }
                    }
                }

                // Bwd propagate types of stack (spill) slot that is not changed by curr_inst
                last_mem_type = curr_mem_type;


                // Bwd propagate types of dest reg
                std::vector<std::pair<uint64_t, DataType>> reg_prop_src;
                std::vector<std::pair<SVal, DataType>> mem_prop_src;
                DataType dest_type_type = UNINITIALIZED;
                if (dest_reg != TOTAL_REG || curr_write_mem) {
                    assert(!(dest_reg != TOTAL_REG && curr_write_mem));
                    std::shared_ptr<Data> curr_write_mem_type = nullptr;
                    if (dest_reg != TOTAL_REG) {
                        dest_type_type = determine_data_type(curr_type[dest_reg]);
                    } else {
                        curr_write_mem_type = curr_mem_type.read(Ptr(STACK_ID, curr_write_sval, true), 0);
                        dest_type_type = determine_data_type(curr_write_mem_type);
                    }
                }
                if (dest_type_type == PTR || dest_type_type == IDX) {
                    assert(dest_reg != TOTAL_REG || curr_write_mem);
                    bool dest_is_reg = dest_reg != TOTAL_REG;
                    if (curr_inst.is_lea()) {
                        // NOTE: We assume only base can be pointer.
                        // TODO: Maybe we need to fix this later.
                        assert(is_type_typical_memory(curr_inst.type(1)));
                        const auto &src_op = curr_inst.get_operand<Mem>(1);
                        if (src_op.contains_base() && !src_op.get_disp().is_label()) {
                            reg_prop_src.emplace_back(src_op.get_base().hash(), dest_type_type);
                        }
                        if (src_op.contains_index()) {
                            reg_prop_src.emplace_back(src_op.get_index().hash(), IDX);
                        }
                    } else if (curr_inst.is_mov() || curr_inst.is_add() || curr_inst.is_sub() || (dest_type_type == IDX && (curr_inst.is_sal() || curr_inst.is_sar()))) {
                        DataType operand_type1 = dest_type_type;
                        if (curr_inst.is_add() || curr_inst.is_sub()) {
                            if (dest_is_reg) {
                                reg_prop_src.emplace_back(dest_reg, dest_type_type);
                            } else {
                                mem_prop_src.emplace_back(curr_write_sval, dest_type_type);
                            }
                            // If add x ptr / sub x ptr, then x must be idx
                            operand_type1 = IDX;
                        }
                        if (is_type_gp_register(curr_inst.type(1))) {
                            reg_prop_src.emplace_back(curr_inst.get_operand<R>(1).hash(), operand_type1);
                        } else if (is_type_typical_memory(curr_inst.type(1))) {
                            auto &mem_op = curr_inst.get_operand<Mem>(1);
                            if (mem_op.contains_base() && mem_op.get_base().hash() == rsp.hash() &&
                                !mem_op.contains_index() && !mem_op.get_disp().is_label()) {
                                auto d = (int32_t)(mem_op.get_disp() & 0x00000000ffffffff);
                                mem_prop_src.emplace_back((*last_rsp_type + d).get_range(curr_inst.mem_dereference_size() / 8), operand_type1);
                            }
                        }
                        // TODO: Any other cases?
                    }
                }
                for (auto &a : reg_prop_src) {
                    auto reg_idx = a.first;
                    if (reg_idx == rsp.hash()) continue;
                    // NOTE: VERY IMPORTANT! We should never udpate rsp from this!!!
                    auto prop_src_type_type = determine_data_type(last_type[reg_idx]);
                    if (a.second == PTR) {
                        if (prop_src_type_type == IDX) {
                            std::cerr << curr_inst << " bwd type conflict at reg " << r64s[reg_idx] << std::endl;
                        } else if (prop_src_type_type != PTR) {
                            last_type[reg_idx] = std::make_shared<Ptr>();
                        }
                    } else if (a.second == IDX) {
                        if (prop_src_type_type == PTR) {
                            std::cerr << curr_inst << " bwd type conflict at reg " << r64s[reg_idx] << std::endl;
                        } else if (prop_src_type_type != IDX) {
                            last_type[reg_idx] = std::make_shared<Idx>();
                        }
                    }
                }
                for (auto &a : mem_prop_src) {
                    bool success = true;
                    auto ptr = Ptr(STACK_ID, a.first, true);
                    if (a.second == PTR) {
                        success = last_mem_type.write(ptr, 0, std::make_shared<Ptr>());
                    } else if (a.second == IDX) {
                        success = last_mem_type.write(ptr, 0, std::make_shared<Idx>());
                    }
                    if (!success) {
                        std::cerr << curr_inst << " bwd type conflict at mem " << ptr << std::endl;
                    }
                }
            }
        }

        // TODO: Think about whether we could/should have fwd propagation here!
        // Fwd propagation
        for (size_t i = 1; i < code.size(); i++) {
            auto &curr_inst = code[i];
            auto &curr_type = type[i];
            auto &curr_mem_type = mem_type[i];
            for (auto e : boost::make_iterator_range(boost::in_edges(i, control_flow_graph))) {
                auto last_idx = (uint64_t) boost::source(e, control_flow_graph);
                auto &last_type = type[last_idx];
                auto &last_mem_type = mem_type[last_idx];
                auto last_rsp_type = std::dynamic_pointer_cast<Ptr>(last_type[rsp.hash()]);
                assert(last_rsp_type != nullptr);

                // Find dest reg
                uint64_t dest_reg = TOTAL_REG;
                // TODO: We should handle push later.
                if (curr_inst.arity() >= 1 && is_type_gp_register(curr_inst.type(0)) && curr_inst.maybe_write(0)) {
                    dest_reg = curr_inst.get_operand<R>(0).hash();
                }

                // Find dest mem write on stack
                bool curr_write_mem = false;
                SVal curr_write_sval;
                if (curr_inst.arity() >= 1 && is_type_typical_memory(curr_inst.type(0)) && curr_inst.maybe_write_memory()) {
                    auto &mem_op = curr_inst.get_operand<Mem>(0);
                    if (mem_op.contains_base() && mem_op.get_base().hash() == rsp.hash() && !mem_op.contains_index() && !mem_op.get_disp().is_label()) {
                        auto d = (int32_t)(mem_op.get_disp() & 0x00000000ffffffff);
                        curr_write_sval = (*last_rsp_type + d).get_range(curr_inst.mem_dereference_size() / 8);
                        curr_write_mem = true;
                    }
                }

                // Fwd propagate types of reg that is not changed by curr_inst
                for (size_t j = 0; j < TOTAL_REG; j++) {
                    if (j == dest_reg || j == rsp.hash()) continue;
                    auto curr_type_type = determine_data_type(curr_type[j]);
                    auto last_type_type = determine_data_type(last_type[j]);
                    if (last_type_type == PTR) {
                        if (curr_type_type == IDX) {
                            std::cerr << curr_inst << " fwd type conflict at reg " << r64s[j] << std::endl;
                        } else if (curr_type_type != PTR) {
                            curr_type[j] = std::make_shared<Ptr>();
                        }
                    } else if (last_type_type == IDX) {
                        if (curr_type_type == PTR) {
                            std::cerr << curr_inst << " fwd type conflict at reg " << r64s[j] << std::endl;
                        } else if (curr_type_type != IDX) {
                            curr_type[j] = std::make_shared<Idx>();
                        }
                    }
                }

                // Fwd propagate types of stack (spill) slot that is not changed by curr_int
                curr_mem_type = last_mem_type;

                // Fwd propagate of dest reg
                if ((dest_reg != TOTAL_REG && dest_reg != rsp.hash()) || curr_write_mem) {
                    bool dest_is_reg = dest_reg != TOTAL_REG && dest_reg != rsp.hash();
                    DataType new_dest_type = UNINITIALIZED;
                    if (curr_inst.is_lea()) {
                        assert(is_type_typical_memory(curr_inst.type(1)));
                        const auto &lea_src = curr_inst.get_operand<Mem>(1);
                        auto base_type_type = IDX;
                        if (lea_src.contains_base()) {
                            base_type_type = determine_data_type(last_type[lea_src.get_base().hash()]);
                        }
                        auto idx_type_type = IDX;
                        if (lea_src.contains_index()) {
                            idx_type_type = determine_data_type(last_type[lea_src.get_index().hash()]);
                        }
                        auto disp_type_type = lea_src.get_disp().is_label() ? PTR : IDX;
                        if ((base_type_type == PTR && idx_type_type == IDX && disp_type_type == IDX) ||
                            (base_type_type == IDX && idx_type_type == IDX && disp_type_type == PTR)) {
                            new_dest_type = PTR;
                        } else if (base_type_type == IDX && idx_type_type == IDX && disp_type_type == IDX) {
                            new_dest_type = IDX;
                        }
                    } else if (curr_inst.is_mov() || curr_inst.is_add() || curr_inst.is_sub() || curr_inst.is_sal() || curr_inst.is_sar()) {
                        DataType operand_type[2] = {UNINITIALIZED, UNINITIALIZED};
                        for (size_t k = 0; k < 2; k++) {
                            if (is_type_gp_register(curr_inst.type(k))) {
                                operand_type[k] = determine_data_type(last_type[curr_inst.get_operand<R>(k).hash()]);
                            } else if (is_type_typical_memory(curr_inst.type(k))) {
                                auto &mem_op = curr_inst.get_operand<Mem>(k);
                                if (mem_op.contains_base() && mem_op.get_base().hash() == rsp.hash() &&
                                    !mem_op.contains_index() && !mem_op.get_disp().is_label()) {
                                    auto d = (int32_t)(mem_op.get_disp() & 0x00000000ffffffff);
                                    auto ptr = Ptr(STACK_ID, (*last_rsp_type + d).get_range(curr_inst.mem_dereference_size() / 8), true);
                                    operand_type[k] = determine_data_type(last_mem_type.read(ptr, 0));
                                }
                            } else if (is_type_immediate(curr_inst.type(k))) {
                                auto &imm_op = curr_inst.get_operand<Imm>(k);
                                operand_type[k] = imm_op.is_label() ? PTR : IDX;
                            }
                        }
                        if (curr_inst.is_mov()) {
                            new_dest_type = operand_type[1];
                        } else if (curr_inst.is_sal() || curr_inst.is_sar()) {
                            if (operand_type[0] == IDX && operand_type[1] == IDX) {
                                new_dest_type = IDX;
                            }
                        } else {
                            // add, sub
                            if (operand_type[0] == PTR && operand_type[1] == IDX) {
                                new_dest_type = PTR;
                            } else if (operand_type[0] == IDX && operand_type[1] == IDX) {
                                new_dest_type = IDX;
                            } else if (operand_type[0] == IDX && operand_type[1] == PTR && curr_inst.is_add()) {
                                // NOTE: We do not expect this case to be happen!
                                new_dest_type = PTR;
                            }
                        }
                    }
                    if (dest_is_reg && dest_reg != rsp.hash()) {
                        auto orig_dest_type = determine_data_type(curr_type[dest_reg]);
                        if (new_dest_type == PTR) {
                            if (orig_dest_type == IDX) {
                                std::cerr << curr_inst << " bwd type conflict at reg " << r64s[dest_reg] << std::endl;
                            } else if (orig_dest_type != PTR) {
                                curr_type[dest_reg] = std::make_shared<Ptr>();
                            }
                        } else if (new_dest_type == IDX) {
                            if (orig_dest_type == PTR) {
                                std::cerr << curr_inst << " bwd type conflict at reg " << r64s[dest_reg] << std::endl;
                            } else if (orig_dest_type != IDX) {
                                curr_type[dest_reg] = std::make_shared<Idx>();
                            }
                        }
                    } else if (curr_write_mem) {
                        bool success = true;
                        auto ptr = Ptr(STACK_ID, curr_write_sval, true);
                        if (new_dest_type == PTR) {
                            success = curr_mem_type.write(ptr, 0, std::make_shared<Ptr>());
                        } else if (new_dest_type == IDX) {
                            success = curr_mem_type.write(ptr, 0, std::make_shared<Idx>());
                        }
                        if (!success) {
                            std::cerr << curr_inst << " fwd type conflict at mem " << ptr << std::endl;
                        }
                    }
                }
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

    /** For each parameter that is ptr, we assign it a unique obj_id.
     * For each parameter that is idx, we assign it a symbolic value.
     * Since size of array passed by ptr is actually not explicitly specified in assembly,
     * we do not assign symbolic value to it. In stead, it should be derived later.
     * For init_mem_type, we only init ptr/idx parameters. */
    void init_para_raw() {
        assert(!code.empty());
        auto &init_type = type.front();
        auto &init_mem_type = mem_type.front();
        for (size_t i = 0; i < TOTAL_REG; i++) {
            if (i == rsp.hash()) continue;
            if (!reg_is_para[i]) {
                assert(init_type[i] == nullptr);
                continue;
            }
            auto &i_type = init_type[i];
            auto init_type_type = determine_data_type(i_type);
            if (init_type_type == PTR) {
                auto key = mem.add_group();
                auto success = i_type->update_ptr(key, 0, false);
                i_type->taint(STaint(true, true));
                assert(success);
            } else if (init_type_type == IDX) {
                i_type = std::make_shared<Idx>(SVal(0, true));
                i_type->taint(STaint(true, true));
            } else {
                i_type = std::make_shared<Data>();
                i_type->taint(STaint(true, true));
            }
        }
        for (auto &a : init_mem_type) {
            if (a.first.first != STACK_ID) continue;
            auto &m_type = a.second;
            auto m_type_type = determine_data_type(m_type);
            if (m_type_type == PTR) {
                auto key = mem.add_group();
                auto success = init_mem_type.write(Ptr(STACK_ID, a.first.second, true), 0,
                                                   std::make_shared<Ptr>(key, 0, false));
                assert(success);
            } else if (m_type_type == IDX) {
                init_mem_type.write(Ptr(STACK_ID, a.first.second, true), 0,
                                    std::make_shared<Idx>(SVal(0, true)));
            }
        }
    }

/*    void find_loops() {
        std::vector<Vertex> control_flow_dom_vec =
                std::vector<Vertex>(num_vertices(control_flow_graph), boost::graph_traits<Graph>::null_vertex());
        IndexMap indexMap(get(boost::vertex_index, control_flow_graph));
        PredMap domTreePredMap =
                make_iterator_property_map(control_flow_dom_vec.begin(), indexMap);
        boost::lengauer_tarjan_dominator_tree(control_flow_graph, boost::vertex(0, control_flow_graph), domTreePredMap);
        boost::graph_traits<Graph>::vertex_iterator uItr, uEnd;
        std::vector<int> idom(num_vertices(control_flow_graph));
        std::vector<std::set<uint64_t>> dom_set(num_vertices(control_flow_graph));
        size_t i = 0;
        for (boost::tie(uItr, uEnd) = vertices(control_flow_graph); uItr != uEnd; ++uItr, i++)
        {
            if (domTreePredMap[i] == boost::graph_traits<Graph>::null_vertex()) {
                std::cout << " ROOT";
            } else {
                std::cout << " " << domTreePredMap[i];
            }
            if (get(domTreePredMap, *uItr) != boost::graph_traits<Graph>::null_vertex())
                idom[get(indexMap, *uItr)] =
                        get(indexMap, get(domTreePredMap, *uItr));
            else
                idom[get(indexMap, *uItr)] = -1;
        }
        std::cout << std::endl;
        copy(idom.begin(), idom.end(), std::ostream_iterator<int>(std::cout, " "));
        std::cout << std::endl;


//        for (boost::tie(uItr, uEnd) = vertices(control_flow_graph); uItr != uEnd; ++uItr) {
//            if (get(domTreePredMap, *uItr) != boost::graph_traits<Graph>::null_vertex())
//                idom[get(indexMap, *uItr)] =
//                        get(indexMap, get(domTreePredMap, *uItr));
//            else
//                idom[get(indexMap, *uItr)] = -1;
//        }
        return;
        // For now, this function is only used to test find_loop(...)
        for (auto &a : label_map) {
            auto &label = a.first;
            auto &label_idx = a.second;
            auto it = jump_map.find(label);
            if (it == jump_map.end()) continue;
            for (auto &jump_idx : it->second) {
                find_loop(label_idx, jump_idx);
            }
        }
    }*/

    std::shared_ptr<Data> get_op_type(const std::array<std::shared_ptr<Data>, TOTAL_REG> &all_reg_type,
                                      Instruction &inst, uint64_t op_idx) {
        auto inst_op_type = inst.type(op_idx);
        if (is_type_gp_register(inst_op_type)) {
            auto reg_idx = inst.get_operand<R>(op_idx).hash();
            return all_reg_type[reg_idx];
        } else if (is_type_immediate(inst_op_type)) {
            auto &imm_op = inst.get_operand<Imm>(op_idx);
            if (imm_op.is_label()) {
                auto &label = imm_op.get_text();
                int offset = imm_op.offset();
                auto obj_id = mem.get_var_hash(label);
                auto result = std::make_shared<Ptr>(obj_id, offset, false);
                result->taint(STaint(false));
                return result;
            } else {
                // NOTE: This is copied from x64asm code to get imm with correct sign!!!
                uint16_t w = bit_width_of_type(inst.type(op_idx));
                auto se_bits = (GroupOffset) imm_op.hash();
                if (w != 64) se_bits = (se_bits << (64-w)) >> (64-w);
                auto result = std::make_shared<Idx>(se_bits);
                result->taint(STaint(false));
                return result;
            }
        } else if (is_type_typical_memory(inst_op_type)) {
            auto &mem_op = inst.get_operand<Mem>(op_idx);

            // Get base
            std::shared_ptr<Data> base_type;
            if (mem_op.contains_base()) {
                auto base = mem_op.get_base().hash();
                base_type = all_reg_type[base];
            } else {
                base_type = std::make_shared<Idx>(0);
            }
            auto base_type_type = determine_data_type(base_type);

            // Get idx
            std::shared_ptr<Data> idx_type;
            if (mem_op.contains_index()) {
                auto idx = mem_op.get_index().hash();
                idx_type = all_reg_type[idx];
            } else {
                idx_type = std::make_shared<Idx>(0);
            }
            auto idx_type_type = determine_data_type(idx_type);

            // Get scale
            GroupOffset scale = 0;
            switch (mem_op.get_scale()) {
                case Scale::TIMES_1:
                    scale = 1;
                    break;
                case Scale::TIMES_2:
                    scale = 2;
                    break;
                case Scale::TIMES_4:
                    scale = 4;
                    break;
                case Scale::TIMES_8:
                    scale = 8;
            }

            // Get disp
            auto disp = mem_op.get_disp();
            GroupOffset disp_val = 0;
            std::shared_ptr<Ptr> disp_type;
            DataType disp_type_type;
            if (disp.is_label()) {
                auto &label = disp.get_text();
                int offset = disp.offset();
                auto obj_id = mem.get_var_hash(label);
                disp_type = std::make_shared<Ptr>(obj_id, offset, false);
                disp_type_type = PTR;
            } else {
                disp_val = (GroupOffset) disp.hash();
//                disp_type = std::make_shared<Idx>(disp_val);
                disp_type_type = IDX;
            }

            if (base_type_type == PTR) {
                if (idx_type_type == PTR || disp_type_type == PTR) {
                    std::cerr << "Type conflict at inst " << inst << " op " << op_idx << std::endl;
                    return std::make_shared<Data>();
                }
                if (idx_type_type != IDX) {
                    return std::make_shared<Data>();
                }
                auto &base_val = *(std::dynamic_pointer_cast<Ptr>(base_type));
                auto &idx_val = *(std::dynamic_pointer_cast<Idx>(idx_type));
                auto final_type = std::make_shared<Ptr>(base_val + (idx_val * (GroupOffset) scale) + disp_val);
                return final_type;
            } else if (disp_type_type== PTR) {
                if (idx_type_type == PTR) {
                    std::cerr << "Type conflict at inst " << inst << " op " << op_idx << std::endl;
                    return std::make_shared<Data>();
                }
                // TODO: Must include idx calculation here!
                if (idx_type_type != IDX) {
                    return std::make_shared<Data>();
                }
                auto &idx_val = *(std::dynamic_pointer_cast<Idx>(idx_type));
                auto final_type = std::make_shared<Ptr>((*disp_type) + (idx_val * (GroupOffset) scale));
                return final_type;
            } else {
                // TODO: Maybe not accurate enough!
                return std::make_shared<Data>();
            }
        } else {
            return std::make_shared<Data>();
        }
    }

    void gen_type(uint64_t start = 0) {
        // TODO: This function is broken since:
        //  1. incorrect control flow analysis
        //  2. ignore mem operands on stack (spill) slots.
        for (uint64_t i = start + 1; i < code.size(); i++) {
            auto &inst = code[i];
            auto opcode = inst.get_opcode();
            auto &curr_type = type[i];
            auto &last_type = type[i - 1];

            uint64_t dest_reg = TOTAL_REG;
            // TODO: We should handle push later.
            if (is_type_gp_register(inst.type(0)) && !inst.is_cmp() && !inst.is_test()) {
                dest_reg = inst.get_operand<R>(0).hash();
            }
            for (size_t j = 0; j < TOTAL_REG; j++) {
                if (j == dest_reg) continue; // NOTE: rsp should also be updated here!
                auto last_type_type = determine_data_type(last_type[j]);
                auto curr_type_type = determine_data_type(curr_type[j]);
                // TODO: Improve checking type conflict later
                if (last_type_type == PTR) {
                    assert(curr_type_type != IDX);
                    curr_type[j] = std::make_shared<Ptr>(*std::dynamic_pointer_cast<Ptr>(last_type[j]));
                } else if (last_type_type == IDX) {
                    assert(curr_type_type != PTR);
                    curr_type[j] = std::make_shared<Idx>(*std::dynamic_pointer_cast<Idx>(last_type[j]));
                } else if (last_type_type == DATA) {
                    curr_type[j] = std::make_shared<Data>(*last_type[j]);
                }
            }

            if (inst.is_push()) {
                auto size = inst.mem_dereference_size() / 8;
                auto last_rsp_ptr = std::dynamic_pointer_cast<Ptr>(last_type[rsp.hash()]);
                curr_type[rsp.hash()] = std::make_shared<Ptr>((*last_rsp_ptr), size, SVal::SUB, true);
                // TODO: Update mem here
            } else if (inst.is_pop()) {
                auto size = inst.mem_dereference_size() / 8;
                auto last_rsp_ptr = std::dynamic_pointer_cast<Ptr>(last_type[rsp.hash()]);
                curr_type[rsp.hash()] = std::make_shared<Ptr>((*last_rsp_ptr), size, SVal::ADD, true);
                // TODO: Update mem here
            } else if (opcode >= MOV_AL_MOFFS8 && opcode <= MOVZX_R64_R8) {
                // TODO: Study these movs later / make this a function in x64asm
                // Mov
                if (is_type_gp_register(inst.type(0)) && !is_type_typical_memory(inst.type(1))) {
                    auto dest = inst.get_operand<R>(0).hash();
                    auto src_type = get_op_type(last_type, inst, 1);
                    if (determine_data_type(src_type) == PTR) {
                        std::shared_ptr<Ptr> src_ptr = std::dynamic_pointer_cast<Ptr>(src_type);
                        assert(src_ptr);
                        curr_type[dest] = std::make_shared<Ptr>(*src_ptr, 0, SVal::ADD, dest == rsp.hash());
                    } else if (determine_data_type(src_type) == IDX) {
                        std::shared_ptr<Idx> src_idx = std::dynamic_pointer_cast<Idx>(src_type);
                        assert(src_idx);
                        curr_type[dest] = std::make_shared<Idx>(*src_idx);
                    } else if (determine_data_type(src_type) == DATA) {
                        curr_type[dest] = std::make_shared<Data>(*src_type);
                    }
                }
            } else if (inst.is_lea()) {
                if (is_type_gp_register(inst.type(0))) {
                    assert(is_type_typical_memory(inst.type(1)));
                    auto dest = inst.get_operand<R>(0).hash();
                    auto src_type = get_op_type(last_type, inst, 1);
                    if (determine_data_type(src_type) == PTR) {
                        std::shared_ptr<Ptr> src_ptr = std::dynamic_pointer_cast<Ptr>(src_type);
                        assert(src_ptr);
                        curr_type[dest] = std::make_shared<Ptr>(*src_ptr, 0, SVal::ADD, dest == rsp.hash());
                    } else if (determine_data_type(src_type) == IDX) {
                        std::shared_ptr<Idx> src_idx = std::dynamic_pointer_cast<Idx>(src_type);
                        assert(src_idx);
                        curr_type[dest] = std::make_shared<Idx>(*src_idx);
                    } else if (determine_data_type(src_type) == DATA) {
                        curr_type[dest] = std::make_shared<Data>(*src_type);
                    }
                }
            } else if (inst.is_xor_reg_reg()) {
                if (is_type_gp_register(inst.type(0))) {
                    auto dest = inst.get_operand<R>(0).hash();
                    curr_type[dest] = std::make_shared<Idx>(0);
                }
            } else if (inst.is_sval_op()) {
                SVal::MathOp op;
                if (inst.is_add()) {
                    op = SVal::ADD;
                } else if (inst.is_sub()) {
                    op = SVal::SUB;
                } else if (inst.is_sal()) {
                    op = SVal::SAL;
                } else if (inst.is_sar()) {
                    op = SVal::SAR;
                } else {
                    assert(false);
                }
                if (is_type_gp_register(inst.type(0)) && !is_type_typical_memory(inst.type(1))) {
                    auto dest = inst.get_operand<R>(0).hash();
                    auto dest_type = get_op_type(last_type, inst, 0);
                    auto src_type = get_op_type(last_type, inst, 1);
                    auto dest_type_type = determine_data_type(dest_type);
                    auto src_type_type = determine_data_type(src_type);
                    if (dest_type_type == PTR && src_type_type == IDX) {
                        if (op == SVal::ADD || op == SVal::SUB) {
                            curr_type[dest] =
                                std::make_shared<Ptr>(
                                        *(std::dynamic_pointer_cast<Ptr>(dest_type)),
                                        *(std::dynamic_pointer_cast<Idx>(src_type)),
                                        op, dest == rsp.hash());
                        } else {
                            std::cerr << "Error: apply op " << op << " to PTR" << std::endl;
                        }
                    } else if (dest_type_type == IDX && src_type_type == IDX) {
                        curr_type[dest] =
                                std::make_shared<Idx>(
                                        *(std::dynamic_pointer_cast<Idx>(dest_type)),
                                        *(std::dynamic_pointer_cast<Idx>(src_type)),
                                        op);
                    } else {
                        // TODO: Handle this later
                    }
                }
            }
        }
    }

    void gen_all_loop_invariance() {
        for (auto &a : label_loop) {
            auto success = gen_loop_invariance_one_label(a.second);
            if (!success) {
                std::cerr << "Error: cannot generate loop invariance for " << code[a.first] << std::endl;
            } else if (!a.second.empty()) {
                gen_type(a.first);
            }
        }
    }

    void gen_mem_access() {
        for (size_t i = 1; i < code.size(); i++) {
            auto &inst = code[i];
            if (inst.is_lea()) continue;
            if (is_type_typical_memory(inst.type(0))) {
                store_type[i] = get_op_type(type[i - 1], inst, 0);
                if (!(inst.get_opcode() >= MOV_AL_MOFFS8 && inst.get_opcode() <= MOVZX_R64_R8)) {
                    // TODO: Study these movs later / make this a function in x64asm
                    // Is not mov
                    load_type[i][0] = get_op_type(type[i - 1], inst, 0);
                }
            }
            if (is_type_typical_memory(inst.type(1))) {
                load_type[i][1] = get_op_type(type[i - 1], inst, 1);
            }
        }
    }

    /** (Hopefuly) finalize types at each label. */
    void fine_type_prop() {
        assert(!code.empty());
        assert(!type.empty());
        std::set<std::pair<uint64_t, uint64_t>> cannot_handle;
        TypePropBFSVisitor visitor(*this, cannot_handle);
        boost::breadth_first_search(control_flow_graph, 0, boost::visitor(visitor));
        if (!cannot_handle.empty()) {
            std::cerr << "Error: fine_type_prop cannot handle the following insts:" << std::endl;
            for (auto i : cannot_handle) {
                std::cerr << code[i.first] << "->" << code[i.second] << std::endl;
            }
            std::cerr << "fine_type_prop cannot handle end." << std::endl;
        }
    }

    /** After type of labels are determined, update type of insts inside each block. */
    void fine_type_bb_prop() {
        for (size_t i = 1; i < code.size(); i++) {
            auto &inst = code[i];
            // We do not update label type here.
            if (inst.is_label_defn()) continue;

            inst_type_prop(i - 1, i, false);

            if (inst.is_any_jump()) {
                auto &target = inst.get_operand<Label>(0).get_text();
                auto it = label_map.find(target);
                assert(it != label_map.end());
                auto &jump_type = type[i];
                auto &jump_mem_type = mem_type[i];
                auto target_idx = it->second;
                auto &target_type = type[target_idx];
                auto &target_mem_type = mem_type[target_idx];
                // Type check at branch -> label
                for (size_t j = 0; j < TOTAL_REG; j++) {
                    if (target_type[j] == nullptr) continue;
                    if (!target_type[j]->cover(jump_type[j])) {
                        std::cerr << "Type check fail at " << inst << " reg " << r64s[j] << std::endl;
                    }
                }
                if (!target_mem_type.cover(jump_mem_type)) {
                    std::cerr << "Type check fail at " << inst << std::endl;
                }
            }
        }
    }

    void final_init() {
        assert(!code.empty());
        auto &init_type = type.front();
        auto &init_mem_type = mem_type.front();

        for (size_t i = 0; i < TOTAL_REG; i++) {
            if (i == rsp.hash()) continue;
            auto &type_data = init_type[i];
            if (!reg_is_para[i]) {
                assert(type_data == nullptr);
                continue;
            }
            auto type_ptr = std::dynamic_pointer_cast<Ptr>(type_data);
            auto type_idx = std::dynamic_pointer_cast<Idx>(type_data);
            // TODO: Remove init of sval here! It should be init in either init_para_raw or other stages
            if (type_ptr != nullptr) {
                auto sym_sval = SVal(0, true);
                auto sym_staint = STaint(false, true);
                auto data_type = std::make_shared<Data>(sym_sval);
                data_type->taint(sym_staint);
                auto ptr = Ptr(type_ptr->obj_id(), SVal(SVal(0), sym_sval), false);
                init_mem_type.write(ptr, 0, data_type);
            } else if (type_idx != nullptr) {
                auto sym_sval = SVal(0, true);
                auto sym_staint = STaint(false, true);
                *type_idx = Idx(sym_sval);
                type_idx->taint(sym_staint);
            }
            if (type_data == nullptr) type_data = std::make_shared<Data>();
            type_data->taint(STaint(false, true));
        }

        // TODO: Init parameter on stack in the similar way to init registers.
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
        os << "\tMem";
        os << "\tLoad 0\tLoad 1\tStore";
        for (size_t j = 0; j < TOTAL_REG; j++) {
            os << "\t" << r64s[j];
        }
        os << std::endl;

        for (size_t i = 0; i < code.size(); i++) {
            if (!code[i].is_label_defn()) {
                os << "  ";
            }
            os << code[i];
            os << "\t";
            os << mem_type[i];
            os << "\t";
            if (load_type[i][0] != nullptr) {
                os << *load_type[i][0];
            }
            os << "\t";
            if (load_type[i][1] != nullptr) {
                os << *load_type[i][1];
            }
            os << "\t";
            if (store_type[i] != nullptr) {
                os << *store_type[i];
            }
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
