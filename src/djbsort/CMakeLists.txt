project(djbsort)

set(LINK_LIBRARIES djbsort)

setup_bench("bench" "" ${LINK_LIBRARIES})

setup_bench("standalone" "" "")
