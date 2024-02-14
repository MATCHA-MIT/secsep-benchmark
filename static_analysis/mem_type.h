//
// Created by shixinsong on 2/11/24.
//

#ifndef GEM5_BENCHMARKS_MEM_TYPE_H
#define GEM5_BENCHMARKS_MEM_TYPE_H

#include <algorithm>

#include "type.h"

class MemTypeMap : public std::map<std::pair<GroupKey, SVal>, std::shared_ptr<Data>> {
    template<class Test>
    auto where(Test &&test) const -> std::vector<std::pair<GroupKey, SVal>> {
        std::vector<std::pair<GroupKey, SVal>> ret;
        for (auto &&a : *this) {
            if (test(a.first)) ret.emplace_back(a.first);
        }
        return ret;
    }

    [[nodiscard]] std::shared_ptr<Data> read(GroupKey obj_id, const SVal &access_range, GroupOffset size) const {
        auto overlap_key_vec = where([&](auto&& x){
            return x.first == obj_id && x.second.overlap(access_range);
        });
        auto cover_key_vec = where([&](auto&& x){
            return x.first == obj_id && x.second.cover(access_range);
        });
        if (cover_key_vec.size() == 1) {
            assert(overlap_key_vec.size() == 1 && cover_key_vec.front() == overlap_key_vec.front());
            auto it = this->find(cover_key_vec.front());
            assert(it != this->end());
            if (determine_data_type(it->second) == PTR || determine_data_type(it->second) == IDX) {
                if (access_range == cover_key_vec.front().second) {
                    return it->second;
                }
            } else if (determine_data_type(it->second) == UNINITIALIZED) {
                return nullptr;
            }
        } else if (cover_key_vec.size() > 1) {
            assert(false);
            return nullptr;
        } else {
            if (access_range.is_symbolic()) {
                // For now, we only expect symbolic access to be covered by a single object!
                return nullptr;
            }
            if (overlap_key_vec.empty()) {
                // no overlap => definitely accessing uninitialized memory
                return nullptr;
            }
            std::sort(overlap_key_vec.begin(), overlap_key_vec.end());
            GroupOffset min = access_range.get_min();
            GroupOffset max = access_range.get_max();
            for (auto &a : overlap_key_vec) {
                assert(a.first == obj_id);
                // TODO: Double check here!
                if (a.second.is_symbolic()) continue;
                if (a.second.get_min() <= min) {
                    if (a.second.get_max() >= max) break; // Covered!
                    if (a.second.get_max() > min) min = a.second.get_max(); // Remove the range that are already covered.
                } else {
                    // Cannot cover
                    return nullptr;
                }
            }
        }
        assert(!overlap_key_vec.empty());
        auto taint = STaint(false);
        for (auto &ok : overlap_key_vec) {
            auto it = this->find(ok);
            assert(it != this->end());
            taint = taint | it->second->taint();
        }
        auto t = std::make_shared<Data>(size);
        t->taint(taint);
        return t;
    }

public:
    MemTypeMap() = default;
    MemTypeMap(const MemTypeMap &other) = default;

    // NOTE: For MemTypeMap, we assume that any two keys do not overlap each other!
    // TODO: Maybe handle some ignored cases with symbolic values later.

    [[nodiscard]] std::shared_ptr<Data> read(const Ptr &ptr, GroupOffset size) const {
        // Return nullptr if our analysis failed.
        auto obj_id = ptr.obj_id();
        auto access_range = ptr.get_range(size);
        return read(obj_id, access_range, size);
    }

    bool write(const Ptr &ptr, GroupOffset size, const std::shared_ptr<Data> &write_type) {
        // Return false if our analysis failed.
        // We use explicit const size since it can be determined by instruction type.
        if (write_type == nullptr) return false;
        auto obj_id = ptr.obj_id();
        auto access_range = ptr.get_range(size);
        auto overlap_key_vec = where([&](auto&& x){
            return x.first == obj_id && x.second.overlap(access_range);
        });
        auto cover_key_vec = where([&](auto&& x){
            return x.first == obj_id && x.second.cover(access_range);
        });
        if (cover_key_vec.size() == 1) {
            assert(overlap_key_vec.size() == 1 && cover_key_vec.front() == overlap_key_vec.front());
            auto it = this->find(cover_key_vec.front());
            assert(it != this->end());
            if (determine_data_type(write_type) == UNINITIALIZED) {
                return false;
            }
            if (access_range == cover_key_vec.front().second) {
                // Full overwrite
                auto write_ptr = std::dynamic_pointer_cast<Ptr>(write_type);
                auto write_idx = std::dynamic_pointer_cast<Idx>(write_type);
                if (write_ptr) {
                    it->second = std::make_shared<Ptr>(*write_ptr);
                } else if (write_idx) {
                    it->second = std::make_shared<Idx>(*write_idx);
                } else {
                    it->second = std::make_shared<Data>(*write_type);
                }
                return true;
            } else {
                // Partial overwrite
                if (determine_data_type(it->second) == UNINITIALIZED) {
                    return false;
                }
                auto t = it->second->taint() | write_type->taint();
                if (determine_data_type(it->second) != DATA) {
                    it->second = std::make_shared<Data>(it->second->size());
                }
                it->second->taint(t);
                return true;
            }
        } else if (cover_key_vec.size() > 1) {
            assert(false);
            return false;
        } else if (overlap_key_vec.empty()) {
            this->emplace(std::make_pair(obj_id, access_range), write_type);
            return true;
        } else {
            // For this case, we can only write "Data" to memory instead of Ptr or Idx.
            // We need to merge overlapped keys in this case.
            if (access_range.is_symbolic()) return false;
            GroupOffset min = access_range.get_min();
            GroupOffset max = access_range.get_max();
            auto t = STaint(false);
            t = t | write_type->taint();
            for(auto &a : overlap_key_vec) {
                assert(a.first == obj_id);
                if (a.second.is_symbolic()) return false;
            }
            for (auto &a : overlap_key_vec) {
                auto it = this->find(a);
                assert(it != this->end());
                t = t | it->second->taint();
                if (a.second.get_min() < min) min = a.second.get_min();
                if (a.second.get_max() > max) max = a.second.get_max();
                this->erase(it);
            }
            auto new_type = std::make_shared<Data>(max - min);
            new_type->taint(t);
            auto new_key = SVal(std::make_pair(min, max));
            this->emplace(std::make_pair(obj_id, new_key), new_type);
            return true;
        }
    }

    /** Return true if this covers other. */
    bool cover(MemTypeMap &other) {
        bool c = true;
        for (auto &a : *this) {
            auto other_type = other.read(a.first.first, a.first.second, 0);
            if (!a.second->cover(other_type)) c = false;
        }
        return c;
    }

    std::ostream &write_mem(std::ostream &os) const {
        std::map<GroupKey, std::map<SVal, DataType>> print_map;
        for (auto &a : *this) {
            auto obj_id = a.first.first;
            auto &offset = a.first.second;
            auto type = determine_data_type(a.second);
            auto it = print_map.find(obj_id);
            if (it == print_map.end()) print_map.emplace(obj_id, std::map<SVal, DataType>());
            print_map[obj_id].emplace(offset, type);
        }
        os << "M{";
        bool f = false;
        for (auto &a : print_map) {
            if (f) os << ", ";
            else f = true;
            os << a.first << ":";
            for (auto &b : a.second) {
                os << " " << b.first << b.second;
            }
        }
        os << "}";
        return os;
    }
};

inline std::ostream& operator<<(std::ostream& os, const MemTypeMap& val) {
    return val.write_mem(os);
}

#endif //GEM5_BENCHMARKS_MEM_TYPE_H
