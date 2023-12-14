//
// Created by shixinsong on 5/10/23.
//
#include <assert.h>
#include <stdint.h>
#include <stdio.h>
#include "openssl/curve25519.h"
#include <time.h>
#include "valgrind/memcheck.h"

#define TURNS 6

uint8_t message[256];
size_t len_array[TURNS] = {32, 64, 128, 256, 192, 200};

size_t message_len;
uint8_t signature[64] = {0};
uint8_t public_key[32] =
        {217, 17, 250, 88, 254, 109, 231, 72,
         244, 238, 216, 124, 5, 24, 253, 233,
         137, 18, 160, 19, 224, 235, 184, 51,
         60, 8, 29, 183, 248, 173, 157, 171};
__attribute__((section("secret"))) uint8_t private_key[64] =
        {6, 227, 20, 129, 15, 235, 96, 155,
         241, 190, 226, 21, 51, 41, 240, 134,
         94, 2, 99, 170, 5, 180, 244, 225,
         120, 43, 96, 173, 68, 214, 96, 23,
         217, 17, 250, 88, 254, 109, 231, 72,
         244, 238, 216, 124, 5, 24, 253, 233,
         137, 18, 160, 19, 224, 235, 184, 51,
         60, 8, 29, 183, 248, 173, 157, 171};

int main() {

    VALGRIND_MAKE_MEM_UNDEFINED(message, sizeof(message));
    VALGRIND_MAKE_MEM_UNDEFINED(private_key, sizeof(private_key));

    volatile int sign_success, verify_success;

    message_len = 256;
    sign_success = ED25519_sign(signature, message, message_len, private_key);
    verify_success = ED25519_verify(message, message_len, signature, public_key);

    return 0;
}