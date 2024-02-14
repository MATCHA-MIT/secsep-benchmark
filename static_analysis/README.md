# Static Analysis

This tool aims at using type system to analyze data flow and memory taint status of given assembly functions. It first derives type from the assembly code (heuristically), and then verifies its correctness. Then, it uses the type to determine how to transform the code so that it runs securely on our hardware.


## Type

We are going to assign type to registers and data objects in memory.

### Symbolic Value
To support explict calculation on pointers and array indices, we define `SVal`, which can be a single value or a range.
Plus, the single value or the bounds of the ranges can be either a const or a symbolic formula like `ax+b` 
(`a` and `b` are constants and `x` is a symbolic term).

### Basic Types
We have three basic types, and they are defined as follows:
```
Type =
    | Data(SVal size, TaintStatus taint)
    | Idx(SVal size, TaintStatus taint, SVal val)
    | Ptr(SVal size, TaintStatus taint, GroupKey obj_id, SVal offset, bool is_group)
```
To support array with variable length and represent index in loop invariance which might be a range, we use `SVal` to represent size and index/offset.

Note that `Ptr` specify the object and the offset it points to by `obj_id` and `offset`.

Note: I am not sure whether we really need `is_group`. So maybe we can ignore it for now.

### Memory Type
We use `MemType` to record types of all data objects in memory at certain context (e.g. at each function).
Usually, we have stack, objects passed by pointers, static objects, heap objects, etc.
For example, the memory structure like this
```
- 1 (STACK_ID)
    - 0: Data(16, T)
    - 16: Ptr(0, U, 2, 0, false)
    - 24: Ptr(0, U, 3, 0, false)
    - 32: Idx(0, U, 8)
    - 40: Ptr(0, U, 0, 0, false)
- 2 (function parameter)
    - 0: Data(64, T)
- 3 (function parameter)
    - 0: Data(64, T)
```
We want to assign types for each data object. However, the definition of data object is not clear. Basically, data object is the smallest unit that we want to track, and we want to mark each data object with our basic types (`Data|Idx|Ptr`).
This implies that for each data object, no matter how large it is, it can only be either totally tainted, or totally untainted.

Note that some data objects are located together/in the same region (e.g. on stack), so we define a stack as a group object, and its type is `GroupType`. We use `GroupKey` to refer to each group object. For example, the key of stack is `STACK_ID = 1`.
In each group, we use `GroupOffset` to retrieve each data object.

Therefore, in `type.h`, we use the structure `std::map<GroupKey, std::map<GroupOffset, std::shared_ptr<Data>>>` to represent type of memory.

### Group Ptr v.s. Normal Ptr
Note: maybe skip this section.

Ideally, we expect each pointer can only be used to access a single data object, so that we can handle address aliasing in data flow analysis. However, on stack, data objects are grouped together, and all objects on the function's stack can be accessed by `rsp`, which should have type of `Ptr`. To make memory accesses with `rsp` type-checked, we define `rsp` as a "group pointer", and the field `is_group` in `Ptr` marks whether the pointer can be used to access the whole group object.

## Derive Type

### Workflow
1. Control flow analysis: generate control flow graph, dom tree and loops.
    ```
    control_flow_init();
    dom_tree_init();
    loop_init();
    ```
2. RSP init: generate detailed type of rsp (including its offset). Note we only support func with fixed stack size.
    ```
    init_rsp();
    ```
3. Init raw type of function parameters:
   * Data
   * Ptr: get `obj_id`
   * Idx: assign `SVal`
4. Fine type propagation while only track stack memory
5. Determine size of array passed by ptr
6. Init fine type of function parameters:
   * Data: assign `STaint`
   * 
6. Fine type propagation with full data flow tracking.

Problem: Currently my design cannot track relation between two variables.
For example, if b = 4a and later we know a = 0, we cannot derive b = 0 from this.
On the contrary, if we introduce pure symbolic variables and add constraints on it,
we may solve this problem!!!

### Determine Function Parameters
The following functions are used to determine function parameters that are pointers to initialize memory objects (not all parameters):
```c++
CodeType::naive_type();
CodeType::naive_type_prop();
```
The basic rules are:
1. If a register is used as ld/st address, then it should be `Ptr` type if the code is typed correctly.
2. The known types of the registers are first backward and then forward propagated to different instructions. In this step, we only do propagation naively from the end to the beginning, from the beginning to the end, and only avoid propagate at unconditional jump.
3. We also verifies that the type at each label matches the type at corresponding branch instructions.

The current version can determine pointers in `salsa20_block`'s parameter. However, we still want to add the following features:
1. During propagation, not only track types of register, but also track types of stack spills that are accessed with address pattern `rsp+imm`. This heuristic propagation should be correct in most cases.
2. We may not only track register with `Ptr` type, but also track `Idx` type.
3. Check whether we really need forward propagation.
