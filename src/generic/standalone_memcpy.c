__attribute__((noinline)) static void memcpy(void* dst, void* src, unsigned long size) {
    char* ptr_dst = dst;
    char* ptr_src = src;
    while (size--) {
        *ptr_dst++ = *ptr_src++;
    }
}


void _start() {
    /*
    const char* str = "test";
    // char str[] = "test";
    char dst;
    memcpy((void*)str, &dst, 1);
    */

    long buffer1;
    long buffer2;
    memcpy(&buffer2, &buffer1, 3);

    __asm__ volatile("mov $60, %%eax\n"
                     "xor %%edi, %%edi\n"
                     "syscall\n"
                     "hlt\n"
                     :
                     :);
}