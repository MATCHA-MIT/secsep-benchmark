set(CMAKE_OBJDUMP objdump)

#set(CMAKE_C_COMPILER "gcc")
set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -fno-pie -no-pie -static")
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

function(setup_bench bench_prefix c_flags link_libraries)
    message("Setup benches for app ${PROJECT_NAME}")

    # Add more needed flags
    set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} ${c_flags}")

    # Set install directories
    set(INSTALL_ASMDIR ${CMAKE_INSTALL_PREFIX}/${PROJECT_NAME}/asm)
    set(INSTALL_BINDIR ${CMAKE_INSTALL_PREFIX}/${PROJECT_NAME}/bin)
    message(${INSTALL_ASMDIR})
    message(${INSTALL_BINDIR})

    file(GLOB BENCH_FILES "${APP_DIR}/${bench_prefix}*.c")
#    set(CMAKE_RUNTIME_OUTPUT_DIRECTORY "${CMAKE_CURRENT_BINARY_DIR}/${APP_NAME}")
    foreach(BENCH_FILE ${BENCH_FILES})
        get_filename_component(BENCH_NAME ${BENCH_FILE} NAME_WLE)
        message("Set up app ${PROJECT_NAME} bench ${BENCH_NAME}")
        add_executable(${BENCH_NAME} ${BENCH_FILE})

        if ("${bench_prefix}" STREQUAL "standalone")
            set_target_properties(${BENCH_NAME} PROPERTIES
                    COMPILE_FLAGS "-ffreestanding"
                    )
            set_target_properties(${BENCH_NAME} PROPERTIES
                    LINK_FLAGS "-nostdlib"
                    )
        endif ()

#        message("${CMAKE_CURRENT_BINARY_DIR}/${APP_NAME}")
#        message("${link_libraries}")
        target_link_libraries(${BENCH_NAME} ${link_libraries})
        message(${CMAKE_CURRENT_BINARY_DIR})
        add_custom_command(
                TARGET ${BENCH_NAME} POST_BUILD
                COMMAND bash -c "${CMAKE_OBJDUMP} -S ${BENCH_NAME} > ${BENCH_NAME}.asm"
                WORKING_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}
                BYPRODUCTS ${BENCH_NAME}.asm
        )
        install(TARGETS ${BENCH_NAME} DESTINATION ${INSTALL_BINDIR})
        install(FILES ${CMAKE_CURRENT_BINARY_DIR}/${BENCH_NAME}.asm DESTINATION ${INSTALL_ASMDIR})
    endforeach()

endfunction()


file(GLOB APP_DIRS "*")
foreach (APP_DIR ${APP_DIRS})
    if (EXISTS "${APP_DIR}/CMakeLists.txt")
        get_filename_component(APP_NAME ${APP_DIR} NAME_WLE)
        add_subdirectory(${APP_NAME})
    endif ()
endforeach ()

