set(CMAKE_OBJDUMP objdump)

#set(CMAKE_C_COMPILER "gcc")
set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -fno-pie -no-pie -static -save-temps")
#set(CMAKE_C_FLAGS "-static -lpthread -pthread")

function(init_project_install_directory)
    message(STATUS "Project ${PROJECT_NAME} will be installed at "
                   "${CMAKE_INSTALL_PREFIX}/${PROJECT_NAME}")
    set(INSTALL_ASMDIR ${CMAKE_INSTALL_PREFIX}/${PROJECT_NAME}/asm PARENT_SCOPE)
    set(INSTALL_BINDIR ${CMAKE_INSTALL_PREFIX}/${PROJECT_NAME}/bin PARENT_SCOPE)
    set(INSTALL_LIBDIR ${CMAKE_INSTALL_PREFIX}/${PROJECT_NAME}/lib PARENT_SCOPE)
endfunction()

# Setup third party libraries to link
# boringssl
set(BORINGSSL_DIR ../third_party/boringssl)
include_directories(${BORINGSSL_DIR}/src/include)
include_directories(${BORINGSSL_DIR}/src/crypto)
link_directories(${BORINGSSL_DIR}/build)

# djbsort
set(DJBSORT_DIR ../third_party/djbsort/link-install/lib)
include_directories(${DJBSORT_DIR}/include)
link_directories(${DJBSORT_DIR})

function(setup_bench bench_prefix c_flags link_libraries include_directories)
    message("Setup benches for app ${PROJECT_NAME}")

    separate_arguments(c_flags)


    file(GLOB BENCH_FILES "${APP_DIR}/${bench_prefix}*.c" "${APP_DIR}/${bench_prefix}*.s")
    foreach(BENCH_FILE ${BENCH_FILES})
        get_filename_component(BENCH_NAME ${BENCH_FILE} NAME_WLE)
        get_filename_component(BENCH_SUFFIX ${BENCH_FILE} LAST_EXT)
        message("Set up app ${PROJECT_NAME} bench ${BENCH_NAME}")

        if(${BENCH_SUFFIX} STREQUAL ".s")
            set_property(SOURCE ${BENCH_FILE} PROPERTY LANGUAGE ASM)
        endif()

        add_executable(${BENCH_NAME} ${BENCH_FILE})

        if(${BENCH_SUFFIX} STREQUAL ".s")
            set_target_properties(${BENCH_NAME} PROPERTIES LINKER_LANGUAGE C)
        endif()

        target_include_directories(${BENCH_NAME} PRIVATE ${include_directories})
        target_link_libraries(${BENCH_NAME} ${link_libraries})
        target_compile_options(${BENCH_NAME} PRIVATE ${c_flags})

        if("${bench_prefix}" STREQUAL "standalone")
            target_compile_options(${BENCH_NAME} PRIVATE "-ffreestanding")
            target_link_options(${BENCH_NAME} PRIVATE "-nostdlib")
        endif()

        add_custom_command(
                TARGET ${BENCH_NAME} POST_BUILD
                COMMAND bash -c "${CMAKE_OBJDUMP} -S ${BENCH_NAME} --no-show-raw-insn >${BENCH_NAME}.asm"
                WORKING_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}
                BYPRODUCTS ${BENCH_NAME}.asm
        )
        install(TARGETS ${BENCH_NAME} DESTINATION ${INSTALL_BINDIR})
        install(FILES ${CMAKE_CURRENT_BINARY_DIR}/${BENCH_NAME}.asm DESTINATION ${INSTALL_ASMDIR})
        if (NOT ${BENCH_SUFFIX} STREQUAL ".s")
            install(FILES ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/${BENCH_NAME}.dir/${BENCH_NAME}.c.s DESTINATION ${INSTALL_ASMDIR})
        endif()
    endforeach()

endfunction()


file(GLOB APP_DIRS "*")
foreach (APP_DIR ${APP_DIRS})
    if (EXISTS "${APP_DIR}/CMakeLists.txt")
        get_filename_component(APP_NAME ${APP_DIR} NAME_WLE)
        add_subdirectory(${APP_NAME})
    endif ()
endforeach ()

