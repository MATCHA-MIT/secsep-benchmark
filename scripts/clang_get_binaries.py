import subprocess


def run(cmd: list):
    print(" ".join(cmd))
    subprocess.run(cmd, shell=False)


def main():
    compiler_option = ["-static", "-fno-asynchronous-unwind-tables", "-fno-optimize-sibling-calls"]

    run([
        "clang",
        "-O3",
        *compiler_option,
        "-o", "out/salsa20/bin/bench_salsa20",
        "compiler_pass/salsa20/bench_salsa20.s"
    ])

    run([
        "clang",
        "-O3",
        *compiler_option,
        "-o", "out/salsa20/bin/bench_salsa20_tf",
        "src/salsa20/bench_salsa20_tf.s"
    ])

    run([
        "clang",
        "-O3",
        *compiler_option,
        "-o", "out/boringssl_sha512/bin/bench_sha512_plain",
        "compiler_pass/boringssl_sha512/bench_sha512_plain.s"
    ])

    run([
        "clang",
        "-O3",
        *compiler_option,
        "-o", "out/boringssl_sha512/bin/bench_sha512_plain_tf",
        "src/boringssl_sha512/bench_sha512_plain_tf.s"
    ])

    run([
        "clang",
        "-O3",
        *compiler_option,
        "-o", "out/boringssl_ed25519/bin/bench_ed25519_plain_noinline",
        "compiler_pass/boringssl_ed25519/bench_ed25519_plain_noinline.s"
    ])

    run([
        "clang",
        "-O3",
        *compiler_option,
        "-o", "out/boringssl_ed25519/bin/bench_ed25519_plain_noinline_tf",
        "src/boringssl_ed25519/bench_ed25519_plain_noinline_tf.s"
    ])


if __name__ == '__main__':
    main()
