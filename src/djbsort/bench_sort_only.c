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
    for (i = 0; i < 0x20; ++i) {
        int32_sort(x, LEN >> 1);
    }
    return 0;
}
