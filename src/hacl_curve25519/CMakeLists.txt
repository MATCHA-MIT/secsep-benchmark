project(hacl-curve25519-51)

init_project_install_directory()

setup_bench(
    "standalone"
    "-fno-stack-protector -mno-avx -mno-avx2 -mno-mmx -mno-sse2 -fno-tree-vectorize"
    ""
    ""
)
