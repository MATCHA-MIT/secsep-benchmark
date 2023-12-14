from x86_util import *
import matplotlib.pyplot as plt


def parse_asm(input_path: Path):
    with input_path.open(mode="r") as input_file:
        input_lines = input_file.readlines()

    all_func = {}
    global_labels = []

    curr_global = None
    is_curr_fun = False

    for i, input_line in enumerate(input_lines):
        m = re.match(r"\.globl\t(\S*)", input_line.strip())
        if m is not None:
            curr_global = m.group(1)
            is_curr_fun = False
            assert curr_global not in global_labels
            global_labels.append(curr_global)
            continue

        m = re.match(r"\.type\t(\S*), @function", input_line.strip())
        if m is not None:
            assert m.group(1) == curr_global
            is_curr_fun = True
            assert curr_global not in all_func
            all_func[curr_global] = Function(curr_global)
            continue

        m = re.match(r"(\S*):", input_line.strip())
        if m is not None:
            label = m.group(1)
            if label != curr_global:
                assert is_curr_fun
                func = all_func.get(curr_global)
                assert func is not None
                func.add_label(label)
            continue

        if is_inst(input_line):
            assert is_curr_fun
            inst_str_list = input_line.split(";")
            for j, inst_str in enumerate(inst_str_list):
                assert is_curr_fun
                func = all_func.get(curr_global)
                assert func is not None
                assert func.name == curr_global
                inst = Inst(inst_str, i, j)
                func.add_inst(inst)
            continue

        m = re.match(r"\.size\t(\S*), \.-(\S*)", input_line.strip())
        if m is not None:
            assert curr_global == m.group(1) and curr_global == m.group(2)
            curr_global = None
            is_curr_fun = False
            continue

        # print("Does not match anything", input_line)

    return all_func, global_labels


def main():
    asm_dir = out_dir / "salsa20" / "asm"
    input_path = asm_dir / "standalone_salsa20.c.s"
    all_func, global_labels = parse_asm(input_path)
    print("salsa20_block", len(all_func["salsa20_block"].inst_list))
    # for inst in all_func["salsa20_block"].inst_list:
    #     print(inst.opcode)

    print("salsa20_words", len(all_func["salsa20_words"].inst_list))
    # for inst in all_func["salsa20_words"].inst_list:
    #     print(inst.opcode)
    print(global_labels)

    all_func["salsa20_words"].generate_cfg()
    cfg = all_func["salsa20_words"].cfg
    nx.draw_planar(cfg, node_size=10, arrowsize=10)
    plt.show()
    # latex_code = nx.to_latex(cfg, n_rows=2)
    # print("")
    # print(latex_code)


if __name__ == '__main__':
    main()
