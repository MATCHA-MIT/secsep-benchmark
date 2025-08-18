from pathlib import Path


BENCHMARK_ROOT = Path(__file__).parent.parent
BENCHMARK_DIR = BENCHMARK_ROOT / "bench"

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
