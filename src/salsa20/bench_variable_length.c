#include <stdio.h>
#include <stdint.h> // we use 32-bit words
#include <malloc.h>

// rotate x to left by n bits, the bits that go over the left edge reappear on the right
#define R(x,n) (((x) << (n)) | ((x) >> (32-(n))))

// addition wraps modulo 2^32
// the choice of 7,9,13,18 "doesn't seem very important" (spec)
#define quarter(a,b,c,d) do {\
	b ^= R(d+a, 7);\
	c ^= R(a+b, 9);\
	d ^= R(b+c, 13);\
	a ^= R(c+d, 18);\
} while (0)

void salsa20_words(uint32_t *out, uint32_t in[16]) {
	uint32_t x[4][4];
	int i;
	for (i=0; i<16; ++i) x[i/4][i%4] = in[i];
	for (i=0; i<10; ++i) { // 10 double rounds = 20 rounds
		// column round: quarter round on each column; start at ith element and wrap
		quarter(x[0][0], x[1][0], x[2][0], x[3][0]);
		quarter(x[1][1], x[2][1], x[3][1], x[0][1]);
		quarter(x[2][2], x[3][2], x[0][2], x[1][2]);
		quarter(x[3][3], x[0][3], x[1][3], x[2][3]);
		// row round: quarter round on each row; start at ith element and wrap around
		quarter(x[0][0], x[0][1], x[0][2], x[0][3]);
		quarter(x[1][1], x[1][2], x[1][3], x[1][0]);
		quarter(x[2][2], x[2][3], x[2][0], x[2][1]);
		quarter(x[3][3], x[3][0], x[3][1], x[3][2]);
	}
	for (i=0; i<16; ++i) out[i] = x[i/4][i%4] + in[i];
}

// inputting a key, message nonce, keystream index and constants to that transormation
void salsa20_block(uint8_t *out, uint8_t key[32], uint64_t nonce, uint64_t index) {
	static const char c[16] = "expand 32-byte k"; // arbitrary constant
	#define LE(p) ( (p)[0] | ((p)[1]<<8) | ((p)[2]<<16) | ((p)[3]<<24) )
	uint32_t in[16] = {LE(c),            LE(key),    LE(key+4),        LE(key+8),
	                   LE(key+12),       LE(c+4),    nonce&0xffffffff, nonce>>32,
	                   index&0xffffffff, index>>32,  LE(c+8),          LE(key+16),
	                   LE(key+20),       LE(key+24), LE(key+28),       LE(c+12)};
	uint32_t wordout[16];
	salsa20_words(wordout, in);
	int i;
	for (i=0; i<64; ++i) out[i] = 0xff & (wordout[i/4] >> (8*(i%4)));
}

// enc/dec: xor a message with transformations of key, a per-message nonce and block index
void salsa20(uint8_t *message, uint64_t mlen, uint8_t key[32], uint64_t nonce) {
	int i;
	uint8_t block[64];
	for (i=0; i<mlen; i++) {
		if (i%64 == 0) salsa20_block(block, key, nonce, i/64);
		message[i] ^= block[i%64];
	}
}

//Set 2, vector# 0:
//                         key = 00000000000000000000000000000000
//                               00000000000000000000000000000000
//                          IV = 0000000000000000
//               stream[0..63] = 9A97F65B9B4C721B960A672145FCA8D4
//                               E32E67F9111EA979CE9C4826806AEEE6
//                               3DE9C0DA2BD7F91EBCB2639BF989C625
//                               1B29BF38D39A9BDCE7C55F4B2AC12A39

#define TURNS 0x100
#define LEN 0x200

// random permutation of 0..255
__attribute__((section("secret"))) uint64_t y[TURNS] = {
        106, 183, 172, 245, 169, 185, 203, 115, 228, 214, 216, 209, 149, 126, 198, 54,
        224, 76, 251, 194, 249, 24, 112, 207, 86, 240, 36, 56, 41, 250, 223, 237,
        96, 147, 161, 212, 158, 9, 60, 3, 239, 91, 170, 167, 139, 220, 64, 100,
        211, 186, 196, 181, 65, 52, 119, 234, 192, 132, 247, 74, 180, 92, 82, 0,
        72, 22, 101, 40, 162, 246, 5, 66, 173, 103, 201, 120, 15, 248, 164, 210,
        225, 227, 105, 131, 141, 53, 226, 195, 174, 116, 69, 16, 123, 253, 99, 215,
        94, 57, 148, 175, 134, 39, 88, 25, 229, 129, 27, 79, 97, 217, 114, 163,
        200, 156, 50, 93, 230, 128, 1, 55, 242, 49, 67, 45, 213, 77, 19, 11,
        160, 153, 109, 4, 138, 95, 6, 187, 244, 243, 37, 32, 190, 121, 152, 7,
        155, 85, 168, 111, 178, 61, 21, 252, 81, 104, 13, 254, 34, 145, 140, 218,
        184, 238, 10, 202, 219, 29, 205, 179, 58, 165, 98, 151, 12, 133, 71, 59,
        157, 143, 47, 235, 90, 159, 241, 189, 43, 70, 255, 142, 46, 182, 118, 8,
        122, 2, 125, 17, 30, 127, 14, 35, 124, 48, 63, 75, 166, 232, 87, 44,
        31, 136, 233, 135, 137, 208, 78, 144, 51, 176, 197, 117, 68, 62, 33, 193,
        108, 38, 206, 236, 42, 26, 231, 89, 107, 222, 83, 199, 188, 154, 102, 150,
        84, 110, 73, 221, 28, 23, 80, 204, 130, 18, 113, 191, 171, 20, 177, 146
};

__attribute__((section("secret"))) uint8_t key[32] = {0};
__attribute__((section("secret"))) uint64_t nonce = 0;
__attribute__((section("secret"))) uint8_t msg[LEN] = {0};

int  main () {
    int i;
    int *array = malloc(20 * (sizeof (int)));
    for (i = 0; i < 20; i++) {
        array[i] += array[(i + 19) % 20];
    }
    printf("array is at %p, i is at %p\n", array, &i);
    free(array);
    for (i = 0; i < TURNS >> 2; i++) {
        salsa20(msg, y[i], key, nonce);
    }
//	salsa20(msg, sizeof(msg), key, nonce);
//	int i; for (i=0; i<sizeof(msg); ++i) printf("%02X", msg[i]); printf("\n");
}
