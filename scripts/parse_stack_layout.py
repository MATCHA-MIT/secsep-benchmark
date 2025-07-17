from pathlib import Path
import re
import pyparsing as pp

script_dir = Path(__file__).resolve().parent
proj_dir = script_dir.parent
root_dir = proj_dir.parent
lib_dir = proj_dir / "third_party"
boringssl_dir = lib_dir / "boringssl"
analysis_dir = proj_dir / "compiler_pass"


def resolve_special_struct(type: str, size: int, special_struct_map: dict):
    if type != "Variable":
        return [(0, size)]
    result = special_struct_map.get(size)
    if result is not None:
        return result
    else:
        return [(0, size)]


def resolve_one_stack_slot_old(off: int, type: str, size_list: list[int]):
    result = []
    is_spill = "true" if type == "Spill" else "false"
    for size in size_list:
        s = (
            f"(((SingleConst {off}) "
            f"(SingleConst {off + size})) "
            f"(RangeConst ()) (SingleTop {is_spill}))"
        )
        result.append(s)
        off += size
    return result


def resolve_one_stack_slot(off: int, type: str, size_list: list[int, int]):
    result = []
    is_spill = type == "Spill"
    for slot_off, slot_size in size_list:
        result.append((off + slot_off, off + slot_off + slot_size, is_spill))
    return result


def resolve_one_func_stack(entry_list: list, special_struct_map: dict):
    result = []
    for off, type, size in entry_list:
        result.extend(
            resolve_one_stack_slot(
                off, type, resolve_special_struct(type, size, special_struct_map)
            )
        )
    return result


def get_stack_layout_str(stack_info_list: list):
    def get_one_str(x):
        l, r, _ = x
        return (
            f"(((SingleConst {l}) "
            f"(SingleConst {r})) "
            f"(RangeConst ()) (SingleTop ()))"
        )
    str_list = list(map(get_one_str, stack_info_list))
    return "\n\t\t\t".join(str_list)


def get_stack_spill_str(stack_info_list: list):
    str_list = []
    for l, r, is_spill in stack_info_list:
        if is_spill:
            str_list.append(f"({l} {r})")
    return "\n\t\t\t".join(str_list)


def parse_stack_layout_analysis_output(input_path: Path, special_struct_map: dict):
    # special_struct_map: func_name -> special_struct_size -> special_struct (off, size) list

    with input_path.open() as input_file:
        lines = input_file.readlines()

    def get_one_func_stack_layout_str(curr_func: str, stack_str_list_s: str):
        return f"((func_name {curr_func})\n\t(reg_type ())\n\t(mem_type (\n\t\t((4 (Unified (() true true))) \n\t\t\t({stack_str_list_s}))))\n\t(constr_info ((constr_in ()) (constr_out ()))))"

    def get_one_func_stack_spill_str(curr_func: str, spill_str_list_s: str):
        return f"((func_name {curr_func})\n\t(stack_spill_info ({spill_str_list_s})))"

    curr_func = None
    curr_stack = []
    result = []
    result_spill = []

    for line in lines:
        func_match = re.match(r"Function: (.*)", line)
        if func_match is not None:
            if curr_func is not None:
                curr_stack.reverse()
                stack_info_list = resolve_one_func_stack(curr_stack, special_struct_map[curr_func])
                stack_str_list_s = get_stack_layout_str(stack_info_list)
                spill_str_list_s = get_stack_spill_str(stack_info_list)
                result.append(get_one_func_stack_layout_str(curr_func, stack_str_list_s))
                result_spill.append(get_one_func_stack_spill_str(curr_func, spill_str_list_s))
                # result[curr_func] = curr_stack
            curr_func = func_match.group(1)
            curr_stack = [(0, "Other", 8)]
        else:
            x = re.match(
                r"Offset: \[SP([-\d]+)], Type: (.*), Align: (.*), Size: (\d+)", line
            )
            if x is None:
                continue
            # off, type, size
            # print((int(x.group(1)), x.group(2), int(x.group(3))))
            curr_stack.append((int(x.group(1)), x.group(2), int(x.group(4))))
    if curr_func is not None:
        curr_stack.reverse()
        stack_info_list = resolve_one_func_stack(curr_stack, special_struct_map)
        stack_str_list_s = get_stack_layout_str(stack_info_list)
        spill_str_list_s = get_stack_spill_str(stack_info_list)
        result.append(get_one_func_stack_layout_str(curr_func, stack_str_list_s))
        result_spill.append(get_one_func_stack_spill_str(curr_func, spill_str_list_s))
    result_s = "\n".join(result)
    result_spill_s = "\n".join(result_spill)
    return f"({result_s})", f"({result_spill_s})"


def parse_stack_struct(input_path: Path):
    # Expected input file: bench.ll
    with input_path.open() as input_file:
        lines = input_file.readlines()

    curr_func = None
    curr_struct_list = set()
    result = {}

    for line in lines:
        func_match = re.match(r"define [\s\d\w]* @(.*)\(.*\)", line)
        if func_match is not None:
            if curr_func is not None:
                result[curr_func] = list(curr_struct_list)
            curr_func = func_match.group(1)
            curr_struct_list = set()

        stack_struct_match = re.match(r".*= alloca %struct\.(.*), align", line)
        if stack_struct_match is not None:
            curr_struct_list.add(stack_struct_match.group(1))

    if curr_func is not None:
        result[curr_func] = list(curr_struct_list)

    return result


def parse_struct_layout(input_path: Path):
    with input_path.open() as input_file:
        s = input_file.read()

    # remove quotes
    s = s.replace('"', '')

    # parse
    w = pp.Word(pp.alphanums + "\"_.")
    lp = pp.Suppress("(")
    rp = pp.Suppress(")")
    sexp = pp.Forward()
    sexp_list = pp.Group(lp + pp.ZeroOrMore(sexp) + rp)
    sexp << (w | sexp_list)

    # try:
    #     pr = sexp.parseString(s)
    #     print(pr)
    # except pp.ParseException as e:
    #     print(e)

    raw_data_list = sexp.parseString(s)[0]

    def parse_one_struct(one_info: list):
        name = one_info[0][-1]
        size = int(one_info[1][-1])
        fields_list = one_info[-1][-1]
        fields = list(map(lambda x: (int(x[1]), int(x[2])), fields_list))
        return name, (size, fields)

    result = {}

    for x in raw_data_list:
        func_name, info = parse_one_struct(x)
        if func_name not in result:
            result[func_name] = info

    return result


def get_func_special_struct_map(ll_path: Path, struct_path: Path):
    stack_struct_map = parse_stack_struct(ll_path)
    struct_layout_map = parse_struct_layout(struct_path)

    # print(struct_layout_map)
    # print(stack_struct_map)

    result = {}

    for func_name, struct_list in stack_struct_map.items():
        size_layout_map = {}
        for struct_name in struct_list:
            size, layout = struct_layout_map[struct_name]
            if size == 0:
                continue
            if size in size_layout_map:
                if layout != size_layout_map[size]:
                    print("Error: size conflict", size, func_name, struct_name, layout, size_layout_map[size])
                    assert False
            else:
                size_layout_map[size] = layout
        result[func_name] = size_layout_map

    # print(result)

    return result


def gen(special_struct_map, bench_dir, bench_name):
    input_path = analysis_dir / bench_dir / f"{bench_name}.log"
    output_path = (
        root_dir / "sechw-const-time-type" / "out" / f"{bench_name}.stack_layout"
    )
    output_lines, _ = parse_stack_layout_analysis_output(input_path, special_struct_map)
    with output_path.open(mode="w") as output_file:
        output_file.write("(\n")
        output_file.writelines(output_lines)
        output_file.write(")\n")


if __name__ == "__main__":
    gen({48: [8, 8, 8, 8, 8, 8]}, "salsa20", "bench_salsa20")

    # gen({
    #     48: [8, 8, 8, 8, 8, 8]
    # }, "salsa20", "standalone_salsa20_noinline")

    gen(
        {48: [8, 8, 8, 8, 8, 8], 216: [64, 8, 8, 128, 4, 4]},
        "boringssl_sha512",
        "bench_sha512_plain",
    )

    # gen({
    #     48: [8, 8, 8, 8, 8, 8],
    #     216: [64, 8, 8, 128, 4, 4],
    #     160: [40, 40, 40, 40],
    #     120: [40, 40, 40],
    # }, "boringssl_ed25519", "bench_ed25519_plain")

    gen(
        {
            48: [8, 8, 8, 8, 8, 8],
            216: [64, 8, 8, 128, 4, 4],
            160: [40, 40, 40, 40],
            120: [40, 40, 40],
        },
        "boringssl_ed25519",
        "bench_ed25519_plain_noinline",
    )
