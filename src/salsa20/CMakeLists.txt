project(salsa20)

setup_bench("bench" "" "")

setup_bench("salsa20" "" "")

#init_project_install_directory()
#
#set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -fno-pie -no-pie -static")
#
#file(GLOB BENCH_FILES "salsa20*.c")
#foreach(BENCH_FILE ${BENCH_FILES})
#    get_filename_component(BENCH_NAME ${BENCH_FILE} NAME_WLE)
#    message(STATUS "Generating bench: ${BENCH_NAME}")
#
#    add_executable(${BENCH_NAME} ${BENCH_FILE})
#
#    add_custom_command(
#            TARGET ${BENCH_NAME} POST_BUILD
#            COMMAND bash -c "${CMAKE_OBJDUMP} -S ${BENCH_NAME} >${BENCH_NAME}.asm"
#            WORKING_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}
#            BYPRODUCTS ${BENCH_NAME}.asm
#    )
#
#    install(TARGETS ${BENCH_NAME} DESTINATION ${INSTALL_BINDIR})
#    install(FILES ${CMAKE_CURRENT_BINARY_DIR}/${BENCH_NAME}.asm DESTINATION ${INSTALL_ASMDIR})
#endforeach()
