void _start() {
    int buffer[16] = {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15};
    volatile unsigned long long x = 0;
    for (int i = 0; i < 8; ++i) {
        int y = buffer[x];
        x++;
    }
    __asm__ volatile (
        "mov $60, %%eax\n"
        "xor %%edi, %%edi\n"
        "syscall\n"
        "hlt\n"
        :
        :
    );
}