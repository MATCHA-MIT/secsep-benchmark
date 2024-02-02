# Static Analysis

This tool aims at using type system to analyze data flow and memory taint status of given assembly functions. It first derives type from the assembly code (heuristically), and then verifies its correctness. Then, it uses the type to determine how to transform the code so that it runs securely on our hardware.

## Derive Type

### Determine Function Parameters
The following functions are used to determine function parameters that are pointers to initialize memory objects (not all parameters):
```c++
CodeType::naive_type();
CodeType::type_prop_bb();
```
The basic rules are:
1. If a register is used as ld/st address, then it should be `Ptr` type if the code is typed correctly.
2. The known types of the registers are first backward and then forward propagated to different instructions. In this step, we only do propagation naively from the end to the beginning, from the beginning to the end, and only avoid propagate at unconditional jump.
3. We also verifies that the type at each label matches the type at corresponding branch instructions.

The current version can determine pointers in `salsa20_block`'s parameter. However, we still want to add the following features:
1. During propagation, not only track types of register, but also track types of stack spills that are accessed with address pattern `rsp+imm`. This heuristic propagation should be correct in most cases.
2. We may not only track register with `Ptr` type, but also track `Idx` type.
3. Check whether we really need forward propagation.
