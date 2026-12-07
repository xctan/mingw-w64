/**
 * This file has no copyright assigned and is placed in the Public Domain.
 * This file is part of the mingw-w64 runtime package.
 * No warranty is given; refer to the file DISCLAIMER.PD within this package.
 */
#include <math.h>
#include <stdint.h>

double trunc(double x) {
  union { double d; uint64_t u; } v = { x };
  int exp = (int)((v.u >> 52) & 0x7ff) - 1023;
  if (exp < 0) {
    v.u &= 1ULL << 63;
    return v.d;
  }
  if (exp >= 52)
    return x;
  uint64_t mask = (1ULL << (52 - exp)) - 1;
  v.u &= ~mask;
  return v.d;
}
