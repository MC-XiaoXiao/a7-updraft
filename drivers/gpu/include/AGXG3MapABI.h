#ifndef A7_GPU_MAP_ABI_H
#define A7_GPU_MAP_ABI_H
#include <stdint.h>

#if __has_include("IOAccelMemoryMapLayout.h")
#include "IOAccelMemoryMapLayout.h"
#else
// Standalone 17H35 fixtures compile without a provider extraction directory.
#define AGX_MAP_WIDE_ALIGNMENT 0
#define AGX_MAP_HAS_ADDRESS_METHOD 0
#define AGX_MAP_NATIVE_BYTES 264
#define AGX_MAP_TAIL_BYTES 112
#endif

#if AGX_MAP_WIDE_ALIGNMENT
using AGXG3MapAlignment = uint64_t;
#else
using AGXG3MapAlignment = uint32_t;
#endif
#endif
