#define SECRET __attribute__((section("secret")))
#define PUBLIC __attribute__((section("public")))

#include "djbsort/djbsort_simple.c"

#define LEN (2048)

SECRET int32_t array[LEN] = {0};

int main() {
    int32_sort(array, LEN);
    return 0;
}
