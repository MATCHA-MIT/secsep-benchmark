#include <stdint.h>

#include "crypto/internal.h"

#include "secsep.h"

#define R(x, n) (((x) << (n)) | ((x) >> (32 - (n))))

#define quarter(a, b, c, d)                                                    \
  do {                                                                         \
    b ^= R(d + a, 7);                                                          \
    c ^= R(a + b, 9);                                                          \
    d ^= R(b + c, 13);                                                         \
    a ^= R(c + d, 18);                                                         \
  } while (0)

/**
 * @secsep out : @size(16);
 * @secsep in  : @valid(0, 16);
 */
void salsa20_words(uint32_t *out, uint32_t in[16]) {
  SECRET_VAR uint32_t x[4][4];
  PUBLIC_VAR int i;
  for (i = 0; i < 16; ++i)
    x[i / 4][i % 4] = in[i];
  for (i = 0; i < 10; ++i) { // 10 double rounds = 20 rounds
    // column round: quarter round on each column; start at ith element and wrap
    quarter(x[0][0], x[1][0], x[2][0], x[3][0]);
    quarter(x[1][1], x[2][1], x[3][1], x[0][1]);
    quarter(x[2][2], x[3][2], x[0][2], x[1][2]);
    quarter(x[3][3], x[0][3], x[1][3], x[2][3]);
    // row round: quarter round on each row; start at ith element and wrap
    // around
    quarter(x[0][0], x[0][1], x[0][2], x[0][3]);
    quarter(x[1][1], x[1][2], x[1][3], x[1][0]);
    quarter(x[2][2], x[2][3], x[2][0], x[2][1]);
    quarter(x[3][3], x[3][0], x[3][1], x[3][2]);
  }
  for (i = 0; i < 16; ++i)
    out[i] = x[i / 4][i % 4] + in[i];
}

/**
 * @secsep out : @size(64);
 * @secsep key : @valid(0, 32);
 */
void salsa20_block(uint8_t *out, uint8_t key[32], uint64_t nonce,
                   uint64_t index) {
  PUBLIC_CONSTVAR char c[17] = "expand 32-byte k"; // arbitrary constant
#define LE(p) ((p)[0] | ((p)[1] << 8) | ((p)[2] << 16) | ((p)[3] << 24))
  SECRET_VAR uint32_t in[16];
  in[0]  = (uint32_t)LE(c);
  in[1]  = (uint32_t)LE(key);
  in[2]  = (uint32_t)LE(key + 4);
  in[3]  = (uint32_t)LE(key + 8);
  in[4]  = (uint32_t)LE(key + 12);
  in[5]  = (uint32_t)LE(c + 4);
  in[6]  = (uint32_t)(nonce & 0xffffffff);
  in[7]  = (uint32_t)(nonce >> 32);
  in[8]  = (uint32_t)(index & 0xffffffff);
  in[9]  = (uint32_t)(index >> 32);
  in[10] = (uint32_t)LE(c + 8);
  in[11] = (uint32_t)LE(key + 16);
  in[12] = (uint32_t)LE(key + 20);
  in[13] = (uint32_t)LE(key + 24);
  in[14] = (uint32_t)LE(key + 28);
  in[15] = (uint32_t)LE(c + 12);
  SECRET_VAR uint32_t wordout[16];
  salsa20_words(wordout, in);
  PUBLIC_VAR int i;
  for (i = 0; i < 64; ++i)
    out[i] = 0xff & (wordout[i / 4] >> (8 * (i % 4)));
}

/**
 * @secsep message : @size(mlen), @valid(0, mlen);
 * @secsep mlen    : @taint[0];
 * @secsep key     : @valid(0, 32);
 */
NOINLINE
void salsa20(uint8_t *message, uint64_t mlen, uint8_t key[32], uint64_t nonce) {
  PUBLIC_VAR int i;
  SECRET_VAR uint8_t block[64];
  OPENSSL_memset(block, 0, sizeof(block));
  for (i = 0; i < mlen; i++) {
    if (i % 64 == 0)
      salsa20_block(block, key, nonce, i / 64);
    message[i] ^= block[i % 64];
  }
}

SECRET_SYM uint8_t key[32] = {8, 1, 2, 3, 4, 5, 6, 7, 7, 6, 5, 4, 3, 2, 1, 8,
                   8, 1, 2, 3, 4, 5, 6, 7, 7, 6, 5, 4, 3, 2, 1, 8};
SECRET_SYM uint64_t nonce = 0;
SECRET_SYM uint8_t msg[128] = {
    8, 1, 2, 3, 4, 5, 6, 7, 7, 6, 5, 4, 3, 2, 1, 8, 8, 1, 2, 3, 4, 5,
    6, 7, 7, 6, 5, 4, 3, 2, 1, 8, 8, 1, 2, 3, 4, 5, 6, 7, 7, 6, 5, 4,
    3, 2, 1, 8, 8, 1, 2, 3, 4, 5, 6, 7, 7, 6, 5, 4, 3, 2, 1, 8, 8, 1,
    2, 3, 4, 5, 6, 7, 7, 6, 5, 4, 3, 2, 1, 8, 8, 1, 2, 3, 4, 5, 6, 7,
    7, 6, 5, 4, 3, 2, 1, 8, 8, 1, 2, 3, 4, 5, 6, 7, 7, 6, 5, 4, 3, 2,
    1, 8, 8, 1, 2, 3, 4, 5, 6, 7, 7, 6, 5, 4, 3, 2, 1, 8,
};

/** @secsep_default */
int main() {
  PUBLIC_VAR int t;
  for (t = 0; t < 100; t++)
    salsa20(msg, sizeof(msg) - (t & 15), key, nonce);
  return 0;
}
