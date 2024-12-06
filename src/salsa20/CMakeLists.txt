project(salsa20)

init_project_install_directory()

#setup_bench("bench" "" "" "")
#
#setup_bench(
#        "salsa20"
#        "-mno-avx -mno-avx2 -mno-mmx -mno-sse2 -fno-tree-vectorize"
#        ""
#        "${CMAKE_SOURCE_DIR}/third_party/valgrind/include"
#)

setup_bench(
        "standalone"
        "-fno-stack-protector -fno-asynchronous-unwind-tables -mno-avx -mno-avx2 -mno-mmx -mno-sse2 -fno-tree-vectorize"
        ""
        "${CMAKE_SOURCE_DIR}/third_party/valgrind/include"
)
