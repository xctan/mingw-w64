/**
 * This file has no copyright assigned and is placed in the Public Domain.
 * This file is part of the mingw-w64 runtime package.
 * No warranty is given; refer to the file DISCLAIMER.PD within this package.
 */
#include <math.h>
#include <stdint.h>

float truncf(float x) {
  union { float f; uint32_t u; } v = { x };
  int exp = (int)((v.u >> 23) & 0xff) - 127;
  if (exp < 0) {
    v.u &= 1U << 31;
    return v.f;
  }
  if (exp >= 23)
    return x;
  uint32_t mask = (1U << (23 - exp)) - 1;
  v.u &= ~mask;
  return v.f;
}
