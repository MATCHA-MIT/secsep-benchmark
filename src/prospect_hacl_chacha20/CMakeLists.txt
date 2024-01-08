project(prospect_hacl_chacha20)

init_project_install_directory()

setup_bench(
    "standalone"
    "-fno-stack-protector -mno-avx -mno-avx2 -mno-mmx -mno-sse2 -fno-tree-vectorize"
    ""
    "${CMAKE_SOURCE_DIR}/third_party/valgrind/include"
)

setup_bench(
        "bench"
        ""
        ""
        "${CMAKE_SOURCE_DIR}/third_party/valgrind/include"
)
