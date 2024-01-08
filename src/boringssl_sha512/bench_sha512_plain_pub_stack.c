//
// Created by Shixin Song on 2023/12/22.
//
#include <stdint.h>
#include <stddef.h>
#include <string.h>
#include <assert.h>

#include "sha512.h"
#include "valgrind/memcheck.h"


static inline uint64_t CRYPTO_load_u64_be(const void *ptr) {
    __attribute__((section("secret"))) static uint64_t ret;
    OPENSSL_memcpy(&ret, ptr, sizeof(ret));
    return CRYPTO_bswap8(ret);
}

int CRYPTO_memcmp(const void *in_a, const void *in_b, size_t len) {
    const uint8_t *a = in_a;
    const uint8_t *b = in_b;
    __attribute__((section("secret"))) static uint8_t x;
    x = 0;

    for (size_t i = 0; i < len; i++) {
        x |= a[i] ^ b[i];
    }

    return x;
}


#ifndef SHA512_ASM

#if defined(__i386) || defined(__i386__) || defined(_M_IX86)

#else

static void sha512_block_data_order(uint64_t *state, const uint8_t *in,
                                    size_t num) {
    __attribute__((section("secret"))) static uint64_t a;
    __attribute__((section("secret"))) static uint64_t b;
    __attribute__((section("secret"))) static uint64_t c;
    __attribute__((section("secret"))) static uint64_t d;
    __attribute__((section("secret"))) static uint64_t e;
    __attribute__((section("secret"))) static uint64_t f;
    __attribute__((section("secret"))) static uint64_t g;
    __attribute__((section("secret"))) static uint64_t h;
    __attribute__((section("secret"))) static uint64_t s0;
    __attribute__((section("secret"))) static uint64_t s1;
    __attribute__((section("secret"))) static uint64_t T1;
    __attribute__((section("secret"))) static uint64_t X[16];
    int i;

    while (num--) {

        a = state[0];
        b = state[1];
        c = state[2];
        d = state[3];
        e = state[4];
        f = state[5];
        g = state[6];
        h = state[7];

        T1 = X[0] = CRYPTO_load_u64_be(in);
        ROUND_00_15(0, a, b, c, d, e, f, g, h);
        T1 = X[1] = CRYPTO_load_u64_be(in + 8);
        ROUND_00_15(1, h, a, b, c, d, e, f, g);
        T1 = X[2] = CRYPTO_load_u64_be(in + 2 * 8);
        ROUND_00_15(2, g, h, a, b, c, d, e, f);
        T1 = X[3] = CRYPTO_load_u64_be(in + 3 * 8);
        ROUND_00_15(3, f, g, h, a, b, c, d, e);
        T1 = X[4] = CRYPTO_load_u64_be(in + 4 * 8);
        ROUND_00_15(4, e, f, g, h, a, b, c, d);
        T1 = X[5] = CRYPTO_load_u64_be(in + 5 * 8);
        ROUND_00_15(5, d, e, f, g, h, a, b, c);
        T1 = X[6] = CRYPTO_load_u64_be(in + 6 * 8);
        ROUND_00_15(6, c, d, e, f, g, h, a, b);
        T1 = X[7] = CRYPTO_load_u64_be(in + 7 * 8);
        ROUND_00_15(7, b, c, d, e, f, g, h, a);
        T1 = X[8] = CRYPTO_load_u64_be(in + 8 * 8);
        ROUND_00_15(8, a, b, c, d, e, f, g, h);
        T1 = X[9] = CRYPTO_load_u64_be(in + 9 * 8);
        ROUND_00_15(9, h, a, b, c, d, e, f, g);
        T1 = X[10] = CRYPTO_load_u64_be(in + 10 * 8);
        ROUND_00_15(10, g, h, a, b, c, d, e, f);
        T1 = X[11] = CRYPTO_load_u64_be(in + 11 * 8);
        ROUND_00_15(11, f, g, h, a, b, c, d, e);
        T1 = X[12] = CRYPTO_load_u64_be(in + 12 * 8);
        ROUND_00_15(12, e, f, g, h, a, b, c, d);
        T1 = X[13] = CRYPTO_load_u64_be(in + 13 * 8);
        ROUND_00_15(13, d, e, f, g, h, a, b, c);
        T1 = X[14] = CRYPTO_load_u64_be(in + 14 * 8);
        ROUND_00_15(14, c, d, e, f, g, h, a, b);
        T1 = X[15] = CRYPTO_load_u64_be(in + 15 * 8);
        ROUND_00_15(15, b, c, d, e, f, g, h, a);

        for (i = 16; i < 80; i += 16) {
            ROUND_16_80(i, 0, a, b, c, d, e, f, g, h, X);
            ROUND_16_80(i, 1, h, a, b, c, d, e, f, g, X);
            ROUND_16_80(i, 2, g, h, a, b, c, d, e, f, X);
            ROUND_16_80(i, 3, f, g, h, a, b, c, d, e, X);
            ROUND_16_80(i, 4, e, f, g, h, a, b, c, d, X);
            ROUND_16_80(i, 5, d, e, f, g, h, a, b, c, X);
            ROUND_16_80(i, 6, c, d, e, f, g, h, a, b, X);
            ROUND_16_80(i, 7, b, c, d, e, f, g, h, a, X);
            ROUND_16_80(i, 8, a, b, c, d, e, f, g, h, X);
            ROUND_16_80(i, 9, h, a, b, c, d, e, f, g, X);
            ROUND_16_80(i, 10, g, h, a, b, c, d, e, f, X);
            ROUND_16_80(i, 11, f, g, h, a, b, c, d, e, X);
            ROUND_16_80(i, 12, e, f, g, h, a, b, c, d, X);
            ROUND_16_80(i, 13, d, e, f, g, h, a, b, c, X);
            ROUND_16_80(i, 14, c, d, e, f, g, h, a, b, X);
            ROUND_16_80(i, 15, b, c, d, e, f, g, h, a, X);
        }

        state[0] += a;
        state[1] += b;
        state[2] += c;
        state[3] += d;
        state[4] += e;
        state[5] += f;
        state[6] += g;
        state[7] += h;

        in += 16 * 8;
    }
}

#endif

#endif  // !SHA512_ASM

int SHA512_Init(SHA512_CTX *sha) {
    sha->h[0] = UINT64_C(0x6a09e667f3bcc908);
    sha->h[1] = UINT64_C(0xbb67ae8584caa73b);
    sha->h[2] = UINT64_C(0x3c6ef372fe94f82b);
    sha->h[3] = UINT64_C(0xa54ff53a5f1d36f1);
    sha->h[4] = UINT64_C(0x510e527fade682d1);
    sha->h[5] = UINT64_C(0x9b05688c2b3e6c1f);
    sha->h[6] = UINT64_C(0x1f83d9abfb41bd6b);
    sha->h[7] = UINT64_C(0x5be0cd19137e2179);

    sha->Nl = 0;
    sha->Nh = 0;
    sha->num = 0;
    sha->md_len = SHA512_DIGEST_LENGTH;
    return 1;
}

int SHA512_Update(SHA512_CTX *c, const void *in_data, size_t len) {
    uint64_t l;
    uint8_t *p = c->p;
    const uint8_t *data = in_data;

    if (len == 0) {
        return 1;
    }

    l = (c->Nl + (((uint64_t)len) << 3)) & UINT64_C(0xffffffffffffffff);
    if (l < c->Nl) {
        c->Nh++;
    }
    if (sizeof(len) >= 8) {
        c->Nh += (((uint64_t)len) >> 61);
    }
    c->Nl = l;

    if (c->num != 0) {
        size_t n = sizeof(c->p) - c->num;

        if (len < n) {
            OPENSSL_memcpy(p + c->num, data, len);
            c->num += (unsigned int)len;
            return 1;
        } else {
            OPENSSL_memcpy(p + c->num, data, n), c->num = 0;
            len -= n;
            data += n;
            sha512_block_data_order(c->h, p, 1);
        }
    }

    if (len >= sizeof(c->p)) {
        sha512_block_data_order(c->h, data, len / sizeof(c->p));
        data += len;
        len %= sizeof(c->p);
        data -= len;
    }

    if (len != 0) {
        OPENSSL_memcpy(p, data, len);
        c->num = (int)len;
    }

    return 1;
}

static int sha512_final_impl(uint8_t *out, size_t md_len, SHA512_CTX *sha) {
    uint8_t *p = sha->p;
    volatile size_t n = sha->num;

    p[n] = 0x80;  // There always is a room for one
    n++;
    if (n > (sizeof(sha->p) - 16)) {
        OPENSSL_memset(p + n, 0, sizeof(sha->p) - n);
        n = 0;
        sha512_block_data_order(sha->h, p, 1);
    }

    OPENSSL_memset(p + n, 0, sizeof(sha->p) - 16 - n);
    CRYPTO_store_u64_be(p + sizeof(sha->p) - 16, sha->Nh);
    CRYPTO_store_u64_be(p + sizeof(sha->p) - 8, sha->Nl);

    sha512_block_data_order(sha->h, p, 1);

    if (out == NULL) {
        // TODO(davidben): This NULL check is absent in other low-level hash 'final'
        // functions and is one of the few places one can fail.
        return 0;
    }

    assert(md_len % 8 == 0);
    const size_t out_words = md_len / 8;
    for (size_t i = 0; i < out_words; i++) {
        CRYPTO_store_u64_be(out, sha->h[i]);
        out += 8;
    }

    FIPS_service_indicator_update_state();
    return 1;
}

int SHA512_Final(uint8_t out[SHA512_DIGEST_LENGTH], SHA512_CTX *sha) {
    // Ideally we would assert |sha->md_len| is |SHA512_DIGEST_LENGTH| to match
    // the size hint, but calling code often pairs |SHA384_Init| with
    // |SHA512_Final| and expects |sha->md_len| to carry the size over.
    //
    // TODO(davidben): Add an assert and fix code to match them up.
    volatile size_t md_len;
    md_len = sha->md_len;
    return sha512_final_impl(out, md_len, sha);
}

uint8_t *SHA512(const uint8_t *data, size_t len,
                uint8_t out[SHA512_DIGEST_LENGTH]) {
    __attribute__((section("secret"))) static SHA512_CTX ctx;
    SHA512_Init(&ctx);
    SHA512_Update(&ctx, data, len);
    SHA512_Final(out, &ctx);
    OPENSSL_cleanse(&ctx, sizeof(ctx));
    return out;
}

__attribute__((section("secret"))) uint8_t message[256] =
        {6, 227, 20, 129, 15, 235, 96, 155,
         217, 17, 250, 88, 254, 109, 231, 72,
         244, 238, 216, 124, 5, 24, 253, 233,
         137, 18, 160, 19, 224, 235, 184, 51,
         244, 238, 216, 124, 5, 24, 253, 233,
         120, 43, 96, 173, 68, 214, 96, 23,
         217, 17, 250, 88, 254, 109, 231, 72,
         244, 238, 216, 124, 5, 24, 253, 233,
         137, 18, 160, 19, 224, 235, 184, 51,
         60, 8, 29, 183, 248, 173, 157, 171,
         241, 190, 226, 21, 51, 41, 240, 134,
         94, 2, 99, 170, 5, 180, 244, 225,
         94, 2, 99, 170, 5, 180, 244, 225,
         120, 43, 96, 173, 68, 214, 96, 23,
         217, 17, 250, 88, 254, 109, 231, 72,
         60, 8, 29, 183, 248, 173, 157, 171};
__attribute__((section("secret"))) uint8_t out[SHA512_DIGEST_LENGTH];

int main() {
    VALGRIND_MAKE_MEM_UNDEFINED(message, sizeof(message));  // source of taint
    VALGRIND_MAKE_MEM_UNDEFINED(out, sizeof(out));  // source of taint

    volatile size_t len;
    len = sizeof(message);

    // If call SHA512 directly, too many subfunctions becomes inline.
//    SHA512(message, sizeof(message), out);

    __attribute__((section("secret"))) static SHA512_CTX ctx;

    for (int i = 0; i < 10; i++) {
        SHA512_Init(&ctx);
        SHA512_Update(&ctx, message, len);
        SHA512_Final(out, &ctx);
    }
}
