//
// Created by shixinsong on 7/5/23.
//
#include <assert.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include "openssl/curve25519.h"


__attribute__((section("secret"))) char *alice_password = "password";
__attribute__((section("secret"))) char *bob_password = "password";
const char *alice_names[2] = {"alice", "bob"};
const char *bob_names[2] = {"bob", "alice"};
//    bool alice_disable_password_scalar_hack = false;
//    bool bob_disable_password_scalar_hack = false;
int alice_corrupt_msg_bit = -1;

uint8_t alice_msg[SPAKE2_MAX_MSG_SIZE];
uint8_t bob_msg[SPAKE2_MAX_MSG_SIZE];
size_t alice_msg_len, bob_msg_len;

__attribute__((section("secret"))) uint8_t alice_key[64], bob_key[64];
size_t alice_key_len, bob_key_len;


int main() {
    for (; alice_corrupt_msg_bit < 0; alice_corrupt_msg_bit++) {

        SPAKE2_CTX *alice = SPAKE2_CTX_new(
                spake2_role_alice,
                (const uint8_t *) (alice_names[0]),
                strlen(alice_names[0]),
                (const uint8_t *) (alice_names[1]),
                strlen(alice_names[1]));
        SPAKE2_CTX *bob = SPAKE2_CTX_new(
                spake2_role_bob,
                (const uint8_t *) (bob_names[0]),
                strlen(bob_names[0]),
                (const uint8_t *) (bob_names[1]),
                strlen(bob_names[1]));

        if (!alice || !bob) {
            printf("Error: No alice or no bob!\n");
            SPAKE2_CTX_free(alice);
            SPAKE2_CTX_free(bob);
            continue;
        }

        // TODO: Maybe change alice_disable_password_scalar_hack later for different test!
        //    if (alice_disable_password_scalar_hack) {
        //        alice->disable_password_scalar_hack = 1;
        //    }
        //    if (bob_disable_password_scalar_hack) {
        //        bob->disable_password_scalar_hack = 1;
        //    }


        if (!SPAKE2_generate_msg(
                alice, alice_msg, &alice_msg_len, sizeof(alice_msg),
                (const uint8_t *) alice_password,
                strlen(alice_password)) ||
            !SPAKE2_generate_msg(
                    bob, bob_msg, &bob_msg_len, sizeof(bob_msg),
                    (const uint8_t *) bob_password,
                    strlen(bob_password))) {
            printf("Error: Fail to generate msg!\n");
            SPAKE2_CTX_free(alice);
            SPAKE2_CTX_free(bob);
            continue;
        }

        // Corrupt message to test functionality
//        printf("Corrupt bit %d!\n", alice_corrupt_msg_bit);
        if (alice_corrupt_msg_bit >= 0 &&
            (size_t) (alice_corrupt_msg_bit) < 8 * alice_msg_len) {
            alice_msg[alice_corrupt_msg_bit/8] ^= 1 << (alice_corrupt_msg_bit & 7);
        }

        if (!SPAKE2_process_msg(alice, alice_key, &alice_key_len,
                                sizeof(alice_key), bob_msg, bob_msg_len) ||
            !SPAKE2_process_msg(bob, bob_key, &bob_key_len, sizeof(bob_key),
                                alice_msg, alice_msg_len)) {
//            printf("\tFail to process msg when corrupt bit %d!\n", alice_corrupt_msg_bit);
            SPAKE2_CTX_free(alice);
            SPAKE2_CTX_free(bob);
            continue;
        }

        // NOTE: This is used to test whether the result is correct.
        //  Since I only care about memory usage, I would just ignore it.
//        int key_matches_ = (alice_key_len == bob_key_len &&
//                            memcmp(alice_key, bob_key, alice_key_len) == 0);
//
//        if (!key_matches_) {
//            printf("\tKey doesn't match when corrupt bit %d!\n", alice_corrupt_msg_bit);
//        }

        // Expected result:
        //  If no corrupt bit, then SPAKE2_process_msg should be successful and keys match.
        //  If corrupt one bit, then either msg processing is failed or keys doesn't match.

        SPAKE2_CTX_free(alice);
        SPAKE2_CTX_free(bob);

    }

    return 0;
}

