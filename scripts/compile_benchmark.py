import argparse
import logging
import subprocess
import re
from itertools import chain
from typing import List
from pathlib import Path
from collections import defaultdict, deque
import parse_stack_layout
import parse_section_symbol

SCALE_BIN = (
    Path(__file__).parent.parent
    / "third_party"
    / "scale"
    / "_build"
    / "default"
    / "src"
    / "main.exe"
)

CC = "clang"
LLC = "llc"
READOBJ = "llvm-readobj-16"

PROSPECT_PUB = "PROSPECT_PUBSTK"
PROSPECT_SEC = "PROSPECT_SECSTK"
PROSPECT_PUB_SUF = "prospect_pubstk"
PROSPECT_SEC_SUF = "prospect_secstk"


logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s - %(levelname)s - %(message)s",
)


def parse_llvm_call_graph(text):
    call_graph = defaultdict(set)

    function_pattern = re.compile(r"Call graph node for function: '(.*?)'")
    call_pattern = re.compile(r"calls function '(.*?)'")

    current_function = None

    for line in text.splitlines():
        function_match = function_pattern.search(line)
        if function_match:
            current_function = function_match.group(1)
        elif current_function:
            call_match = call_pattern.search(line)
            if call_match:
                call_graph[current_function].add(call_match.group(1))

    return dict(call_graph)


def bfs_call_graph(call_graph, start_function, blacklist=None):
    if blacklist is None:
        blacklist = set()
    else:
        blacklist = set(blacklist)

    visited = []
    queue = deque([start_function])
    seen = set()

    while queue:
        function = queue.popleft()
        if (
            function not in seen
            and function.isidentifier()
            and function not in blacklist
        ):
            visited.append(function)
            seen.add(function)
            queue.extend(call_graph.get(function, []))

    return visited


def run_command(command: List[str], out=None):
    print(" ".join(command))
    if out is not None:
        with open(out, mode="w") as f:
            subprocess.run(command, shell=False, stdout=f, stderr=f, check=True)
    else:
        subprocess.run(command, shell=False, check=True)


def run_command_stderr(command: List[str]):
    print(" ".join(command))
    result = subprocess.run(
        command, shell=False, stdout=subprocess.DEVNULL, stderr=subprocess.PIPE
    )
    return result.stderr.decode()


def get_call_graphs(file: Path):
    opt_callgraph = ["opt", "-p=print-callgraph", str(file)]
    call_graph = parse_llvm_call_graph(run_command_stderr(opt_callgraph))
    func_list = bfs_call_graph(call_graph, "main", blacklist=["__assert_fail"])
    func_list.sort()
    return func_list


def analyze_benchmark(
    name: str,
    src: Path,
    output_dir: Path,
    include_dirs: List[str],
    defines: List[str],
    optimize_level: int,
    prospect: bool,
):
    optimize_option = f"-O{optimize_level}"
    src_name = str(src)
    output_dir.mkdir(exist_ok=True, parents=True)

    include_para = list(map(lambda x: f"-I{x}", include_dirs))
    define_para = list(map(lambda x: f"-D{x}", defines))

    cflags = [
        "-static",
        "-fno-asynchronous-unwind-tables",
        "-fno-optimize-sibling-calls",
    ]

    if prospect:
        for flag, suf in [(PROSPECT_PUB, PROSPECT_PUB_SUF), (PROSPECT_SEC, PROSPECT_SEC_SUF)]:
            clang_cmd = [
                CC,
                *include_para,
                *define_para,
                optimize_option,
                *cflags,
                f"-D{flag}",
                "-S",
                "-emit-llvm",
                src_name,
                "-o",
                str(output_dir / f"{name}.{suf}.ll"),
            ]
            run_command(clang_cmd)

            func_list = get_call_graphs(output_dir / f"{name}.{suf}.ll")
            with open(str(output_dir / f"{name}.{suf}.funcs.txt"), mode="w") as f:
                for func in func_list:
                    f.write(func + "\n")

            llc_s_cmd = [
                LLC,
                "-relocation-model=pic",
                "-filetype=asm",
                str(output_dir / f"{name}.{suf}.ll"),
                "-o",
                str(output_dir / f"{name}.{suf}.s"),
            ]
            run_command(llc_s_cmd)

    # without optimization and inline, to extract source level call graph
    clang_cmd = [
        CC,
        *include_para,
        *define_para,
        "-O0",
        *cflags,
        "-fno-inline",
        "-emit-llvm",
        "-c",
        src_name,
        "-o",
        str(output_dir / f"{name}.bc"),
    ]
    run_command(clang_cmd)

    func_list_noopt = get_call_graphs(output_dir / f"{name}.bc")
    with open(str(output_dir / f"{name}.funcs_noopt.txt"), mode="w") as f:
        for func in func_list_noopt:
            f.write(func + "\n")
    funcs_noopt = ",".join(func_list_noopt)

    clang_cmd = [
        CC,
        *include_para,
        *define_para,
        optimize_option,
        *cflags,
        "-S",
        "-emit-llvm",
        src_name,
        "-o",
        str(output_dir / f"{name}.ll"),
    ]
    run_command(clang_cmd)

    func_list = get_call_graphs(output_dir / f"{name}.ll")
    with open(str(output_dir / f"{name}.funcs.txt"), mode="w") as f:
        for func in func_list:
            f.write(func + "\n")
    funcs = ",".join(func_list)

    llc_s_cmd = [
        LLC,
        f"-filter-print-funcs={funcs}",
        "-pass-remarks-analysis=stack-frame-layout",
        "-relocation-model=pic",
        "-filetype=asm",
        str(output_dir / f"{name}.ll"),
        "-o",
        str(output_dir / f"{name}.s"),
    ]
    run_command(llc_s_cmd, out=str(output_dir / f"{name}.stack.txt"))
    llc_o_cmd = [
        LLC,
        "-relocation-model=pic",
        "-filetype=obj",
        str(output_dir / f"{name}.ll"),
        "-o",
        str(output_dir / f"{name}.o"),
    ]
    run_command(llc_o_cmd)
    readobj_sections = [
        READOBJ,
        "--sections",
        str(output_dir / f"{name}.o"),
    ]
    run_command(
        readobj_sections,
        out=str(output_dir / f"{name}.sections.txt"),
    )
    readobj_symbols = [
        READOBJ,
        "--symbols",
        str(output_dir / f"{name}.o"),
    ]
    run_command(
        readobj_symbols,
        out=str(output_dir / f"{name}.symbols.txt"),
    )
    parse_section_symbol.parse(
        str(output_dir / f"{name}.sections.txt"),
        str(output_dir / f"{name}.symbols.txt"),
        str(output_dir / f"{name}.gsymbol.sexp"),
    )

    scale_include_para = list(chain.from_iterable(("-I", x) for x in include_dirs))

    for f, suffix in zip([funcs_noopt, funcs], ["stat_noopt", "stat"]):
        scale_cmd = [
            str(SCALE_BIN),
            "stat",
            "-w",
            f,
            *scale_include_para,
            "-D",
            "PROSPECT_COUNTANNO",
            "--check-anno",
            "-o",
            str(output_dir / f"{name}.{suffix}"),
            src_name,
        ]
        run_command(scale_cmd)

    scale_cmd = [
        str(SCALE_BIN),
        "build",
        "-w",
        funcs,
        *scale_include_para,
        "-o",
        str(output_dir / f"{name}.sexp"),
        src_name,
    ]
    run_command(scale_cmd)

    scale_cmd = [
        str(SCALE_BIN),
        "struct",
        *scale_include_para,
        "-o",
        str(output_dir / f"{name}.struct.sexp"),
        src_name,
    ]
    run_command(scale_cmd)

    special_struct_map = parse_stack_layout.get_func_special_struct_map(output_dir / f"{name}.ll", output_dir / f"{name}.struct.sexp")

    stack_layout, stack_spill = parse_stack_layout.parse_stack_layout_analysis_output(output_dir / f"{name}.stack.txt", special_struct_map)
    with (output_dir / f"{name}.stack.sexp").open(mode="w") as w:
        w.writelines(stack_layout)
    with (output_dir / f"{name}.spill.sexp").open(mode="w") as w:
        w.writelines(stack_spill)

    merge_cmd = [
        str(SCALE_BIN),
        "merge",
        "-o",
        str(output_dir / f"{name}.final.sexp"),
        str(output_dir / f"{name}.sexp"),
        str(output_dir / f"{name}.stack.sexp"),
        str(output_dir / f"{name}.spill.sexp"),
        str(output_dir / f"{name}.gsymbol.sexp"),
    ]
    run_command(merge_cmd)


def main():
    parser = argparse.ArgumentParser(description="Analyze a benchmark.")
    parser.add_argument("name", type=str, help="Name of the benchmark")
    parser.add_argument("src", type=Path, help="Source files")
    parser.add_argument("-o", type=Path, help="Output directory")
    parser.add_argument(
        "-I", action="append", nargs="*", default=[], help="Include directories"
    )
    parser.add_argument("-D", action="append", nargs="*", default=[], help="Defines")
    parser.add_argument("-O", type=int, default=3, help="Optimization level")
    parser.add_argument("-p", "--prospect", action="store_true", help="Compile ProSpeCT variations")

    args = parser.parse_args()

    I = [i for ilist in args.I for i in ilist]
    D = [i for ilist in args.D for i in ilist]

    analyze_benchmark(
        name=args.name,
        src=args.src,
        output_dir=args.o,
        include_dirs=I,
        defines=D,
        optimize_level=args.O,
        prospect=args.prospect,
    )


if __name__ == "__main__":
    main()
