#!/usr/bin/env python3

import subprocess
from pathlib import Path
from colorama import Fore

from general import *


CC = "clang-16"

VARIANT_SUFFIX = [
    # original benchmark
    "",
    # SecSep transformations:
    #     .tf : default
    #     .tf1: disable pass: consecutive push/pop optimization
    #     .tf2: disable pass: callee-saved registers' taint restoration
    #     .tf3: disable the above 2 passes
    ".tf", ".tf1", ".tf2", ".tf3",
    # ProSpeCT transformations
    ".prospect_pubstk", ".prospect_secstk",
]


def run(cmd: list, shell: bool = False):
    print(" ".join(cmd))
    subprocess.run(cmd, shell=shell)


def compile(options: list, bench: str, bench_variant: str):
    src_asm_file = BENCHMARK_DIR / bench / f"{bench_variant}.s"
    if not Path(src_asm_file).exists():
        print(
            f"{Fore.YELLOW}Skipping {bench_variant} (transformed assembly does not exist){Fore.RESET}"
        )
        return

    output_dir = BENCHMARK_DIR / bench / "build"
    output_dir.mkdir(exist_ok=True, parents=True)
    bin_file = output_dir / f"{bench_variant}"
    asm_file = output_dir / f"{bench_variant}.asm"
    seg_file = output_dir / f"{bench_variant}.seg"
    print(f"{Fore.BLUE}Compiling {bench_variant}...{Fore.RESET}")

    run([CC, *TARGET_SEL, "-O3", *options, "-o", str(bin_file), str(src_asm_file)])

    run([f"objdump -S {bin_file} > {asm_file}"], shell=True)

    run([f"objdump -t {bin_file} | grep 'F .text' > {seg_file}"], shell=True)


def main():
    compiler_option = SECSEP_BENCH_CFLAGS

    for bench in BENCHMARKS:
        for variant_suffix in VARIANT_SUFFIX:
            compile(compiler_option, bench, f"{bench}{variant_suffix}")


if __name__ == "__main__":
    main()
