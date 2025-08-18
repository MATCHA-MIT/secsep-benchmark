import subprocess
from general import *


def build_scale():
    subprocess.run(
        [*SCALE_SWITCH_SEL, "dune", "build"],
        cwd=SCALE_DIR,
        check=True,
    )
    subprocess.run(
        [*SCALE_SWITCH_SEL, "dune", "install"],
        cwd=SCALE_DIR,
        check=True,
    )


if __name__ == "__main__":
    build_scale()
