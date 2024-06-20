import sys
import re


def process_asm_file(lines):
    pattern = re.compile(r"  ([0-9a-f]+):\t(\w+)(.*)")
    mnes = {}
    exist = False
    for line in lines:
        match = re.match(pattern, line)
        if match is not None:
            mne, rest = match.group(2), match.group(3)
            if mne == "addr32":
                mne = match.group(3).strip().split()[0]
            mnes[mne] = True
            if rest.find("xmm") != -1 or rest.find("ymm") != -1:
                exist = True
    return list(mnes.keys()), exist

def process_s_file(lines):
    pattern = re.compile(r"\s+(\w+)\s+(.*)")
    mnes = {}
    exist = False
    for line in lines:
        match = re.match(pattern, line)
        if match is not None:
            mne, rest = match.group(1), match.group(2)
            mnes[mne] = True
            if rest.find("xmm") != -1 or rest.find("ymm") != -1:
                exist = True
    return list(mnes.keys()), exist

if __name__ == '__main__':
    filename = sys.argv[1]
    with open(filename, "r") as f:
        lines = f.readlines()

    if filename.endswith(".asm"):
        all_mnes, exist = process_asm_file(lines)
    elif filename.endswith(".c.s"):
        all_mnes, exist = process_s_file(lines)
    else:
        print("Unknown file type")
        exit(1)

    all_mnes.sort()
    print(all_mnes)
    print('exist xmm or ymm:', exist)
