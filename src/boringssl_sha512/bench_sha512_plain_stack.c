//
// Created by Shixin Song on 2023/12/22.
//

#define NDEBUG

#ifdef SECRET_STACK
#define PUBLIC_VAR __attribute__((section("public"))) static
#else
#define PUBLIC_VAR
#endif

#ifdef PUBLIC_STACK
#define SECRET_VAR __attribute__((section("secret"))) static
#else
#define SECRET_VAR
#endif

#include <stdint.h>
#include <stddef.h>
#include <string.h>
#include <assert.h>

/* ------ Beginning of sha512.h ------ */

//
// Created by Shixin Song on 2023/12/23.
//

#ifndef GEM5_BENCHMARKS_SHA512_H
#define GEM5_BENCHMARKS_SHA512_H

#define OPENSSL_UNUSED __attribute__((unused))
#define OPENSSL_INLINE static inline OPENSSL_UNUSED
OPENSSL_INLINE void FIPS_service_indicator_update_state(void) {}

static inline int OPENSSL_memcmp(void *s1, void *s2, size_t n) {
    if (n == 0) {
        return 0;
    }

    return memcmp(s1, s2, n);
}

static inline void *OPENSSL_memcpy(void *dst, void *src, size_t n) {
    if (n == 0) {
        return dst;
    }

    return memcpy(dst, src, n);
}

static inline void *OPENSSL_memmove(void *dst, void *src, size_t n) {
    if (n == 0) {
        return dst;
    }

    return memmove(dst, src, n);
}

static inline void *OPENSSL_memset(void *dst, int c, size_t n) {
    if (n == 0) {
        return dst;
    }

    return memset(dst, c, n);
}

static inline uint64_t CRYPTO_bswap8(uint64_t x) {
    return __builtin_bswap64(x);
}

static inline uint64_t CRYPTO_load_u64_be(void *ptr);

static inline void CRYPTO_store_u64_be(void *out, uint64_t v) {
    v = CRYPTO_bswap8(v);
    OPENSSL_memcpy(out, &v, sizeof(v));
}

static inline uint64_t CRYPTO_rotr_u64(uint64_t value, int shift) {
#if defined(_MSC_VER)
    return _rotr64(value, shift);
#else
    return (value >> shift) | (value << ((-shift) & 63));
#endif
}

#ifndef SHA512_ASM
static uint64_t K512[80] = {
        UINT64_C(0x428a2f98d728ae22), UINT64_C(0x7137449123ef65cd),
        UINT64_C(0xb5c0fbcfec4d3b2f), UINT64_C(0xe9b5dba58189dbbc),
        UINT64_C(0x3956c25bf348b538), UINT64_C(0x59f111f1b605d019),
        UINT64_C(0x923f82a4af194f9b), UINT64_C(0xab1c5ed5da6d8118),
        UINT64_C(0xd807aa98a3030242), UINT64_C(0x12835b0145706fbe),
        UINT64_C(0x243185be4ee4b28c), UINT64_C(0x550c7dc3d5ffb4e2),
        UINT64_C(0x72be5d74f27b896f), UINT64_C(0x80deb1fe3b1696b1),
        UINT64_C(0x9bdc06a725c71235), UINT64_C(0xc19bf174cf692694),
        UINT64_C(0xe49b69c19ef14ad2), UINT64_C(0xefbe4786384f25e3),
        UINT64_C(0x0fc19dc68b8cd5b5), UINT64_C(0x240ca1cc77ac9c65),
        UINT64_C(0x2de92c6f592b0275), UINT64_C(0x4a7484aa6ea6e483),
        UINT64_C(0x5cb0a9dcbd41fbd4), UINT64_C(0x76f988da831153b5),
        UINT64_C(0x983e5152ee66dfab), UINT64_C(0xa831c66d2db43210),
        UINT64_C(0xb00327c898fb213f), UINT64_C(0xbf597fc7beef0ee4),
        UINT64_C(0xc6e00bf33da88fc2), UINT64_C(0xd5a79147930aa725),
        UINT64_C(0x06ca6351e003826f), UINT64_C(0x142929670a0e6e70),
        UINT64_C(0x27b70a8546d22ffc), UINT64_C(0x2e1b21385c26c926),
        UINT64_C(0x4d2c6dfc5ac42aed), UINT64_C(0x53380d139d95b3df),
        UINT64_C(0x650a73548baf63de), UINT64_C(0x766a0abb3c77b2a8),
        UINT64_C(0x81c2c92e47edaee6), UINT64_C(0x92722c851482353b),
        UINT64_C(0xa2bfe8a14cf10364), UINT64_C(0xa81a664bbc423001),
        UINT64_C(0xc24b8b70d0f89791), UINT64_C(0xc76c51a30654be30),
        UINT64_C(0xd192e819d6ef5218), UINT64_C(0xd69906245565a910),
        UINT64_C(0xf40e35855771202a), UINT64_C(0x106aa07032bbd1b8),
        UINT64_C(0x19a4c116b8d2d0c8), UINT64_C(0x1e376c085141ab53),
        UINT64_C(0x2748774cdf8eeb99), UINT64_C(0x34b0bcb5e19b48a8),
        UINT64_C(0x391c0cb3c5c95a63), UINT64_C(0x4ed8aa4ae3418acb),
        UINT64_C(0x5b9cca4f7763e373), UINT64_C(0x682e6ff3d6b2b8a3),
        UINT64_C(0x748f82ee5defb2fc), UINT64_C(0x78a5636f43172f60),
        UINT64_C(0x84c87814a1f0ab72), UINT64_C(0x8cc702081a6439ec),
        UINT64_C(0x90befffa23631e28), UINT64_C(0xa4506cebde82bde9),
        UINT64_C(0xbef9a3f7b2c67915), UINT64_C(0xc67178f2e372532b),
        UINT64_C(0xca273eceea26619c), UINT64_C(0xd186b8c721c0c207),
        UINT64_C(0xeada7dd6cde0eb1e), UINT64_C(0xf57d4f7fee6ed178),
        UINT64_C(0x06f067aa72176fba), UINT64_C(0x0a637dc5a2c898a6),
        UINT64_C(0x113f9804bef90dae), UINT64_C(0x1b710b35131c471b),
        UINT64_C(0x28db77f523047d84), UINT64_C(0x32caab7b40c72493),
        UINT64_C(0x3c9ebe0a15c9bebc), UINT64_C(0x431d67c49c100d4c),
        UINT64_C(0x4cc5d4becb3e42b6), UINT64_C(0x597f299cfc657e2a),
        UINT64_C(0x5fcb6fab3ad6faec), UINT64_C(0x6c44198c4a475817),
};

#define Sigma0(x)                                        \
  (CRYPTO_rotr_u64((x), 28) ^ CRYPTO_rotr_u64((x), 34) ^ \
   CRYPTO_rotr_u64((x), 39))
#define Sigma1(x)                                        \
  (CRYPTO_rotr_u64((x), 14) ^ CRYPTO_rotr_u64((x), 18) ^ \
   CRYPTO_rotr_u64((x), 41))
#define sigma0(x) \
  (CRYPTO_rotr_u64((x), 1) ^ CRYPTO_rotr_u64((x), 8) ^ ((x) >> 7))
#define sigma1(x) \
  (CRYPTO_rotr_u64((x), 19) ^ CRYPTO_rotr_u64((x), 61) ^ ((x) >> 6))

#define Ch(x, y, z) (((x) & (y)) ^ ((~(x)) & (z)))
#define Maj(x, y, z) (((x) & (y)) ^ ((x) & (z)) ^ ((y) & (z)))


#if defined(__i386) || defined(__i386__) || defined(_M_IX86)
// This code should give better results on 32-bit CPU with less than
// ~24 registers, both size and performance wise...
static void sha512_block_data_order(uint64_t *state, uint8_t *in,
                                    size_t num);

#else

#define ROUND_00_15(i, a, b, c, d, e, f, g, h)   \
  do {                                           \
    T1 += h + Sigma1(e) + Ch(e, f, g) + K512[i]; \
    h = Sigma0(a) + Maj(a, b, c);                \
    d += T1;                                     \
    h += T1;                                     \
  } while (0)

#define ROUND_16_80(i, j, a, b, c, d, e, f, g, h, X)   \
  do {                                                 \
    s0 = X[(j + 1) & 0x0f];                            \
    s0 = sigma0(s0);                                   \
    s1 = X[(j + 14) & 0x0f];                           \
    s1 = sigma1(s1);                                   \
    T1 = X[(j) & 0x0f] += s0 + s1 + X[(j + 9) & 0x0f]; \
    ROUND_00_15(i + j, a, b, c, d, e, f, g, h);        \
  } while (0)

static void sha512_block_data_order(uint64_t *state, uint8_t *in,
                                    size_t num);

#endif

#endif  // !SHA512_ASM

// SHA512_DIGEST_LENGTH is the length of a SHA-512 digest.
#define SHA512_DIGEST_LENGTH 64

struct sha512_state_st {
    uint64_t h[8];
    uint64_t Nl, Nh;
    uint8_t p[128];
    unsigned num, md_len;
};

// Andres's idea:
// PROBLEM: ABI/API compatibility
//struct sha512_state_st_pub {
//    struct sha512_state_st *priv;
//    uint64_t Nl, Nh;
//    unsigned num, md_len;
//};

typedef struct sha512_state_st SHA512_CTX;

int SHA512_Init();

int SHA512_Update();

static int sha512_final_impl(uint8_t *out, size_t md_len);

int SHA512_Final(uint8_t out[SHA512_DIGEST_LENGTH]);

void OPENSSL_cleanse(void *ptr, size_t len) {
#if defined(OPENSSL_WINDOWS)
    SecureZeroMemory(ptr, len);
#else
    OPENSSL_memset(ptr, 0, len);

#if !defined(OPENSSL_NO_ASM)
    /* As best as we can tell, this is sufficient to break any optimisations that
       might try to eliminate "superfluous" memsets. If there's an easy way to
       detect memset_s, it would be better to use that. */
    __asm__ __volatile__("" : : "r"(ptr) : "memory");
#endif
#endif  // !OPENSSL_NO_ASM
}

uint8_t *SHA512(size_t len,
                uint8_t out[SHA512_DIGEST_LENGTH]);


#endif //GEM5_BENCHMARKS_SHA512_H


/* ====== End of sha512.h ====== */
// #include "valgrind/memcheck.h"


static inline uint64_t CRYPTO_load_u64_be(void *ptr) {
    SECRET_VAR uint64_t ret;
    OPENSSL_memcpy(&ret, ptr, sizeof(ret));
    return CRYPTO_bswap8(ret);
}


#ifndef SHA512_ASM

#if defined(__i386) || defined(__i386__) || defined(_M_IX86)

#else

static void sha512_block_data_order(uint64_t *state, uint8_t *in,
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

SECRET_VAR SHA512_CTX ctx = (SHA512_CTX) {
    .h = {UINT64_C(0x6a09e667f3bcc908),
         UINT64_C(0xbb67ae8584caa73b),
         UINT64_C(0x3c6ef372fe94f82b),
         UINT64_C(0xa54ff53a5f1d36f1),
        UINT64_C(0x510e527fade682d1),
        UINT64_C(0x9b05688c2b3e6c1f),
        UINT64_C(0x1f83d9abfb41bd6b),
        UINT64_C(0x5be0cd19137e2179)
    },
    .Nl = 0,
    .Nh = 0,
    .p = { 0 },
    .num = 0,
    .md_len = SHA512_DIGEST_LENGTH
};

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
SECRET_VAR uint8_t out[SHA512_DIGEST_LENGTH];

int SHA512_Init() {
    ctx.h[0] = UINT64_C(0x6a09e667f3bcc908);
    ctx.h[1] = UINT64_C(0xbb67ae8584caa73b);
    ctx.h[2] = UINT64_C(0x3c6ef372fe94f82b);
    ctx.h[3] = UINT64_C(0xa54ff53a5f1d36f1);
    ctx.h[4] = UINT64_C(0x510e527fade682d1);
    ctx.h[5] = UINT64_C(0x9b05688c2b3e6c1f);
    ctx.h[6] = UINT64_C(0x1f83d9abfb41bd6b);
    ctx.h[7] = UINT64_C(0x5be0cd19137e2179);

    ctx.Nl = 0;
    ctx.Nh = 0;
    ctx.num = 0;
    ctx.md_len = SHA512_DIGEST_LENGTH;
    return 1;
}

int SHA512_Update(size_t len) {
    SECRET_VAR uint64_t l;
    SECRET_VAR uint8_t *p = ctx.p;
    SECRET_VAR uint8_t *data = message;
    SECRET_VAR size_t n = 128;

    if (len == 0) {
        return 1;
    }

    l = (ctx.Nl + (((uint64_t)len) << 3)) & UINT64_C(0xffffffffffffffff);
    if (l < ctx.Nl) {
        ctx.Nh++;
    }
    if (sizeof(len) >= 8) {
        ctx.Nh += (((uint64_t)len) >> 61);
    }
    ctx.Nl = l;

    if (ctx.num != 0) {
        n = sizeof(ctx.p) - ctx.num; // sizeof(p) - ctx.num

        if (len < n) {
            OPENSSL_memcpy(p + ctx.num, data, len);
            ctx.num += (unsigned int)len;
            return 1;
        } else {
            OPENSSL_memcpy(p + ctx.num, data, n), ctx.num = 0;
            len -= n;
            data += n;
            sha512_block_data_order(ctx.h, p, 1);
        }
    }

    if (len >= sizeof(ctx.p)) {
        sha512_block_data_order(ctx.h, data, len / sizeof(ctx.p));
        data += len;
        len %= sizeof(ctx.p);
        data -= len;
    }

    if (len != 0) {
        OPENSSL_memcpy(p, data, len);
        ctx.num = (int)len;
    }

    return 1;
}

static int sha512_final_impl(uint8_t *out, size_t md_len) {
    SECRET_VAR uint8_t *p = ctx.p;
    SECRET_VAR size_t n = 0;
    n = ctx.num;

    p[n] = 0x80;  // There always is a room for one
    n++;
    if (n > (sizeof(ctx.p) - 16)) {
        OPENSSL_memset(p + n, 0, sizeof(ctx.p) - n);
        n = 0;
        sha512_block_data_order(ctx.h, p, 1);
    }

    OPENSSL_memset(p + n, 0, sizeof(ctx.p) - 16 - n);
    CRYPTO_store_u64_be(p + sizeof(ctx.p) - 16, ctx.Nh);
    CRYPTO_store_u64_be(p + sizeof(ctx.p) - 8, ctx.Nl);

    sha512_block_data_order(ctx.h, p, 1);

    if (out == NULL) {
        // TODO(davidben): This NULL check is absent in other low-level hash 'final'
        // functions and is one of the few places one can fail.
        return 0;
    }

    assert(md_len % 8 == 0);
    SECRET_VAR size_t out_words;
    out_words   = md_len / 8;
    for (size_t i = 0; i < out_words; i++) {
        CRYPTO_store_u64_be(out, ctx.h[i]);
        out += 8;
    }

    FIPS_service_indicator_update_state();
    return 1;
}

int SHA512_Final(uint8_t out[SHA512_DIGEST_LENGTH]) {
    // Ideally we would assert |sha->md_len| is |SHA512_DIGEST_LENGTH| to match
    // the size hint, but calling code often pairs |SHA384_Init| with
    // |SHA512_Final| and expects |sha->md_len| to carry the size over.
    //
    // TODO(davidben): Add an assert and fix code to match them up.
    return sha512_final_impl(out, ctx.md_len);
}

__attribute__((noinline))
uint8_t *SHA512(size_t len, uint8_t out[SHA512_DIGEST_LENGTH]) {
    SHA512_Init();
    SHA512_Update(len);
    SHA512_Final(out);
    OPENSSL_cleanse(&ctx, sizeof(ctx));
    return out;
}

int main() {
    // VALGRIND_MAKE_MEM_UNDEFINED(message, sizeof(message));  // source of taint
    // VALGRIND_MAKE_MEM_UNDEFINED(out, sizeof(out));  // source of taint

    volatile size_t len;
    len = sizeof(message);

    // If call SHA512 directly, too many subfunctions becomes inline.
    for (int t = 0; t < 100; t++) {
        SHA512(sizeof(message) - (t & 15), out);
    }

//    SHA512_CTX ctx;
//
//    for (int i = 0; i < 10; i++) {
//        SHA512_Init(&ctx);
//        SHA512_Update(&ctx, message, len);
//        SHA512_Final(out, &ctx);
//    }

    return 0;
}
