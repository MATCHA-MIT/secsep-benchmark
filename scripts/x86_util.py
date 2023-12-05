from pathlib import Path
from enum import Enum
import click
import pandas as pd
import re
import networkx as nx


script_dir = Path(__file__).resolve().parent
proj_dir = script_dir.parent
src_dir = proj_dir / "src"
out_dir = proj_dir / "out"


class OpType(Enum):
    IMM = 0
    REG = 1
    EFF = 2
    LABEL = 3


class Operand:
    type = None
    imm1 = None
    reg1 = None
    reg2 = None
    imm2 = None
    label = None

    def __init__(self, s: str):
        m = re.fullmatch(r"\$(\d*)", s)
        if m is not None:
            self.type = OpType.IMM
            self.imm1 = int(m.group(1))
            return

        m = re.fullmatch(r"%([a-z\d]*)", s)
        if m is not None:
            self.type = OpType.REG
            self.reg1 = m.group(1)
            return

        m = re.fullmatch(r"([\d-]*)\(%([a-z\d]*),%([a-z\d]*),(\d*)\)", s)
        if m is not None:
            self.type = OpType.EFF
            if m.group(1) != "":
                self.imm1 = int(m.group(1))
            self.reg1 = m.group(2)
            self.reg2 = m.group(3)
            self.imm2 = int(m.group(4))
            return
        m = re.fullmatch(r"([\d-]*)\(%([a-z\d]*),%([a-z\d]*)\)", s)
        if m is not None:
            self.type = OpType.EFF
            if m.group(1) != "":
                self.imm1 = int(m.group(1))
            self.reg1 = m.group(2)
            self.reg2 = m.group(3)
            return
        m = re.fullmatch(r"([\d-]*)\(%([a-z]*)\)", s)
        if m is not None:
            self.type = OpType.EFF
            if m.group(1) != "":
                self.imm1 = int(m.group(1))
            self.reg1 = m.group(2)
            return

        self.type = OpType.LABEL
        self.label = s

    def get_str_helper(self, x, need_hex=False):
        if need_hex:
            return "" if x is None else hex(x)
        else:
            return "" if x is None else str(x)

    def get_str(self, need_hex=False, add_default_imm2=False):
        if self.type == OpType.IMM:
            assert self.imm1 is not None
            if need_hex:
                return f"${hex(self.imm1)}"
            else:
                return f"${self.imm1}"
        if self.type == OpType.REG:
            assert self.reg1 is not None
            return f"%{self.reg1}"
        if self.type == OpType.LABEL:
            assert self.label is not None
            return self.label
        imm1_str = self.get_str_helper(self.imm1, need_hex)
        imm2_str = self.get_str_helper(self.imm2, need_hex)
        reg1_str = self.get_str_helper(self.reg1)
        if self.imm2 is None:
            if self.reg2 is None:
                return f"{imm1_str}(%{reg1_str})"
            elif add_default_imm2:
                return f"{imm1_str}(%{reg1_str},%{self.reg2},1)"
            else:
                return f"{imm1_str}(%{reg1_str},%{self.reg2})"
        else:
            if self.reg2 is None:
                return f"{imm1_str}(%{reg1_str},,{imm2_str})"
            else:
                return f"{imm1_str}(%{reg1_str},%{self.reg2},{imm2_str})"

    def add_delta(self, delta: int):
        if self.type == OpType.IMM or self.type == OpType.EFF:
            if self.imm1 is not None:
                self.imm1 += delta
            else:
                self.imm1 = delta
            return True
        else:
            return False


class Inst:
    opcode = None
    operand_list = []

    def __init__(self, s: str):
        words = s.strip().split("\t")
        if len(words) == 1:
            self.opcode = words[0]
            return
        elif len(words) == 2:
            self.opcode = words[0]
            self.operand_list = list(map(lambda x: Operand(x), words[1].split(", ")))
        else:
            print(s)
            exit("Cannot parse inst.")

    def get_str(self, need_hex=False):
        operand_str_list = list(map(lambda x: x.get_str(need_hex=need_hex), self.operand_list))
        return f"{self.opcode}\t{', '.join(operand_str_list)}"

    def get_objdump_str(self):
        operand_str_list = list(map(lambda x: x.get_str(True, True), self.operand_list))
        if len(operand_str_list) == 0:
            return ""
        return f"{','.join(operand_str_list)}"

    def add_delta(self, add_to_dest: int, delta: int):
        if re.match(r"push|pop", self.opcode):
            # TODO: Handle this later!!!
            return False
        if len(self.operand_list) < 2:
            return False
        if add_to_dest:
            if re.match(r"lea", self.opcode):
                assert self.operand_list[0].type == OpType.EFF
                return self.operand_list[0].add_delta(delta)
            if re.match(r"mov", self.opcode):
                if self.operand_list[0].type == OpType.IMM:
                    return self.operand_list[0].add_delta(delta)
                elif self.operand_list[0].type == OpType.REG:
                    self.opcode = re.sub(r"(mov)", "lea", self.opcode)
                    self.operand_list[0].type = OpType.EFF
                    self.operand_list[0].imm1 = delta
                    return True
                else:
                    return False
            if re.match(r"add", self.opcode):
                if self.operand_list[0].type == OpType.IMM:
                    return self.operand_list[0].add_delta(delta)
                elif self.operand_list[0].type == OpType.REG and self.operand_list[1].type == OpType.REG:
                    self.opcode = re.sub(r"(mov)", "lea", self.opcode)
                    self.operand_list[0].type = OpType.EFF
                    self.operand_list[0].imm1 = delta
                    self.operand_list[0].reg2 = self.operand_list[1].reg1
                    # self.operand_list[0].imm2 = 1
                    return True
                else:
                    return False
            return False
        else:
            assert not re.match(r"lea", self.opcode)
            # TODO: Handle the case where a inst is both load and store.
            if self.operand_list[0].type == OpType.EFF and self.operand_list[1].type != OpType.EFF:
                return self.operand_list[0].add_delta(delta)
            elif self.operand_list[0].type != OpType.EFF and self.operand_list[1].type == OpType.EFF:
                return self.operand_list[1].add_delta(delta)
            return False


def is_inst(line: str):
    if len(line.strip()) == 0:
        return False
    if line[0] == "\t":
        return len(line) > 2 and line[1] != "."
    if line[0] == ".":
        return False
    if ":" in line:
        return False
    if line.strip() and line.strip()[0] == "#":
        return False
    return True

