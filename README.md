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
