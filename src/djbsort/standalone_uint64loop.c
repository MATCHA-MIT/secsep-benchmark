typedef unsigned int uint32;
typedef unsigned long long uint64;

#define uint32_MINMAX(a, b)                                                    \
    do {                                                                       \
        uint32 ab = b ^ a;                                                     \
        uint32 c = b - a;                                                      \
        c ^= ab & (c ^ b);                                                     \
        c >>= 31;                                                              \
        c &= ab;                                                               \
        a ^= c;                                                                \
        b ^= c;                                                                \
    } while (0)

static void uint32_sort(uint32* x, uint64 n) {
    uint64 top, p, q, r, i;

    if (n < 2)
        return;

    for (top = 1; top < n - top; top <<= 1) {}

    for (p = top; p > 0; p >>= 1) {
        for (i = 0; i < n - p; ++i)
            if (!(i & p))
                uint32_MINMAX(x[i], x[i + p]);
        i = 0;
        for (q = top; q > p; q >>= 1) {
            for (; i < n - q; ++i) {
                if (!(i & p)) {
                    uint32 a = x[i + p];
                    for (r = q; r > p; r >>= 1)
                        uint32_MINMAX(a, x[i + r]);
                    x[i + p] = a;
                }
            }
        }
    }
}

#define LEN 0x100

uint32 x[LEN];

void _start() {
    for (uint64 i = 0; i < 0x20; ++i) {
        uint32_sort(x, LEN >> 1);
    }
    __asm__ volatile("mov $60, %%eax\n"
                     "xor %%edi, %%edi\n"
                     "syscall\n"
                     "hlt\n"
                     :
                     :);
}