typedef unsigned long long uint64_t;

// #define TAINT_EXAM(x)                                                          \
//     do {                                                                       \
//         asm volatile("cmp %0, %0\n"                                            \
//                      "cmp %0, %0\n" ::"r"(x));                                 \
//     } while (0)

#define TAINT_EXAM(x)                                                          \
    do {                                                                       \
        asm volatile("add $0, %0\n" ::"r"(x));                                 \
    } while (0)

volatile int buffer[16] = {
    106, 183, 172, 245, 8, 185, 203, 115, 228, 214, 216, 209, 149, 126, 198, 54
};

void _start() {
    int x = buffer[4];
    TAINT_EXAM(x);

    uint64_t addr = (uint64_t)buffer + x;
    TAINT_EXAM(addr);
    int val = *(int *)addr;
    TAINT_EXAM(addr);

    buffer[4] = val;

    // volatile int temp = buffer[4];
//    __asm__ volatile("mov (0x601010),%%eax\n"
//                     "add $0x0, %%eax\n"
//                     "add $0x601000, %%rax\n"
//                     "mov (%%rax),%%ebx\n"
//                     "nop\n"
//                     :);
    // exit()
    __asm__ volatile (
        "mov $60, %%eax\n"
        "xor %%edi, %%edi\n"
        "syscall\n"
        "hlt\n"
        :
        :
    );
}