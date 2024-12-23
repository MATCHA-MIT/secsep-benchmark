//
// Created by Shixin Song on 2023/12/23.
//

#ifndef GEM5_BENCHMARKS_ED25519_H
#define GEM5_BENCHMARKS_ED25519_H

#include <stdint.h>
#include <stddef.h>
#include <string.h>
#include <assert.h>

#define NOINLINE __attribute__((noinline))

#define OPENSSL_UNUSED __attribute__((unused))
#define OPENSSL_INLINE static inline OPENSSL_UNUSED
OPENSSL_INLINE void FIPS_service_indicator_update_state(void) {}

static inline int OPENSSL_memcmp(const void *s1, const void *s2, size_t n) {
    if (n == 0) {
        return 0;
    }

    return memcmp(s1, s2, n);
}

static inline void *OPENSSL_memcpy(void *dst, const void *src, size_t n) {
    if (n == 0) {
        return dst;
    }

    return memcpy(dst, src, n);
}

static inline void *OPENSSL_memmove(void *dst, const void *src, size_t n) {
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

static inline uint64_t CRYPTO_load_u64_be(const void *ptr);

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

int CRYPTO_memcmp(const void *in_a, const void *in_b, size_t len);

#ifndef SHA512_ASM
static const uint64_t K512[80] = {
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
static void sha512_block_data_order(uint64_t *state, const uint8_t *in,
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

static void sha512_block_data_order(uint64_t *state, const uint8_t *in,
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
typedef struct sha512_state_st SHA512_CTX;

NOINLINE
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

int SHA512_Update(SHA512_CTX *c, const void *in_data, size_t len);

static int sha512_final_impl(uint8_t *out, size_t md_len, SHA512_CTX *sha);

NOINLINE
int SHA512_Final(uint8_t out[SHA512_DIGEST_LENGTH], SHA512_CTX *sha) {
    // Ideally we would assert |sha->md_len| is |SHA512_DIGEST_LENGTH| to match
    // the size hint, but calling code often pairs |SHA384_Init| with
    // |SHA512_Final| and expects |sha->md_len| to carry the size over.
    //
    // TODO(davidben): Add an assert and fix code to match them up.
    return sha512_final_impl(out, sha->md_len, sha);
}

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

uint8_t *SHA512(const uint8_t *data, size_t len,
                uint8_t out[SHA512_DIGEST_LENGTH]);

#  define FIAT_25519_FIAT_INLINE __inline__
#  define FIAT_25519_FIAT_EXTENSION __extension__
typedef uint64_t fiat_25519_tight_field_element[5];
typedef uint64_t fiat_25519_loose_field_element[5];
FIAT_25519_FIAT_EXTENSION typedef unsigned __int128 fiat_25519_uint128;
typedef unsigned char fiat_25519_uint1;
typedef unsigned char fiat_25519_int1;

static FIAT_25519_FIAT_INLINE void fiat_25519_carry(fiat_25519_tight_field_element out1, const fiat_25519_loose_field_element arg1);

static FIAT_25519_FIAT_INLINE void fiat_25519_add(fiat_25519_loose_field_element out1, const fiat_25519_tight_field_element arg1, const fiat_25519_tight_field_element arg2);

static FIAT_25519_FIAT_INLINE void fiat_25519_sub(fiat_25519_loose_field_element out1, const fiat_25519_tight_field_element arg1, const fiat_25519_tight_field_element arg2);

static FIAT_25519_FIAT_INLINE void fiat_25519_carry_mul(fiat_25519_tight_field_element out1, const fiat_25519_loose_field_element arg1, const fiat_25519_loose_field_element arg2);

static FIAT_25519_FIAT_INLINE void fiat_25519_carry_square(fiat_25519_tight_field_element out1, const fiat_25519_loose_field_element arg1);

static FIAT_25519_FIAT_INLINE void fiat_25519_subborrowx_u51(uint64_t* out1, fiat_25519_uint1* out2, fiat_25519_uint1 arg1, uint64_t arg2, uint64_t arg3);

static __inline__ uint64_t fiat_25519_value_barrier_u64(uint64_t a);

static FIAT_25519_FIAT_INLINE void fiat_25519_cmovznz_u64(uint64_t* out1, fiat_25519_uint1 arg1, uint64_t arg2, uint64_t arg3);

static FIAT_25519_FIAT_INLINE void fiat_25519_addcarryx_u51(uint64_t* out1, fiat_25519_uint1* out2, fiat_25519_uint1 arg1, uint64_t arg2, uint64_t arg3);

static FIAT_25519_FIAT_INLINE void fiat_25519_selectznz(uint64_t out1[5], fiat_25519_uint1 arg1, const uint64_t arg2[5], const uint64_t arg3[5]);

static FIAT_25519_FIAT_INLINE void fiat_25519_to_bytes(uint8_t out1[32], const fiat_25519_tight_field_element arg1);

static FIAT_25519_FIAT_INLINE void fiat_25519_from_bytes(fiat_25519_tight_field_element out1, const uint8_t arg1[32]);

static FIAT_25519_FIAT_INLINE void fiat_25519_opp(fiat_25519_loose_field_element out1, const fiat_25519_tight_field_element arg1);

static FIAT_25519_FIAT_INLINE void fiat_25519_carry_scmul_121666(fiat_25519_tight_field_element out1, const fiat_25519_loose_field_element arg1);

static uint64_t load_3(const uint8_t *in);

static uint64_t load_4(const uint8_t *in);

typedef struct fe { uint64_t v[5]; } fe;
typedef struct fe_loose { uint64_t v[5]; } fe_loose;

typedef struct {
    fe X;
    fe Y;
    fe Z;
} ge_p2;

typedef struct {
    fe X;
    fe Y;
    fe Z;
    fe T;
} ge_p3;

typedef struct {
    fe_loose X;
    fe_loose Y;
    fe_loose Z;
    fe_loose T;
} ge_p1p1;

typedef struct {
    fe_loose yplusx;
    fe_loose yminusx;
    fe_loose xy2d;
} ge_precomp;

typedef struct {
    fe_loose YplusX;
    fe_loose YminusX;
    fe_loose Z;
    fe_loose T2d;
} ge_cached;

typedef uint64_t fe_limb_t;
#define FE_NUM_LIMBS 5
#define assert_fe(f)                                                    \
  do {                                                                  \
    for (unsigned _assert_fe_i = 0; _assert_fe_i < 5; _assert_fe_i++) { \
      assert(f[_assert_fe_i] <= UINT64_C(0x8cccccccccccc));             \
    }                                                                   \
  } while (0)
#define assert_fe_loose(f)                                              \
  do {                                                                  \
    for (unsigned _assert_fe_i = 0; _assert_fe_i < 5; _assert_fe_i++) { \
      assert(f[_assert_fe_i] <= UINT64_C(0x1a666666666664));            \
    }                                                                   \
  } while (0)

static void fe_frombytes_strict(fe *h, const uint8_t s[32]) {
    // |fiat_25519_from_bytes| requires the top-most bit be clear.
    assert((s[31] & 0x80) == 0);
    fiat_25519_from_bytes(h->v, s);
    assert_fe(h->v);
}

static void fe_frombytes(fe *h, const uint8_t s[32]);

NOINLINE
static void fe_tobytes(uint8_t s[32], const fe *f) {
    assert_fe(f->v);
    fiat_25519_to_bytes(s, f->v);
}

// h = 0
static void fe_0(fe *h) {
    OPENSSL_memset(h, 0, sizeof(fe));
}

static void fe_loose_0(fe_loose *h) {
    OPENSSL_memset(h, 0, sizeof(fe_loose));
}

// h = 1
static void fe_1(fe *h) {
    OPENSSL_memset(h, 0, sizeof(fe));
    h->v[0] = 1;
}

static void fe_loose_1(fe_loose *h) {
    OPENSSL_memset(h, 0, sizeof(fe_loose));
    h->v[0] = 1;
}

// h = f + g
// Can overlap h with f or g.
static void fe_add(fe_loose *h, const fe *f, const fe *g) {
    assert_fe(f->v);
    assert_fe(g->v);
    fiat_25519_add(h->v, f->v, g->v);
    assert_fe_loose(h->v);
}

// h = f - g
// Can overlap h with f or g.
static void fe_sub(fe_loose *h, const fe *f, const fe *g) {
    assert_fe(f->v);
    assert_fe(g->v);
    fiat_25519_sub(h->v, f->v, g->v);
    assert_fe_loose(h->v);
}

static void fe_carry(fe *h, const fe_loose* f) {
    assert_fe_loose(f->v);
    fiat_25519_carry(h->v, f->v);
    assert_fe(h->v);
}

static void fe_mul_impl(fe_limb_t out[FE_NUM_LIMBS],
                        const fe_limb_t in1[FE_NUM_LIMBS],
                        const fe_limb_t in2[FE_NUM_LIMBS]) {
    assert_fe_loose(in1);
    assert_fe_loose(in2);
    fiat_25519_carry_mul(out, in1, in2);
    assert_fe(out);
}

static void fe_mul_impl_self1(fe_limb_t out[FE_NUM_LIMBS],
                        const fe_limb_t in2[FE_NUM_LIMBS]) {
    // out = in1
    assert_fe_loose(out);
    assert_fe_loose(in2);
    fiat_25519_carry_mul(out, out, in2);
    assert_fe(out);
}

static void fe_mul_impl_self2(fe_limb_t out[FE_NUM_LIMBS],
                        const fe_limb_t in1[FE_NUM_LIMBS]) {
    // out = in2
    assert_fe_loose(in1);
    assert_fe_loose(out);
    fiat_25519_carry_mul(out, in1, out);
    assert_fe(out);
}

static FIAT_25519_FIAT_INLINE void fe_mul_ltt(fe_loose *h, const fe *f, const fe *g) {
    fe_mul_impl(h->v, f->v, g->v);
}

static void fe_mul_llt(fe_loose *h, const fe_loose *f, const fe *g) {
    fe_mul_impl(h->v, f->v, g->v);
}

static void fe_mul_llt_self1(fe_loose *h, const fe *g) {
    fe_mul_impl_self1(h->v, g->v);
}

static void fe_mul_ttt(fe *h, const fe *f, const fe *g) {
    fe_mul_impl(h->v, f->v, g->v);
}

static void fe_mul_ttt_self1(fe *h, const fe *g) {
    fe_mul_impl_self1(h->v, g->v);
}

static void fe_mul_ttt_self2(fe *h, const fe *f) {
    fe_mul_impl_self2(h->v, f->v);
}

static void fe_mul_tlt(fe *h, const fe_loose *f, const fe *g) {
    fe_mul_impl(h->v, f->v, g->v);
}

static void fe_mul_tlt_self2(fe *h, const fe_loose *f) {
    fe_mul_impl_self2(h->v, f->v);
}

static void fe_mul_ttl(fe *h, const fe *f, const fe_loose *g) {
    fe_mul_impl(h->v, f->v, g->v);
}

static void fe_mul_ttl_self1(fe *h, const fe_loose *g) {
    fe_mul_impl_self1(h->v, g->v);
}

static void fe_mul_tll(fe *h, const fe_loose *f, const fe_loose *g) {
    fe_mul_impl(h->v, f->v, g->v);
}

static void fe_sq_tl(fe *h, const fe_loose *f) {
    assert_fe_loose(f->v);
    fiat_25519_carry_square(h->v, f->v);
    assert_fe(h->v);
}

static void fe_sq_tt(fe *h, const fe *f) {
    assert_fe_loose(f->v);
    fiat_25519_carry_square(h->v, f->v);
    assert_fe(h->v);
}

static void fe_sq_tt_self(fe *h) {
    assert_fe_loose(h->v);
    fiat_25519_carry_square(h->v, h->v);
    assert_fe(h->v);
}

// Replace (f,g) with (g,f) if b == 1;
// replace (f,g) with (f,g) if b == 0.
//
// Preconditions: b in {0,1}.
static void fe_cswap(fe *f, fe *g, fe_limb_t b);

static void fe_mul121666(fe *h, const fe_loose *f) {
    assert_fe_loose(f->v);
    fiat_25519_carry_scmul_121666(h->v, f->v);
    assert_fe(h->v);
}

// h = -f
static void fe_neg(fe_loose *h, const fe *f) {
    assert_fe(f->v);
    fiat_25519_opp(h->v, f->v);
    assert_fe_loose(h->v);
}

// Replace (f,g) with (g,g) if b == 1;
// replace (f,g) with (f,g) if b == 0.
//
// Preconditions: b in {0,1}.
static void fe_cmov(fe_loose *f, const fe_loose *g, fe_limb_t b);

// h = f
static void fe_copy(fe *h, const fe *f) {
    OPENSSL_memmove(h, f, sizeof(fe));
}

static void fe_copy_lt(fe_loose *h, const fe *f) {
    static_assert(sizeof(fe_loose) == sizeof(fe), "fe and fe_loose mismatch");
    OPENSSL_memmove(h, f, sizeof(fe));
}

static void fe_loose_invert(fe *out, const fe_loose *z);

static void fe_invert(fe *out, const fe *z);

// return 0 if f == 0
// return 1 if f != 0
static int fe_isnonzero(const fe_loose *f);

// return 1 if f is in {1,3,5,...,q-2}
// return 0 if f is in {0,2,4,...,q-1}
static int fe_isnegative(const fe *f);

static void fe_sq2_tt(fe *h, const fe *f);

static void fe_pow22523(fe *out, const fe *z);


static void ge_madd(ge_p1p1 *r, const ge_p3 *p, const ge_precomp *q);

static void ge_p2_dbl(ge_p1p1 *r, const ge_p2 *p);

static void ge_p3_0(ge_p3 *h) {
    fe_0(&h->X);
    fe_1(&h->Y);
    fe_1(&h->Z);
    fe_0(&h->T);
}

static void ge_p3_dbl(ge_p1p1 *r, const ge_p3 *p);

static void ge_p3_tobytes(uint8_t s[32], const ge_p3 *h);

static void ge_p3_to_p2(ge_p2 *r, const ge_p3 *p) {
    fe_copy(&r->X, &p->X);
    fe_copy(&r->Y, &p->Y);
    fe_copy(&r->Z, &p->Z);
}

NOINLINE
void x25519_ge_p1p1_to_p2(ge_p2 *r, const ge_p1p1 *p) {
    fe_mul_tll(&r->X, &p->X, &p->T);
    fe_mul_tll(&r->Y, &p->Y, &p->Z);
    fe_mul_tll(&r->Z, &p->Z, &p->T);
}

NOINLINE
void x25519_ge_p1p1_to_p3(ge_p3 *r, const ge_p1p1 *p) {
    fe_mul_tll(&r->X, &p->X, &p->T);
    fe_mul_tll(&r->Y, &p->Y, &p->Z);
    fe_mul_tll(&r->Z, &p->Z, &p->T);
    fe_mul_tll(&r->T, &p->X, &p->Y);
}

static inline int64_t int64_lshift21(int64_t a) {
    return (int64_t)((uint64_t)a << 21);
}

void x25519_sc_reduce(uint8_t s[64]);

#if defined(OPENSSL_SMALL)

void x25519_ge_scalarmult_base(ge_p3 *h, const uint8_t a[32]) {
  x25519_ge_scalarmult_small_precomp(h, a, k25519SmallPrecomp);
}

#else

typedef uint64_t crypto_word_t;

static inline crypto_word_t constant_time_msb_w(crypto_word_t a) {
    return 0u - (a >> (sizeof(a) * 8 - 1));
}

static inline crypto_word_t constant_time_is_zero_w(crypto_word_t a) {
    // Here is an SMT-LIB verification of this formula:
    //
    // (define-fun is_zero ((a (_ BitVec 32))) (_ BitVec 32)
    //   (bvand (bvnot a) (bvsub a #x00000001))
    // )
    //
    // (declare-fun a () (_ BitVec 32))
    //
    // (assert (not (= (= #x00000001 (bvlshr (is_zero a) #x0000001f)) (= a #x00000000))))
    // (check-sat)
    // (get-model)
    return constant_time_msb_w(~a & (a - 1));
}

static inline crypto_word_t value_barrier_w(crypto_word_t a) {
#if defined(__GNUC__) || defined(__clang__)
    __asm__("" : "+r"(a) : /* no inputs */);
#endif
    return a;
}

static inline void constant_time_conditional_memxor(void *dst, const void *src,
                                                    const size_t n,
                                                    const crypto_word_t mask);

static inline crypto_word_t constant_time_eq_w(crypto_word_t a,
                                               crypto_word_t b) {
    return constant_time_is_zero_w(a ^ b);
}

static void cmov(ge_precomp *t, const ge_precomp *u, uint8_t b) {
    fe_cmov(&t->yplusx, &u->yplusx, b);
    fe_cmov(&t->yminusx, &u->yminusx, b);
    fe_cmov(&t->xy2d, &u->xy2d, b);
}

static void table_select(ge_precomp *t, const int pos, const signed char b);

// h = a * B
// where a = a[0]+256*a[1]+...+256^31 a[31]
// B is the Ed25519 base point (x,4/5) with x positive.
//
// Preconditions:
//   a[31] <= 127
void x25519_ge_scalarmult_base(ge_p3 *h, const uint8_t a[32]);

#endif

static void sc_muladd(uint8_t *s, const uint8_t *a, const uint8_t *b,
                      const uint8_t *c);

int ED25519_sign(uint8_t out_sig[64], const uint8_t *message,
                 size_t message_len, const uint8_t private_key[64]);


#endif //GEM5_BENCHMARKS_ED25519_H
