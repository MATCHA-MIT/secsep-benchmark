#define ALIGN
// #define ALIGN __attribute__((aligned(1 << sizeof(unsigned long))))

void _start() {
    ALIGN int buf1[256];
    ALIGN volatile int* ptr1 = buf1;
    ALIGN volatile int offset = 0x42;
    *(ptr1 + offset) = 42;
    __asm__ volatile (
        "mov $60, %%eax\n"
        "syscall\n"
        "hlt\n"
        :
        :
    );
}
