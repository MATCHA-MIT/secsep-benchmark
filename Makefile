BORINGSSL_SNAPSHOT := third_party/boringssl
SRC := src
BENCH_ENTRIES := $(SRC)/entry
OUT := analysis
BUILD_SCALE := @python3 scripts/build_scale.py
CC := @python3 scripts/compile_benchmark.py
FLAGS := -D NDEBUG -D OPENSSL_NO_ASM

INCLUDES := -I $(SRC)/include/                \
			-I $(SRC)/boringssl/include       \
			-I $(SRC)/boringssl/              \
			-I $(BORINGSSL_SNAPSHOT)/include/ \
			-I $(BORINGSSL_SNAPSHOT)/         \
			-I $(BORINGSSL_SNAPSHOT)/gen

all: paper

build:
	$(BUILD_SCALE)

paper: build salsa20 sha512 chacha20 x25519 poly1305 ed25519_sign

clean:
	rm -rf $(OUT) | true

salsa20: $(BENCH_ENTRIES)/bench_salsa20.c | build
	$(CC) -O 3 $(INCLUDES) $(FLAGS) -p -o $(OUT)/$@/ $@ $^

sha512: $(BENCH_ENTRIES)/bench_sha512.c | build
	$(CC) -O 3 $(INCLUDES) $(FLAGS) -p -o $(OUT)/$@/ $@ $^

chacha20: $(BENCH_ENTRIES)/bench_chacha20.c | build
	$(CC) -O 3 $(INCLUDES) $(FLAGS) -p -o $(OUT)/$@/ $@ $^

x25519: $(BENCH_ENTRIES)/bench_x25519.c | build
	$(CC) -O 3 $(INCLUDES) $(FLAGS) -p -o $(OUT)/$@/ $@ $^

poly1305: $(BENCH_ENTRIES)/bench_poly1305.c | build
	$(CC) -O 3 $(INCLUDES) $(FLAGS) -p -o $(OUT)/$@/ $@ $^

ed25519_sign: $(BENCH_ENTRIES)/bench_ed25519_sign.c | build
	$(CC) -O 3 $(INCLUDES) $(FLAGS) -p -o $(OUT)/$@/ $@ $^


.PHONY: all build paper clean salsa20 sha512 chacha20 x25519 poly1305 ed25519_sign
