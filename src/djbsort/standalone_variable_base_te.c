typedef unsigned int uint32;
typedef unsigned long long uint64;

#define ENABLE_TAINT_EXAM

#ifdef ENABLE_TAINT_EXAM
#define TAINT_EXAM(x)                                                          \
    do {                                                                       \
        asm volatile("add $0, %0\n" ::"r"(x));                                 \
    } while (0)
#else
#define TAINT_EXAM(x)                                                          \
    do {                                                                       \
    } while (0)
#endif

#define uint32_MINMAX(a, b)                                                     \
    do {                                                                       \
        uint32 ab = b ^ a;                                                      \
        uint32 c = b - a;                                                       \
        c ^= ab & (c ^ b);                                                     \
        c >>= 31;                                                              \
        c &= ab;                                                               \
        a ^= c;                                                                \
        b ^= c;                                                                \
    } while (0)

static void uint32_sort(uint32* x, uint64 n) {
    TAINT_EXAM(n); // 0x40017c
    uint64 top, p, q, r, i;

    if (n < 2)
        return;

    top = 1;
    TAINT_EXAM(top); // 0x40018f
    for (top = 1; top < n - top; top <<= 1) {}
    TAINT_EXAM(top); // 0x4001b5

    for (p = top; p > 0; p >>= 1) {
        for (i = 0; i < n - p; ++i) {
            if (!(i & p)) {
                TAINT_EXAM(x); // 0x4001dd
                uint32_MINMAX(x[i], x[i + p]);
            }
        }
        i = 0;
        for (q = top; q > p; q >>= 1) {
            TAINT_EXAM(q); // 0x400230
            for (; i < n - q; ++i) {
                if (!(i & p)) {
                    uint32 a = x[i + p];
                    for (r = q; r > p; r >>= 1) {
                        TAINT_EXAM(x); // 0x400258
                        TAINT_EXAM(i); // 0x40025c
                        TAINT_EXAM(r); // 0x400260
                        uint32_MINMAX(a, x[i + r]);
                    }
                    x[i + p] = a;
                }
            }
        }
    }
    TAINT_EXAM(n); // 0x4002b8
}

#define LEN 0x100

uint32 x[LEN];

// random permutation of 0..255
uint64 y[LEN] = {
    106, 183, 172, 67, 169, 185, 203, 115, 74, 16, 36, 56, 149, 126, 198, 54,
    224, 76, 251, 194, 249, 24, 112, 207, 86, 240, 216, 209, 41, 250, 223, 237,
    96, 147, 161, 212, 158, 9, 60, 3, 239, 91, 170, 167, 139, 220, 64, 100,
    211, 186, 196, 181, 65, 52, 119, 234, 192, 132, 247, 228, 180, 92, 82, 0,
    72, 22, 101, 40, 162, 246, 5, 66, 173, 103, 201, 120, 15, 248, 164, 210,
    225, 227, 105, 131, 141, 53, 226, 195, 174, 116, 69, 214, 123, 253, 99, 215,
    94, 57, 148, 175, 134, 39, 88, 25, 229, 129, 27, 79, 97, 217, 114, 163,
    200, 156, 50, 93, 230, 128, 1, 55, 242, 49, 245, 45, 213, 77, 19, 11,
    160, 153, 109, 4, 138, 95, 6, 187, 244, 243, 37, 32, 190, 121, 152, 7,
    155, 85, 168, 111, 178, 61, 21, 252, 81, 104, 13, 254, 34, 145, 140, 218,
    184, 238, 10, 202, 219, 29, 205, 179, 58, 165, 98, 151, 12, 133, 71, 59,
    157, 143, 47, 235, 90, 159, 241, 189, 43, 70, 255, 142, 46, 182, 118, 8,
    122, 2, 125, 17, 30, 127, 14, 35, 124, 48, 63, 75, 166, 232, 87, 44,
    31, 136, 233, 135, 137, 208, 78, 144, 51, 176, 197, 117, 68, 62, 33, 193,
    108, 38, 206, 236, 42, 26, 231, 89, 107, 222, 83, 199, 188, 154, 102, 150,
    84, 110, 73, 221, 28, 23, 80, 204, 130, 18, 113, 191, 171, 20, 177, 146
};

void _start() {
    for (uint64 i = 0; i < 0x10; ++i) {
        const uint64 start = y[i];
        const uint64 length = LEN - start;
        uint32_sort(x + start, length);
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