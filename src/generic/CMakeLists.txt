project(generic)

init_project_install_directory()

set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -fno-pie -no-pie -static")

file(GLOB BENCH_FILES "*.c")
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
