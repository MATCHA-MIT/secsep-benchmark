from pathlib import Path
from enum import Enum
from x86_util import *
import click
import pandas as pd
import re


def trans_asm(input_path: Path, output_path: Path, trans_dict: dict, clean_insts: list, delta: int):
    with input_path.open(mode="r") as input_file:
        input_lines = input_file.readlines()

    output_lines = [" "] * len(input_lines)
    j = 0
    # for k in range(10):
    #     print(clean_insts[k])
    for i, input_line in enumerate(input_lines):
        if is_inst(input_line):
            # print("is inst", input_line)
            # x86 may put two insts on the same line: inst1 ; inst2
            insts = input_line.split(";")
            converted_insts = []
            pc_list = []
            for inst_str in insts:
                inst = Inst(inst_str)
                asm_opcode = inst.opcode
                asm_operand = inst.get_objdump_str()

                while True:
                    pc, objdump_opcode, objdump_operand = clean_insts[j]
                    j += 1
                    if objdump_opcode[0:3] != asm_opcode[0:3]:
                        print(f"1 does not match:\t"
                              f"objdump\t{objdump_opcode}\t{objdump_operand}\t"
                              f"asm\t{asm_opcode}\t{asm_operand}")
                        if objdump_opcode[0:3] != "nop":
                            break
                    elif objdump_operand != asm_operand:
                        # print("2 does not match:\t"
                        #       f"objdump\t{objdump_opcode}\t{objdump_operand}",
                        #       f"asm\t{asm_opcode}\t{asm_operand}")
                        break
                    else:
                        break
                need_hex = False
                if pc in trans_dict:
                    x = inst.add_delta(trans_dict[pc], delta)
                    need_hex = True
                    if not x:
                        print(f"Warn: skip adding delta to {pc} {objdump_opcode} {objdump_operand}")
                # Can use this to convert modified insts' imm to hex
                # converted_insts.append(inst.get_str(need_hex=need_hex))
                converted_insts.append(inst.get_str())
                pc_list.append(hex(pc))

            output_lines[i] = f"{' ; '.join(converted_insts)}\n"
        else:
            # print("not inst", input_line)
            output_lines[i] = input_line

    with output_path.open(mode="w") as output_file:
        output_file.writelines(output_lines)


def read_objdump(input_path: Path):
    clean_insts = []
    with input_path.open(mode="r") as input_file:
        lines = input_file.readlines()
    for line in lines:
        m = re.fullmatch(r"\s*([\da-f]*):\t([a-z]+)\s+(.*)\n", line)
        if m:
            clean_insts.append((
                int(m.group(1), 16),
                m.group(2),
                m.group(3)
            ))
            continue
        m = re.fullmatch(r"\s*([\da-f]*):\t([a-z]+)\n", line)
        if m:
            clean_insts.append((
                int(m.group(1), 16),
                m.group(2),
                ""
            ))
            continue
    return clean_insts


def read_trans_dict(input_path: Path):
    with input_path.open(mode="r") as input_file:
        lines = input_file.readlines()
    result = {}
    for line in lines:
        words = line.split(" ")
        pc = int(words[0], 16)
        add_to_dest = int(words[1])
        result[pc] = add_to_dest
    return result


def main():
    asm_dir = out_dir / "salsa20" / "asm"
    input_path = asm_dir / "standalone_salsa20.c.s"
    output_path = script_dir / "test.s"
    input_objdump = asm_dir / "standalone_salsa20.asm"
    input_trans = Path("/home/shixinsong/Desktop/MIT/sechw-const-time/valgrind/spd-hint")

    clean_insts = read_objdump(input_objdump)

    trans_dict = read_trans_dict(input_trans)

    trans_asm(input_path, output_path, trans_dict, clean_insts, -0x400000)


if __name__ == '__main__':
    main()

