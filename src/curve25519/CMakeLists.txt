project(curve25519)

set(LINK_LIBRARIES ssl crypto)

setup_bench("bench" "-lpthread -pthread" "${LINK_LIBRARIES}")
