from pydantic import BaseModel
from x86_util import *
import copy
from loguru import logger


# class Arg(BaseModel):
#     name: str
#     type: "Item"
#
#
# class Item(BaseModel):
#     name: str
#
#
# class Type(Item):
#     pass
#
#
# class UnionType(Item):
#     children: list[Item] = []
#
#
# class Function(Item):
#     args: list[Arg] = []
#
#
# String = Type(name="String")
#
# Exp = Type(name='Exp')
# Var = Type(name="Var")
#
# Terminate = Type(name="Terminate")
# Assign = Function(name="Assign", args=[
#     Arg(name="x", type=Exp),
#     Arg(name="y", type=Var),
# ])
#
# Inst = UnionType(
#     name="type",
#     children=[
#         Terminate,
#         Assign,
#     ],
# )
#
# class Inst:
#     xxx
#
# class Terminate(Inst):


class DataType(Enum):
    Plain = 0
    Idx = 1
    Ptr = 2


class DataObj:
    taint: bool = False
    unit_size: int = 8
    type: DataType = DataType.Plain
    offset: int | list[int] = 0         # only used for idx or ptr, bytes of offset
                                        # one value | a range of values | symbolic value (polymorphism)
    is_stack: bool = False              # only used for ptr
    obj_key: int = 0                    # only used for ptr
    num: int = 1                        # 1, or array length

    def __init__(self, data_type: DataType, val: int = 0):
        self.type = data_type

    def add_imm(self, imm: int):
        if type == DataType.Plain:
            return
        if isinstance(self.offset, int):
            self.offset += imm
        else:
            self.offset = [x + 1 for x in self.offset]

    def add_imm_list(self, imm_list: list[int]):
        if type == DataType.Plain:
            return
        if isinstance(self.offset, int):
            imm1 = self.offset
            self.offset = [x + imm1 for x in imm_list]
        else:
            new_offset = set()
            for imm1 in self.offset:
                for imm2 in imm_list:
                    new_offset.add(imm1 + imm2)
            self.offset = list(new_offset)



class State:
    # TODO: Problem: Currently I mixed array and ptr together, and may be not able to track pointer value in array in memory.
    # TODO: Problem: I should distinguish between stack ptr and array
    reg_state: list[DataObj]
    stack: dict[int, DataObj]
    other: dict[int, DataObj]

    def __init__(self):
        pass

    def stack_find(self, index: int):
        stack_keys = self.stack.keys()
        find_list = filter(lambda x: x <= index, stack_keys)
        if len(list(find_list)) == 0:
            return None
        key = max(find_list)
        offset = index - key
        return key, offset

    def get_eff_state(self, op: Operand):
        assert op.type == OpType.EFF
        assert op.reg1 is not None
        reg1_state = self.reg_state[reg_name_dict[op.reg1][0]]
        imm1 = 0 if op.imm1 is None else op.imm1
        # TODO: Check whether deepcopy has expected behavior here!!!
        state1 = copy.deepcopy(reg1_state)
        state1.add_imm(imm1)
        if op.reg2 is None:
            assert op.imm2 is None
            return state1
        else:
            imm2 = 1 if op.imm2 is None else op.imm2
            reg2_state = self.reg_state[reg_name_dict[op.reg2][0]]
            if reg2_state.type == DataType.Idx:
                if isinstance(reg2_state.offset, int):
                    state1.add_imm(imm2 * reg2_state.offset)
                else:
                    state1.add_imm_list([x * imm2 for x in reg2_state.offset])
                state1.taint |= reg2_state.taint
                return state1
            elif reg2_state.type == DataType.Ptr and reg1_state.type == DataType.Idx and imm2 == 1:
                state2 = copy.deepcopy(reg2_state)
                state2.add_imm(imm1)
                if isinstance(reg1_state.offset, int):
                    state2.add_imm(reg1_state.offset)
                else:
                    state2.add_imm_list(reg1_state.offset)
                state2.taint |= reg1_state.taint
                return state2
            else:
                state = DataObj(DataType.Plain)
                state.taint = reg1_state.taint | reg2_state.taint
                return state

    def get_op_state(self, op: Operand):
        # NOTE: This should not be applied to the first operand of lea!!!
        if op.type == OpType.IMM:
            return DataObj(DataType.Idx, op.imm1)
        if op.type == OpType.REG:
            reg_id, reg_size = reg_name_dict[op.reg1]
            state = copy.deepcopy(self.reg_state[reg_id])
            assert state.type != DataType.Ptr or reg_size == 8
            state.unit_size = reg_size
            return state
        if op.type == OpType.EFF:
            eff_state = self.get_eff_state(op)
            if eff_state.type != DataType.Ptr:
                logger.error("Type for address should be ptr, but it is {}", eff_state.type)
            # TODO: Find corresponding data from mem state.
            if eff_state.is_stack:
                obj_key, obj_offset = self.stack_find(eff_state.obj_key + eff_state.offset)
                state = copy.deepcopy(self.stack[obj_key])
                state.offset = obj_offset
                return state
            else:
                find_state = self.other.get(eff_state.obj_key)
                if find_state is None:
                    logger.error("Cannot find obj {}", eff_state.obj_key)
                state = copy.deepcopy(find_state)
                state.
                pass
        # Label
        # TODO: Add tracking type of label
        logger.error("TODO: Type for label is not implemented yet.")
        exit(1)



    def execute_inst(self, inst: Inst):
        assert not inst.is_branch()
        rsp_id = reg_name_dict["rsp"][0]
        rsp_state = self.reg_state[rsp_id]
        assert rsp_state.is_stack
        assert rsp_state.offset == 0 # rsp always points to the start of each object
        if "push" in inst.opcode:
            # TODO: Fix rsp's obj_key and offset
            assert len(inst.operand_list) == 1
            operand = inst.operand_list[0]
            assert operand.type == OpType.REG
            reg_id, data_size = reg_name_dict[operand.reg1]

            rsp_state.offset -= data_size
            stack_pos = self.stack_find(rsp_state.offset)
            assert stack_pos is None
            self.stack[rsp_state.offset] = copy.deepcopy(self.reg_state[reg_id])
            return
        if "pop" in inst.opcode:
            # TODO: Fix rsp's obj_key and offset
            assert len(inst.operand_list) == 1
            operand = inst.operand_list[0]
            assert operand.type == OpType.REG
            reg_id, data_size = reg_name_dict[operand.reg1]

            data_size = inst.opcode[len("pop"):]
            stack_pos = self.stack_find(rsp_state.offset)
            assert stack_pos is not None
            assert stack_pos[1] == 0
            self.reg_state[reg_id] = copy.deepcopy(self.stack[rsp_state.offset])
            del self.stack[rsp_state.offset]
            rsp_state.offset += data_size
            return
        if "lea" in inst.opcode:
            assert len(inst.operand_list) == 2
            op0 = inst.operand_list[0]
            op1 = inst.operand_list[1]
            assert op0.type == OpType.EFF
            assert op1.type == OpType.REG
            new_state = self.get_eff_state(op0)
            op1_id, op1_size = reg_name_dict[op1.reg1]
            assert new_state.type != DataType.Ptr or op1_size == 8
            new_state.unit_size = op1_size
            self.reg_state[op1_id] = new_state
            return
        assert len(inst.operand_list) == 2
        # Load with EFF addr


        # TODO: It is still needed to get data size from opcode


        if "mov" in inst.opcode:
            pass
        if "add" in inst.opcode:
            pass
        if "sub" in inst.opcode:
            pass
        if "xor" in inst.opcode:
            pass





