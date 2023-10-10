#include "valgrind/memcheck.h"

void _start() {
    volatile unsigned long a, b;
    VALGRIND_MAKE_MEM_UNDEFINED(&a, sizeof(a));
    b = a;
    __asm__ volatile("mov $60, %%eax\n"
                     "xor %%edi, %%edi\n"
                     "syscall\n"
                     "hlt\n"
                     :
                     :);
}
