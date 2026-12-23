/* iOS 13 AppleDisplayPipe::verify_surface_params buffer requirements. */
#pragma once
#include <stdint.h>

namespace N51Display {
inline bool validPlaneLayout(uint32_t offset,uint32_t bytes,uint32_t rowBytes,
                             uint32_t height,bool tiled)
{
    if (rowBytes & (tiled ? 255U : 63U)) return false;
    if (!tiled && (offset & 63U)) return false;
    // Native tiled planes round height up to 16 rows. Widen before either
    // operation so hostile dimensions cannot pass via 32-bit wraparound.
    const uint64_t rows=tiled ? (uint64_t(height)+15)&~UINT64_C(15) : height;
    return rows*rowBytes<=bytes;
}
}
