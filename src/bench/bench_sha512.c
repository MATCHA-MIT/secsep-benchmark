#include <stdint.h>

#include "crypto/err/err.c"
#include "crypto/err/err_data.c"
#include "crypto/mem.c"
#include "crypto/thread_none.c"
#include "sha512/sha512.c"

#define SECRET __attribute__((section("secret")))
#define PUBLIC __attribute__((section("public")))

SECRET uint8_t message[256] = {
    6,   227, 20,  129, 15,  235, 96,  155, 217, 17,  250, 88,  254, 109, 231,
    72,  244, 238, 216, 124, 5,   24,  253, 233, 137, 18,  160, 19,  224, 235,
    184, 51,  244, 238, 216, 124, 5,   24,  253, 233, 120, 43,  96,  173, 68,
    214, 96,  23,  217, 17,  250, 88,  254, 109, 231, 72,  244, 238, 216, 124,
    5,   24,  253, 233, 137, 18,  160, 19,  224, 235, 184, 51,  60,  8,   29,
    183, 248, 173, 157, 171, 241, 190, 226, 21,  51,  41,  240, 134, 94,  2,
    99,  170, 5,   180, 244, 225, 94,  2,   99,  170, 5,   180, 244, 225, 120,
    43,  96,  173, 68,  214, 96,  23,  217, 17,  250, 88,  254, 109, 231, 72,
    60,  8,   29,  183, 248, 173, 157, 171};

SECRET uint8_t out[SHA512_DIGEST_LENGTH];

int main() {
  for (int t = 0; t < 100; t++)
    SHA512(message, sizeof(message) - (t & 15), out);

  return 0;
}
