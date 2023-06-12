project(djbsort)

init_project_install_directory()

set(DJBSORT_INSTALL ${PROJECT_SOURCE_DIR}/djbsort-install)

set(DJBSORT_COMPILER_COMMAND_FILE ${DJBSORT_INSTALL}/lib/compiler)
if(NOT EXISTS ${DJBSORT_COMPILER_COMMAND_FILE})
    message(FATAL_ERROR "Djbsort compiler file (${DJBSORT_COMPILER_COMMAND_FILE}) not exist\n"
                        "Please compile djbsort first")
endif()

file(STRINGS ${DJBSORT_COMPILER_COMMAND_FILE} COMPILE_COMMAND)
string(REPLACE " " ";" COMPILE_COMMAND_LIST ${COMPILE_COMMAND})
list(POP_FRONT COMPILE_COMMAND_LIST COMPILER)
list(JOIN COMPILE_COMMAND_LIST " " CMAKE_C_FLAGS)
set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -fno-pie -no-pie -mno-avx2 -mno-bmi -mno-bmi2 -static")
message(STATUS "Compiler      : ${COMPILER}")
message(STATUS "Compile flags : ${CMAKE_C_FLAGS}")

set(DJBSORT_LIBDIR ${DJBSORT_INSTALL}/lib)
include_directories(${DJBSORT_LIBDIR}/include)
link_directories(${DJBSORT_LIBDIR})
set(CMAKE_BUILD_RPATH ${DJBSORT_LIBDIR})

file(GLOB BENCH_FILES "static-benchmark/bench*.c")
foreach(BENCH_FILE ${BENCH_FILES})
    get_filename_component(BENCH_NAME ${BENCH_FILE} NAME_WLE)
    message(STATUS "Generating bench: ${BENCH_NAME}")

    add_executable(${BENCH_NAME} ${BENCH_FILE})
    target_link_libraries(${BENCH_NAME} djbsort)

    add_custom_command(
            TARGET ${BENCH_NAME} POST_BUILD
            COMMAND bash -c "${CMAKE_OBJDUMP} -S ${BENCH_NAME} >${BENCH_NAME}.asm"
            WORKING_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}
            BYPRODUCTS ${BENCH_NAME}.asm
    )

    install(TARGETS ${BENCH_NAME} DESTINATION ${INSTALL_BINDIR})
    install(FILES ${CMAKE_CURRENT_BINARY_DIR}/${BENCH_NAME}.asm DESTINATION ${INSTALL_ASMDIR})
endforeach()

file(GLOB BENCH_FILES "static-benchmark/standalone*.c")
foreach(BENCH_FILE ${BENCH_FILES})
    get_filename_component(BENCH_NAME ${BENCH_FILE} NAME_WLE)
    message(STATUS "Generating bench: ${BENCH_NAME}")

    add_executable(${BENCH_NAME} ${BENCH_FILE})

    set_target_properties(${BENCH_NAME} PROPERTIES
        COMPILE_FLAGS "-ffreestanding"
    )
    set_target_properties(${BENCH_NAME} PROPERTIES
        LINK_FLAGS "-nostdlib"
    )

    add_custom_command(
            TARGET ${BENCH_NAME} POST_BUILD
            COMMAND bash -c "${CMAKE_OBJDUMP} -S ${BENCH_NAME} >${BENCH_NAME}.asm"
            WORKING_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}
            BYPRODUCTS ${BENCH_NAME}.asm
    )

    install(TARGETS ${BENCH_NAME} DESTINATION ${INSTALL_BINDIR})
    install(FILES ${CMAKE_CURRENT_BINARY_DIR}/${BENCH_NAME}.asm DESTINATION ${INSTALL_ASMDIR})
endforeach()
