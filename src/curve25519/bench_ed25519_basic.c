//
// Created by shixinsong on 5/10/23.
//
#include <assert.h>
#include <stdint.h>
#include <stdio.h>
#include "openssl/curve25519.h"

#define TURNS 6

int main() {
    uint8_t message[256];
    size_t len_array[TURNS] = {32, 64, 128, 256, 192, 200};

    size_t message_len;
    uint8_t signature[64] = {0};
    uint8_t public_key[32] =
            {217, 17, 250, 88, 254, 109, 231, 72,
             244, 238, 216, 124, 5, 24, 253, 233,
             137, 18, 160, 19, 224, 235, 184, 51,
             60, 8, 29, 183, 248, 173, 157, 171};
    uint8_t private_key[64] =
            {6, 227, 20, 129, 15, 235, 96, 155,
             241, 190, 226, 21, 51, 41, 240, 134,
             94, 2, 99, 170, 5, 180, 244, 225,
             120, 43, 96, 173, 68, 214, 96, 23,
             217, 17, 250, 88, 254, 109, 231, 72,
             244, 238, 216, 124, 5, 24, 253, 233,
             137, 18, 160, 19, 224, 235, 184, 51,
             60, 8, 29, 183, 248, 173, 157, 171};

    int sign_success, verify_success;

    for (size_t i = 0; i < TURNS / 2; i++) {
//        ED25519_keypair(public_key, private_key);
//        printf("public_key = ");
//        for (size_t j = 0; j < 32; j++) {
//            printf("%d, ", public_key[j]);
//        }
//        printf("\n");
//        printf("private_key = ");
//        for (size_t j = 0; j < 64; j++) {
//            printf("%d, ", private_key[j]);
//        }
//        printf("\n");
        message_len = 256;
        sign_success = ED25519_sign(signature, message, message_len, private_key);
        verify_success = ED25519_verify(message, message_len, signature, public_key);
        assert(sign_success == 1);
        assert(verify_success == 1);
    }

//    if (sign_success == 1 && verify_success == 1) {
//        printf("Passed\n");
//    } else {
//        printf("Not passed\n");
//    }

//    for (size_t i = 0; i < TURNS; i++) {
////        ED25519_keypair(public_key, private_key);
//        message_len = 256;
//        sign_success = ED25519_sign(signature, message, message_len, private_key);
//        signature[0] = 0; // Manually change signature to a possibly incorrect one.
//        verify_success = ED25519_verify(message, message_len, signature, public_key);
//        assert(sign_success == 1);
//        assert(verify_success == 0);
//    }
//
//    if (sign_success == 1 && verify_success == 0) {
//        printf("Passed\n");
//    } else {
//        printf("Not passed\n");
//    }
    return 0;
}