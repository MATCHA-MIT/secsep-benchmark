Secure Hardward for Constant-time Programs: Benchmarks
======================================================

This is one of the subprojects for the whole project. Place it under the same level as other subprojects.

* `src/`: Contains various benchmark projects
* `build/`: Build directory
* `out/`: Install directory

You will need to [install `Go`](https://go.dev/doc/install) in your environment. Or, just use the docker environment.

```
python3 scripts/build_third_party.py
mkdir build
cd build
cmake ..
make && make install
```

`gcc -fno-pie -no-pie -static -ffreestanding -nostdlib bench_stl.c -o bin/bench_stl`


Random note

TODO: dirty taint tracking fix (CPUID, MediaOpBase)

sha512: has a struct contain pub and sec data (I think so), and it is passed across functions.

TODO: Check usage of sizeof in benchmarks. sizeof returns num of bytes instead of num of elements.


Jan 11

* TAL: type is static, assigned in the beginning → it is not changed at run time
* Our case: Idx type can be different depending on the context (which loop, which place), which is challenging.
* Orzzz: I forgot to ask the order to analyze each block and determine type.
* Note: the order of analyzing block may change the type of a reg → analyzing more blocks may add more info on the type of the reg.
* We may need sth like "linear type system".
* Tracking memory state/type:
    * TAL does not have this since its memory type is implied by reg type → clean
    * But we do not have high level code to gen/support operation like "assign" → we may still need to track mem obj state.
* Example (check latex document): how to track type of a loop counter/array index: multiple rounds of type generation.
    * First round (simple pre parse): assume the bound is not exceeded, generally know which reg would be index, and which reg would be loop counter/cond.
    * Next round: check whether we can settle the type such that bound checking is satisfied.
    * More rounds: set taint status, etc.
* Programming language suitable to implement the typing system:
    * Ocaml, Haskle, Scala
    * Coq (xxx style mentioned in class)
    * Racket (Rosette)? (Adam didn’t mention this, but I think it is good because it supports symbolic values.)


