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
#ifdef PROSPECT_COUNTANNO
  // Enable both public and secret annotations.
  // Use different types of attribute to distinguish them without requiring
  // clangml to parse each attribute (seems unsupported in clangml 4.8.0).
  #define PROSPECT_SECSTK
  #define PROSPECT_PUBSTK
#else
  #if defined(PROSPECT_SECSTK) && defined(PROSPECT_PUBSTK)
    #error "ProSpeCT: Both PROSPECT_SECSTK and PROSPECT_PUBSTK are defined"
  #endif
#endif

#if defined(PROSPECT_SECSTK) || defined(PROSPECT_PUBSTK)
  #define PROSPECT
#endif

#ifdef PROSPECT_SECSTK
  #ifdef PROSPECT_COUNTANNO
    #define TRICK_ATTR_PUB __attribute__((deprecated)) __attribute__((used))
  #else
    #define TRICK_ATTR_PUB
  #endif
  #define PUBLIC_VAR       TRICK_ATTR_PUB __attribute__((section(".secsep.public"))) static
  #define PUBLIC_CONSTVAR  TRICK_ATTR_PUB __attribute__((section(".secsep.public.ro"))) static const
#else
  #define PUBLIC_VAR
  #define PUBLIC_CONSTVAR
#endif

#ifdef PROSPECT_PUBSTK
  #ifdef PROSPECT_COUNTANNO
    #define TRICK_ATTR_SEC __attribute__((deprecated)) __attribute__((unused))
  #else
    #define TRICK_ATTR_SEC
  #endif
  #define SECRET_VAR       TRICK_ATTR_SEC __attribute__((section(".secsep.secret"))) static
  #define SECRET_CONSTVAR  TRICK_ATTR_SEC __attribute__((section(".secsep.secret.ro"))) static const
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
