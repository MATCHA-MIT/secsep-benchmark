project(djbsort)

init_project_install_directory()

set(LINK_LIBRARIES djbsort)

setup_bench("bench" "" ${LINK_LIBRARIES} "")

setup_bench("standalone"
        "-fno-stack-protector -mno-avx -mno-avx2 -mno-mmx -mno-sse2 -fno-tree-vectorize"
        ""
        "${CMAKE_SOURCE_DIR}/third_party/valgrind/include")
