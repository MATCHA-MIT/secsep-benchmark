from pathlib import Path
import re

script_dir = Path(__file__).resolve().parent
proj_dir = script_dir.parent
lib_dir = proj_dir / "third_party"
boringssl_dir = lib_dir / "boringssl"
analysis_dir = proj_dir / "compiler_pass"
bench_dir = proj_dir / "src"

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


class Instruction:
    """X86 Instruction"""
    dest = [0] * 16
    data_src = [0] * 16
    ld_addr_src = [0] * 16
    st_addr_src = [0] * 16

    def __init__(self, asm: str):
        self.op_type, operands = asm.strip().split("\t")
        if "push" in self.op_type:
            pass

    def parse_op(self, asm: str):
        # 18(%edx,%ebx,4)
        x = re.search(r"(\d+)\(%([a-z]+),%([a-z]+),(\d+)\)", asm)
        if x:
            return True, True, [x.group(2), x.group(3)]

        # 18(,%ebx,4)
        x = re.search(r"(\d+)\(%([a-z]+),%([a-z]+),(\d+)\)", asm)
        if x:
            return True, True, [x.group(2), x.group(3)]
        return False, False, []


def is_branch(opcode: str):
    branch_opcode = [
        "jmp",
        "je", "jne",
        "callq",
        "retq",
    ]
    return opcode in branch_opcode


def is_cond_branch(opcode: str):
    return opcode in ["je", "jne"]


def add_new_block(p: dict, block_name: str):
    if p.get(block_name):
        return
    p[block_name] = {
        "prev": [], "next": [],
        "inst": [],
    }


def add_new_element(p: dict, block_name: str, field_name: str, element: str):
    add_new_block(p, block_name)
    p[block_name][field_name].append(element)


def link_new_block(p: dict, curr_block: str, new_block: str):
    add_new_element(p, curr_block, "next", new_block)
    add_new_element(p, new_block, "prev", curr_block)


def link_callee(p: dict, self_name: str, curr_block: str, callee_name: str, opcode: str):
    after_return = f"{curr_block}-{opcode}"
    before_return = f"{callee_name}-ret"

    assert p.get(self_name)
    add_new_element(p[self_name], curr_block, "next", callee_name)
    add_new_element(p[self_name], after_return, "prev", before_return)

    if not p.get(callee_name):
        p[callee_name] = {}
    add_new_element(p[callee_name], callee_name, "prev", f"{self_name}-{curr_block}")
    add_new_element(p[callee_name], before_return, "next", f"{self_name}-{after_return}")


def parse_function(lines: list):
    # TODO: Maybe we need to split for functions + parse in one pass
    program = {}
    func_name = None
    curr_block = None
    # add_new_block(result, block_name=curr_block)
    for line in lines:
        x = re.search(r"^([a-zA-Z][^:]*):", line)
        if x:
            func_name = x.group(1)
            if not program.get(func_name):
                program[func_name] = {}
            curr_block = func_name
            add_new_block(program[func_name], block_name=curr_block)
        if not func_name:
            continue
        assert func_name
        assert program.get(func_name)
        assert curr_block
        # Comment?
        x = re.search(r"^#.*", line)
        if x:
            continue
        # Label?
        x = re.search(r"^(\.[^:]+)", line)
        if x:
            # Create new block and switch to it
            new_block = x.group(1)
            link_new_block(program[func_name], curr_block, new_block)
            curr_block = new_block
            continue
        # Inst?
        x = re.search(r"^\t([a-z]+)", line)
        if x:
            add_new_element(program[func_name], curr_block, "inst", line)
            opcode = x.group(1)
            if is_branch(opcode):
                new_block = f"{curr_block}-{opcode}"
                x = re.search(r"^\t([a-z]+)\t(.\S+)", line)
                if not x:
                    assert opcode == "retq"
                    link_new_block(program[func_name], curr_block, f"{func_name}-ret")
                    # func_name = None
                    # curr_block = None
                    curr_block = new_block
                    continue

                target = x.group(2)
                if opcode == "callq":
                    link_callee(program, func_name, curr_block, target, opcode)
                    curr_block = new_block
                    continue

                # Other branches
                link_new_block(program[func_name], curr_block, target)
                if is_cond_branch(opcode):
                    link_new_block(program[func_name], curr_block, new_block)
                else:
                    # Block after uncond branch is not the next block
                    # This block is not prev block of the block after it either.
                    add_new_block(program[func_name], new_block)
                curr_block = new_block
    return program


def main():
    input_path = analysis_dir / "salsa20" / "salsa20-2.s"
    with input_path.open() as input_file:
        lines = input_file.readlines()
    result = parse_function(lines)
    for func_name, func in result.items():
        print(func_name)
        for key, value in func.items():
            print("\t", key, value["prev"], len(value["inst"]), value["next"], sep="\t")


if __name__ == '__main__':
    main()
