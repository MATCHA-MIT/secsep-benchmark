//
// Created by shixinsong on 5/10/23.
//
#include <stdint.h>
#include <stdio.h>
#include "openssl/curve25519.h"

#define TURNS 6

int main() {
    uint8_t message[256];
    size_t len_array[TURNS] = {32, 64, 128, 256, 192, 200};

    size_t message_len;
    uint8_t signature[64] = {0};
    uint8_t public_key[32] = {0};

    for (size_t i = 0; i < TURNS; i++) {
        message_len = len_array[i];
        ED25519_verify(message, message_len, signature, public_key);
    }
    return 0;
}