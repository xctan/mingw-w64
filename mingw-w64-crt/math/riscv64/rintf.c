/**
 * This file has no copyright assigned and is placed in the Public Domain.
 * This file is part of the mingw-w64 runtime package.
 * No warranty is given; refer to the file DISCLAIMER.PD within this package.
 */
#include <math.h>
#include <stdint.h>

float rintf(float x) {
  union { float f; uint32_t u; } v = { x };
  int exp = (int)((v.u >> 23) & 0xff) - 127;
  if (exp >= 23)
    return x;
  const float two23 = 8388608.0f; /* 0x1p23f */
  float y = (v.u >> 31) ? (x - two23) + two23 : (x + two23) - two23;
  if (y == 0.0f)
    return (v.u >> 31) ? -0.0f : 0.0f;
  return y;
}
