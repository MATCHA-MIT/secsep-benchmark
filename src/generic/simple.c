void _start() {
    volatile unsigned long a, b;
    b = a;
    __asm__ volatile (
        "mov $60, %%eax\n"
        "syscall\n"
        "hlt\n"
        :
        :
    );
}
