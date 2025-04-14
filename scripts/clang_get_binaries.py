import subprocess
from pathlib import Path
from colorama import Fore


def run(cmd: list, shell: bool = False):
    print(" ".join(cmd))
    subprocess.run(cmd, shell=shell)

    
def compile(options: list, app_name: str, bench_name: str):
    src_asm_file = f"src/{app_name}/{bench_name}.s"
    if not Path(src_asm_file).exists():
        print(f"{Fore.YELLOW}Skipping {bench_name} (transformed assembly does not exist){Fore.RESET}")
        return

    bin_file = f"out/{app_name}/bin/{bench_name}"
    asm_file = f"out/{app_name}/asm/{bench_name}.asm"
    seg_file = f"out/{app_name}/asm/{bench_name}.seg"
    print(f"{Fore.BLUE}Compiling {bench_name}...{Fore.RESET}")

    run([
        "clang",
        "-O3",
        *options,
        "-o", bin_file,
        src_asm_file
    ])

    run([f"objdump -S {bin_file} > {asm_file}"], shell=True)

    run([f"objdump -t {bin_file} | grep 'F .text' > {seg_file}"], shell=True)


def main():
    compiler_option = ["-static", "-fno-asynchronous-unwind-tables", "-fno-optimize-sibling-calls"]

    compile(compiler_option, "salsa20", "bench_salsa20")
    compile(compiler_option, "salsa20", "bench_salsa20_tf")
    compile(compiler_option, "salsa20", "bench_salsa20_tf1")
    compile(compiler_option, "salsa20", "bench_salsa20_tf2")
    compile(compiler_option, "salsa20", "bench_salsa20_tf3")
    compile(compiler_option, "salsa20", "bench_salsa20_annotated_pub_stack")
    compile(compiler_option, "salsa20", "bench_salsa20_annotated_sec_stack")

    compile(compiler_option, "boringssl_sha512", "bench_sha512_plain")
    compile(compiler_option, "boringssl_sha512", "bench_sha512_plain_tf")
    compile(compiler_option, "boringssl_sha512", "bench_sha512_plain_tf1")
    compile(compiler_option, "boringssl_sha512", "bench_sha512_plain_tf2")
    compile(compiler_option, "boringssl_sha512", "bench_sha512_plain_tf3")
    compile(compiler_option, "boringssl_sha512", "bench_sha512_plain_annotated_pub_stack")
    compile(compiler_option, "boringssl_sha512", "bench_sha512_plain_annotated_sec_stack")

    compile(compiler_option, "boringssl_ed25519", "bench_ed25519_plain_noinline")
    compile(compiler_option, "boringssl_ed25519", "bench_ed25519_plain_noinline_tf")
    compile(compiler_option, "boringssl_ed25519", "bench_ed25519_plain_noinline_tf1")
    compile(compiler_option, "boringssl_ed25519", "bench_ed25519_plain_noinline_tf2")
    compile(compiler_option, "boringssl_ed25519", "bench_ed25519_plain_noinline_tf3")
    compile(compiler_option, "boringssl_ed25519", "bench_ed25519_plain_noinline_annotated_pub_stack")
    compile(compiler_option, "boringssl_ed25519", "bench_ed25519_plain_noinline_annotated_sec_stack")


if __name__ == '__main__':
    main()
