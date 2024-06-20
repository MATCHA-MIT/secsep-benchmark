project(boringssl_sha512)

init_project_install_directory()

setup_bench(
    "standalone"
    "-fno-stack-protector -mno-avx -mno-avx2 -mno-mmx -mno-sse2 -fno-tree-vectorize"
    ""
    "${CMAKE_SOURCE_DIR}/third_party/valgrind/include"
)

setup_bench(
        "bench"
        "-fno-asynchronous-unwind-tables"
        ""
        "${CMAKE_SOURCE_DIR}/third_party/valgrind/include"
)

setup_bench(
    "novec"
    "-fno-stack-protector -fno-tree-vectorize -mno-avx -mno-avx2 -mno-avx512f -mno-mmx -mno-sse2"
    ""
    "${CMAKE_SOURCE_DIR}/third_party/valgrind/include"
)
