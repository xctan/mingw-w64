/**
 * This file has no copyright assigned and is placed in the Public Domain.
 * This file is part of the mingw-w64 runtime package.
 * No warranty is given; refer to the file DISCLAIMER.PD within this package.
 */
#include <math.h>
#include <stdint.h>

double rint(double x) {
  union { double d; uint64_t u; } v = { x };
  int exp = (int)((v.u >> 52) & 0x7ff) - 1023;
  if (exp >= 52)
    return x;
  const double two52 = 4503599627370496.0; /* 0x1p52 */
  double y = (v.u >> 63) ? (x - two52) + two52 : (x + two52) - two52;
  if (y == 0.0)
    return (v.u >> 63) ? -0.0 : 0.0;
  return y;
}
