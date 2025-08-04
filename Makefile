LIB := third_party
SRC := src
OUT := bench
BENCH := $(SRC)/bench
CC := @python3 scripts/compile_benchmark.py
FLAGS := -D NDEBUG

INCLUDES := -I $(SRC)/ \
			-I $(SRC)/include/ \
			-I $(LIB)/boringssl/src/include/ \


all: clean ed25519_sign ed25519_verify poly1305 poly1305_clean sha512 x25519 chacha20 salsa20 djbsort djbsort_simple

paper: salsa20 sha512 chacha20 poly1305_clean x25519 ed25519_sign

chacha20: $(BENCH)/bench_chacha20.c
	$(CC) -O 3 $(INCLUDES) $(FLAGS) -p -o $(OUT)/$@/ $@ $^

x25519: $(BENCH)/bench_x25519.c
	$(CC) -O 3 $(INCLUDES) $(FLAGS) -p -o $(OUT)/$@/ $@ $^

ed25519_sign: $(BENCH)/bench_ed25519_sign.c
	$(CC) -O 3 $(INCLUDES) $(FLAGS) -p -o $(OUT)/$@/ $@ $^

ed25519_verify: $(BENCH)/bench_ed25519_verify.c
	$(CC) -O 3 $(INCLUDES) $(FLAGS) -p -o $(OUT)/$@/ $@ $^

sha512: $(BENCH)/bench_sha512.c
	$(CC) -O 3 $(INCLUDES) $(FLAGS) -p -o $(OUT)/$@/ $@ $^

salsa20: $(BENCH)/bench_salsa20.c
	$(CC) -O 3 $(INCLUDES) $(FLAGS) -p -o $(OUT)/$@/ $@ $^

poly1305: $(BENCH)/bench_poly1305.c
	$(CC) -O 3 $(INCLUDES) $(FLAGS) -p -o $(OUT)/$@/ $@ $^

poly1305_clean: $(BENCH)/bench_poly1305_clean.c
	$(CC) -O 3 $(INCLUDES) $(FLAGS) -p -o $(OUT)/$@/ $@ $^

djbsort: $(BENCH)/bench_djbsort.c
	$(CC) -O 3 $(INCLUDES) $(FLAGS) -p -o $(OUT)/$@/ $@ $^

djbsort_simple: $(BENCH)/bench_djbsort_simple.c
	$(CC) -O 3 $(INCLUDES) $(FLAGS) -p -o $(OUT)/$@/ $@ $^

clean:
	rm -rf $(OUT) | true
