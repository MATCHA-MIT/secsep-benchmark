//
// Created by shixinsong on 5/10/23.
//
#include <stdint.h>
#include <stdio.h>
#include "openssl/kyber.h"

#define TURNS 6

int main() {
    uint8_t secret[256];
    size_t len_array[TURNS] = {32, 64, 128, 256, 192, 200};

    uint8_t out_ciphertext[KYBER_CIPHERTEXT_BYTES] = { 0 };
    uint8_t *out_shared_secret;
    size_t out_shared_secret_len;
    struct KYBER_public_key pub;

    for (size_t i = 0; i < TURNS; i++) {
        out_shared_secret = secret;
        out_shared_secret_len = len_array[i];
        KYBER_encap(out_ciphertext, out_shared_secret, out_shared_secret_len, &pub);
    }
//    for (size_t i = 0; i < KYBER_CIPHERTEXT_BYTES; i++) {
//        printf("%d", out_ciphertext[i]);
//    }
//    printf("\n");
    return 0;
}