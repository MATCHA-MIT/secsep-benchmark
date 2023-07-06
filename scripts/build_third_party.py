import subprocess
from pathlib import Path

script_dir = Path(__file__).resolve().parent
proj_dir = script_dir.parent
lib_dir = proj_dir / "third_party"


def compile_djbsort(impl: str):
    subprocess.run(
        f"./do {impl}",
        shell=True,
        cwd=(lib_dir / "djbsort")
    )


def compile_boringssl():
    big_dir = lib_dir / "boringssl"
    # Generate build files
    subprocess.run(
        f"python3 src/util/generate_build_files.py cmake",
        shell=True,
        cwd=big_dir
    )

    # Build boringssl
    build_dir = big_dir / "build"
    build_dir.mkdir(exist_ok=True)
    subprocess.run(
        f"cmake ..",
        shell=True,
        cwd=build_dir
    )
    subprocess.run(
        f"make -j",
        shell=True,
        cwd=build_dir
    )


def main():
    # compile_djbsort("portable4")
    compile_boringssl()


if __name__ == '__main__':
    main()
