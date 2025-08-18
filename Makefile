BORINGSSL_SNAPSHOT := third_party/boringssl
SRC := src
BENCH := $(SRC)/bench
OUT := bench
CC := @python3 scripts/compile_benchmark.py
FLAGS := -D NDEBUG -D OPENSSL_NO_ASM

INCLUDES := -I $(SRC)/include/                \
			-I $(SRC)/boringssl/include       \
			-I $(SRC)/boringssl/              \
			-I $(BORINGSSL_SNAPSHOT)/include/ \
			-I $(BORINGSSL_SNAPSHOT)/

all: clean paper

paper: salsa20 sha512 chacha20 x25519 poly1305_clean ed25519_sign

salsa20: $(BENCH)/bench_salsa20.c
	$(CC) -O 3 $(INCLUDES) $(FLAGS) -p -o $(OUT)/$@/ $@ $^

sha512: $(BENCH)/bench_sha512.c
	$(CC) -O 3 $(INCLUDES) $(FLAGS) -p -o $(OUT)/$@/ $@ $^

chacha20: $(BENCH)/bench_chacha20.c
	$(CC) -O 3 $(INCLUDES) $(FLAGS) -p -o $(OUT)/$@/ $@ $^

x25519: $(BENCH)/bench_x25519.c
	$(CC) -O 3 $(INCLUDES) $(FLAGS) -p -o $(OUT)/$@/ $@ $^

poly1305_clean: $(BENCH)/bench_poly1305_clean.c
	$(CC) -O 3 $(INCLUDES) $(FLAGS) -p -o $(OUT)/$@/ $@ $^

ed25519_sign: $(BENCH)/bench_ed25519_sign.c
	$(CC) -O 3 $(INCLUDES) $(FLAGS) -p -o $(OUT)/$@/ $@ $^

clean:
	rm -rf $(OUT) | true
