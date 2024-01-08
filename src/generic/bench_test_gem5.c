//
// Created by shixinsong on 11/15/23.
//
#include <stdio.h>

__attribute__((section(".public_stack_var"))) int x;

int main() {
    int y[7] = {0, 1, 2, 3, 4, 5, 6};
    int *x = y + 1;
    printf("%p", x);
    x = y + 2;
    printf("%p", x);
    y[6] = 100;
    printf("%d", y[0]);
    printf("%d", y[6]);
    printf("%d", y[1]);
    printf("%d", y[2]);
    printf("%d", y[3]);
    printf("%d", y[4]);
    printf("%d", y[5]);
    printf("%d", y[6]);
}
