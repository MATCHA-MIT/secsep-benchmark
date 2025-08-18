from pathlib import Path

SECSEP_DIR = Path(__file__).parent.parent.parent
BENCHMARK_ROOT = SECSEP_DIR / "benchmark"
BENCHMARK_DIR = BENCHMARK_ROOT / "bench"
SCALE_DIR = SECSEP_DIR / "scale"


BENCHMARKS = [
    "salsa20",
    "sha512",
    "chacha20",
    "poly1305_clean",
    "ed25519_sign",
    "x25519",
]

SECSEP_BENCH_CFLAGS = [
    "-static",
    "-fno-asynchronous-unwind-tables",
    "-fno-optimize-sibling-calls",
]

SCALE_EXE = "scale"
SCALE_SWITCH = "scale"
SCALE_SWITCH_SEL = ["opam", "exec", f"--switch={SCALE_SWITCH}", "--"]
SCALE_CMD = SCALE_SWITCH_SEL + [SCALE_EXE]
