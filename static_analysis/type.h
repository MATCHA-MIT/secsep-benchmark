#ifndef GEM5_BENCHMARKS_TYPE_H
#define GEM5_BENCHMARKS_TYPE_H

#include <utility>
#include <cstdint>
#include <map>
#include <memory>
#include <iostream>
#include <regex>
#include <set>

#include "include/x64asm.h"

using namespace x64asm;


typedef int64_t GroupOffset;
typedef uint64_t GroupKey;
constexpr GroupKey NULL_ID = 0;
constexpr GroupKey STACK_ID = 1;

class SVal {
    bool initialized = false;
//    bool is_symbolic = false;

    GroupOffset min = 0;
    GroupOffset max = 0;

    typedef uint64_t SymbolicVal;
    static constexpr SymbolicVal UNDEFINED_SYM = 0;
    SymbolicVal sym_min = UNDEFINED_SYM; // 0 means undefined
    SymbolicVal sym_max = UNDEFINED_SYM; // 0 means undefined

    double sym_min_coeff = 1.0;
    double sym_max_coeff = 1.0;

    static SymbolicVal find_new_sym() {
        static SymbolicVal max_sym = 0;
        return ++max_sym;
    }

    explicit SVal(const SVal &other, GroupOffset val) :
            initialized(other.initialized),
            min(other.min),
            max(other.max + val),
            sym_min(other.sym_min),
            sym_max(other.sym_max),
            sym_min_coeff(other.sym_min_coeff),
            sym_max_coeff(other.sym_max_coeff) {
        // NOTE: This constructor is only used for constructing range from ptr and memory access size
    }

public:
    enum MathOp {
        ADD,
        SUB,
        MUL,
        SAL,
        SAR
    };

    SVal() = default;

    explicit SVal(GroupOffset val, bool symbolic = false) : initialized(true), min(val), max(val) {
        if (symbolic) {
            sym_min = find_new_sym();
            sym_max = sym_min;
        }
    }

    explicit SVal(const std::pair<GroupOffset, GroupOffset> &&range) : initialized(true), min(range.first), max(range.second) {}

    SVal(const SVal &other) = default;

    SVal(const SVal &other, GroupOffset val, MathOp op) :
        initialized(other.initialized),
        sym_min(other.sym_min),
        sym_max(other.sym_max) {
        if (op == ADD) {
            min = other.min + val;
            max = other.max + val;
            sym_min_coeff = other.sym_min_coeff;
            sym_max_coeff = other.sym_max_coeff;
        } else if (op == SUB) {
            min = other.min - val;
            max = other.max - val;
            sym_min_coeff = other.sym_min_coeff;
            sym_max_coeff = other.sym_max_coeff;
        } else if (op == MUL) {
            min = other.min * val;
            max = other.max * val;
            sym_min_coeff = other.sym_min_coeff * ((double) val);
            sym_max_coeff = other.sym_max_coeff * ((double) val);
        } else if (op == SAL) {
            min = other.min << val;
            max = other.max << val;
            sym_min_coeff = other.sym_min_coeff * ((double) (1 << val));
            sym_max_coeff = other.sym_max_coeff * ((double) (1 << val));
        } else if (op == SAR) {
            min = other.min >> val;
            max = other.max >> val;
            sym_min_coeff = other.sym_min_coeff / ((double) (1 << val));
            sym_max_coeff = other.sym_max_coeff / ((double) (1 << val));
        } else {
            assert(false);
        }
    }

    SVal(const SVal &left, const SVal &right, MathOp op) : initialized(true) {
        if (!left.is_initialized() || !right.is_initialized()) {
            return;
        }
        if (left.is_symbolic() && right.is_symbolic()) {
            std::cerr << "SVal error: do not support mathop on two symbolic values!" << std::endl;
            return;
        }
        if ((right.is_symbolic() || right.is_range()) && op != ADD && op != SUB) {
            std::cerr << "SVal error: do not support mathop on two range values!" << std::endl;
            return;
        }
        bool is_sym = true;
        if (left.is_symbolic()) {
            sym_min = left.sym_min;
            sym_max = left.sym_max;
            sym_min_coeff = left.sym_min_coeff;
            sym_max_coeff = left.sym_max_coeff;
        } else if (right.is_symbolic()) {
            sym_min = right.sym_min;
            sym_max = right.sym_max;
            sym_min_coeff = right.sym_min_coeff;
            sym_max_coeff = right.sym_max_coeff;
        } else {
            is_sym = false;
        }
        if (op == ADD) {
            min = left.min + right.min;
            max = left.max + right.max;
        } else if (op == SUB) {
            min = left.min - right.max;
            max = left.max - right.min;
        } else if (op == MUL) {
            assert(!right.is_symbolic());
            assert(right.min == right.max);
            assert(right.min > 0);
            min = left.min * right.min;
            max = left.max * right.min;
            if (is_sym) {
                sym_min_coeff *= (double) right.min;
                sym_max_coeff *= (double) right.min;
            }
        } else if (op == SAL) {
            assert(!right.is_symbolic());
            assert(right.min == right.max);
            min = left.min << right.min;
            max = left.max << right.max;
            if (is_sym){
                sym_min_coeff *= (double) (1 << right.min);
                sym_max_coeff *= (double) (1 << right.min);
            }
        } else if (op == SAR) {
            assert(!right.is_symbolic());
            assert(right.min == right.max);
            min = left.min >> right.min;
            max = left.max >> right.max;
            if (is_sym){
                sym_min_coeff /= (double) (1 << right.min);
                sym_max_coeff /= (double) (1 << right.min);
            }
        } else {
            assert(false);
        }
    }

    SVal(const SVal &in, const SVal &out, Instruction &br, GroupOffset step) {
        // TODO: Support more loop conditions.
        if (br.get_opcode() >= JNE_LABEL && br.get_opcode() <= JNE_REL8_HINT) {
            if (step > 0) {
                if (in.sym_min == out.sym_max && in.min > out.max - step) {
                    std::cerr << "Loop invariance error: invalid loop cond at branch " << br << std::endl;
                    return;
                }
                initialized = true;
                min = in.min;
                sym_min = in.sym_min;
                max = out.max - step;
                sym_max = out.max;
            } else if (step < 0) {
                if (out.sym_min == in.sym_max && out.min > in.max - step) {
                    std::cerr << "Loop invariance error: invalid loop cond at branch " << br << std::endl;
                    return;
                }
                initialized = true;
                min = out.min;
                sym_min = out.sym_min;
                max = in.max - step;
                sym_max = in.max;
            } else {
                std::cerr << "Loop invariance error: step zero before branch " << br << std::endl;
            }
        } else {
            std::cerr << "Loop invariance error: unsupported branch " << br << std::endl;
        }
    }

    SVal(const SVal &left, const SVal &right) :
        min(left.min), sym_min(left.sym_min), sym_min_coeff(left.sym_min_coeff),
        max(right.max), sym_max(right.sym_max), sym_max_coeff(right.sym_max_coeff) {}

    SVal operator+(GroupOffset val) const {
        return SVal{*this, val, ADD};
    }

    SVal operator-(GroupOffset val) const {
        return SVal{*this, val, SUB};
    }

    SVal operator*(GroupOffset val) const {
        return SVal{*this, val, MUL};
    }

    SVal operator<<(GroupOffset val) const {
        return SVal{*this, val, SAL};
    }

    SVal operator>>(GroupOffset val) const {
        return SVal{*this, val, SAR};
    }

    SVal operator+(const SVal &right) const {
        return SVal{*this, right, ADD};
    }

    SVal operator-(const SVal &right) const {
        return SVal{*this, right, SUB};
    }

    SVal operator*(const SVal &right) const {
        return SVal{*this, right, MUL};
    }

    SVal operator<<(const SVal &right) const {
        return SVal{*this, right, SAL};
    }

    SVal operator>>(const SVal &right) const {
        return SVal{*this, right, SAR};
    }

    bool operator!=(const SVal &other) const {
        return !((*this) == other);
    }

    [[nodiscard]] SVal get_range(GroupOffset size) const {
        return SVal{*this, size};
    }

    [[nodiscard]] bool overlap(const SVal &other) const {
        // Be conservative on overlap judgement for data dependency analysis.
        if (!is_symbolic() && !other.is_symbolic()) {
            return (min <= other.min && max > other.min) || (min < other.max && max >= other.max);
        }

        // For symbolic range, we only know that in this the two must not overlap :)
        // TODO: Handle the issue about range of sym value later!!!
        if ((sym_min == other.sym_max && sym_min_coeff == other.sym_max_coeff && min >= other.max) ||
                (other.sym_min == sym_max && other.sym_min_coeff == sym_max_coeff && other.min >= max))
            return false;

        // TODO: Re-think about this later. For now we are just being conservative.
        return true;
    }

    [[nodiscard]] bool cover(const SVal &other) const {
        if (!other.is_range()) {
            if (min == other.min && sym_min == other.sym_min && sym_min_coeff == other.sym_min_coeff)
                return true;
            if (max == other.max && sym_max == other.sym_max && sym_max_coeff == other.sym_max_coeff)
                return true;
        }
        if (sym_min != other.sym_min || sym_max != other.sym_max ||
            sym_min_coeff != other.sym_min_coeff ||
            sym_max_coeff != other.sym_max_coeff) {
            return false;
        }
        return min <= other.min && max >= other.max;
    }

    [[nodiscard]] bool operator<(const SVal &other) const {
        if (sym_min != other.sym_min || sym_max != other.sym_max ||
            sym_min_coeff != other.sym_min_coeff ||
            sym_max_coeff != other.sym_max_coeff) {
            return false;
        }
        if (min < other.min) return true;
        if (min == other.min && max < other.max) return true;
        return false;
    }

    [[nodiscard]] bool operator==(const SVal &other) const {
        return min == other.min && max == other.max &&
            sym_min == other.sym_min && sym_max == other.sym_max &&
            sym_min_coeff == other.sym_min_coeff && sym_max_coeff == other.sym_max_coeff;
    }

    bool init_sym_val() {
        if (initialized) return false;
        initialized = true;
        sym_min = find_new_sym();
        sym_max = sym_min;
        return true;
    }

    [[nodiscard]] bool is_initialized() const {
        return initialized;
    }

    [[nodiscard]] bool is_symbolic() const {
        return sym_min != UNDEFINED_SYM || sym_max != UNDEFINED_SYM;
    }

    [[nodiscard]] bool is_range() const {
        return min != max || sym_min != sym_max || (is_symbolic() && sym_min_coeff != sym_max_coeff);
    }

    [[nodiscard]] GroupOffset get_min() const {
        return min;
    }

    [[nodiscard]] GroupOffset get_max() const {
        return max;
    }

    static bool mod_step_zero(uint64_t val, uint64_t sym, double sym_coeff, GroupOffset step) {
        assert(step > 0);
        if (val % step != 0) return false;
        if (sym == UNDEFINED_SYM) return true;
        auto coeff = (GroupOffset) sym_coeff;
        return coeff % step == 0;
    }

    bool update_bound(SVal &other, bool is_upper, GroupOffset step) {
        if (is_upper) {
            if (this->sym_max != UNDEFINED_SYM && other.sym_max != UNDEFINED_SYM) {
                if (this->sym_max == other.sym_max && (this->max > other.max || this->sym_max_coeff > other.sym_max_coeff)) {
                    return true;
                }
            } else if (this->sym_max == UNDEFINED_SYM && other.sym_max == UNDEFINED_SYM) {
                if (this->max > other.max) {
                    return true;
                }
            }
            this->max = other.max;
            this->sym_max = other.sym_max;
            this->sym_max_coeff = other.sym_max_coeff;

            if (step != 0) {
                if (!mod_step_zero(min, sym_min, sym_min_coeff, step) || !mod_step_zero(max, sym_max, sym_max_coeff, step)) {
                    return false;
                }
                max -= step;
            }
        } else {
            if (this->sym_min != UNDEFINED_SYM && other.sym_min != UNDEFINED_SYM) {
                if (this->sym_min == other.sym_min && (this->min < other.min || this->sym_min_coeff < other.sym_min_coeff)) {
                    return true;
                }
            } else if (this->sym_min == UNDEFINED_SYM && other.sym_min == UNDEFINED_SYM) {
                if (this->min < other.min) {
                    return true;
                }
            }
            this->min = other.min;
            this->sym_min = other.sym_min;
            this->sym_min_coeff = other.sym_min_coeff;

            if (step != 0) {
                if (!mod_step_zero(min, sym_min, sym_min_coeff, step) || !mod_step_zero(max, sym_max, sym_max_coeff, step)) {
                    return false;
                }
                min += step;
            }
        }
        return true;
    }

    std::ostream &write_mem(std::ostream &os) const {
        if (is_range()) {
            os << "[";
            if (sym_min != UNDEFINED_SYM) {
                if (sym_min_coeff != 1) os << sym_min_coeff;
                os << "sym(" << sym_min << ")";
                if (min > 0) os << "+" << min;
                else if (min < 0) os << min;
            } else {
                os << min;
            }
            os << ",";
            if (sym_max != UNDEFINED_SYM) {
                if (sym_max_coeff != 1) os << sym_max_coeff;
                os << "sym(" << sym_max << ")";
                if (max > 0) os << "+" << max;
                else if (max < 0) os << max;
            } else {
                os << max;
            }
            os << "]";
        } else {
            os << "(";
            if (sym_min != UNDEFINED_SYM) {
                if (sym_min_coeff != 1) os << sym_min_coeff;
                os << "sym(" << sym_min << ")";
                if (min > 0) os << "+" << min;
                else if (min < 0) os << min;
            } else {
                os << min;
            }
            os << ")";
        }
        return os;
    }
};

/** iostream overload. */
inline std::ostream& operator<<(std::ostream& os, const SVal& val) {
    return val.write_mem(os);
}

/** iostream overload. */
inline std::ostream& operator<<(std::ostream& os, const SVal::MathOp op) {
    switch (op) {
        case SVal::ADD:
            os << "+";
            break;
        case SVal::SUB:
            os << "-";
            break;
        case SVal::MUL:
            os << "*";
            break;
        case SVal::SAL:
            os << "<<";
            break;
        case SVal::SAR:
            os << ">>";
            break;
    }
    return os;
}


class STaint {
    bool initialized = false;
    bool taint = true;
    typedef uint64_t SymbolicTaint;
    std::set<SymbolicTaint> sym_taint;

    static SymbolicTaint find_new_sym() {
        static SymbolicTaint max_sym = 0;
        return ++max_sym;
    }

public:
    STaint() = default;

    explicit STaint(bool t, bool is_sym = false) : initialized(true), taint(t) {
        if (is_sym) sym_taint.emplace(find_new_sym());
    }

    STaint(const STaint &left, const STaint &right) {
        // new = left or right
        if (!left.initialized || !right.initialized) {
            return;
        }
        initialized = true;
        if (!left.is_symbolic() && !right.is_symbolic()) {
            taint = left.taint | right.taint;
        } else if (!left.is_symbolic() && right.is_symbolic()) {
            if (left.taint) {
                taint = true;
            } else {
                sym_taint = right.sym_taint;
            }
        } else if (left.is_symbolic() && right.is_symbolic()) {
            if (right.taint) {
                taint = true;
            } else {
                sym_taint = left.sym_taint;
            }
        } else {
            sym_taint = left.sym_taint;
            for (auto a : right.sym_taint) {
                sym_taint.insert(a);
            }
        }
    }

    STaint operator|(const STaint &other) const {
        return STaint{*this, other};
    }

    [[nodiscard]] bool is_initialized() const {
        return initialized;
    }

    [[nodiscard]] bool is_symbolic() const {
        return !sym_taint.empty();
    }

    [[nodiscard]] bool cover(const STaint &other) const {
        if (!initialized || taint) return true;
        if (!other.initialized || other.taint) return false;
        return std::all_of(other.sym_taint.begin(), other.sym_taint.end(),
                           [this](SymbolicTaint a)
                           { return this->sym_taint.find(a) != this->sym_taint.end(); });
    }

    std::ostream &write_mem(std::ostream &os) const {
        if (!initialized) {
            os << "UN";
        } else if (!is_symbolic()) {
            if (taint) {
                os << "T";
            } else {
                os << "UT";
            }
        } else {
            os << "ST(";
            bool b = false;
            for (auto a : sym_taint) {
                if (b) os << ",";
                else b = true;
                os << a;
            }
            os << ")";
        }
        return os;
    }
};

/** iostream overload. */
inline std::ostream& operator<<(std::ostream& os, const STaint& val) {
    return val.write_mem(os);
}


class Data {
protected:
    SVal _size = SVal(0); // TODO: random thought: maybe we do not need to store size here!!!
    STaint _taint;

public:
    Data() = default;
    explicit Data(int64_t size) : _size(size) {}
    explicit Data(const SVal &size) : _size(size) {}

    virtual std::shared_ptr<Data> copy() {
        return std::make_shared<Data>(*this);
    }

    [[nodiscard]] const SVal &size() const { return _size; }
    void size(int64_t val) { _size = SVal(val); }

    [[nodiscard]] const STaint &taint() const { return _taint; }
    void taint(const STaint &val) { _taint = val; }

    virtual bool update_ptr(std::shared_ptr<Data> &base_ptr, int diff, bool is_group) {
        return false;
    }

    virtual bool update_ptr(GroupKey obj, GroupOffset offset, bool is_group) {
        return false;
    }

    virtual bool update_bound(std::shared_ptr<Data> &other, bool is_upper, GroupOffset step) {
        return false;
    }

    virtual bool cover(const std::shared_ptr<Data> &other) const;

    virtual std::ostream &write_mem(std::ostream &os) const {
        os << "Data{sz:" << _size << ", tt:" << _taint << "}";
        return os;
    }
};

/** iostream overload. */
inline std::ostream& operator<<(std::ostream& os, const Data& op) {
    return op.write_mem(os);
}

class MemType {
    /** Stack is a group of continuous objects, so stack type is represented by GroupType. */
    typedef std::map<GroupOffset, std::shared_ptr<Data>> GroupType;
    /** Memory consists of stack, static data and other memory objects, so the whole memory type is like this. */
    std::map<GroupKey, GroupType> mem;
    std::unordered_map<std::string, GroupKey> var_to_hash;
    std::unordered_map<GroupKey, std::string> hash_to_var;

    GroupKey first_available_key() {
        GroupKey key;
        if (mem.empty()) {
            key = STACK_ID + 1;
        } else {
            key = mem.rbegin()->first + 1;
        }
        return key;
    }

public:
    static constexpr GroupKey NULL_ID = 0;
    static constexpr GroupKey STACK_ID = 1;

    MemType() = default;

    static void get_static_var_list(
            std::ifstream &ifs,
            std::vector<std::pair<std::string, uint64_t>> &static_var_list) {
        std::string line;
        std::regex size_regex(".size\t([a-z_]+), (\\d+)");
        std::smatch size_match;
        while (std::getline(ifs, line)) {
            if (std::regex_search(line, size_match, size_regex)) {
                static_var_list.emplace_back(size_match[1].str(), std::strtol(size_match[2].str().c_str(), nullptr, 10));
            }
        }
    }

    void add_static_var(const std::vector<std::pair<std::string, uint64_t>> &static_var_list) {
        GroupKey key = first_available_key();
        for (auto &var_info : static_var_list) {
            var_to_hash.emplace(var_info.first, key);
            hash_to_var.emplace(key, var_info.first);
            GroupType group;
            group.emplace(0, std::make_shared<Data>(var_info.second));
            mem.emplace(key, std::move(group));
            key++;
        }
    }

    void add_static_var(std::ifstream &ifs) {
        std::vector<std::pair<std::string, uint64_t>> static_var_list;
        get_static_var_list(ifs, static_var_list);
        add_static_var(static_var_list);
    }

    GroupKey get_var_hash(const std::string &label) {
        auto it = var_to_hash.find(label);
        if (it == var_to_hash.end()) return NULL_ID;
        return it->second;
    }

    GroupKey add_group() {
        auto key = first_available_key();
        GroupType group;
        group.emplace(0, std::make_shared<Data>());
        mem.emplace(key, std::move(group));
        return key;
    }

    std::ostream &write_mem(std::ostream &os) const {
        for (auto &group : mem) {
            auto name_it = hash_to_var.find(group.first);
            if (name_it != hash_to_var.end()) {
                os << "Group " << name_it->second << std::endl;
            } else {
                os << "Group " << group.first << std::endl;
            }
            for (auto &data : group.second) {
                os << "\t" << data.first << " " << *(data.second) << std::endl;
            }
        }
        return os;
    }
};

/** iostream overload. */
inline std::ostream& operator<<(std::ostream& os, const MemType& op) {
    return op.write_mem(os);
}

class Idx : public Data {
    SVal _val;

public:
    Idx() = default;
    explicit Idx(GroupOffset v, int64_t size = 0) : Data(size), _val(v) {}
    explicit Idx(const SVal &v, int64_t size = 0) : Data(size), _val(v) {}
    Idx(const Idx &base, GroupOffset diff, SVal::MathOp op, int64_t size = 0) :
            Data(size), _val(base._val, diff, op) {}
    Idx(const Idx &base, const Idx &diff, SVal::MathOp op, int64_t size = 0) :
            Data(size), _val(base._val, diff._val, op) {}

    std::shared_ptr<Data> copy() override {
        return std::make_shared<Idx>(*this);
    }

    Idx operator+(GroupOffset diff) const {
        return Idx{*this, diff, SVal::ADD, false};
    }

    Idx operator-(GroupOffset diff) const {
        return Idx{*this, diff, SVal::SUB, false};
    }

    Idx operator*(GroupOffset diff) const {
        return Idx{*this, diff, SVal::MUL, false};
    }

    Idx operator<<(GroupOffset diff) const {
        return Idx{*this, diff, SVal::SAL, false};
    }

    Idx operator>>(GroupOffset diff) const {
        return Idx{*this, diff, SVal::SAR, false};
    }

    Idx operator+(const Idx &diff) const {
        return Idx{*this, diff, SVal::ADD, false};
    }

    Idx operator-(const Idx &diff) const {
        return Idx{*this, diff, SVal::SUB, false};
    }

    Idx operator*(const Idx &diff) const {
        return Idx{*this, diff, SVal::MUL, false};
    }

    Idx operator<<(const Idx &diff) const {
        return Idx{*this, diff, SVal::SAL, false};
    }

    Idx operator>>(const Idx &diff) const {
        return Idx{*this, diff, SVal::SAR, false};
    }

    [[nodiscard]] const SVal &val() const {
        return _val;
    }

    [[nodiscard]] bool val_defined() const {
        return _val.is_initialized();
    }

    bool update_bound(std::shared_ptr<Data> &other, bool is_upper, GroupOffset step) override {
        auto other_idx = std::dynamic_pointer_cast<Idx>(other);
        if (other_idx == nullptr) return false;
        auto update_result = _val.update_bound(other_idx->_val, is_upper, step);
        if (!update_result) {
            std::cerr << "SVal error: cannot update "
                << (is_upper ? "upper bound of " : "lower bound of ")
                << _val << " with " << other << std::endl;
        }
        return update_result;
    }

    [[nodiscard]] bool cover(const std::shared_ptr<Data> &other) const override;

    std::ostream &write_mem(std::ostream &os) const override {
        os << "Idx{tt:" << _taint << ", v:" << _val << "}";
//        os << "Idx{size: " << _size
//            << ", taint: " << _taint
//            << ", val: " << _val
//            << "}";
        return os;
    }
};

class Ptr : public Data {
    GroupKey _obj_id = MemType::NULL_ID;
    // TODO: Considering adding symbolic offset (just like symbolic Imm in x64asm).
    SVal _offset;
    bool _is_group = false;

public:
    Ptr() : Data() {}
    Ptr(GroupKey obj_id, GroupOffset offset, bool is_group, int64_t size = 0) : Data(size), _obj_id(obj_id), _offset(offset), _is_group(is_group) {}
    Ptr(GroupKey obj_id, const SVal &offset, bool is_group, int64_t size = 0) : Data(size), _obj_id(obj_id), _offset(offset), _is_group(is_group) {}
    Ptr(const Ptr &base, GroupOffset diff, SVal::MathOp op, bool is_group, int64_t size = 0) :
            Data(size), _obj_id(base._obj_id), _offset(base._offset, diff, op), _is_group(is_group) {}
    Ptr(const Ptr &base, const Idx &diff, SVal::MathOp op, bool is_group, int64_t size = 0) :
            Data(size), _obj_id(base._obj_id), _offset(base._offset, diff.val(), op), _is_group(is_group) {}

    std::shared_ptr<Data> copy() override {
        return std::make_shared<Ptr>(*this);
    }

    Ptr operator+(GroupOffset diff) const {
        return Ptr{*this, diff, SVal::ADD, false};
    }

    Ptr operator-(GroupOffset diff) const {
        return Ptr{*this, diff, SVal::SUB, false};
    }

    Ptr operator+(const Idx &diff) const {
        return Ptr{*this, diff, SVal::ADD, false};
    }

    Ptr operator-(const Idx &diff) const {
        return Ptr{*this, diff, SVal::SUB, false};
    }

    bool operator==(const Ptr &other) const {
        return _obj_id == other._obj_id && _offset == other._offset;
    }

    bool operator!=(const Ptr &other) const {
        return !((*this) == other);
    }

    [[nodiscard]] SVal get_range(GroupOffset size) const {
        return _offset.get_range(size);
    }

    void is_group(bool b) {
        _is_group = b;
    }

    // TODO: Check how to make this less ugly
    bool update_ptr(std::shared_ptr<Data> &base_ptr, int diff, bool is_group) override {
        auto &base = *(std::dynamic_pointer_cast<Ptr>(base_ptr));
        if (base._obj_id != MemType::NULL_ID) {
            if (_obj_id != MemType::NULL_ID && _obj_id != base._obj_id) {
                return false;
            } else {
                _obj_id = base._obj_id;
            }
        }
        _offset = base._offset + diff;
        _is_group = is_group;
        return true;
    }

    bool update_ptr(GroupKey obj, GroupOffset offset, bool is_group) override {
        _obj_id = obj;
        _offset = SVal(offset);
        _is_group = is_group;
        return true;
    }

    bool update_bound(std::shared_ptr<Data> &other, bool is_upper, GroupOffset step) override {
        auto other_ptr = std::dynamic_pointer_cast<Ptr>(other);
        if (other_ptr == nullptr) return false;
        auto update_result = _offset.update_bound(other_ptr->_offset, is_upper, step);
        if (!update_result) {
            std::cerr << "SVal error: cannot update "
                      << (is_upper ? "upper bound of " : "lower bound of ")
                      << _offset << " with " << other << std::endl;
        }
        return update_result;
    }

    [[nodiscard]] GroupKey obj_id() const {
        return _obj_id;
    }

    [[nodiscard]] bool cover(const std::shared_ptr<Data> &other) const override;

    std::ostream &write_mem(std::ostream &os) const override {
        os << "Ptr{tt:" << _taint << ", obj:" << _obj_id << "," << _offset << "}";
//        os << "Ptr[size: " << _size
//           << ", taint: " << _taint
//           << ", obj: " << _obj_id
//           << ", offset: " << _offset
//           << ", is_group: " << _is_group
//           << "]";
        return os;
    }
};


enum DataType {
    // TODO: Maybe we should remove UNINITIALIZED.
    UNINITIALIZED,
    DATA,
    IDX,
    PTR
};

inline std::ostream& operator<<(std::ostream& os, DataType val) {
    switch (val) {
        case UNINITIALIZED:
            os << "UN";
            break;
        case DATA:
            os << "Data";
            break;
        case IDX:
            os << "Idx";
            break;
        case PTR:
            os << "Ptr";
            break;
    }
    return os;
}

DataType determine_data_type(const std::shared_ptr<Data> &type_data) {
    auto type_idx = std::dynamic_pointer_cast<Idx>(type_data);
    auto type_ptr = std::dynamic_pointer_cast<Ptr>(type_data);
    if (type_ptr != nullptr) {
        return PTR;
    } else if (type_idx != nullptr) {
        return IDX;
    } else if (type_data != nullptr) {
        return DATA;
    } else {
        return UNINITIALIZED;
    }
}

bool Data::cover(const std::shared_ptr<Data> &other) const {
    // Note: we do not compare size here!!!
    // Check basic type
    if (other == nullptr) return false;

    // Check taint
    if (!taint().cover(other->taint())) return false;

    return true;
}

bool Idx::cover(const std::shared_ptr<Data> &other) const {
    // Note: we do not compare size here!!!
    // Check basic type
    auto other_idx = std::dynamic_pointer_cast<Idx>(other);
    if (other_idx == nullptr) return false;

    // Check val
    if (!val().cover(other_idx->val())) return false;

    // Check taint
    if (!taint().cover(other->taint())) return false;

    return true;
}

bool Ptr::cover(const std::shared_ptr<Data> &other) const {
    // Note: we do not compare size here!!!
    // Check basic type
    auto other_ptr = std::dynamic_pointer_cast<Ptr>(other);
    if (other_ptr == nullptr) return false;

    // Check obj_id and offset
    if (obj_id() != other_ptr->obj_id()) return false;
    if (!_offset.cover(other_ptr->_offset)) return false;

    // Check taint
    if (!taint().cover(other->taint())) return false;

    return true;
}


#endif //GEM5_BENCHMARKS_TYPE_H

