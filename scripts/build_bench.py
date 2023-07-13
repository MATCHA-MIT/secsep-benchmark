import subprocess
from pathlib import Path

script_dir = Path(__file__).resolve().parent
proj_dir = script_dir.parent
build_dir = proj_dir / "build"


def main():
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
    subprocess.run(
        f"make install",
        shell=True,
        cwd=build_dir
    )


if __name__ == '__main__':
    main()
