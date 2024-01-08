from pathlib import Path

script_dir = Path(__file__).resolve().parent
proj_dir = script_dir.parent
lib_dir = proj_dir / "third_party"
boringssl_dir = lib_dir / "boringssl"
analysis_dir = proj_dir / "compiler_pass"


def parse_line(line: str, stack_start: int, stack_end: int):
    nums = list(map(lambda x: int(x, 16), line.split(" ")))
    ld_st_addr = nums[2]
    taint = nums[3]
    if taint and ld_st_addr >= stack_start and ld_st_addr < stack_end:
        offset = stack_end - ld_st_addr
        return offset
    return 0


def parse_file(input_path: Path, stack_start: int, stack_end: int):
    all_offsets = set()
    with input_path.open() as input_file:
        lines = input_file.readlines()
        for line in lines:
            offset = parse_line(line, stack_start, stack_end)
            if offset:
                all_offsets.add(offset)

    return all_offsets


def main():
    input_dir = analysis_dir / "boringssl_ed25519"
    input_path = input_dir / "spd-trace"
    all_offsets = parse_file(input_path, 0x1ffefffdd0, 0x1fff000278)
    for offset in sorted(all_offsets):
        print(offset)


if __name__ == '__main__':
    main()
