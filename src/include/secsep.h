#ifndef SECSEP_H
#define SECSEP_H

#include <assert.h>


#define NOINLINE __attribute__((noinline))

// Annotations for global/static variables (SecSep)
#define SECRET_SYM __attribute__((section(".secsep.secret")))
#define PUBLIC_SYM __attribute__((section(".secsep.public")))
#define SECRET_CONSTSYM __attribute__((section(".secsep.secret.ro"))) const
#define PUBLIC_CONSTSYM __attribute__((section(".secsep.public.ro"))) const
// TODO: add DECLAS_SYM after declassification is supported

// Annotations for local variables (ProSpeCT)
#if defined(PROSPECT_SECSTK) && defined(PROSPECT_PUBSTK)
#error "ProSpeCT: Both PROSPECT_SECSTK and PROSPECT_PUBSTK are defined"
#endif
#if defined(PROSPECT_SECSTK) || defined(PROSPECT_PUBSTK)
#define PROSPECT
#endif

// Since static variable cannot be const, when marking const
// local variables using ProSpeCT, we remove the const attribute
#if defined(PROSPECT)
#define PROSPECT_CONST
#else
#define PROSPECT_CONST const
#endif

#if defined(PROSPECT)
#define PROSPECT_VOLATILE volatile
#else
#define PROSPECT_VOLATILE
#endif

#ifdef PROSPECT_SECSTK
#define PUBLIC_VAR      __attribute__((section(".secsep.public"))) static
#define PUBLIC_CONSTVAR __attribute__((section(".secsep.public.ro"))) static const
#else
#define PUBLIC_VAR
#define PUBLIC_CONSTVAR
#endif

#ifdef PROSPECT_PUBSTK
#define SECRET_VAR      __attribute__((section(".secsep.secret"))) static
#define SECRET_CONSTVAR __attribute__((section(".secsep.secret.ro"))) static const
#else
#define SECRET_VAR
#define SECRET_CONSTVAR
#endif

#ifdef PROSPECT_DISABLE_DECL
// Overtainted value is stored into this secret stack variable.
// No declassification will appear, but there will be performance loss.
#define OVERTAINT_VAR SECRET_VAR
#else
// Overtainted value is stored into this public stack variable.
// No overhead, but declassification will be reported.
#define OVERTAINT_VAR PUBLIC_VAR
#endif

#endif // SECSEP_H
