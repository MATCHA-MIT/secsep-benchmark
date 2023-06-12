//
// Created by shixinsong on 4/4/23.
//

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "int32_sort.h"

#define LEN 0x100
#define TIMINGS4 32
#define TIMINGS (4*(TIMINGS4) - 1)

//int32_t x[LEN] __attribute__((section(".secretX")));
//int32_t y[LEN] __attribute__((section(".secretY")));

int32_t x[LEN];
int32_t y[LEN];

static inline void clflush(void *v) {
    __asm volatile ("clflush 0(%0)": : "r" (v):);
}

//int32_t x[LEN];
//int myvar __attribute__((section(".mySection"))) = 0x9ABCDEF0;

int main()
{
    long long i, j;
//    void *m;
//    int32_t *x;
    long long size, start;
    printf("Finish init variables\n");

//    clflush(x);
//    clflush(y);
//
//    printf("Finish flush arrays\n");
//    return;

    volatile int32_t *xx;
    volatile int32_t *yy;

    printf("Finish init volatile variables\n");

    for (j = 0; j < 0x20; ++j) {
//        start = random() % (LEN >> 1);
//        xx = x + start;
//        int32_sort(xx, LEN - start);
        int32_sort(x, LEN >> 1);
    }
    printf("Finish first sort\n");
    return;

//    for (j = 0; j < 0x20; ++j) {
//        for (i = 0; i < TIMINGS; i++) {
//            clflush(y);
//            start = random() % (LEN >> 1);
//            yy = y + start;
//            int32_sort(yy, LEN - start);
//        }
//    }
//
//    long long x_start = random() % 16;
//    long long y_start = random() % 16;
//    clflush(x);
//    clflush(y);
//    xx = x + x_start;
//    yy = y + y_start;
//
//    for (size = 1;size <= LEN - x_start;size += size) {
////        for (i = 0;i <= TIMINGS;++i) t[i] = djbsort_cpucycles();
//        for (i = 0;i <= TIMINGS;++i) {
////            t[i] = djbsort_cpucycles();
//            int32_sort(xx,size);
//        }
////        printquartiles("int32",size);
//    }
//
//    for (size = 1;size <= LEN - y_start;size += size) {
////        for (i = 0;i <= TIMINGS;++i) t[i] = djbsort_cpucycles();
//        for (i = 0;i <= TIMINGS;++i) {
////            t[i] = djbsort_cpucycles();
//            int32_sort(yy,size);
//        }
////        printquartiles("int32",size);
//    }
//
//    for (size = 3;size <= LEN - x_start;size += size) {
////        for (i = 0;i <= TIMINGS;++i) t[i] = djbsort_cpucycles();
//        for (i = 0;i <= TIMINGS;++i) {
////            t[i] = djbsort_cpucycles();
//            int32_sort(xx,size);
//        }
////        printquartiles("int32",size);
//    }
//
//    for (size = 3;size <= LEN - y_start;size += size) {
////        for (i = 0;i <= TIMINGS;++i) t[i] = djbsort_cpucycles();
//        for (i = 0;i <= TIMINGS;++i) {
////            t[i] = djbsort_cpucycles();
//            int32_sort(yy,size);
//        }
////        printquartiles("int32",size);
//    }
//
////    printf("Finished\n");
//    return 0;
}
