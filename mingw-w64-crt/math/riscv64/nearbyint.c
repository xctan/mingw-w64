/**
 * This file has no copyright assigned and is placed in the Public Domain.
 * This file is part of the mingw-w64 runtime package.
 * No warranty is given; refer to the file DISCLAIMER.PD within this package.
 */
#include <fenv.h>
#include <math.h>

double nearbyint(double x) {
  unsigned int fcsr;
  __asm__ __volatile__("frcsr %0" : "=r"(fcsr));
  double y = rint(x);
  __asm__ __volatile__("fscsr %0" : : "r"(fcsr));
  return y;
}
