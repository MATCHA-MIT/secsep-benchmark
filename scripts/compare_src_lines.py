from pathlib import Path
import matplotlib.pyplot as plt
import numpy as np
import sys
import argparse
import os

script_dir = Path(__file__).resolve().parent
proj_dir = script_dir.parent
src_dir = proj_dir / "src"


class Edit:
    def __init__(self, original, edited, line_number):
        self.original = original
        self.edited = edited
        self.line_number = line_number

    def __str__(self):
        return f"{self.line_number}: {self.edited}"

#########################
# FUNCTIONAL PARAMETERS #
#########################

"""
These functions implement some of the key functionality of the comparison routine.
Editing these will edit the way the comparator evaluates its lines.
"""


def pub_stack_search(base_line: str, edit_line: str):
    """
    Returns whether or not the `edit_line` contains a secret section attribute.
    This only counts towards the total if the two lines are not identical.
    """
    return "PUBLIC_VAR" in edit_line and base_line != edit_line


def sec_stack_search(base_line: str, edit_line: str):
    """
    Returns whether or not the `edit_line` contains a public section attribute.
    This only counts towards the total if the two lines are not identical.
    """
    return "SECRET_VAR" in edit_line and base_line != edit_line


def trim_line(inp: str, commenting: bool):
    """
    Returns the result of removing all comments and trailing/leading whitespace
    from the inputted line of C source code.
    Also returns whether or not the following line is part of a multi-line comment.
    """
    result = inp

    # Follow multi-line comments
    if commenting:
        if (end_comment_idx := inp.find("*/")) == -1:
            return "", True
        result = inp[end_comment_idx+2:]
    
    # Remove trailing comments
    next_multiline = result.find("/*")
    next_inline = result.find("//")
    first_comment = min([next_multiline, next_inline], key=lambda x:x if x != -1 else float("inf"))
    multiline_commenting = False
    if first_comment != -1:
        result = result[:first_comment]
        multiline_commenting = first_comment == next_multiline
 
    # Purge #include statements and calls to Valgrind
    if "#include" in result or "valgrind" in result.lower():
        result = ""
    
    return result.strip(), multiline_commenting


##########################
# SOURCE CODE COMPARATOR #
##########################

"""
These functions implement the source code comparator.
"""

def compare_lines(base_src: list, edit_src: list, compare_func):
    """
    Given the lines of the base source code and the lines of the edited
    source code, returns the list of all edits made between the base
    and edited code. It is assumed that all edits are:
    (1) made inline OR
    (2) edit whitespace OR
    (3) edit comments
    
    Other types of edits will break the comparator, so don't do those.
    """
    def find_next(src: list, ptr: int, commenting: bool):
        line = None
        while ptr < len(src):
            line, commenting = trim_line(src[ptr], commenting)

            if len(line) != 0:
                break
            
            ptr += 1
        
        return line, ptr, commenting

    all_edits = []

    base_ptr, base_commenting = 0, False
    edit_ptr, edit_commenting = 0, False
    while True:
        base_line, base_ptr, base_commenting = find_next(base_src, base_ptr, base_commenting)
        edit_line, edit_ptr, edit_commenting = find_next(edit_src, edit_ptr, edit_commenting)

        if base_ptr == len(base_src) or edit_ptr == len(edit_src):
            break

        if compare_func(base_line, edit_line):
            all_edits.append(Edit(base_line, edit_line, base_ptr))

        base_ptr += 1
        edit_ptr += 1

    return all_edits


def analyze_one_set(base_file: Path, pub_file: Path, sec_file: Path):
    """
    Analyzes one set of files for changes among the three.
    A "set" of file consists of the base source file,
    the source file modified to place all public variables on the stack,
    and the source file modified to place all secret variables on the stack.

    Returns a tuple of two lists, where the lists are the edits in the
    public and secret stack variants, respectively.
    """

    # Read all three files
    with base_file.open() as f:
        base_contents = f.readlines()
    with pub_file.open() as f:
        pub_contents = f.readlines()
    with sec_file.open() as f:
        sec_contents = f.readlines()

    pub_edits = compare_lines(base_contents, pub_contents, pub_stack_search)
    sec_edits = compare_lines(base_contents, sec_contents, sec_stack_search)

    print(f"Found {len(pub_edits)} variables marked public")
    print(f"Found {len(sec_edits)} variables marked secret")

    return pub_edits, sec_edits


def generate_fileset(directory: Path, base_name: str):
    """
    Given the directory to the source files (relative to src_dir)
    and the name of the base file (NOT including the .c extension),
    returns a tuple of the three files in the set.
    """

    file_dir = src_dir / directory
    return (
        file_dir / f"{base_name}.c",
        file_dir / f"{base_name}_stack.c",
        file_dir / f"{base_name}_stack.c"
    )


def plot_results(results, labels, save_dir):
    """
    Plots the results of the experiments in a cute little bar chart.
    """
    bar_width = 0.25
    fig = plt.subplots(figsize=(12, 8)) 

    publics = [len(result[0]) for result in results]
    secrets = [len(result[1]) for result in results]
    totals = [pub + sec for pub, sec in zip(publics, secrets)]

    bars1 = np.arange(len(publics))
    bars2 = [position + bar_width for position in bars1]
    bars3 = [position + bar_width for position in bars2]

    plt.bar(bars1, publics, color="r", width=bar_width, label="Public Stack")
    plt.bar(bars2, secrets, color="b", width=bar_width, label="Secret Stack")
    plt.bar(bars3, totals,  color="g", width=bar_width, label="Total Changes")

    plt.title("Changes Required to Manually Initialize Benchmarks", fontweight="bold", fontsize=24)
    plt.xlabel("Benchmark", fontsize=15)
    plt.ylabel("Number of Changes", fontsize=15)
    plt.xticks([r + bar_width for r in range(len(publics))], labels)

    if not os.path.exists(save_dir):
        os.makedirs(save_dir)

    plt.savefig(save_dir / "changes.png")

    plt.legend()
    plt.show()


if __name__ == "__main__":
    fileset_data = [
        ("salsa20", "standalone_salsa20", "salsa20"),
    ]    

    filesets = [generate_fileset(folder, name) for folder, name, _ in fileset_data]
    results = [analyze_one_set(base, pub, sec) for base, pub, sec in filesets]
    
    parser = argparse.ArgumentParser()
    parser.add_argument("-p", "--plot", help="Set to true to plot results")
    args = parser.parse_args()

    if args.plot:
        plot_results(results,
                [data[2] for data in fileset_data],
                script_dir / "analysis")

