//
// Created by shixinsong on 4/4/23.
//

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "int32_sort.h"

#define LEN 0x100
int32_t x[LEN];

int main()
{
    long long i;
    long long start;
    printf("Finish init variables\n");

    volatile int32_t *xx;

    printf("Finish init volatile variables\n");

    for (i = 0; i < 0x20; ++i) {
        start = random() % (LEN >> 1);
        xx = x + start;
        int32_sort(xx, LEN - start);
    }
    printf("Finish first sort\n");
    return 0;
}
