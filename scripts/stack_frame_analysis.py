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
        llc_str: str
):
    name = src_path.stem
    output_dir.mkdir(exist_ok=True)

    include_para = list(map(lambda x: f"-I{x}", include_dirs))

    emit_llvm = [clang_str] + include_para + [
        "-O3", "-S", "-emit-llvm",
        str(src_path),
        "-o", str(output_dir / f"{name}.ll")
    ]
    print(" ".join(emit_llvm))
    subprocess.run(emit_llvm, shell=False)

    llc_stop = [
        llc_str,
        "-stop-after=machine-sanmd",
        str(output_dir / f"{name}.ll"),
        "-o", str(output_dir / f"{name}.mir")
    ]
    print(" ".join(llc_stop))
    subprocess.run(llc_stop, shell=False)

    funcs = ",".join(func_list)
    llc_stack_frame = [
        llc_str,
        # "-debug-pass=Structure",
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
            "x25519_ge_scalarmult",
            "ED25519_sign",
            "ED25519_verify",
            "x25519_ge_tobytes",
            "x25519_ge_scalarmult_small_precomp",
            "x25519_ge_sub",
        ],
        src_path=(boringssl_dir / "src" / "crypto" / "curve25519" / "curve25519.c"),
        output_dir=(analysis_dir / "curve25519"),
        include_dirs=[boringssl_dir / "src" / "include"],
        clang_str="clang",
        llc_str="llc"
    )


if __name__ == '__main__':
    main()

