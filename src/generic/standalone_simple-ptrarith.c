#include "valgrind/memcheck.h"

void _start() {
    int buf1[256];
    int buf2[256];
    VALGRIND_MAKE_MEM_UNDEFINED(&buf1, sizeof(buf1));
    volatile int* ptr1 = buf1;
    volatile int offset = 0x42;
    buf2[32] = *(ptr1 + offset);
    __asm__ volatile("mov $60, %%eax\n"
                     "xor %%edi, %%edi\n"
                     "syscall\n"
                     "hlt\n"
                     :
                     :);
}
