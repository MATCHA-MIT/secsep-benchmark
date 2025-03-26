//
// Created by shixinsong on 3/25/25.
//
#include <stdio.h>

// Usage: Compile with -DPUBLIC_STACK (or -DSECRET_STACK) will define PUBLIC_STACK (or SECRET_STACK)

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

int main() {
    PUBLIC_VAR int public = 0;
    SECRET_VAR int secret = 1;

    printf("Public address: %p\n", &public);
    printf("Secret address: %p\n", &secret);
}