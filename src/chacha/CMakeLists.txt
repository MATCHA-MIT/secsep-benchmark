project(curve25519)

init_project_install_directory()

set(LINK_LIBRARIES ssl crypto)

setup_bench("bench" "-lpthread -pthread" "${LINK_LIBRARIES}" "${CMAKE_SOURCE_DIR}/third_party/valgrind/include")
