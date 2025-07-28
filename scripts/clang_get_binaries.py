#!/usr/bin/env python3

import subprocess
from pathlib import Path
from colorama import Fore


CC = "clang"
BENCH_DIR = Path(__file__).parent.parent / "bench"

APP_BENCHS = {
    "salsa20": [
        "salsa20",
        "salsa20.tf",
        "salsa20.tf1",
        "salsa20.tf2",
        "salsa20.tf3",
        "salsa20_annotated_pub_stack",
        "salsa20_annotated_sec_stack"
    ],
    "sha512": [
        "sha512",
        "sha512.tf",
        "sha512.tf1",
        "sha512.tf2",
        "sha512.tf3",
        "sha512_annotated_pub_stack",
        "sha512_annotated_sec_stack"
    ],
    "ed25519_sign": [
        "ed25519_sign",
        "ed25519_sign.tf",
        "ed25519_sign.tf1",
        "ed25519_sign.tf2",
        "ed25519_sign.tf3",
        "ed25519_sign_annotated_pub_stack",
        "ed25519_sign_annotated_sec_stack"
    ],
    "chacha20": [
        "chacha20",
        "chacha20.tf",
        "chacha20.tf1",
        "chacha20.tf2",
        "chacha20.tf3",
        "chacha20_annotated_pub_stack",
        "chacha20_annotated_sec_stack"
    ],
    "poly1305_clean": [
        "poly1305_clean",
        "poly1305_clean.tf",
        "poly1305_clean.tf1",
        "poly1305_clean.tf2",
        "poly1305_clean.tf3",
        "poly1305_clean_annotated_pub_stack",
        "poly1305_clean_annotated_sec_stack"
    ],
    "x25519": [
        "x25519",
        "x25519.tf",
        "x25519.tf1",
        "x25519.tf2",
        "x25519.tf3",
        "x25519_annotated_pub_stack",
        "x25519_annotated_sec_stack"
    ],
}


def run(cmd: list, shell: bool = False):
    print(" ".join(cmd))
    subprocess.run(cmd, shell=shell)

    
def compile(options: list, app_name: str, bench_name: str):
    src_asm_file = BENCH_DIR / app_name / f"{bench_name}.s"
    if not Path(src_asm_file).exists():
        print(f"{Fore.YELLOW}Skipping {bench_name} (transformed assembly does not exist){Fore.RESET}")
        return

    output_dir = BENCH_DIR / app_name / "build"
    output_dir.mkdir(exist_ok=True, parents=True)
    bin_file = output_dir / f"{bench_name}"
    asm_file = output_dir / f"{bench_name}.asm"
    seg_file = output_dir / f"{bench_name}.seg"
    print(f"{Fore.BLUE}Compiling {bench_name}...{Fore.RESET}")

    run([
        "clang",
        "-O3",
        *options,
        "-o", str(bin_file),
        str(src_asm_file)
    ])

    run([f"objdump -S {bin_file} > {asm_file}"], shell=True)

    run([f"objdump -t {bin_file} | grep 'F .text' > {seg_file}"], shell=True)


def main():
    compiler_option = ["-static", "-fno-asynchronous-unwind-tables", "-fno-optimize-sibling-calls"]

    for app_name, bench_names in APP_BENCHS.items():
        for bench_name in bench_names:
            compile(compiler_option, app_name, bench_name)

if __name__ == '__main__':
    main()
