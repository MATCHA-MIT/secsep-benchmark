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


reg_name_dict = {
    "rax": [0, 8], "eax": [0, 4], "ax": [0, 2], "al": [0, 1],
    "rcx": [1, 8], "ecx": [1, 4], "cx": [1, 2], "cl": [1, 1],
    "rdx": [2, 8], "edx": [2, 4], "dx": [2, 2], "dl": [2, 1],
    "rbx": [3, 8], "ebx": [3, 4], "bx": [3, 2], "bl": [3, 1],
    "rsp": [4, 8], "esp": [4, 4], "sp": [4, 2], "spl": [4, 1],
    "rbp": [5, 8], "ebp": [5, 4], "bp": [5, 2], "bpl": [5, 1],
    "rsi": [6, 8], "esi": [6, 4], "si": [6, 2], "sil": [6, 1],
    "rdi": [7, 8], "edi": [7, 4], "di": [7, 2], "dil": [7, 1],
    "r8": [8, 8], "r8d": [8, 4], "r8w": [8, 2], "r8b": [8, 1],
    "r9": [9, 8], "r9d": [9, 4], "r9w": [9, 2], "r9b": [9, 1],
    "r10": [10, 8], "r10d": [10, 4], "r10w": [10, 2], "r10b": [10, 1],
    "r11": [11, 8], "r11d": [11, 4], "r11w": [11, 2], "r11b": [11, 1],
    "r12": [12, 8], "r12d": [12, 4], "r12w": [12, 2], "r12b": [12, 1],
    "r13": [13, 8], "r13d": [13, 4], "r13w": [13, 2], "r13b": [13, 1],
    "r14": [14, 8], "r14d": [14, 4], "r14w": [14, 2], "r14b": [14, 1],
    "r15": [15, 8], "r15d": [15, 4], "r15w": [15, 2], "r15b": [15, 1],
    "fs": [16, 8]  # Temp dirty fix
}


class OpType(Enum):
    IMM = 0
    REG = 1
    EFF = 2
    LABEL = 3


class Operand:
    type: None | OpType
    imm1: None | int
    reg1: None | str
    reg2: None | str
    imm2: None | int
    label: None | str

    def __init__(self, s: str):
        self.type = None
        self.imm1 = None
        self.reg1 = None
        self.reg2 = None
        self.imm2 = None
        self.label = None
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

        # TODO: Check whether scale in EFF formula must be const!!!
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
    opcode: str
    operand_list: list[Operand]
    asm_id: (int, int)
    is_cond_jmp: bool
    is_uncond_jmp: bool
    is_call: bool
    is_ret: bool
    is_hlt: bool

    def __init__(self, s: str, line_num: int = 0, sub_num: int = 0):
        self.asm_id = (line_num, sub_num)
        words = s.strip().split("\t")
        if len(words) == 1:
            self.opcode = words[0]
            self.operand_list = []
        elif len(words) == 2:
            self.opcode = words[0]
            self.operand_list = list(map(lambda x: Operand(x), words[1].split(", ")))
        else:
            print(s)
            exit("Cannot parse inst.")
        self.is_cond_jmp = self.opcode[0] == "j" and self.opcode != "jmp"
        self.is_uncond_jmp = self.opcode == "jmp"
        self.is_call = "call" in self.opcode
        self.is_ret = "ret" in self.opcode
        self.is_hlt = "hlt" in self.opcode

    def is_branch(self):
        return (self.is_cond_jmp or
                self.is_uncond_jmp or
                self.is_call or
                self.is_ret or
                self.is_hlt)

    def cfg_to_next(self):
        return (not self.is_uncond_jmp) and (not self.is_ret) and (not self.is_hlt)

    def cfg_to_label(self):
        return self.is_cond_jmp or self.is_uncond_jmp

    def get_target_label(self):
        assert self.is_cond_jmp or self.is_uncond_jmp or self.is_call
        assert len(self.operand_list) == 1
        operand = self.operand_list[0]
        assert operand.label is not None
        return operand.label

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


class Function:
    def __init__(self, s: str):
        self.name = s
        self.inst_list = []
        self.label_to_inst = {}
        self.cfg = None

    def get_next_inst_id(self):
        return len(self.inst_list)

    def add_label(self, label: str):
        assert label not in self.label_to_inst
        self.label_to_inst[label] = self.get_next_inst_id()

    def add_inst(self, inst: Inst):
        self.inst_list.append(inst)

    def generate_cfg(self):
        self.cfg = nx.DiGraph()
        self.cfg.add_nodes_from(range(len(self.inst_list)))
        for i, inst in enumerate(self.inst_list):
            if inst.cfg_to_next() and i < len(self.inst_list) - 1:
                self.cfg.add_edge(i, i + 1)
            if inst.cfg_to_label():
                assert len(inst.operand_list) == 1
                label = inst.operand_list[0].label
                assert label is not None
                target_id = self.label_to_inst.get(label)
                assert target_id is not None
                self.cfg.add_edge(i, target_id)
        # NOTE: For local CFG, we do not need to handle call specially.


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


def get_size(size_code: str):
    if size_code == "q":
        return 8
    if size_code == "l":
        return 4
    if size_code == "w":
        return 2
    if size_code == "b":
        return 1
    print("Error: size code not supported", size_code)
    exit(1)

