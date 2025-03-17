import subprocess
from pathlib import Path

script_dir = Path(__file__).resolve().parent
proj_dir = script_dir.parent
lib_dir = proj_dir / "third_party"
boringssl_dir = lib_dir / "boringssl"
analysis_dir = proj_dir / "compiler_pass"


def analyze_one_file(
        func_list: list,
        src_path: Path,
        output_dir: Path,
        include_dirs: list,
        clang_str: str,
        llc_str: str,
        optimize_option: str,
        standalone: bool,
):
    name = src_path.stem
    output_dir.mkdir(exist_ok=True, parents=True)

    include_para = list(map(lambda x: f"-I{x}", include_dirs))

    compiler_option = ["-static", "-fno-asynchronous-unwind-tables", "-fno-optimize-sibling-calls"]
    if standalone:
        compiler_option = compiler_option + ["-ffreestanding", "-nostdlib"]

    to_binary = [clang_str] + include_para + [
        optimize_option, *compiler_option,
        # "-mllvm", "-debug-pass=Structure",
        str(src_path),
        "-o", str(output_dir / f"{name}")
    ]
    print(" ".join(to_binary))
    with (output_dir / f"{name}.passes").open(mode="w") as logfile:
        subprocess.run(to_binary, shell=False, stdout=logfile, stderr=logfile)

    objdump_asm = [
        "objdump", "-S", str(output_dir / f"{name}")
    ]
    objdump_path = output_dir / f"{name}.asm"
    with objdump_path.open(mode="w") as objdump_file:
        subprocess.run(
            objdump_asm, shell=False,
            stdout=objdump_file
        )

    get_asm = [clang_str] + include_para + [
        optimize_option, *compiler_option,
        # "-g",
        "-S",
        str(src_path),
        "-o", str(output_dir / f"{name}.s")
    ]
    print(" ".join(get_asm))
    subprocess.run(get_asm, shell=False)

    emit_llvm = [clang_str] + include_para + [
        optimize_option, *compiler_option,
        "-S", "-emit-llvm",
        str(src_path),
        "-o", str(output_dir / f"{name}.ll")
    ]
    print(" ".join(emit_llvm))
    subprocess.run(emit_llvm, shell=False)

    llc_stop = [
        llc_str,
        "--stack-size-section",
        "-stop-before=stack-frame-layout",
        "-relocation-model=pic",
        # "-stop-after=machine-opt-remark-emitter",
        str(output_dir / f"{name}.ll"),
        "-o", str(output_dir / f"{name}.mir")
    ]
    print(" ".join(llc_stop))
    subprocess.run(llc_stop, shell=False)

    funcs = ",".join(func_list)
    llc_stack_frame = [
        llc_str,
        # "-debug-pass=Structure",
        "-relocation-model=pic",
        f"-filter-print-funcs={funcs}",
        "-pass-remarks-analysis=stack-frame-layout",
        # "-print-after=stack-frame-layout",
        "-run-pass=stack-frame-layout",
        str(output_dir / f"{name}.mir"),
        "-o", str(output_dir / f"{name}2.mir")
    ]
    print(" ".join(llc_stack_frame))
    with (output_dir / f"{name}.log").open(mode="w") as logfile:
        subprocess.run(llc_stack_frame, shell=False, stdout=logfile, stderr=logfile)


def parse_one_result_file(
        result_path: Path,
):
    with result_path.open() as result_file:
        lines = result_file.readlines()
    result = {}
    current_func = None
    # spill_
    # for line in lines:
    #     words = line.strip().split()
    #     if words[0] == "remark:":
    #         if current_func is not None:
    #             result[current_func]


def main():
    analyze_one_file(
        func_list=[
            "sha512_block_data_order",
            "SHA512_Final",
            "SHA512",
            "main",
        ],
        src_path=(proj_dir / "src" / "boringssl_sha512" / "bench_sha512_plain.c"),
        output_dir=(analysis_dir / "boringssl_sha512"),
        include_dirs=[
            proj_dir / "src" / "boringssl_sha512",
            # boringssl_dir / "src" / "include",
            # boringssl_dir / "src" / "crypto",
            lib_dir / "valgrind" / "include"
        ],
        clang_str="clang",
        llc_str="llc",
        optimize_option="-O3",
        standalone=False,
    )
    
    # analyze_one_file(
    #     func_list=[
    #         "SHA512_Init",
    #         "SHA512_Final",
    #         "OPENSSL_cleanse",
    #         "x25519_ge_p1p1_to_p2",
    #         "x25519_ge_p1p1_to_p3",
    #         "CRYPTO_memcmp",
    #         "SHA512_Update",
    #         "sha512_block_data_order",
    #         "SHA512",
    #         "x25519_sc_reduce",
    #         "x25519_ge_scalarmult_base",
    #         "table_select",
    #         "ge_madd",
    #         "ge_p2_dbl",
    #         "ED25519_sign",
    #         "main",
    #         "fe_mul_impl",
    #         "fe_tobytes",
    #     ],
    #     src_path=(proj_dir / "src" / "boringssl_ed25519" / "bench_ed25519_plain.c"),
    #     output_dir=(analysis_dir / "boringssl_ed25519"),
    #     include_dirs=[
    #         proj_dir / "src" / "boringssl_ed25519",
    #         boringssl_dir / "src" / "include",
    #         boringssl_dir / "src" / "crypto",
    #         lib_dir / "valgrind" / "include"
    #     ],
    #     clang_str="clang",
    #     llc_str="llc",
    #     optimize_option="-O3",
    #     standalone=False,
    # )
    
    analyze_one_file(
        func_list=[
            "SHA512_Init",
            "SHA512_Final",
            "OPENSSL_cleanse",
            "x25519_ge_p1p1_to_p2",
            "x25519_ge_p1p1_to_p3",
            "CRYPTO_memcmp",
            "SHA512_Update",
            "sha512_block_data_order",
            "SHA512",
            "x25519_sc_reduce",
            "x25519_ge_scalarmult_base",
            "table_select",
            "ge_madd",
            "ge_p2_dbl",
            "ge_p3_tobytes",
            "sc_muladd",
            "ED25519_sign",
            "fe_mul_impl",
            # "fe_mul_impl_self1",
            # "fe_mul_impl_self2",
            "fe_mul_ttt",
            "fe_tobytes",
            "main",
        ],
        src_path=(proj_dir / "src" / "boringssl_ed25519" / "bench_ed25519_plain_noinline.c"),
        output_dir=(analysis_dir / "boringssl_ed25519"),
        include_dirs=[
            proj_dir / "src" / "boringssl_ed25519",
            boringssl_dir / "src" / "include",
            boringssl_dir / "src" / "crypto",
            lib_dir / "valgrind" / "include"
        ],
        clang_str="clang",
        llc_str="llc",
        optimize_option="-O3",
        standalone=False,
    )
    
    # analyze_one_file(
    #     func_list=[
    #         "x25519_ge_scalarmult",
    #         "ED25519_sign",
    #         "ED25519_verify",
    #         "x25519_ge_tobytes",
    #         "x25519_ge_scalarmult_small_precomp",
    #         "x25519_ge_sub",
    #     ],
    #     src_path=(boringssl_dir / "src" / "crypto" / "curve25519" / "curve25519.c"),
    #     output_dir=(analysis_dir / "curve25519"),
    #     include_dirs=[boringssl_dir / "src" / "include"],
    #     clang_str="clang",
    #     llc_str="llc",
    #     standalone=False,
    # )
    
    # analyze_one_file(
    #     func_list=[
    #         "salsa20_words",
    #         "salsa20_block",
    #         "salsa20",
    #         "_start"
    #     ],
    #     src_path=(proj_dir / "src" / "salsa20" / "standalone_salsa20.c"),
    #     output_dir=(analysis_dir / "salsa20"),
    #     include_dirs=[
    #         proj_dir / "src" / "salsa20",
    #         lib_dir / "valgrind" / "include"
    #     ],
    #     clang_str="clang",
    #     llc_str="llc",
    #     optimize_option="-O3",
    #     standalone=False,
    # )
    
    # analyze_one_file(
    #     func_list=[
    #         "salsa20_words",
    #         "salsa20_block",
    #         "salsa20",
    #         "_start"
    #     ],
    #     src_path=(proj_dir / "src" / "salsa20" / "standalone_salsa20_noinline.c"),
    #     output_dir=(analysis_dir / "salsa20"),
    #     include_dirs=[
    #         proj_dir / "src" / "salsa20",
    #         lib_dir / "valgrind" / "include"
    #     ],
    #     clang_str="clang",
    #     llc_str="llc",
    #     optimize_option="-O3",
    #     standalone=True,
    # )

    analyze_one_file(
        func_list=[
            "salsa20_words",
            "salsa20_block",
            "salsa20",
            "_start"
        ],
        src_path=(proj_dir / "src" / "salsa20" / "bench_salsa20.c"),
        output_dir=(analysis_dir / "salsa20"),
        include_dirs=[
            proj_dir / "src" / "salsa20",
            lib_dir / "valgrind" / "include"
        ],
        clang_str="clang",
        llc_str="llc",
        optimize_option="-O3",
        standalone=True,
    )

if __name__ == '__main__':
    main()

