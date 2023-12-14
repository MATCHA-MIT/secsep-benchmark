//
// Created by shixinsong on 12/13/23.
//
#include <assert.h>
#include <stdint.h>
#include <stdio.h>
#include "openssl/sha.h"
#include <time.h>
#include "valgrind/memcheck.h"

#define LEN 2000

uint8_t data[LEN] = {0};
uint8_t out[SHA512_256_DIGEST_LENGTH];

int main() {
    VALGRIND_MAKE_MEM_UNDEFINED(data, sizeof(data));
    VALGRIND_MAKE_MEM_UNDEFINED(out, sizeof(out));

    SHA512_256(data, LEN, out);
}
