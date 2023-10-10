project(djbsort)

init_project_install_directory()

set(LINK_LIBRARIES djbsort)

setup_bench("bench" "" ${LINK_LIBRARIES} "")

setup_bench("standalone" "" "" "")
