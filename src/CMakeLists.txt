set(CMAKE_OBJDUMP objdump)

function(init_project_install_directory)
    message(STATUS "Project ${PROJECT_NAME} will be installed at "
                   "${CMAKE_INSTALL_PREFIX}/${PROJECT_NAME}")
    set(INSTALL_ASMDIR ${CMAKE_INSTALL_PREFIX}/${PROJECT_NAME}/asm PARENT_SCOPE)
    set(INSTALL_BINDIR ${CMAKE_INSTALL_PREFIX}/${PROJECT_NAME}/bin PARENT_SCOPE)
    set(INSTALL_LIBDIR ${CMAKE_INSTALL_PREFIX}/${PROJECT_NAME}/lib PARENT_SCOPE)
endfunction()

add_subdirectory(generic)
add_subdirectory(djbsort)
add_subdirectory(salsa20)
