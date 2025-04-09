import subprocess


def run(cmd: list, shell: bool = False):
    print(" ".join(cmd))
    subprocess.run(cmd, shell=shell)

    
def compile(options: list, app_name: str, bench_name: str):
    bin_file = f"out/{app_name}/bin/{bench_name}"
    asm_file = f"out/{app_name}/asm/{bench_name}.asm"
    seg_file = f"out/{app_name}/asm/{bench_name}.seg"

    run([
        "clang",
        "-O3",
        *options,
        "-o", bin_file,
        f"src/{app_name}/{bench_name}.s" if bench_name.endswith("_tf") else f"compiler_pass/{app_name}/{bench_name}.s"
    ])

    run([f"objdump -S {bin_file} > {asm_file}"], shell=True)

    run([f"objdump -t {bin_file} | grep 'F .text' > {seg_file}"], shell=True)


def main():
    compiler_option = ["-static", "-fno-asynchronous-unwind-tables", "-fno-optimize-sibling-calls"]

    compile(compiler_option, "salsa20", "bench_salsa20")
    compile(compiler_option, "salsa20", "bench_salsa20_tf")
    compile(compiler_option, "boringssl_sha512", "bench_sha512_plain")
    compile(compiler_option, "boringssl_sha512", "bench_sha512_plain_tf")
    compile(compiler_option, "boringssl_ed25519", "bench_ed25519_plain_noinline")
    compile(compiler_option, "boringssl_ed25519", "bench_ed25519_plain_noinline_tf")


if __name__ == '__main__':
    main()
