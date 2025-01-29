import subprocess


def run(cmd: list):
    print(" ".join(cmd))
    subprocess.run(cmd, shell=False)


def main():
    run([
        "clang",
        "-O3",
        "-ffreestanding", "-nostdlib", "-static", "-fno-pie", "-no-pie",
        "-o", "out/salsa20/bin/standalone_salsa20",
        "compiler_pass/salsa20/standalone_salsa20.s"
    ])

    run([
        "clang",
        "-O3",
        "-ffreestanding", "-nostdlib", "-static", "-fno-pie", "-no-pie",
        "-o", "out/salsa20/bin/standalone_salsa20_tf",
        "src/salsa20/standalone_salsa20_tf.s"
    ])

    run([
        "clang",
        "-O3",
        "-static", "-fno-pie", "-no-pie",
        "-o", "out/boringssl_sha512/bin/bench_sha512_plain",
        "compiler_pass/boringssl_sha512/bench_sha512_plain.s"
    ])

    run([
        "clang",
        "-O3",
        "-static", "-fno-pie", "-no-pie",
        "-o", "out/boringssl_sha512/bin/bench_sha512_plain_tf",
        "src/boringssl_sha512/bench_sha512_plain_tf.s"
    ])

    run([
        "clang",
        "-O3",
        "-static", "-fno-pie", "-no-pie",
        "-o", "out/boringssl_ed25519/bin/bench_ed25519_plain_noinline",
        "compiler_pass/boringssl_ed25519/bench_ed25519_plain_noinline.s"
    ])

    run([
        "clang",
        "-O3",
        "-static", "-fno-pie", "-no-pie",
        "-o", "out/boringssl_ed25519/bin/bench_ed25519_plain_noinline_tf",
        "src/boringssl_ed25519/bench_ed25519_plain_noinline_tf.s"
    ])


if __name__ == '__main__':
    main()
