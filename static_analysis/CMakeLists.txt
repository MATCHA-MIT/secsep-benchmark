project(static_analysis)

include_directories(../third_party/x64asm)
link_directories(../third_party/x64asm/lib)

add_executable(parse_bench_test parse_bench_test.cpp type.h)
target_link_libraries(parse_bench_test x64asm)

add_executable(static_analysis_main main.cpp type.h
        helper.h
        code_type.cpp
        code_type.h
)
target_link_libraries(static_analysis_main x64asm)
