//
// Created by Shixin Song on 2023/12/22.
//
#define NDEBUG

#include <stdint.h>
#include <stddef.h>
#include <string.h>
#include <assert.h>

#include "secrecy_annotation.h"
#include "ed25519_noinline_annotated.h"
#include "curve25519_tables_annotated.h"
// #include "valgrind/memcheck.h"


static inline uint64_t CRYPTO_load_u64_be(const void *ptr) {
    SECRET_VAR uint64_t ret;
    OPENSSL_memcpy(&ret, ptr, sizeof(ret));
    return CRYPTO_bswap8(ret);
}

NOINLINE
int CRYPTO_memcmp(const void *in_a, const void *in_b, size_t len) {
    PUBLIC_VAR const uint8_t *a;
    PUBLIC_VAR const uint8_t *b;
    SECRET_VAR uint8_t x;
    a = in_a;
    b = in_b;
    x = 0;

    PUBLIC_VAR size_t i;
    for (i = 0; i < len; i++) {
        x |= a[i] ^ b[i];
    }

    return x;
}


#ifndef SHA512_ASM

#if defined(__i386) || defined(__i386__) || defined(_M_IX86)

#else

NOINLINE
static void sha512_block_data_order(uint64_t *state, const uint8_t *in,
                                    size_t num) {
    SECRET_VAR uint64_t a, b, c, d, e, f, g, h, s0, s1, T1;
    SECRET_VAR uint64_t X[16];
    PUBLIC_VAR int i;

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

NOINLINE
int SHA512_Update(SHA512_CTX *c, const void *in_data, size_t len) {
    OVERTAINT_VAR uint64_t l;
    OVERTAINT_VAR uint8_t *p;
    PUBLIC_VAR const uint8_t *data;
    p = c->p;
    data = in_data;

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
        OVERTAINT_VAR size_t n;
        n = sizeof(c->p) - c->num;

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
    OVERTAINT_VAR uint8_t *p;
    OVERTAINT_VAR size_t n;
    p = sha->p;
    n = sha->num;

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
    PUBLIC_VAR size_t out_words;
    out_words = md_len / 8;
    PUBLIC_VAR size_t i;
    for (i = 0; i < out_words; i++) {
        CRYPTO_store_u64_be(out, sha->h[i]);
        out += 8;
    }

    FIPS_service_indicator_update_state();
    return 1;
}

NOINLINE
uint8_t *SHA512(const uint8_t *data, size_t len,
                uint8_t out[SHA512_DIGEST_LENGTH]) {
    SECRET_VAR SHA512_CTX ctx;
    SHA512_Init(&ctx);
    SHA512_Update(&ctx, data, len);
    SHA512_Final(out, &ctx);
    OPENSSL_cleanse(&ctx, sizeof(ctx));
    return out;
}

static FIAT_25519_FIAT_INLINE void fiat_25519_carry(fiat_25519_tight_field_element out1, const fiat_25519_loose_field_element arg1) {
    SECRET_VAR uint64_t x1;
    SECRET_VAR uint64_t x2;
    SECRET_VAR uint64_t x3;
    SECRET_VAR uint64_t x4;
    SECRET_VAR uint64_t x5;
    SECRET_VAR uint64_t x6;
    SECRET_VAR uint64_t x7;
    SECRET_VAR uint64_t x8;
    SECRET_VAR uint64_t x9;
    SECRET_VAR uint64_t x10;
    SECRET_VAR uint64_t x11;
    SECRET_VAR uint64_t x12;
    x1 = (arg1[0]);
    x2 = ((x1 >> 51) + (arg1[1]));
    x3 = ((x2 >> 51) + (arg1[2]));
    x4 = ((x3 >> 51) + (arg1[3]));
    x5 = ((x4 >> 51) + (arg1[4]));
    x6 = ((x1 & UINT64_C(0x7ffffffffffff)) + ((x5 >> 51) * UINT8_C(0x13)));
    x7 = ((fiat_25519_uint1)(x6 >> 51) + (x2 & UINT64_C(0x7ffffffffffff)));
    x8 = (x6 & UINT64_C(0x7ffffffffffff));
    x9 = (x7 & UINT64_C(0x7ffffffffffff));
    x10 = ((fiat_25519_uint1)(x7 >> 51) + (x3 & UINT64_C(0x7ffffffffffff)));
    x11 = (x4 & UINT64_C(0x7ffffffffffff));
    x12 = (x5 & UINT64_C(0x7ffffffffffff));
    out1[0] = x8;
    out1[1] = x9;
    out1[2] = x10;
    out1[3] = x11;
    out1[4] = x12;
}

static FIAT_25519_FIAT_INLINE void fiat_25519_add(fiat_25519_loose_field_element out1, const fiat_25519_tight_field_element arg1, const fiat_25519_tight_field_element arg2) {
    SECRET_VAR uint64_t x1;
    SECRET_VAR uint64_t x2;
    SECRET_VAR uint64_t x3;
    SECRET_VAR uint64_t x4;
    SECRET_VAR uint64_t x5;
    x1 = ((arg1[0]) + (arg2[0]));
    x2 = ((arg1[1]) + (arg2[1]));
    x3 = ((arg1[2]) + (arg2[2]));
    x4 = ((arg1[3]) + (arg2[3]));
    x5 = ((arg1[4]) + (arg2[4]));
    out1[0] = x1;
    out1[1] = x2;
    out1[2] = x3;
    out1[3] = x4;
    out1[4] = x5;
}

static FIAT_25519_FIAT_INLINE void fiat_25519_sub(fiat_25519_loose_field_element out1, const fiat_25519_tight_field_element arg1, const fiat_25519_tight_field_element arg2) {
    SECRET_VAR uint64_t x1;
    SECRET_VAR uint64_t x2;
    SECRET_VAR uint64_t x3;
    SECRET_VAR uint64_t x4;
    SECRET_VAR uint64_t x5;
    x1 = ((UINT64_C(0xfffffffffffda) + (arg1[0])) - (arg2[0]));
    x2 = ((UINT64_C(0xffffffffffffe) + (arg1[1])) - (arg2[1]));
    x3 = ((UINT64_C(0xffffffffffffe) + (arg1[2])) - (arg2[2]));
    x4 = ((UINT64_C(0xffffffffffffe) + (arg1[3])) - (arg2[3]));
    x5 = ((UINT64_C(0xffffffffffffe) + (arg1[4])) - (arg2[4]));
    out1[0] = x1;
    out1[1] = x2;
    out1[2] = x3;
    out1[3] = x4;
    out1[4] = x5;
}

static FIAT_25519_FIAT_INLINE void fiat_25519_carry_mul(fiat_25519_tight_field_element out1, const fiat_25519_loose_field_element arg1, const fiat_25519_loose_field_element arg2) {
    SECRET_VAR fiat_25519_uint128 x1;
    SECRET_VAR fiat_25519_uint128 x2;
    SECRET_VAR fiat_25519_uint128 x3;
    SECRET_VAR fiat_25519_uint128 x4;
    SECRET_VAR fiat_25519_uint128 x5;
    SECRET_VAR fiat_25519_uint128 x6;
    SECRET_VAR fiat_25519_uint128 x7;
    SECRET_VAR fiat_25519_uint128 x8;
    SECRET_VAR fiat_25519_uint128 x9;
    SECRET_VAR fiat_25519_uint128 x10;
    SECRET_VAR fiat_25519_uint128 x11;
    SECRET_VAR fiat_25519_uint128 x12;
    SECRET_VAR fiat_25519_uint128 x13;
    SECRET_VAR fiat_25519_uint128 x14;
    SECRET_VAR fiat_25519_uint128 x15;
    SECRET_VAR fiat_25519_uint128 x16;
    SECRET_VAR fiat_25519_uint128 x17;
    SECRET_VAR fiat_25519_uint128 x18;
    SECRET_VAR fiat_25519_uint128 x19;
    SECRET_VAR fiat_25519_uint128 x20;
    SECRET_VAR fiat_25519_uint128 x21;
    SECRET_VAR fiat_25519_uint128 x22;
    SECRET_VAR fiat_25519_uint128 x23;
    SECRET_VAR fiat_25519_uint128 x24;
    SECRET_VAR fiat_25519_uint128 x25;
    SECRET_VAR fiat_25519_uint128 x26;
    SECRET_VAR uint64_t x27;
    SECRET_VAR uint64_t x28;
    SECRET_VAR fiat_25519_uint128 x29;
    SECRET_VAR fiat_25519_uint128 x30;
    SECRET_VAR fiat_25519_uint128 x31;
    SECRET_VAR fiat_25519_uint128 x32;
    SECRET_VAR fiat_25519_uint128 x33;
    SECRET_VAR uint64_t x34;
    SECRET_VAR uint64_t x35;
    SECRET_VAR fiat_25519_uint128 x36;
    SECRET_VAR uint64_t x37;
    SECRET_VAR uint64_t x38;
    SECRET_VAR fiat_25519_uint128 x39;
    SECRET_VAR uint64_t x40;
    SECRET_VAR uint64_t x41;
    SECRET_VAR fiat_25519_uint128 x42;
    SECRET_VAR uint64_t x43;
    SECRET_VAR uint64_t x44;
    SECRET_VAR uint64_t x45;
    SECRET_VAR uint64_t x46;
    SECRET_VAR uint64_t x47;
    SECRET_VAR uint64_t x48;
    SECRET_VAR uint64_t x49;
    SECRET_VAR fiat_25519_uint1 x50;
    SECRET_VAR uint64_t x51;
    SECRET_VAR uint64_t x52;
    x1 = ((fiat_25519_uint128)(arg1[4]) * ((arg2[4]) * UINT8_C(0x13)));
    x2 = ((fiat_25519_uint128)(arg1[4]) * ((arg2[3]) * UINT8_C(0x13)));
    x3 = ((fiat_25519_uint128)(arg1[4]) * ((arg2[2]) * UINT8_C(0x13)));
    x4 = ((fiat_25519_uint128)(arg1[4]) * ((arg2[1]) * UINT8_C(0x13)));
    x5 = ((fiat_25519_uint128)(arg1[3]) * ((arg2[4]) * UINT8_C(0x13)));
    x6 = ((fiat_25519_uint128)(arg1[3]) * ((arg2[3]) * UINT8_C(0x13)));
    x7 = ((fiat_25519_uint128)(arg1[3]) * ((arg2[2]) * UINT8_C(0x13)));
    x8 = ((fiat_25519_uint128)(arg1[2]) * ((arg2[4]) * UINT8_C(0x13)));
    x9 = ((fiat_25519_uint128)(arg1[2]) * ((arg2[3]) * UINT8_C(0x13)));
    x10 = ((fiat_25519_uint128)(arg1[1]) * ((arg2[4]) * UINT8_C(0x13)));
    x11 = ((fiat_25519_uint128)(arg1[4]) * (arg2[0]));
    x12 = ((fiat_25519_uint128)(arg1[3]) * (arg2[1]));
    x13 = ((fiat_25519_uint128)(arg1[3]) * (arg2[0]));
    x14 = ((fiat_25519_uint128)(arg1[2]) * (arg2[2]));
    x15 = ((fiat_25519_uint128)(arg1[2]) * (arg2[1]));
    x16 = ((fiat_25519_uint128)(arg1[2]) * (arg2[0]));
    x17 = ((fiat_25519_uint128)(arg1[1]) * (arg2[3]));
    x18 = ((fiat_25519_uint128)(arg1[1]) * (arg2[2]));
    x19 = ((fiat_25519_uint128)(arg1[1]) * (arg2[1]));
    x20 = ((fiat_25519_uint128)(arg1[1]) * (arg2[0]));
    x21 = ((fiat_25519_uint128)(arg1[0]) * (arg2[4]));
    x22 = ((fiat_25519_uint128)(arg1[0]) * (arg2[3]));
    x23 = ((fiat_25519_uint128)(arg1[0]) * (arg2[2]));
    x24 = ((fiat_25519_uint128)(arg1[0]) * (arg2[1]));
    x25 = ((fiat_25519_uint128)(arg1[0]) * (arg2[0]));
    x26 = (x25 + (x10 + (x9 + (x7 + x4))));
    x27 = (uint64_t)(x26 >> 51);
    x28 = (uint64_t)(x26 & UINT64_C(0x7ffffffffffff));
    x29 = (x21 + (x17 + (x14 + (x12 + x11))));
    x30 = (x22 + (x18 + (x15 + (x13 + x1))));
    x31 = (x23 + (x19 + (x16 + (x5 + x2))));
    x32 = (x24 + (x20 + (x8 + (x6 + x3))));
    x33 = (x27 + x32);
    x34 = (uint64_t)(x33 >> 51);
    x35 = (uint64_t)(x33 & UINT64_C(0x7ffffffffffff));
    x36 = (x34 + x31);
    x37 = (uint64_t)(x36 >> 51);
    x38 = (uint64_t)(x36 & UINT64_C(0x7ffffffffffff));
    x39 = (x37 + x30);
    x40 = (uint64_t)(x39 >> 51);
    x41 = (uint64_t)(x39 & UINT64_C(0x7ffffffffffff));
    x42 = (x40 + x29);
    x43 = (uint64_t)(x42 >> 51);
    x44 = (uint64_t)(x42 & UINT64_C(0x7ffffffffffff));
    x45 = (x43 * UINT8_C(0x13));
    x46 = (x28 + x45);
    x47 = (x46 >> 51);
    x48 = (x46 & UINT64_C(0x7ffffffffffff));
    x49 = (x47 + x35);
    x50 = (fiat_25519_uint1)(x49 >> 51);
    x51 = (x49 & UINT64_C(0x7ffffffffffff));
    x52 = (x50 + x38);
    out1[0] = x48;
    out1[1] = x51;
    out1[2] = x52;
    out1[3] = x41;
    out1[4] = x44;
}

static FIAT_25519_FIAT_INLINE void fiat_25519_carry_square(fiat_25519_tight_field_element out1, const fiat_25519_loose_field_element arg1) {
    SECRET_VAR uint64_t x1;
    SECRET_VAR uint64_t x2;
    SECRET_VAR uint64_t x3;
    SECRET_VAR uint64_t x4;
    SECRET_VAR uint64_t x5;
    SECRET_VAR uint64_t x6;
    SECRET_VAR uint64_t x7;
    SECRET_VAR uint64_t x8;
    SECRET_VAR fiat_25519_uint128 x9;
    SECRET_VAR fiat_25519_uint128 x10;
    SECRET_VAR fiat_25519_uint128 x11;
    SECRET_VAR fiat_25519_uint128 x12;
    SECRET_VAR fiat_25519_uint128 x13;
    SECRET_VAR fiat_25519_uint128 x14;
    SECRET_VAR fiat_25519_uint128 x15;
    SECRET_VAR fiat_25519_uint128 x16;
    SECRET_VAR fiat_25519_uint128 x17;
    SECRET_VAR fiat_25519_uint128 x18;
    SECRET_VAR fiat_25519_uint128 x19;
    SECRET_VAR fiat_25519_uint128 x20;
    SECRET_VAR fiat_25519_uint128 x21;
    SECRET_VAR fiat_25519_uint128 x22;
    SECRET_VAR fiat_25519_uint128 x23;
    SECRET_VAR fiat_25519_uint128 x24;
    SECRET_VAR uint64_t x25;
    SECRET_VAR uint64_t x26;
    SECRET_VAR fiat_25519_uint128 x27;
    SECRET_VAR fiat_25519_uint128 x28;
    SECRET_VAR fiat_25519_uint128 x29;
    SECRET_VAR fiat_25519_uint128 x30;
    SECRET_VAR fiat_25519_uint128 x31;
    SECRET_VAR uint64_t x32;
    SECRET_VAR uint64_t x33;
    SECRET_VAR fiat_25519_uint128 x34;
    SECRET_VAR uint64_t x35;
    SECRET_VAR uint64_t x36;
    SECRET_VAR fiat_25519_uint128 x37;
    SECRET_VAR uint64_t x38;
    SECRET_VAR uint64_t x39;
    SECRET_VAR fiat_25519_uint128 x40;
    SECRET_VAR uint64_t x41;
    SECRET_VAR uint64_t x42;
    SECRET_VAR uint64_t x43;
    SECRET_VAR uint64_t x44;
    SECRET_VAR uint64_t x45;
    SECRET_VAR uint64_t x46;
    SECRET_VAR uint64_t x47;
    SECRET_VAR fiat_25519_uint1 x48;
    SECRET_VAR uint64_t x49;
    SECRET_VAR uint64_t x50;
    x1 = ((arg1[4]) * UINT8_C(0x13));
    x2 = (x1 * 0x2);
    x3 = ((arg1[4]) * 0x2);
    x4 = ((arg1[3]) * UINT8_C(0x13));
    x5 = (x4 * 0x2);
    x6 = ((arg1[3]) * 0x2);
    x7 = ((arg1[2]) * 0x2);
    x8 = ((arg1[1]) * 0x2);
    x9 = ((fiat_25519_uint128)(arg1[4]) * x1);
    x10 = ((fiat_25519_uint128)(arg1[3]) * x2);
    x11 = ((fiat_25519_uint128)(arg1[3]) * x4);
    x12 = ((fiat_25519_uint128)(arg1[2]) * x2);
    x13 = ((fiat_25519_uint128)(arg1[2]) * x5);
    x14 = ((fiat_25519_uint128)(arg1[2]) * (arg1[2]));
    x15 = ((fiat_25519_uint128)(arg1[1]) * x2);
    x16 = ((fiat_25519_uint128)(arg1[1]) * x6);
    x17 = ((fiat_25519_uint128)(arg1[1]) * x7);
    x18 = ((fiat_25519_uint128)(arg1[1]) * (arg1[1]));
    x19 = ((fiat_25519_uint128)(arg1[0]) * x3);
    x20 = ((fiat_25519_uint128)(arg1[0]) * x6);
    x21 = ((fiat_25519_uint128)(arg1[0]) * x7);
    x22 = ((fiat_25519_uint128)(arg1[0]) * x8);
    x23 = ((fiat_25519_uint128)(arg1[0]) * (arg1[0]));
    x24 = (x23 + (x15 + x13));
    x25 = (uint64_t)(x24 >> 51);
    x26 = (uint64_t)(x24 & UINT64_C(0x7ffffffffffff));
    x27 = (x19 + (x16 + x14));
    x28 = (x20 + (x17 + x9));
    x29 = (x21 + (x18 + x10));
    x30 = (x22 + (x12 + x11));
    x31 = (x25 + x30);
    x32 = (uint64_t)(x31 >> 51);
    x33 = (uint64_t)(x31 & UINT64_C(0x7ffffffffffff));
    x34 = (x32 + x29);
    x35 = (uint64_t)(x34 >> 51);
    x36 = (uint64_t)(x34 & UINT64_C(0x7ffffffffffff));
    x37 = (x35 + x28);
    x38 = (uint64_t)(x37 >> 51);
    x39 = (uint64_t)(x37 & UINT64_C(0x7ffffffffffff));
    x40 = (x38 + x27);
    x41 = (uint64_t)(x40 >> 51);
    x42 = (uint64_t)(x40 & UINT64_C(0x7ffffffffffff));
    x43 = (x41 * UINT8_C(0x13));
    x44 = (x26 + x43);
    x45 = (x44 >> 51);
    x46 = (x44 & UINT64_C(0x7ffffffffffff));
    x47 = (x45 + x33);
    x48 = (fiat_25519_uint1)(x47 >> 51);
    x49 = (x47 & UINT64_C(0x7ffffffffffff));
    x50 = (x48 + x36);
    out1[0] = x46;
    out1[1] = x49;
    out1[2] = x50;
    out1[3] = x39;
    out1[4] = x42;
}

static FIAT_25519_FIAT_INLINE void fiat_25519_subborrowx_u51(uint64_t* out1, fiat_25519_uint1* out2, fiat_25519_uint1 arg1, uint64_t arg2, uint64_t arg3) {
    SECRET_VAR int64_t x1;
    SECRET_VAR fiat_25519_int1 x2;
    SECRET_VAR uint64_t x3;
    x1 = ((int64_t)(arg2 - (int64_t)arg1) - (int64_t)arg3);
    x2 = (fiat_25519_int1)(x1 >> 51);
    x3 = (x1 & UINT64_C(0x7ffffffffffff));
    *out1 = x3;
    *out2 = (fiat_25519_uint1)(0x0 - x2);
}

static __inline__ uint64_t fiat_25519_value_barrier_u64(uint64_t a) {
    __asm__("" : "+r"(a) : /* no inputs */);
    return a;
}

static FIAT_25519_FIAT_INLINE void fiat_25519_cmovznz_u64(uint64_t* out1, fiat_25519_uint1 arg1, uint64_t arg2, uint64_t arg3) {
    SECRET_VAR fiat_25519_uint1 x1;
    SECRET_VAR uint64_t x2;
    SECRET_VAR uint64_t x3;
    x1 = (!(!arg1));
    x2 = ((fiat_25519_int1)(0x0 - x1) & UINT64_C(0xffffffffffffffff));
    x3 = ((fiat_25519_value_barrier_u64(x2) & arg3) | (fiat_25519_value_barrier_u64((~x2)) & arg2));
    *out1 = x3;
}

static FIAT_25519_FIAT_INLINE void fiat_25519_addcarryx_u51(uint64_t* out1, fiat_25519_uint1* out2, fiat_25519_uint1 arg1, uint64_t arg2, uint64_t arg3) {
    SECRET_VAR uint64_t x1;
    SECRET_VAR uint64_t x2;
    SECRET_VAR fiat_25519_uint1 x3;
    x1 = ((arg1 + arg2) + arg3);
    x2 = (x1 & UINT64_C(0x7ffffffffffff));
    x3 = (fiat_25519_uint1)(x1 >> 51);
    *out1 = x2;
    *out2 = x3;
}

static FIAT_25519_FIAT_INLINE void fiat_25519_selectznz(uint64_t out1[5], fiat_25519_uint1 arg1, const uint64_t arg2[5], const uint64_t arg3[5]) {
    SECRET_VAR uint64_t x1;
    SECRET_VAR uint64_t x2;
    SECRET_VAR uint64_t x3;
    SECRET_VAR uint64_t x4;
    SECRET_VAR uint64_t x5;
    fiat_25519_cmovznz_u64(&x1, arg1, (arg2[0]), (arg3[0]));
    fiat_25519_cmovznz_u64(&x2, arg1, (arg2[1]), (arg3[1]));
    fiat_25519_cmovznz_u64(&x3, arg1, (arg2[2]), (arg3[2]));
    fiat_25519_cmovznz_u64(&x4, arg1, (arg2[3]), (arg3[3]));
    fiat_25519_cmovznz_u64(&x5, arg1, (arg2[4]), (arg3[4]));
    out1[0] = x1;
    out1[1] = x2;
    out1[2] = x3;
    out1[3] = x4;
    out1[4] = x5;
}

static FIAT_25519_FIAT_INLINE void fiat_25519_to_bytes(uint8_t out1[32], const fiat_25519_tight_field_element arg1) {
    SECRET_VAR uint64_t x1;
    SECRET_VAR fiat_25519_uint1 x2;
    SECRET_VAR uint64_t x3;
    SECRET_VAR fiat_25519_uint1 x4;
    SECRET_VAR uint64_t x5;
    SECRET_VAR fiat_25519_uint1 x6;
    SECRET_VAR uint64_t x7;
    SECRET_VAR fiat_25519_uint1 x8;
    SECRET_VAR uint64_t x9;
    SECRET_VAR fiat_25519_uint1 x10;
    SECRET_VAR uint64_t x11;
    SECRET_VAR uint64_t x12;
    SECRET_VAR fiat_25519_uint1 x13;
    SECRET_VAR uint64_t x14;
    SECRET_VAR fiat_25519_uint1 x15;
    SECRET_VAR uint64_t x16;
    SECRET_VAR fiat_25519_uint1 x17;
    SECRET_VAR uint64_t x18;
    SECRET_VAR fiat_25519_uint1 x19;
    SECRET_VAR uint64_t x20;
    SECRET_VAR fiat_25519_uint1 x21;
    SECRET_VAR uint64_t x22;
    SECRET_VAR uint64_t x23;
    SECRET_VAR uint64_t x24;
    SECRET_VAR uint64_t x25;
    SECRET_VAR uint8_t x26;
    SECRET_VAR uint64_t x27;
    SECRET_VAR uint8_t x28;
    SECRET_VAR uint64_t x29;
    SECRET_VAR uint8_t x30;
    SECRET_VAR uint64_t x31;
    SECRET_VAR uint8_t x32;
    SECRET_VAR uint64_t x33;
    SECRET_VAR uint8_t x34;
    SECRET_VAR uint64_t x35;
    SECRET_VAR uint8_t x36;
    SECRET_VAR uint8_t x37;
    SECRET_VAR uint64_t x38;
    SECRET_VAR uint8_t x39;
    SECRET_VAR uint64_t x40;
    SECRET_VAR uint8_t x41;
    SECRET_VAR uint64_t x42;
    SECRET_VAR uint8_t x43;
    SECRET_VAR uint64_t x44;
    SECRET_VAR uint8_t x45;
    SECRET_VAR uint64_t x46;
    SECRET_VAR uint8_t x47;
    SECRET_VAR uint64_t x48;
    SECRET_VAR uint8_t x49;
    SECRET_VAR uint8_t x50;
    SECRET_VAR uint64_t x51;
    SECRET_VAR uint8_t x52;
    SECRET_VAR uint64_t x53;
    SECRET_VAR uint8_t x54;
    SECRET_VAR uint64_t x55;
    SECRET_VAR uint8_t x56;
    SECRET_VAR uint64_t x57;
    SECRET_VAR uint8_t x58;
    SECRET_VAR uint64_t x59;
    SECRET_VAR uint8_t x60;
    SECRET_VAR uint64_t x61;
    SECRET_VAR uint8_t x62;
    SECRET_VAR uint64_t x63;
    SECRET_VAR uint8_t x64;
    SECRET_VAR fiat_25519_uint1 x65;
    SECRET_VAR uint64_t x66;
    SECRET_VAR uint8_t x67;
    SECRET_VAR uint64_t x68;
    SECRET_VAR uint8_t x69;
    SECRET_VAR uint64_t x70;
    SECRET_VAR uint8_t x71;
    SECRET_VAR uint64_t x72;
    SECRET_VAR uint8_t x73;
    SECRET_VAR uint64_t x74;
    SECRET_VAR uint8_t x75;
    SECRET_VAR uint64_t x76;
    SECRET_VAR uint8_t x77;
    SECRET_VAR uint8_t x78;
    SECRET_VAR uint64_t x79;
    SECRET_VAR uint8_t x80;
    SECRET_VAR uint64_t x81;
    SECRET_VAR uint8_t x82;
    SECRET_VAR uint64_t x83;
    SECRET_VAR uint8_t x84;
    SECRET_VAR uint64_t x85;
    SECRET_VAR uint8_t x86;
    SECRET_VAR uint64_t x87;
    SECRET_VAR uint8_t x88;
    SECRET_VAR uint64_t x89;
    SECRET_VAR uint8_t x90;
    SECRET_VAR uint8_t x91;
    fiat_25519_subborrowx_u51(&x1, &x2, 0x0, (arg1[0]), UINT64_C(0x7ffffffffffed));
    fiat_25519_subborrowx_u51(&x3, &x4, x2, (arg1[1]), UINT64_C(0x7ffffffffffff));
    fiat_25519_subborrowx_u51(&x5, &x6, x4, (arg1[2]), UINT64_C(0x7ffffffffffff));
    fiat_25519_subborrowx_u51(&x7, &x8, x6, (arg1[3]), UINT64_C(0x7ffffffffffff));
    fiat_25519_subborrowx_u51(&x9, &x10, x8, (arg1[4]), UINT64_C(0x7ffffffffffff));
    fiat_25519_cmovznz_u64(&x11, x10, 0x0, UINT64_C(0xffffffffffffffff));
    fiat_25519_addcarryx_u51(&x12, &x13, 0x0, x1, (x11 & UINT64_C(0x7ffffffffffed)));
    fiat_25519_addcarryx_u51(&x14, &x15, x13, x3, (x11 & UINT64_C(0x7ffffffffffff)));
    fiat_25519_addcarryx_u51(&x16, &x17, x15, x5, (x11 & UINT64_C(0x7ffffffffffff)));
    fiat_25519_addcarryx_u51(&x18, &x19, x17, x7, (x11 & UINT64_C(0x7ffffffffffff)));
    fiat_25519_addcarryx_u51(&x20, &x21, x19, x9, (x11 & UINT64_C(0x7ffffffffffff)));
    x22 = (x20 << 4);
    x23 = (x18 * (uint64_t)0x2);
    x24 = (x16 << 6);
    x25 = (x14 << 3);
    x26 = (uint8_t)(x12 & UINT8_C(0xff));
    x27 = (x12 >> 8);
    x28 = (uint8_t)(x27 & UINT8_C(0xff));
    x29 = (x27 >> 8);
    x30 = (uint8_t)(x29 & UINT8_C(0xff));
    x31 = (x29 >> 8);
    x32 = (uint8_t)(x31 & UINT8_C(0xff));
    x33 = (x31 >> 8);
    x34 = (uint8_t)(x33 & UINT8_C(0xff));
    x35 = (x33 >> 8);
    x36 = (uint8_t)(x35 & UINT8_C(0xff));
    x37 = (uint8_t)(x35 >> 8);
    x38 = (x25 + (uint64_t)x37);
    x39 = (uint8_t)(x38 & UINT8_C(0xff));
    x40 = (x38 >> 8);
    x41 = (uint8_t)(x40 & UINT8_C(0xff));
    x42 = (x40 >> 8);
    x43 = (uint8_t)(x42 & UINT8_C(0xff));
    x44 = (x42 >> 8);
    x45 = (uint8_t)(x44 & UINT8_C(0xff));
    x46 = (x44 >> 8);
    x47 = (uint8_t)(x46 & UINT8_C(0xff));
    x48 = (x46 >> 8);
    x49 = (uint8_t)(x48 & UINT8_C(0xff));
    x50 = (uint8_t)(x48 >> 8);
    x51 = (x24 + (uint64_t)x50);
    x52 = (uint8_t)(x51 & UINT8_C(0xff));
    x53 = (x51 >> 8);
    x54 = (uint8_t)(x53 & UINT8_C(0xff));
    x55 = (x53 >> 8);
    x56 = (uint8_t)(x55 & UINT8_C(0xff));
    x57 = (x55 >> 8);
    x58 = (uint8_t)(x57 & UINT8_C(0xff));
    x59 = (x57 >> 8);
    x60 = (uint8_t)(x59 & UINT8_C(0xff));
    x61 = (x59 >> 8);
    x62 = (uint8_t)(x61 & UINT8_C(0xff));
    x63 = (x61 >> 8);
    x64 = (uint8_t)(x63 & UINT8_C(0xff));
    x65 = (fiat_25519_uint1)(x63 >> 8);
    x66 = (x23 + (uint64_t)x65);
    x67 = (uint8_t)(x66 & UINT8_C(0xff));
    x68 = (x66 >> 8);
    x69 = (uint8_t)(x68 & UINT8_C(0xff));
    x70 = (x68 >> 8);
    x71 = (uint8_t)(x70 & UINT8_C(0xff));
    x72 = (x70 >> 8);
    x73 = (uint8_t)(x72 & UINT8_C(0xff));
    x74 = (x72 >> 8);
    x75 = (uint8_t)(x74 & UINT8_C(0xff));
    x76 = (x74 >> 8);
    x77 = (uint8_t)(x76 & UINT8_C(0xff));
    x78 = (uint8_t)(x76 >> 8);
    x79 = (x22 + (uint64_t)x78);
    x80 = (uint8_t)(x79 & UINT8_C(0xff));
    x81 = (x79 >> 8);
    x82 = (uint8_t)(x81 & UINT8_C(0xff));
    x83 = (x81 >> 8);
    x84 = (uint8_t)(x83 & UINT8_C(0xff));
    x85 = (x83 >> 8);
    x86 = (uint8_t)(x85 & UINT8_C(0xff));
    x87 = (x85 >> 8);
    x88 = (uint8_t)(x87 & UINT8_C(0xff));
    x89 = (x87 >> 8);
    x90 = (uint8_t)(x89 & UINT8_C(0xff));
    x91 = (uint8_t)(x89 >> 8);
    out1[0] = x26;
    out1[1] = x28;
    out1[2] = x30;
    out1[3] = x32;
    out1[4] = x34;
    out1[5] = x36;
    out1[6] = x39;
    out1[7] = x41;
    out1[8] = x43;
    out1[9] = x45;
    out1[10] = x47;
    out1[11] = x49;
    out1[12] = x52;
    out1[13] = x54;
    out1[14] = x56;
    out1[15] = x58;
    out1[16] = x60;
    out1[17] = x62;
    out1[18] = x64;
    out1[19] = x67;
    out1[20] = x69;
    out1[21] = x71;
    out1[22] = x73;
    out1[23] = x75;
    out1[24] = x77;
    out1[25] = x80;
    out1[26] = x82;
    out1[27] = x84;
    out1[28] = x86;
    out1[29] = x88;
    out1[30] = x90;
    out1[31] = x91;
}

static FIAT_25519_FIAT_INLINE void fiat_25519_from_bytes(fiat_25519_tight_field_element out1, const uint8_t arg1[32]) {
    SECRET_VAR uint64_t x1;
    SECRET_VAR uint64_t x2;
    SECRET_VAR uint64_t x3;
    SECRET_VAR uint64_t x4;
    SECRET_VAR uint64_t x5;
    SECRET_VAR uint64_t x6;
    SECRET_VAR uint64_t x7;
    SECRET_VAR uint64_t x8;
    SECRET_VAR uint64_t x9;
    SECRET_VAR uint64_t x10;
    SECRET_VAR uint64_t x11;
    SECRET_VAR uint64_t x12;
    SECRET_VAR uint64_t x13;
    SECRET_VAR uint64_t x14;
    SECRET_VAR uint64_t x15;
    SECRET_VAR uint64_t x16;
    SECRET_VAR uint64_t x17;
    SECRET_VAR uint64_t x18;
    SECRET_VAR uint64_t x19;
    SECRET_VAR uint64_t x20;
    SECRET_VAR uint64_t x21;
    SECRET_VAR uint64_t x22;
    SECRET_VAR uint64_t x23;
    SECRET_VAR uint64_t x24;
    SECRET_VAR uint64_t x25;
    SECRET_VAR uint64_t x26;
    SECRET_VAR uint64_t x27;
    SECRET_VAR uint64_t x28;
    SECRET_VAR uint64_t x29;
    SECRET_VAR uint64_t x30;
    SECRET_VAR uint64_t x31;
    SECRET_VAR uint8_t x32;
    SECRET_VAR uint64_t x33;
    SECRET_VAR uint64_t x34;
    SECRET_VAR uint64_t x35;
    SECRET_VAR uint64_t x36;
    SECRET_VAR uint64_t x37;
    SECRET_VAR uint64_t x38;
    SECRET_VAR uint64_t x39;
    SECRET_VAR uint8_t x40;
    SECRET_VAR uint64_t x41;
    SECRET_VAR uint64_t x42;
    SECRET_VAR uint64_t x43;
    SECRET_VAR uint64_t x44;
    SECRET_VAR uint64_t x45;
    SECRET_VAR uint64_t x46;
    SECRET_VAR uint64_t x47;
    SECRET_VAR uint8_t x48;
    SECRET_VAR uint64_t x49;
    SECRET_VAR uint64_t x50;
    SECRET_VAR uint64_t x51;
    SECRET_VAR uint64_t x52;
    SECRET_VAR uint64_t x53;
    SECRET_VAR uint64_t x54;
    SECRET_VAR uint64_t x55;
    SECRET_VAR uint64_t x56;
    SECRET_VAR uint8_t x57;
    SECRET_VAR uint64_t x58;
    SECRET_VAR uint64_t x59;
    SECRET_VAR uint64_t x60;
    SECRET_VAR uint64_t x61;
    SECRET_VAR uint64_t x62;
    SECRET_VAR uint64_t x63;
    SECRET_VAR uint64_t x64;
    SECRET_VAR uint8_t x65;
    SECRET_VAR uint64_t x66;
    SECRET_VAR uint64_t x67;
    SECRET_VAR uint64_t x68;
    SECRET_VAR uint64_t x69;
    SECRET_VAR uint64_t x70;
    SECRET_VAR uint64_t x71;
    x1 = ((uint64_t)(arg1[31]) << 44);
    x2 = ((uint64_t)(arg1[30]) << 36);
    x3 = ((uint64_t)(arg1[29]) << 28);
    x4 = ((uint64_t)(arg1[28]) << 20);
    x5 = ((uint64_t)(arg1[27]) << 12);
    x6 = ((uint64_t)(arg1[26]) << 4);
    x7 = ((uint64_t)(arg1[25]) << 47);
    x8 = ((uint64_t)(arg1[24]) << 39);
    x9 = ((uint64_t)(arg1[23]) << 31);
    x10 = ((uint64_t)(arg1[22]) << 23);
    x11 = ((uint64_t)(arg1[21]) << 15);
    x12 = ((uint64_t)(arg1[20]) << 7);
    x13 = ((uint64_t)(arg1[19]) << 50);
    x14 = ((uint64_t)(arg1[18]) << 42);
    x15 = ((uint64_t)(arg1[17]) << 34);
    x16 = ((uint64_t)(arg1[16]) << 26);
    x17 = ((uint64_t)(arg1[15]) << 18);
    x18 = ((uint64_t)(arg1[14]) << 10);
    x19 = ((uint64_t)(arg1[13]) << 2);
    x20 = ((uint64_t)(arg1[12]) << 45);
    x21 = ((uint64_t)(arg1[11]) << 37);
    x22 = ((uint64_t)(arg1[10]) << 29);
    x23 = ((uint64_t)(arg1[9]) << 21);
    x24 = ((uint64_t)(arg1[8]) << 13);
    x25 = ((uint64_t)(arg1[7]) << 5);
    x26 = ((uint64_t)(arg1[6]) << 48);
    x27 = ((uint64_t)(arg1[5]) << 40);
    x28 = ((uint64_t)(arg1[4]) << 32);
    x29 = ((uint64_t)(arg1[3]) << 24);
    x30 = ((uint64_t)(arg1[2]) << 16);
    x31 = ((uint64_t)(arg1[1]) << 8);
    x32 = (arg1[0]);
    x33 = (x31 + (uint64_t)x32);
    x34 = (x30 + x33);
    x35 = (x29 + x34);
    x36 = (x28 + x35);
    x37 = (x27 + x36);
    x38 = (x26 + x37);
    x39 = (x38 & UINT64_C(0x7ffffffffffff));
    x40 = (uint8_t)(x38 >> 51);
    x41 = (x25 + (uint64_t)x40);
    x42 = (x24 + x41);
    x43 = (x23 + x42);
    x44 = (x22 + x43);
    x45 = (x21 + x44);
    x46 = (x20 + x45);
    x47 = (x46 & UINT64_C(0x7ffffffffffff));
    x48 = (uint8_t)(x46 >> 51);
    x49 = (x19 + (uint64_t)x48);
    x50 = (x18 + x49);
    x51 = (x17 + x50);
    x52 = (x16 + x51);
    x53 = (x15 + x52);
    x54 = (x14 + x53);
    x55 = (x13 + x54);
    x56 = (x55 & UINT64_C(0x7ffffffffffff));
    x57 = (uint8_t)(x55 >> 51);
    x58 = (x12 + (uint64_t)x57);
    x59 = (x11 + x58);
    x60 = (x10 + x59);
    x61 = (x9 + x60);
    x62 = (x8 + x61);
    x63 = (x7 + x62);
    x64 = (x63 & UINT64_C(0x7ffffffffffff));
    x65 = (uint8_t)(x63 >> 51);
    x66 = (x6 + (uint64_t)x65);
    x67 = (x5 + x66);
    x68 = (x4 + x67);
    x69 = (x3 + x68);
    x70 = (x2 + x69);
    x71 = (x1 + x70);
    out1[0] = x39;
    out1[1] = x47;
    out1[2] = x56;
    out1[3] = x64;
    out1[4] = x71;
}

static FIAT_25519_FIAT_INLINE void fiat_25519_opp(fiat_25519_loose_field_element out1, const fiat_25519_tight_field_element arg1) {
    SECRET_VAR uint64_t x1;
    SECRET_VAR uint64_t x2;
    SECRET_VAR uint64_t x3;
    SECRET_VAR uint64_t x4;
    SECRET_VAR uint64_t x5;
    x1 = (UINT64_C(0xfffffffffffda) - (arg1[0]));
    x2 = (UINT64_C(0xffffffffffffe) - (arg1[1]));
    x3 = (UINT64_C(0xffffffffffffe) - (arg1[2]));
    x4 = (UINT64_C(0xffffffffffffe) - (arg1[3]));
    x5 = (UINT64_C(0xffffffffffffe) - (arg1[4]));
    out1[0] = x1;
    out1[1] = x2;
    out1[2] = x3;
    out1[3] = x4;
    out1[4] = x5;
}

static FIAT_25519_FIAT_INLINE void fiat_25519_carry_scmul_121666(fiat_25519_tight_field_element out1, const fiat_25519_loose_field_element arg1) {
    SECRET_VAR fiat_25519_uint128 x1;
    SECRET_VAR fiat_25519_uint128 x2;
    SECRET_VAR fiat_25519_uint128 x3;
    SECRET_VAR fiat_25519_uint128 x4;
    SECRET_VAR fiat_25519_uint128 x5;
    SECRET_VAR uint64_t x6;
    SECRET_VAR uint64_t x7;
    SECRET_VAR fiat_25519_uint128 x8;
    SECRET_VAR uint64_t x9;
    SECRET_VAR uint64_t x10;
    SECRET_VAR fiat_25519_uint128 x11;
    SECRET_VAR uint64_t x12;
    SECRET_VAR uint64_t x13;
    SECRET_VAR fiat_25519_uint128 x14;
    SECRET_VAR uint64_t x15;
    SECRET_VAR uint64_t x16;
    SECRET_VAR fiat_25519_uint128 x17;
    SECRET_VAR uint64_t x18;
    SECRET_VAR uint64_t x19;
    SECRET_VAR uint64_t x20;
    SECRET_VAR uint64_t x21;
    SECRET_VAR fiat_25519_uint1 x22;
    SECRET_VAR uint64_t x23;
    SECRET_VAR uint64_t x24;
    SECRET_VAR fiat_25519_uint1 x25;
    SECRET_VAR uint64_t x26;
    SECRET_VAR uint64_t x27;
    x1 = ((fiat_25519_uint128)UINT32_C(0x1db42) * (arg1[4]));
    x2 = ((fiat_25519_uint128)UINT32_C(0x1db42) * (arg1[3]));
    x3 = ((fiat_25519_uint128)UINT32_C(0x1db42) * (arg1[2]));
    x4 = ((fiat_25519_uint128)UINT32_C(0x1db42) * (arg1[1]));
    x5 = ((fiat_25519_uint128)UINT32_C(0x1db42) * (arg1[0]));
    x6 = (uint64_t)(x5 >> 51);
    x7 = (uint64_t)(x5 & UINT64_C(0x7ffffffffffff));
    x8 = (x6 + x4);
    x9 = (uint64_t)(x8 >> 51);
    x10 = (uint64_t)(x8 & UINT64_C(0x7ffffffffffff));
    x11 = (x9 + x3);
    x12 = (uint64_t)(x11 >> 51);
    x13 = (uint64_t)(x11 & UINT64_C(0x7ffffffffffff));
    x14 = (x12 + x2);
    x15 = (uint64_t)(x14 >> 51);
    x16 = (uint64_t)(x14 & UINT64_C(0x7ffffffffffff));
    x17 = (x15 + x1);
    x18 = (uint64_t)(x17 >> 51);
    x19 = (uint64_t)(x17 & UINT64_C(0x7ffffffffffff));
    x20 = (x18 * UINT8_C(0x13));
    x21 = (x7 + x20);
    x22 = (fiat_25519_uint1)(x21 >> 51);
    x23 = (x21 & UINT64_C(0x7ffffffffffff));
    x24 = (x22 + x10);
    x25 = (fiat_25519_uint1)(x24 >> 51);
    x26 = (x24 & UINT64_C(0x7ffffffffffff));
    x27 = (x25 + x13);
    out1[0] = x23;
    out1[1] = x26;
    out1[2] = x27;
    out1[3] = x16;
    out1[4] = x19;
}

static uint64_t load_3(const uint8_t *in) {
    SECRET_VAR uint64_t result;
    result = (uint64_t)in[0];
    result |= ((uint64_t)in[1]) << 8;
    result |= ((uint64_t)in[2]) << 16;
    return result;
}

static uint64_t load_4(const uint8_t *in) {
    SECRET_VAR uint64_t result;
    result = (uint64_t)in[0];
    result |= ((uint64_t)in[1]) << 8;
    result |= ((uint64_t)in[2]) << 16;
    result |= ((uint64_t)in[3]) << 24;
    return result;
}

static void fe_frombytes(fe *h, const uint8_t s[32]) {
    SECRET_VAR uint8_t s_copy[32];
    OPENSSL_memcpy(s_copy, s, 32);
    s_copy[31] &= 0x7f;
    fe_frombytes_strict(h, s_copy);
}

// Replace (f,g) with (g,f) if b == 1;
// replace (f,g) with (f,g) if b == 0.
//
// Preconditions: b in {0,1}.
static void fe_cswap(fe *f, fe *g, fe_limb_t b) {
    b = 0-b;
    PUBLIC_VAR unsigned i;
    for (i = 0; i < FE_NUM_LIMBS; i++) {
        SECRET_VAR fe_limb_t x;
        x = f->v[i] ^ g->v[i];
        x &= b;
        f->v[i] ^= x;
        g->v[i] ^= x;
    }
}

// Replace (f,g) with (g,g) if b == 1;
// replace (f,g) with (f,g) if b == 0.
//
// Preconditions: b in {0,1}.
static void fe_cmov(fe_loose *f, const fe_loose *g, fe_limb_t b) {
    // Silence an unused function warning. |fiat_25519_selectznz| isn't quite the
    // calling convention the rest of this code wants, so implement it by hand.
    //
    // TODO(davidben): Switch to fiat's calling convention, or ask fiat to emit a
    // different one.
    (void)fiat_25519_selectznz;

    b = 0-b;
    PUBLIC_VAR unsigned i;
    for (i = 0; i < FE_NUM_LIMBS; i++) {
        SECRET_VAR fe_limb_t x;
        x = f->v[i] ^ g->v[i];
        x &= b;
        f->v[i] ^= x;
    }
}

static void fe_loose_invert(fe *out, const fe_loose *z) {
    SECRET_VAR fe t0;
    SECRET_VAR fe t1;
    SECRET_VAR fe t2;
    SECRET_VAR fe t3;
    PUBLIC_VAR int i;

    fe_sq_tl(&t0, z);
    fe_sq_tt(&t1, &t0);
    for (i = 1; i < 2; ++i) {
        fe_sq_tt(&t1, &t1);
    }
    fe_mul_tlt(&t1, z, &t1);
    fe_mul_ttt(&t0, &t0, &t1);
    fe_sq_tt(&t2, &t0);
    fe_mul_ttt(&t1, &t1, &t2);
    fe_sq_tt(&t2, &t1);
    for (i = 1; i < 5; ++i) {
        fe_sq_tt(&t2, &t2);
    }
    fe_mul_ttt(&t1, &t2, &t1);
    fe_sq_tt(&t2, &t1);
    for (i = 1; i < 10; ++i) {
        fe_sq_tt(&t2, &t2);
    }
    fe_mul_ttt(&t2, &t2, &t1);
    fe_sq_tt(&t3, &t2);
    for (i = 1; i < 20; ++i) {
        fe_sq_tt(&t3, &t3);
    }
    fe_mul_ttt(&t2, &t3, &t2);
    fe_sq_tt(&t2, &t2);
    for (i = 1; i < 10; ++i) {
        fe_sq_tt(&t2, &t2);
    }
    fe_mul_ttt(&t1, &t2, &t1);
    fe_sq_tt(&t2, &t1);
    for (i = 1; i < 50; ++i) {
        fe_sq_tt(&t2, &t2);
    }
    fe_mul_ttt(&t2, &t2, &t1);
    fe_sq_tt(&t3, &t2);
    for (i = 1; i < 100; ++i) {
        fe_sq_tt(&t3, &t3);
    }
    fe_mul_ttt(&t2, &t3, &t2);
    fe_sq_tt(&t2, &t2);
    for (i = 1; i < 50; ++i) {
        fe_sq_tt(&t2, &t2);
    }
    fe_mul_ttt(&t1, &t2, &t1);
    fe_sq_tt(&t1, &t1);
    for (i = 1; i < 5; ++i) {
        fe_sq_tt(&t1, &t1);
    }
    fe_mul_ttt(out, &t1, &t0);
}

static void fe_invert(fe *out, const fe *z) {
    SECRET_VAR fe_loose l;
    fe_copy_lt(&l, z);
    fe_loose_invert(out, &l);
}

// return 0 if f == 0
// return 1 if f != 0
static int fe_isnonzero(const fe_loose *f) {
    SECRET_VAR fe tight;
    fe_carry(&tight, f);
    SECRET_VAR uint8_t s[32];
    fe_tobytes(s, &tight);

    PUBLIC_VAR uint8_t zero[32] = {0};
    return CRYPTO_memcmp(s, zero, sizeof(zero)) != 0;
}

// return 1 if f is in {1,3,5,...,q-2}
// return 0 if f is in {0,2,4,...,q-1}
static int fe_isnegative(const fe *f) {
    SECRET_VAR uint8_t s[32];
    fe_tobytes(s, f);
    return s[0] & 1;
}

static void fe_sq2_tt(fe *h, const fe *f) {
    // h = f^2
    fe_sq_tt(h, f);

    // h = h + h
    SECRET_VAR fe_loose tmp;
    fe_add(&tmp, h, h);
    fe_carry(h, &tmp);
}

static void fe_pow22523(fe *out, const fe *z) {
    SECRET_VAR fe t0;
    SECRET_VAR fe t1;
    SECRET_VAR fe t2;
    PUBLIC_VAR int i;

    fe_sq_tt(&t0, z);
    fe_sq_tt(&t1, &t0);
    for (i = 1; i < 2; ++i) {
        fe_sq_tt(&t1, &t1);
    }
    fe_mul_ttt(&t1, z, &t1);
    fe_mul_ttt(&t0, &t0, &t1);
    fe_sq_tt(&t0, &t0);
    fe_mul_ttt(&t0, &t1, &t0);
    fe_sq_tt(&t1, &t0);
    for (i = 1; i < 5; ++i) {
        fe_sq_tt(&t1, &t1);
    }
    fe_mul_ttt(&t0, &t1, &t0);
    fe_sq_tt(&t1, &t0);
    for (i = 1; i < 10; ++i) {
        fe_sq_tt(&t1, &t1);
    }
    fe_mul_ttt(&t1, &t1, &t0);
    fe_sq_tt(&t2, &t1);
    for (i = 1; i < 20; ++i) {
        fe_sq_tt(&t2, &t2);
    }
    fe_mul_ttt(&t1, &t2, &t1);
    fe_sq_tt(&t1, &t1);
    for (i = 1; i < 10; ++i) {
        fe_sq_tt(&t1, &t1);
    }
    fe_mul_ttt(&t0, &t1, &t0);
    fe_sq_tt(&t1, &t0);
    for (i = 1; i < 50; ++i) {
        fe_sq_tt(&t1, &t1);
    }
    fe_mul_ttt(&t1, &t1, &t0);
    fe_sq_tt(&t2, &t1);
    for (i = 1; i < 100; ++i) {
        fe_sq_tt(&t2, &t2);
    }
    fe_mul_ttt(&t1, &t2, &t1);
    fe_sq_tt(&t1, &t1);
    for (i = 1; i < 50; ++i) {
        fe_sq_tt(&t1, &t1);
    }
    fe_mul_ttt(&t0, &t1, &t0);
    fe_sq_tt(&t0, &t0);
    for (i = 1; i < 2; ++i) {
        fe_sq_tt(&t0, &t0);
    }
    fe_mul_ttt(out, &t0, z);
}

NOINLINE
static void ge_madd(ge_p1p1 *r, const ge_p3 *p, const ge_precomp *q) {
    SECRET_VAR fe trY, trZ, trT;

    fe_add(&r->X, &p->Y, &p->X);
    fe_sub(&r->Y, &p->Y, &p->X);
    fe_mul_tll(&trZ, &r->X, &q->yplusx);
    fe_mul_tll(&trY, &r->Y, &q->yminusx);
    fe_mul_tlt(&trT, &q->xy2d, &p->T);
    fe_add(&r->T, &p->Z, &p->Z);
    fe_sub(&r->X, &trZ, &trY);
    fe_add(&r->Y, &trZ, &trY);
    fe_carry(&trZ, &r->T);
    fe_add(&r->Z, &trZ, &trT);
    fe_sub(&r->T, &trZ, &trT);
}

NOINLINE
static void ge_p2_dbl(ge_p1p1 *r, const ge_p2 *p) {
    SECRET_VAR fe trX, trZ, trT;
    SECRET_VAR fe t0;

    fe_sq_tt(&trX, &p->X);
    fe_sq_tt(&trZ, &p->Y);
    fe_sq2_tt(&trT, &p->Z);
    fe_add(&r->Y, &p->X, &p->Y);
    fe_sq_tl(&t0, &r->Y);

    fe_add(&r->Y, &trZ, &trX);
    fe_sub(&r->Z, &trZ, &trX);
    fe_carry(&trZ, &r->Y);
    fe_sub(&r->X, &t0, &trZ);
    fe_carry(&trZ, &r->Z);
    fe_sub(&r->T, &trT, &trZ);
}

static void ge_p3_dbl(ge_p1p1 *r, const ge_p3 *p) {
    SECRET_VAR ge_p2 q;
    ge_p3_to_p2(&q, p);
    ge_p2_dbl(r, &q);
}

NOINLINE
static void ge_p3_tobytes(uint8_t s[32], const ge_p3 *h) {
    SECRET_VAR fe recip;
    SECRET_VAR fe x;
    SECRET_VAR fe y;

    fe_invert(&recip, &h->Z);
    fe_mul_ttt(&x, &h->X, &recip);
    fe_mul_ttt(&y, &h->Y, &recip);
    fe_tobytes(s, &y);
    s[31] ^= fe_isnegative(&x) << 7;
}

NOINLINE
void x25519_sc_reduce(uint8_t s[64]) {
    SECRET_VAR int64_t s0;
    SECRET_VAR int64_t s1;
    SECRET_VAR int64_t s2;
    SECRET_VAR int64_t s3;
    SECRET_VAR int64_t s4;
    SECRET_VAR int64_t s5;
    SECRET_VAR int64_t s6;
    SECRET_VAR int64_t s7;
    SECRET_VAR int64_t s8;
    SECRET_VAR int64_t s9;
    SECRET_VAR int64_t s10;
    SECRET_VAR int64_t s11;
    SECRET_VAR int64_t s12;
    SECRET_VAR int64_t s13;
    SECRET_VAR int64_t s14;
    SECRET_VAR int64_t s15;
    SECRET_VAR int64_t s16;
    SECRET_VAR int64_t s17;
    SECRET_VAR int64_t s18;
    SECRET_VAR int64_t s19;
    SECRET_VAR int64_t s20;
    SECRET_VAR int64_t s21;
    SECRET_VAR int64_t s22;
    SECRET_VAR int64_t s23;
    s0 = 2097151 & load_3(s);
    s1 = 2097151 & (load_4(s + 2) >> 5);
    s2 = 2097151 & (load_3(s + 5) >> 2);
    s3 = 2097151 & (load_4(s + 7) >> 7);
    s4 = 2097151 & (load_4(s + 10) >> 4);
    s5 = 2097151 & (load_3(s + 13) >> 1);
    s6 = 2097151 & (load_4(s + 15) >> 6);
    s7 = 2097151 & (load_3(s + 18) >> 3);
    s8 = 2097151 & load_3(s + 21);
    s9 = 2097151 & (load_4(s + 23) >> 5);
    s10 = 2097151 & (load_3(s + 26) >> 2);
    s11 = 2097151 & (load_4(s + 28) >> 7);
    s12 = 2097151 & (load_4(s + 31) >> 4);
    s13 = 2097151 & (load_3(s + 34) >> 1);
    s14 = 2097151 & (load_4(s + 36) >> 6);
    s15 = 2097151 & (load_3(s + 39) >> 3);
    s16 = 2097151 & load_3(s + 42);
    s17 = 2097151 & (load_4(s + 44) >> 5);
    s18 = 2097151 & (load_3(s + 47) >> 2);
    s19 = 2097151 & (load_4(s + 49) >> 7);
    s20 = 2097151 & (load_4(s + 52) >> 4);
    s21 = 2097151 & (load_3(s + 55) >> 1);
    s22 = 2097151 & (load_4(s + 57) >> 6);
    s23 = (load_4(s + 60) >> 3);
    SECRET_VAR int64_t carry0;
    SECRET_VAR int64_t carry1;
    SECRET_VAR int64_t carry2;
    SECRET_VAR int64_t carry3;
    SECRET_VAR int64_t carry4;
    SECRET_VAR int64_t carry5;
    SECRET_VAR int64_t carry6;
    SECRET_VAR int64_t carry7;
    SECRET_VAR int64_t carry8;
    SECRET_VAR int64_t carry9;
    SECRET_VAR int64_t carry10;
    SECRET_VAR int64_t carry11;
    SECRET_VAR int64_t carry12;
    SECRET_VAR int64_t carry13;
    SECRET_VAR int64_t carry14;
    SECRET_VAR int64_t carry15;
    SECRET_VAR int64_t carry16;

    s11 += s23 * 666643;
    s12 += s23 * 470296;
    s13 += s23 * 654183;
    s14 -= s23 * 997805;
    s15 += s23 * 136657;
    s16 -= s23 * 683901;
    s23 = 0;

    s10 += s22 * 666643;
    s11 += s22 * 470296;
    s12 += s22 * 654183;
    s13 -= s22 * 997805;
    s14 += s22 * 136657;
    s15 -= s22 * 683901;
    s22 = 0;

    s9 += s21 * 666643;
    s10 += s21 * 470296;
    s11 += s21 * 654183;
    s12 -= s21 * 997805;
    s13 += s21 * 136657;
    s14 -= s21 * 683901;
    s21 = 0;

    s8 += s20 * 666643;
    s9 += s20 * 470296;
    s10 += s20 * 654183;
    s11 -= s20 * 997805;
    s12 += s20 * 136657;
    s13 -= s20 * 683901;
    s20 = 0;

    s7 += s19 * 666643;
    s8 += s19 * 470296;
    s9 += s19 * 654183;
    s10 -= s19 * 997805;
    s11 += s19 * 136657;
    s12 -= s19 * 683901;
    s19 = 0;

    s6 += s18 * 666643;
    s7 += s18 * 470296;
    s8 += s18 * 654183;
    s9 -= s18 * 997805;
    s10 += s18 * 136657;
    s11 -= s18 * 683901;
    s18 = 0;

    carry6 = (s6 + (1 << 20)) >> 21;
    s7 += carry6;
    s6 -= int64_lshift21(carry6);
    carry8 = (s8 + (1 << 20)) >> 21;
    s9 += carry8;
    s8 -= int64_lshift21(carry8);
    carry10 = (s10 + (1 << 20)) >> 21;
    s11 += carry10;
    s10 -= int64_lshift21(carry10);
    carry12 = (s12 + (1 << 20)) >> 21;
    s13 += carry12;
    s12 -= int64_lshift21(carry12);
    carry14 = (s14 + (1 << 20)) >> 21;
    s15 += carry14;
    s14 -= int64_lshift21(carry14);
    carry16 = (s16 + (1 << 20)) >> 21;
    s17 += carry16;
    s16 -= int64_lshift21(carry16);

    carry7 = (s7 + (1 << 20)) >> 21;
    s8 += carry7;
    s7 -= int64_lshift21(carry7);
    carry9 = (s9 + (1 << 20)) >> 21;
    s10 += carry9;
    s9 -= int64_lshift21(carry9);
    carry11 = (s11 + (1 << 20)) >> 21;
    s12 += carry11;
    s11 -= int64_lshift21(carry11);
    carry13 = (s13 + (1 << 20)) >> 21;
    s14 += carry13;
    s13 -= int64_lshift21(carry13);
    carry15 = (s15 + (1 << 20)) >> 21;
    s16 += carry15;
    s15 -= int64_lshift21(carry15);

    s5 += s17 * 666643;
    s6 += s17 * 470296;
    s7 += s17 * 654183;
    s8 -= s17 * 997805;
    s9 += s17 * 136657;
    s10 -= s17 * 683901;
    s17 = 0;

    s4 += s16 * 666643;
    s5 += s16 * 470296;
    s6 += s16 * 654183;
    s7 -= s16 * 997805;
    s8 += s16 * 136657;
    s9 -= s16 * 683901;
    s16 = 0;

    s3 += s15 * 666643;
    s4 += s15 * 470296;
    s5 += s15 * 654183;
    s6 -= s15 * 997805;
    s7 += s15 * 136657;
    s8 -= s15 * 683901;
    s15 = 0;

    s2 += s14 * 666643;
    s3 += s14 * 470296;
    s4 += s14 * 654183;
    s5 -= s14 * 997805;
    s6 += s14 * 136657;
    s7 -= s14 * 683901;
    s14 = 0;

    s1 += s13 * 666643;
    s2 += s13 * 470296;
    s3 += s13 * 654183;
    s4 -= s13 * 997805;
    s5 += s13 * 136657;
    s6 -= s13 * 683901;
    s13 = 0;

    s0 += s12 * 666643;
    s1 += s12 * 470296;
    s2 += s12 * 654183;
    s3 -= s12 * 997805;
    s4 += s12 * 136657;
    s5 -= s12 * 683901;
    s12 = 0;

    carry0 = (s0 + (1 << 20)) >> 21;
    s1 += carry0;
    s0 -= int64_lshift21(carry0);
    carry2 = (s2 + (1 << 20)) >> 21;
    s3 += carry2;
    s2 -= int64_lshift21(carry2);
    carry4 = (s4 + (1 << 20)) >> 21;
    s5 += carry4;
    s4 -= int64_lshift21(carry4);
    carry6 = (s6 + (1 << 20)) >> 21;
    s7 += carry6;
    s6 -= int64_lshift21(carry6);
    carry8 = (s8 + (1 << 20)) >> 21;
    s9 += carry8;
    s8 -= int64_lshift21(carry8);
    carry10 = (s10 + (1 << 20)) >> 21;
    s11 += carry10;
    s10 -= int64_lshift21(carry10);

    carry1 = (s1 + (1 << 20)) >> 21;
    s2 += carry1;
    s1 -= int64_lshift21(carry1);
    carry3 = (s3 + (1 << 20)) >> 21;
    s4 += carry3;
    s3 -= int64_lshift21(carry3);
    carry5 = (s5 + (1 << 20)) >> 21;
    s6 += carry5;
    s5 -= int64_lshift21(carry5);
    carry7 = (s7 + (1 << 20)) >> 21;
    s8 += carry7;
    s7 -= int64_lshift21(carry7);
    carry9 = (s9 + (1 << 20)) >> 21;
    s10 += carry9;
    s9 -= int64_lshift21(carry9);
    carry11 = (s11 + (1 << 20)) >> 21;
    s12 += carry11;
    s11 -= int64_lshift21(carry11);

    s0 += s12 * 666643;
    s1 += s12 * 470296;
    s2 += s12 * 654183;
    s3 -= s12 * 997805;
    s4 += s12 * 136657;
    s5 -= s12 * 683901;
    s12 = 0;

    carry0 = s0 >> 21;
    s1 += carry0;
    s0 -= int64_lshift21(carry0);
    carry1 = s1 >> 21;
    s2 += carry1;
    s1 -= int64_lshift21(carry1);
    carry2 = s2 >> 21;
    s3 += carry2;
    s2 -= int64_lshift21(carry2);
    carry3 = s3 >> 21;
    s4 += carry3;
    s3 -= int64_lshift21(carry3);
    carry4 = s4 >> 21;
    s5 += carry4;
    s4 -= int64_lshift21(carry4);
    carry5 = s5 >> 21;
    s6 += carry5;
    s5 -= int64_lshift21(carry5);
    carry6 = s6 >> 21;
    s7 += carry6;
    s6 -= int64_lshift21(carry6);
    carry7 = s7 >> 21;
    s8 += carry7;
    s7 -= int64_lshift21(carry7);
    carry8 = s8 >> 21;
    s9 += carry8;
    s8 -= int64_lshift21(carry8);
    carry9 = s9 >> 21;
    s10 += carry9;
    s9 -= int64_lshift21(carry9);
    carry10 = s10 >> 21;
    s11 += carry10;
    s10 -= int64_lshift21(carry10);
    carry11 = s11 >> 21;
    s12 += carry11;
    s11 -= int64_lshift21(carry11);

    s0 += s12 * 666643;
    s1 += s12 * 470296;
    s2 += s12 * 654183;
    s3 -= s12 * 997805;
    s4 += s12 * 136657;
    s5 -= s12 * 683901;
    s12 = 0;

    carry0 = s0 >> 21;
    s1 += carry0;
    s0 -= int64_lshift21(carry0);
    carry1 = s1 >> 21;
    s2 += carry1;
    s1 -= int64_lshift21(carry1);
    carry2 = s2 >> 21;
    s3 += carry2;
    s2 -= int64_lshift21(carry2);
    carry3 = s3 >> 21;
    s4 += carry3;
    s3 -= int64_lshift21(carry3);
    carry4 = s4 >> 21;
    s5 += carry4;
    s4 -= int64_lshift21(carry4);
    carry5 = s5 >> 21;
    s6 += carry5;
    s5 -= int64_lshift21(carry5);
    carry6 = s6 >> 21;
    s7 += carry6;
    s6 -= int64_lshift21(carry6);
    carry7 = s7 >> 21;
    s8 += carry7;
    s7 -= int64_lshift21(carry7);
    carry8 = s8 >> 21;
    s9 += carry8;
    s8 -= int64_lshift21(carry8);
    carry9 = s9 >> 21;
    s10 += carry9;
    s9 -= int64_lshift21(carry9);
    carry10 = s10 >> 21;
    s11 += carry10;
    s10 -= int64_lshift21(carry10);

    s[0] = s0 >> 0;
    s[1] = s0 >> 8;
    s[2] = (s0 >> 16) | (s1 << 5);
    s[3] = s1 >> 3;
    s[4] = s1 >> 11;
    s[5] = (s1 >> 19) | (s2 << 2);
    s[6] = s2 >> 6;
    s[7] = (s2 >> 14) | (s3 << 7);
    s[8] = s3 >> 1;
    s[9] = s3 >> 9;
    s[10] = (s3 >> 17) | (s4 << 4);
    s[11] = s4 >> 4;
    s[12] = s4 >> 12;
    s[13] = (s4 >> 20) | (s5 << 1);
    s[14] = s5 >> 7;
    s[15] = (s5 >> 15) | (s6 << 6);
    s[16] = s6 >> 2;
    s[17] = s6 >> 10;
    s[18] = (s6 >> 18) | (s7 << 3);
    s[19] = s7 >> 5;
    s[20] = s7 >> 13;
    s[21] = s8 >> 0;
    s[22] = s8 >> 8;
    s[23] = (s8 >> 16) | (s9 << 5);
    s[24] = s9 >> 3;
    s[25] = s9 >> 11;
    s[26] = (s9 >> 19) | (s10 << 2);
    s[27] = s10 >> 6;
    s[28] = (s10 >> 14) | (s11 << 7);
    s[29] = s11 >> 1;
    s[30] = s11 >> 9;
    s[31] = s11 >> 17;
}

#if defined(OPENSSL_SMALL)

#else

static inline void constant_time_conditional_memxor(void *dst, const void *src,
                                                    const size_t n,
                                                    const crypto_word_t mask) {
//    assert(!buffers_alias(dst, n, src, n));
    PUBLIC_VAR uint8_t *out;
    out = (uint8_t *)dst;
    PUBLIC_VAR const uint8_t *in;
    in = (const uint8_t *)src;
    PUBLIC_VAR size_t i;
    for (i = 0; i < n; i++) {
        out[i] ^= value_barrier_w(mask) & in[i];
    }
}

NOINLINE
static void table_select(ge_precomp *t, const int pos, const signed char b) {
    SECRET_VAR uint8_t bnegative;
    SECRET_VAR uint8_t babs;
    bnegative = constant_time_msb_w(b);
    babs = b - ((bnegative & b) << 1);

    SECRET_VAR uint8_t t_bytes[3][32];
    OPENSSL_memset(t_bytes, 0, sizeof(t_bytes));
    t_bytes[0][0] = constant_time_is_zero_w(b) & 1;
    t_bytes[1][0] = constant_time_is_zero_w(b) & 1;
    t_bytes[2][0] = 0;
#if defined(__clang__) // materialize for vectorization, 6% speedup
    __asm__("" : "+m" (t_bytes) : /*no inputs*/);
#endif
//    static_assert(sizeof(t_bytes) == sizeof(k25519Precomp[pos][0]), "");
    PUBLIC_VAR int i;
    for (i = 0; i < 8; i++) {
        constant_time_conditional_memxor(t_bytes, k25519Precomp[pos][i],
                                         sizeof(t_bytes),
                                         constant_time_eq_w(babs, 1 + i));
    }

    SECRET_VAR fe yplusx, yminusx, xy2d;
    fe_frombytes_strict(&yplusx, t_bytes[0]);
    fe_frombytes_strict(&yminusx, t_bytes[1]);
    fe_frombytes_strict(&xy2d, t_bytes[2]);

    fe_copy_lt(&t->yplusx, &yplusx);
    fe_copy_lt(&t->yminusx, &yminusx);
    fe_copy_lt(&t->xy2d, &xy2d);

    SECRET_VAR ge_precomp minust;
    fe_copy_lt(&minust.yplusx, &yminusx);
    fe_copy_lt(&minust.yminusx, &yplusx);
    fe_neg(&minust.xy2d, &xy2d);
    cmov(t, &minust, bnegative>>7);
}

// h = a * B
// where a = a[0]+256*a[1]+...+256^31 a[31]
// B is the Ed25519 base point (x,4/5) with x positive.
//
// Preconditions:
//   a[31] <= 127
NOINLINE
void x25519_ge_scalarmult_base(ge_p3 *h, const uint8_t a[32]) {
#if defined(BORINGSSL_FE25519_ADX)
    if (CRYPTO_is_BMI1_capable() && CRYPTO_is_BMI2_capable() &&
      CRYPTO_is_ADX_capable()) {
    SECRET_VAR uint8_t t[4][32];
    x25519_ge_scalarmult_base_adx(t, a);
    fiat_25519_from_bytes(h->X.v, t[0]);
    fiat_25519_from_bytes(h->Y.v, t[1]);
    fiat_25519_from_bytes(h->Z.v, t[2]);
    fiat_25519_from_bytes(h->T.v, t[3]);
    return;
  }
#endif
    SECRET_VAR signed char e[64];
    SECRET_VAR signed char carry;
    SECRET_VAR ge_p1p1 r;
    SECRET_VAR ge_p2 s;
    SECRET_VAR ge_precomp t;
    PUBLIC_VAR int i;

    for (i = 0; i < 32; ++i) {
        e[2 * i + 0] = (a[i] >> 0) & 15;
        e[2 * i + 1] = (a[i] >> 4) & 15;
    }
    // each e[i] is between 0 and 15
    // e[63] is between 0 and 7

    carry = 0;
    for (i = 0; i < 63; ++i) {
        e[i] += carry;
        carry = e[i] + 8;
        carry >>= 4;
        e[i] -= carry << 4;
    }
    e[63] += carry;
    // each e[i] is between -8 and 8

    ge_p3_0(h);
    for (i = 1; i < 64; i += 2) {
        table_select(&t, i / 2, e[i]);
        ge_madd(&r, h, &t);
        x25519_ge_p1p1_to_p3(h, &r);
    }

    ge_p3_dbl(&r, h);
    x25519_ge_p1p1_to_p2(&s, &r);
    ge_p2_dbl(&r, &s);
    x25519_ge_p1p1_to_p2(&s, &r);
    ge_p2_dbl(&r, &s);
    x25519_ge_p1p1_to_p2(&s, &r);
    ge_p2_dbl(&r, &s);
    x25519_ge_p1p1_to_p3(h, &r);

    for (i = 0; i < 64; i += 2) {
        table_select(&t, i / 2, e[i]);
        ge_madd(&r, h, &t);
        x25519_ge_p1p1_to_p3(h, &r);
    }
}

#endif

NOINLINE
static void sc_muladd(uint8_t *s, const uint8_t *a, const uint8_t *b,
                      const uint8_t *c) {
    SECRET_VAR int64_t a0;
    SECRET_VAR int64_t a1;
    SECRET_VAR int64_t a2;
    SECRET_VAR int64_t a3;
    SECRET_VAR int64_t a4;
    SECRET_VAR int64_t a5;
    SECRET_VAR int64_t a6;
    SECRET_VAR int64_t a7;
    SECRET_VAR int64_t a8;
    SECRET_VAR int64_t a9;
    SECRET_VAR int64_t a10;
    SECRET_VAR int64_t a11;
    SECRET_VAR int64_t b0;
    SECRET_VAR int64_t b1;
    SECRET_VAR int64_t b2;
    SECRET_VAR int64_t b3;
    SECRET_VAR int64_t b4;
    SECRET_VAR int64_t b5;
    SECRET_VAR int64_t b6;
    SECRET_VAR int64_t b7;
    SECRET_VAR int64_t b8;
    SECRET_VAR int64_t b9;
    SECRET_VAR int64_t b10;
    SECRET_VAR int64_t b11;
    SECRET_VAR int64_t c0;
    SECRET_VAR int64_t c1;
    SECRET_VAR int64_t c2;
    SECRET_VAR int64_t c3;
    SECRET_VAR int64_t c4;
    SECRET_VAR int64_t c5;
    SECRET_VAR int64_t c6;
    SECRET_VAR int64_t c7;
    SECRET_VAR int64_t c8;
    SECRET_VAR int64_t c9;
    SECRET_VAR int64_t c10;
    SECRET_VAR int64_t c11;
    a0 = 2097151 & load_3(a);
    a1 = 2097151 & (load_4(a + 2) >> 5);
    a2 = 2097151 & (load_3(a + 5) >> 2);
    a3 = 2097151 & (load_4(a + 7) >> 7);
    a4 = 2097151 & (load_4(a + 10) >> 4);
    a5 = 2097151 & (load_3(a + 13) >> 1);
    a6 = 2097151 & (load_4(a + 15) >> 6);
    a7 = 2097151 & (load_3(a + 18) >> 3);
    a8 = 2097151 & load_3(a + 21);
    a9 = 2097151 & (load_4(a + 23) >> 5);
    a10 = 2097151 & (load_3(a + 26) >> 2);
    a11 = (load_4(a + 28) >> 7);
    b0 = 2097151 & load_3(b);
    b1 = 2097151 & (load_4(b + 2) >> 5);
    b2 = 2097151 & (load_3(b + 5) >> 2);
    b3 = 2097151 & (load_4(b + 7) >> 7);
    b4 = 2097151 & (load_4(b + 10) >> 4);
    b5 = 2097151 & (load_3(b + 13) >> 1);
    b6 = 2097151 & (load_4(b + 15) >> 6);
    b7 = 2097151 & (load_3(b + 18) >> 3);
    b8 = 2097151 & load_3(b + 21);
    b9 = 2097151 & (load_4(b + 23) >> 5);
    b10 = 2097151 & (load_3(b + 26) >> 2);
    b11 = (load_4(b + 28) >> 7);
    c0 = 2097151 & load_3(c);
    c1 = 2097151 & (load_4(c + 2) >> 5);
    c2 = 2097151 & (load_3(c + 5) >> 2);
    c3 = 2097151 & (load_4(c + 7) >> 7);
    c4 = 2097151 & (load_4(c + 10) >> 4);
    c5 = 2097151 & (load_3(c + 13) >> 1);
    c6 = 2097151 & (load_4(c + 15) >> 6);
    c7 = 2097151 & (load_3(c + 18) >> 3);
    c8 = 2097151 & load_3(c + 21);
    c9 = 2097151 & (load_4(c + 23) >> 5);
    c10 = 2097151 & (load_3(c + 26) >> 2);
    c11 = (load_4(c + 28) >> 7);
    SECRET_VAR int64_t s0;
    SECRET_VAR int64_t s1;
    SECRET_VAR int64_t s2;
    SECRET_VAR int64_t s3;
    SECRET_VAR int64_t s4;
    SECRET_VAR int64_t s5;
    SECRET_VAR int64_t s6;
    SECRET_VAR int64_t s7;
    SECRET_VAR int64_t s8;
    SECRET_VAR int64_t s9;
    SECRET_VAR int64_t s10;
    SECRET_VAR int64_t s11;
    SECRET_VAR int64_t s12;
    SECRET_VAR int64_t s13;
    SECRET_VAR int64_t s14;
    SECRET_VAR int64_t s15;
    SECRET_VAR int64_t s16;
    SECRET_VAR int64_t s17;
    SECRET_VAR int64_t s18;
    SECRET_VAR int64_t s19;
    SECRET_VAR int64_t s20;
    SECRET_VAR int64_t s21;
    SECRET_VAR int64_t s22;
    SECRET_VAR int64_t s23;
    SECRET_VAR int64_t carry0;
    SECRET_VAR int64_t carry1;
    SECRET_VAR int64_t carry2;
    SECRET_VAR int64_t carry3;
    SECRET_VAR int64_t carry4;
    SECRET_VAR int64_t carry5;
    SECRET_VAR int64_t carry6;
    SECRET_VAR int64_t carry7;
    SECRET_VAR int64_t carry8;
    SECRET_VAR int64_t carry9;
    SECRET_VAR int64_t carry10;
    SECRET_VAR int64_t carry11;
    SECRET_VAR int64_t carry12;
    SECRET_VAR int64_t carry13;
    SECRET_VAR int64_t carry14;
    SECRET_VAR int64_t carry15;
    SECRET_VAR int64_t carry16;
    SECRET_VAR int64_t carry17;
    SECRET_VAR int64_t carry18;
    SECRET_VAR int64_t carry19;
    SECRET_VAR int64_t carry20;
    SECRET_VAR int64_t carry21;
    SECRET_VAR int64_t carry22;

    s0 = c0 + a0 * b0;
    s1 = c1 + a0 * b1 + a1 * b0;
    s2 = c2 + a0 * b2 + a1 * b1 + a2 * b0;
    s3 = c3 + a0 * b3 + a1 * b2 + a2 * b1 + a3 * b0;
    s4 = c4 + a0 * b4 + a1 * b3 + a2 * b2 + a3 * b1 + a4 * b0;
    s5 = c5 + a0 * b5 + a1 * b4 + a2 * b3 + a3 * b2 + a4 * b1 + a5 * b0;
    s6 = c6 + a0 * b6 + a1 * b5 + a2 * b4 + a3 * b3 + a4 * b2 + a5 * b1 + a6 * b0;
    s7 = c7 + a0 * b7 + a1 * b6 + a2 * b5 + a3 * b4 + a4 * b3 + a5 * b2 +
         a6 * b1 + a7 * b0;
    s8 = c8 + a0 * b8 + a1 * b7 + a2 * b6 + a3 * b5 + a4 * b4 + a5 * b3 +
         a6 * b2 + a7 * b1 + a8 * b0;
    s9 = c9 + a0 * b9 + a1 * b8 + a2 * b7 + a3 * b6 + a4 * b5 + a5 * b4 +
         a6 * b3 + a7 * b2 + a8 * b1 + a9 * b0;
    s10 = c10 + a0 * b10 + a1 * b9 + a2 * b8 + a3 * b7 + a4 * b6 + a5 * b5 +
          a6 * b4 + a7 * b3 + a8 * b2 + a9 * b1 + a10 * b0;
    s11 = c11 + a0 * b11 + a1 * b10 + a2 * b9 + a3 * b8 + a4 * b7 + a5 * b6 +
          a6 * b5 + a7 * b4 + a8 * b3 + a9 * b2 + a10 * b1 + a11 * b0;
    s12 = a1 * b11 + a2 * b10 + a3 * b9 + a4 * b8 + a5 * b7 + a6 * b6 + a7 * b5 +
          a8 * b4 + a9 * b3 + a10 * b2 + a11 * b1;
    s13 = a2 * b11 + a3 * b10 + a4 * b9 + a5 * b8 + a6 * b7 + a7 * b6 + a8 * b5 +
          a9 * b4 + a10 * b3 + a11 * b2;
    s14 = a3 * b11 + a4 * b10 + a5 * b9 + a6 * b8 + a7 * b7 + a8 * b6 + a9 * b5 +
          a10 * b4 + a11 * b3;
    s15 = a4 * b11 + a5 * b10 + a6 * b9 + a7 * b8 + a8 * b7 + a9 * b6 + a10 * b5 +
          a11 * b4;
    s16 = a5 * b11 + a6 * b10 + a7 * b9 + a8 * b8 + a9 * b7 + a10 * b6 + a11 * b5;
    s17 = a6 * b11 + a7 * b10 + a8 * b9 + a9 * b8 + a10 * b7 + a11 * b6;
    s18 = a7 * b11 + a8 * b10 + a9 * b9 + a10 * b8 + a11 * b7;
    s19 = a8 * b11 + a9 * b10 + a10 * b9 + a11 * b8;
    s20 = a9 * b11 + a10 * b10 + a11 * b9;
    s21 = a10 * b11 + a11 * b10;
    s22 = a11 * b11;
    s23 = 0;

    carry0 = (s0 + (1 << 20)) >> 21;
    s1 += carry0;
    s0 -= int64_lshift21(carry0);
    carry2 = (s2 + (1 << 20)) >> 21;
    s3 += carry2;
    s2 -= int64_lshift21(carry2);
    carry4 = (s4 + (1 << 20)) >> 21;
    s5 += carry4;
    s4 -= int64_lshift21(carry4);
    carry6 = (s6 + (1 << 20)) >> 21;
    s7 += carry6;
    s6 -= int64_lshift21(carry6);
    carry8 = (s8 + (1 << 20)) >> 21;
    s9 += carry8;
    s8 -= int64_lshift21(carry8);
    carry10 = (s10 + (1 << 20)) >> 21;
    s11 += carry10;
    s10 -= int64_lshift21(carry10);
    carry12 = (s12 + (1 << 20)) >> 21;
    s13 += carry12;
    s12 -= int64_lshift21(carry12);
    carry14 = (s14 + (1 << 20)) >> 21;
    s15 += carry14;
    s14 -= int64_lshift21(carry14);
    carry16 = (s16 + (1 << 20)) >> 21;
    s17 += carry16;
    s16 -= int64_lshift21(carry16);
    carry18 = (s18 + (1 << 20)) >> 21;
    s19 += carry18;
    s18 -= int64_lshift21(carry18);
    carry20 = (s20 + (1 << 20)) >> 21;
    s21 += carry20;
    s20 -= int64_lshift21(carry20);
    carry22 = (s22 + (1 << 20)) >> 21;
    s23 += carry22;
    s22 -= int64_lshift21(carry22);

    carry1 = (s1 + (1 << 20)) >> 21;
    s2 += carry1;
    s1 -= int64_lshift21(carry1);
    carry3 = (s3 + (1 << 20)) >> 21;
    s4 += carry3;
    s3 -= int64_lshift21(carry3);
    carry5 = (s5 + (1 << 20)) >> 21;
    s6 += carry5;
    s5 -= int64_lshift21(carry5);
    carry7 = (s7 + (1 << 20)) >> 21;
    s8 += carry7;
    s7 -= int64_lshift21(carry7);
    carry9 = (s9 + (1 << 20)) >> 21;
    s10 += carry9;
    s9 -= int64_lshift21(carry9);
    carry11 = (s11 + (1 << 20)) >> 21;
    s12 += carry11;
    s11 -= int64_lshift21(carry11);
    carry13 = (s13 + (1 << 20)) >> 21;
    s14 += carry13;
    s13 -= int64_lshift21(carry13);
    carry15 = (s15 + (1 << 20)) >> 21;
    s16 += carry15;
    s15 -= int64_lshift21(carry15);
    carry17 = (s17 + (1 << 20)) >> 21;
    s18 += carry17;
    s17 -= int64_lshift21(carry17);
    carry19 = (s19 + (1 << 20)) >> 21;
    s20 += carry19;
    s19 -= int64_lshift21(carry19);
    carry21 = (s21 + (1 << 20)) >> 21;
    s22 += carry21;
    s21 -= int64_lshift21(carry21);

    s11 += s23 * 666643;
    s12 += s23 * 470296;
    s13 += s23 * 654183;
    s14 -= s23 * 997805;
    s15 += s23 * 136657;
    s16 -= s23 * 683901;
    s23 = 0;

    s10 += s22 * 666643;
    s11 += s22 * 470296;
    s12 += s22 * 654183;
    s13 -= s22 * 997805;
    s14 += s22 * 136657;
    s15 -= s22 * 683901;
    s22 = 0;

    s9 += s21 * 666643;
    s10 += s21 * 470296;
    s11 += s21 * 654183;
    s12 -= s21 * 997805;
    s13 += s21 * 136657;
    s14 -= s21 * 683901;
    s21 = 0;

    s8 += s20 * 666643;
    s9 += s20 * 470296;
    s10 += s20 * 654183;
    s11 -= s20 * 997805;
    s12 += s20 * 136657;
    s13 -= s20 * 683901;
    s20 = 0;

    s7 += s19 * 666643;
    s8 += s19 * 470296;
    s9 += s19 * 654183;
    s10 -= s19 * 997805;
    s11 += s19 * 136657;
    s12 -= s19 * 683901;
    s19 = 0;

    s6 += s18 * 666643;
    s7 += s18 * 470296;
    s8 += s18 * 654183;
    s9 -= s18 * 997805;
    s10 += s18 * 136657;
    s11 -= s18 * 683901;
    s18 = 0;

    carry6 = (s6 + (1 << 20)) >> 21;
    s7 += carry6;
    s6 -= int64_lshift21(carry6);
    carry8 = (s8 + (1 << 20)) >> 21;
    s9 += carry8;
    s8 -= int64_lshift21(carry8);
    carry10 = (s10 + (1 << 20)) >> 21;
    s11 += carry10;
    s10 -= int64_lshift21(carry10);
    carry12 = (s12 + (1 << 20)) >> 21;
    s13 += carry12;
    s12 -= int64_lshift21(carry12);
    carry14 = (s14 + (1 << 20)) >> 21;
    s15 += carry14;
    s14 -= int64_lshift21(carry14);
    carry16 = (s16 + (1 << 20)) >> 21;
    s17 += carry16;
    s16 -= int64_lshift21(carry16);

    carry7 = (s7 + (1 << 20)) >> 21;
    s8 += carry7;
    s7 -= int64_lshift21(carry7);
    carry9 = (s9 + (1 << 20)) >> 21;
    s10 += carry9;
    s9 -= int64_lshift21(carry9);
    carry11 = (s11 + (1 << 20)) >> 21;
    s12 += carry11;
    s11 -= int64_lshift21(carry11);
    carry13 = (s13 + (1 << 20)) >> 21;
    s14 += carry13;
    s13 -= int64_lshift21(carry13);
    carry15 = (s15 + (1 << 20)) >> 21;
    s16 += carry15;
    s15 -= int64_lshift21(carry15);

    s5 += s17 * 666643;
    s6 += s17 * 470296;
    s7 += s17 * 654183;
    s8 -= s17 * 997805;
    s9 += s17 * 136657;
    s10 -= s17 * 683901;
    s17 = 0;

    s4 += s16 * 666643;
    s5 += s16 * 470296;
    s6 += s16 * 654183;
    s7 -= s16 * 997805;
    s8 += s16 * 136657;
    s9 -= s16 * 683901;
    s16 = 0;

    s3 += s15 * 666643;
    s4 += s15 * 470296;
    s5 += s15 * 654183;
    s6 -= s15 * 997805;
    s7 += s15 * 136657;
    s8 -= s15 * 683901;
    s15 = 0;

    s2 += s14 * 666643;
    s3 += s14 * 470296;
    s4 += s14 * 654183;
    s5 -= s14 * 997805;
    s6 += s14 * 136657;
    s7 -= s14 * 683901;
    s14 = 0;

    s1 += s13 * 666643;
    s2 += s13 * 470296;
    s3 += s13 * 654183;
    s4 -= s13 * 997805;
    s5 += s13 * 136657;
    s6 -= s13 * 683901;
    s13 = 0;

    s0 += s12 * 666643;
    s1 += s12 * 470296;
    s2 += s12 * 654183;
    s3 -= s12 * 997805;
    s4 += s12 * 136657;
    s5 -= s12 * 683901;
    s12 = 0;

    carry0 = (s0 + (1 << 20)) >> 21;
    s1 += carry0;
    s0 -= int64_lshift21(carry0);
    carry2 = (s2 + (1 << 20)) >> 21;
    s3 += carry2;
    s2 -= int64_lshift21(carry2);
    carry4 = (s4 + (1 << 20)) >> 21;
    s5 += carry4;
    s4 -= int64_lshift21(carry4);
    carry6 = (s6 + (1 << 20)) >> 21;
    s7 += carry6;
    s6 -= int64_lshift21(carry6);
    carry8 = (s8 + (1 << 20)) >> 21;
    s9 += carry8;
    s8 -= int64_lshift21(carry8);
    carry10 = (s10 + (1 << 20)) >> 21;
    s11 += carry10;
    s10 -= int64_lshift21(carry10);

    carry1 = (s1 + (1 << 20)) >> 21;
    s2 += carry1;
    s1 -= int64_lshift21(carry1);
    carry3 = (s3 + (1 << 20)) >> 21;
    s4 += carry3;
    s3 -= int64_lshift21(carry3);
    carry5 = (s5 + (1 << 20)) >> 21;
    s6 += carry5;
    s5 -= int64_lshift21(carry5);
    carry7 = (s7 + (1 << 20)) >> 21;
    s8 += carry7;
    s7 -= int64_lshift21(carry7);
    carry9 = (s9 + (1 << 20)) >> 21;
    s10 += carry9;
    s9 -= int64_lshift21(carry9);
    carry11 = (s11 + (1 << 20)) >> 21;
    s12 += carry11;
    s11 -= int64_lshift21(carry11);

    s0 += s12 * 666643;
    s1 += s12 * 470296;
    s2 += s12 * 654183;
    s3 -= s12 * 997805;
    s4 += s12 * 136657;
    s5 -= s12 * 683901;
    s12 = 0;

    carry0 = s0 >> 21;
    s1 += carry0;
    s0 -= int64_lshift21(carry0);
    carry1 = s1 >> 21;
    s2 += carry1;
    s1 -= int64_lshift21(carry1);
    carry2 = s2 >> 21;
    s3 += carry2;
    s2 -= int64_lshift21(carry2);
    carry3 = s3 >> 21;
    s4 += carry3;
    s3 -= int64_lshift21(carry3);
    carry4 = s4 >> 21;
    s5 += carry4;
    s4 -= int64_lshift21(carry4);
    carry5 = s5 >> 21;
    s6 += carry5;
    s5 -= int64_lshift21(carry5);
    carry6 = s6 >> 21;
    s7 += carry6;
    s6 -= int64_lshift21(carry6);
    carry7 = s7 >> 21;
    s8 += carry7;
    s7 -= int64_lshift21(carry7);
    carry8 = s8 >> 21;
    s9 += carry8;
    s8 -= int64_lshift21(carry8);
    carry9 = s9 >> 21;
    s10 += carry9;
    s9 -= int64_lshift21(carry9);
    carry10 = s10 >> 21;
    s11 += carry10;
    s10 -= int64_lshift21(carry10);
    carry11 = s11 >> 21;
    s12 += carry11;
    s11 -= int64_lshift21(carry11);

    s0 += s12 * 666643;
    s1 += s12 * 470296;
    s2 += s12 * 654183;
    s3 -= s12 * 997805;
    s4 += s12 * 136657;
    s5 -= s12 * 683901;
    s12 = 0;

    carry0 = s0 >> 21;
    s1 += carry0;
    s0 -= int64_lshift21(carry0);
    carry1 = s1 >> 21;
    s2 += carry1;
    s1 -= int64_lshift21(carry1);
    carry2 = s2 >> 21;
    s3 += carry2;
    s2 -= int64_lshift21(carry2);
    carry3 = s3 >> 21;
    s4 += carry3;
    s3 -= int64_lshift21(carry3);
    carry4 = s4 >> 21;
    s5 += carry4;
    s4 -= int64_lshift21(carry4);
    carry5 = s5 >> 21;
    s6 += carry5;
    s5 -= int64_lshift21(carry5);
    carry6 = s6 >> 21;
    s7 += carry6;
    s6 -= int64_lshift21(carry6);
    carry7 = s7 >> 21;
    s8 += carry7;
    s7 -= int64_lshift21(carry7);
    carry8 = s8 >> 21;
    s9 += carry8;
    s8 -= int64_lshift21(carry8);
    carry9 = s9 >> 21;
    s10 += carry9;
    s9 -= int64_lshift21(carry9);
    carry10 = s10 >> 21;
    s11 += carry10;
    s10 -= int64_lshift21(carry10);

    s[0] = s0 >> 0;
    s[1] = s0 >> 8;
    s[2] = (s0 >> 16) | (s1 << 5);
    s[3] = s1 >> 3;
    s[4] = s1 >> 11;
    s[5] = (s1 >> 19) | (s2 << 2);
    s[6] = s2 >> 6;
    s[7] = (s2 >> 14) | (s3 << 7);
    s[8] = s3 >> 1;
    s[9] = s3 >> 9;
    s[10] = (s3 >> 17) | (s4 << 4);
    s[11] = s4 >> 4;
    s[12] = s4 >> 12;
    s[13] = (s4 >> 20) | (s5 << 1);
    s[14] = s5 >> 7;
    s[15] = (s5 >> 15) | (s6 << 6);
    s[16] = s6 >> 2;
    s[17] = s6 >> 10;
    s[18] = (s6 >> 18) | (s7 << 3);
    s[19] = s7 >> 5;
    s[20] = s7 >> 13;
    s[21] = s8 >> 0;
    s[22] = s8 >> 8;
    s[23] = (s8 >> 16) | (s9 << 5);
    s[24] = s9 >> 3;
    s[25] = s9 >> 11;
    s[26] = (s9 >> 19) | (s10 << 2);
    s[27] = s10 >> 6;
    s[28] = (s10 >> 14) | (s11 << 7);
    s[29] = s11 >> 1;
    s[30] = s11 >> 9;
    s[31] = s11 >> 17;
}

NOINLINE
int ED25519_sign(uint8_t out_sig[64], const uint8_t *message,
                 size_t message_len, const uint8_t private_key[64]) {
    // NOTE: The documentation on this function says that it returns zero on
    // allocation failure. While that can't happen with the current
    // implementation, we want to reserve the ability to allocate in this
    // implementation in the future.

    SECRET_VAR uint8_t az[SHA512_DIGEST_LENGTH];
    SHA512(private_key, 32, az);

    az[0] &= 248;
    az[31] &= 63;
    az[31] |= 64;

    SECRET_VAR SHA512_CTX hash_ctx;
    SHA512_Init(&hash_ctx);
    SHA512_Update(&hash_ctx, az + 32, 32);
    SHA512_Update(&hash_ctx, message, message_len);
    SECRET_VAR uint8_t nonce[SHA512_DIGEST_LENGTH];
    SHA512_Final(nonce, &hash_ctx);

    x25519_sc_reduce(nonce);
    SECRET_VAR ge_p3 R;
    x25519_ge_scalarmult_base(&R, nonce);
    ge_p3_tobytes(out_sig, &R);

    SHA512_Init(&hash_ctx);
    SHA512_Update(&hash_ctx, out_sig, 32);
    SHA512_Update(&hash_ctx, private_key + 32, 32);
    SHA512_Update(&hash_ctx, message, message_len);
    SECRET_VAR uint8_t hram[SHA512_DIGEST_LENGTH];
    SHA512_Final(hram, &hash_ctx);

    x25519_sc_reduce(hram);
    sc_muladd(out_sig + 32, hram, az, nonce);

    return 1;
}

SECRET_VAR uint8_t message[256] =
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
SECRET_VAR uint8_t signature[64] = {0};
PUBLIC_VAR uint8_t public_key[32] =
        {217, 17, 250, 88, 254, 109, 231, 72,
         244, 238, 216, 124, 5, 24, 253, 233,
         137, 18, 160, 19, 224, 235, 184, 51,
         60, 8, 29, 183, 248, 173, 157, 171};
SECRET_VAR uint8_t private_key[64] =
        {6, 227, 20, 129, 15, 235, 96, 155,
         241, 190, 226, 21, 51, 41, 240, 134,
         94, 2, 99, 170, 5, 180, 244, 225,
         120, 43, 96, 173, 68, 214, 96, 23,
         217, 17, 250, 88, 254, 109, 231, 72,
         244, 238, 216, 124, 5, 24, 253, 233,
         137, 18, 160, 19, 224, 235, 184, 51,
         60, 8, 29, 183, 248, 173, 157, 171};

int main() {
    // VALGRIND_MAKE_MEM_UNDEFINED(message, sizeof(message));  // source of taint
    // VALGRIND_MAKE_MEM_UNDEFINED(signature, sizeof(signature));  // source of taint
    // VALGRIND_MAKE_MEM_UNDEFINED(private_key, sizeof(private_key));  // source of taint

    PUBLIC_VAR int t;
    for (t = 0; t < 100; t++) {
        ED25519_sign(signature, message, sizeof(message) - (t & 15), private_key);
    }
}
