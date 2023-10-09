#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define TIMINGS4 2
#define TIMINGS  (4 * (TIMINGS4)-1)

#define LEN ((64))

#define int32 int32_t

#define int32_MINMAX(a, b)                                                     \
    do {                                                                       \
        int32 ab = b ^ a;                                                      \
        int32 c = b - a;                                                       \
        c ^= ab & (c ^ b);                                                     \
        c >>= 31;                                                              \
        c &= ab;                                                               \
        a ^= c;                                                                \
        b ^= c;                                                                \
    } while (0)

inline static void int32_sort(int32* x, long long n) {
    long long top, p, q, r, i;

    if (n < 2)
        return;
    top = 1;
    while (top < n - top)
        top += top;

    for (p = top; p > 0; p >>= 1) {
        for (i = 0; i < n - p; ++i)
            if (!(i & p))
                int32_MINMAX(x[i], x[i + p]);
        i = 0;
        for (q = top; q > p; q >>= 1) {
            for (; i < n - q; ++i) {
                if (!(i & p)) {
                    int32 a = x[i + p];
                    for (r = q; r > p; r >>= 1)
                        int32_MINMAX(a, x[i + r]);
                    x[i + p] = a;
                }
            }
        }
    }
}

int main() {
    long long i;
    void* m;
    int32_t* x;
    long long size;

    if (posix_memalign(&m, 128, (LEN + 64) * sizeof(int32_t)))
        exit(111);

    x = m;
    /*
    for (i = 0; i < LEN + 64; ++i)
        x[i] = random();
    */
    x += 32;

    for (size = 1; size <= LEN; size += size) {
        for (i = 0; i <= TIMINGS; ++i) {
            int32_sort(x, size);
        }
    }

    for (size = 3; size <= LEN; size += size) {
        for (i = 0; i <= TIMINGS; ++i) {
            int32_sort(x, size);
        }
    }

    return 0;
}