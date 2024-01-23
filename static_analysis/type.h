#include <utility>
#include <cstdint>
#include <map>
#include <memory>

class DataType {
public:
    enum TaintStatus {
        UNTAINT,
        TAINT,
        UNKNOWN
    };

private:
    uint64_t _size = 0;
    TaintStatus _taint = UNKNOWN;

public:
    DataType() = default;
    explicit DataType(uint64_t size) : _size(size) {}

    [[nodiscard]] uint64_t size() const { return _size; }
    void size(uint64_t val) { _size = val; }

    [[nodiscard]] TaintStatus taint() const { return _taint; }
    void taint(TaintStatus val) { _taint = val; }
};

typedef std::map<uint64_t, std::shared_ptr<DataType>> GroupType;
typedef std::map<uint64_t, GroupType> MemType;
const uint64_t STACK_ID = 0;

class Idx : public DataType {
    // Dirty implementation: if min > max, then the idx value is unknown
    // For an array, its data range should be [array+min, array+max)
    uint64_t min = 1;
    uint64_t max = 0;

public:
    Idx() = default;
    explicit Idx(uint64_t val) : DataType(), min(val), max(val) {}
    Idx(uint64_t val, uint64_t size) : DataType(size), min(val), max(val) {}

    [[nodiscard]] bool val_defined() const {
        return min <= max;
    }

    void set_val(uint64_t val, uint64_t element_size) {
        if (!val_defined()) {
            min = val;
            max = val;
        } else if (val < min) {
            min = val;
        } else if (val + element_size > max) {
            max = val + element_size;
        }
    }

    void set_range(uint64_t min_val, uint64_t max_val) {
        min = min_val;
        max = max_val;
    }
};

class Ptr : public DataType {
    uint64_t _obj_id;
    uint64_t _offset;
    bool _is_group;

public:
    Ptr(uint64_t obj_id, uint64_t offset, bool is_group) : _obj_id(obj_id), _offset(offset), _is_group(is_group) {}
    Ptr(Ptr &base, int diff, bool is_group) : _obj_id(base._obj_id), _offset(base._offset + diff), _is_group(is_group) {}

    Ptr operator+(int diff) {
        return Ptr(*this, diff, false);
    }

    Ptr operator-(int diff) {
        return Ptr(*this, diff, false);
    }

    std::pair<std::shared_ptr<DataType>, uint64_t> get_mem_type(MemType &mem) {
        auto group_it = mem.find(_obj_id);
        if (group_it == mem.end()) {
            return std::make_pair(nullptr, 0);
        }
        auto &group = group_it->second;
        // Goal: find the obj in the group such that _offset is in its [key, key+size)
        // Note: it is the one after the object that we want to find
        auto it = group.upper_bound(_offset);
        if (it == group.begin()) {
            return std::make_pair(nullptr, 0);
        }
        auto obj_it = it--;
        uint64_t obj_offset = _offset - obj_it->first;
        if (obj_offset >= it->second->size()) {
            return std::make_pair(nullptr, 0);
        }
        return std::make_pair(obj_it->second, obj_offset);
    }
};

