from pathlib import Path
import re

script_dir = Path(__file__).resolve().parent
proj_dir = script_dir.parent
root_dir = proj_dir.parent
lib_dir = proj_dir / "third_party"
boringssl_dir = lib_dir / "boringssl"
analysis_dir = proj_dir / "compiler_pass"


def resolve_special_struct(type: str, size: int, special_struct_map: dict):
    if type != "Variable":
        return [size]
    result = special_struct_map.get(size)
    if result is not None:
        return result
    else:
        return [size]


def resolve_one_stack_slot(off: int, type: str, size_list: list[int]):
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


def resolve_one_func_stack(entry_list: list, special_struct_map: dict):
    result = []
    for off, type, size in entry_list:
        result.extend(
            resolve_one_stack_slot(
                off, type, resolve_special_struct(type, size, special_struct_map)
            )
        )
    return result


def parse_one_line(lines: list, special_struct_map: dict):
    curr_func = None
    curr_stack = []
    result = []
    for line in lines:
        func_match = re.match(r"Function: (.*)", line)
        if func_match is not None:
            if curr_func is not None:
                curr_stack.reverse()
                # print(len(curr_stack))
                stack_str_list = resolve_one_func_stack(curr_stack, special_struct_map)
                # result.append("\t({}\n\t\t({}))\n".format(curr_func, '\n\t\t\t'.join(stack_str_list)))
                stack_str_list_s = "\n\t\t\t".join(stack_str_list)
                result.append(
                    f"((func_name {curr_func})\n\t(reg_type ())\n\t(mem_type (\n\t\t((4 (() true true)) \n\t\t\t({stack_str_list_s})))))"
                )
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
        stack_str_list = resolve_one_func_stack(curr_stack, special_struct_map)
        # result.append("\t({}\n\t\t({}))\n".format(curr_func, '\n\t\t\t'.join(stack_str_list)))
        stack_str_list_s = "\n\t\t\t".join(stack_str_list)
        result.append(
            f"((func_name {curr_func})\n\t(reg_type ())\n\t(mem_type (\n\t\t((4 (() true true)) \n\t\t\t({stack_str_list_s})))))"
        )
    result_s = "\n".join(result)
    return f"({result_s})"


def gen(special_struct_map, bench_dir, bench_name):
    input_path = analysis_dir / bench_dir / f"{bench_name}.log"
    output_path = (
        root_dir / "sechw-const-time-type" / "out" / f"{bench_name}.stack_layout"
    )
    with input_path.open() as input_file:
        lines = input_file.readlines()
    output_lines = parse_one_line(lines, special_struct_map)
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
