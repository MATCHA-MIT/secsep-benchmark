void _start() {
    volatile int a, b, c;

    a = 3829;
    b = 59;
    c = a / b;

    __asm__ volatile (
        "mov $60, %%eax\n"
        "xor %%edi, %%edi\n"
        "syscall\n"
        "hlt\n"
        :
        :
    );
}