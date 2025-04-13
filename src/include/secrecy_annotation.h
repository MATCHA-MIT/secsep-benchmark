#ifndef PROSPECT_ANNOTATION_H
#define PROSPECT_ANNOTATION_H

#include <assert.h>

#if defined(SECRET_STACK) && defined(PUBLIC_STACK)
#error "Both SECRET_STACK and PUBLIC_STACK are defined"
#endif
#if !defined(SECRET_STACK) && !defined(PUBLIC_STACK)
#error "Neither SECRET_STACK nor PUBLIC_STACK is defined, expecting one of them"
#endif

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

#ifdef DISABLE_DECL
// Overtainted value is stored into this secret stack variable.
// No declassification will appear, but there will be performance loss.
#define OVERTAINT_VAR SECRET_VAR
#else
// Overtainted value is stored into this public stack variable.
// No overhead, but declassification will be reported.
#define OVERTAINT_VAR PUBLIC_VAR
#endif

#endif // PROSPECT_ANNOTATION_H
