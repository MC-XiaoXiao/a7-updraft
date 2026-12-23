#include "AGXG3Allocation.h"
#include <mach/vm_param.h>

namespace {
struct NativeTextureResource {
    UInt8 prefix[164];
    UInt8 factor;
    UInt8 reserved[3];
    UInt16 width, height, slices;
    UInt8 remaining[208 - 174];
    UInt16 block_bytes;
};
static_assert(__builtin_offsetof(NativeTextureResource, width) == 168, "17H35 resource width");
static_assert(__builtin_offsetof(NativeTextureResource, block_bytes) == 208, "17H35 resource block bytes");
}

void agxg3_allocation_set_texture(IOAccelMemory *memory, const IOAccelResource2 *resource,
    const AGXG3TextureCreateInfo *info, UInt8 control, UInt32 gpuPageBytes)
{
    auto *allocation = reinterpret_cast<AGXG3AllocationView *>(memory);
    auto *texture = reinterpret_cast<const NativeTextureResource *>(resource);
    UInt64 flags = info->flags;
    UInt32 factor = texture->factor;
    if (factor > 1 && texture->slices > 1)
        factor = 1;
    AGXG3TextureParameters p = {};
    p.width = texture->width;
    p.height = texture->height;
    p.unit_bytes = gpuPageBytes;
    p.cpu_page_bytes = PAGE_SIZE;
    p.slices = (UInt16)(factor * texture->slices);
    p.block_width = (flags >> 15) & 15;
    p.block_height = (flags >> 19) & 15;
    p.levels = (flags >> 23) & 15;
    p.alignment_log = (flags >> 4) & 7;
    p.mode = (UInt32)flags >> 30;
    p.dimension_flag = (flags & 0x1000) != 0;
    p.dimension2_flag = (flags & 0x2000) != 0;
    UInt32 sample_shift = (flags >> 1) & 7;
    AGXG3TextureLayout planes[2] = {};
    bool second = (flags & 0x80) != 0;
    if (second) {
        p.block_bytes = (UInt8)((((flags >> 8) & 3) + 1) << sample_shift);
        agxg3_layout_create(&planes[0], &p);
        p.block_bytes = (UInt8)((((flags >> 10) & 3) + 1) << sample_shift);
        agxg3_layout_create(&planes[1], &p);
    } else {
        p.block_bytes = (UInt8)((UInt32)texture->block_bytes << sample_shift);
        agxg3_layout_create(&planes[0], &p);
    }
    allocation->mode = 2;
    allocation->geometry.plane[0] = planes[0];
    allocation->geometry.plane[1] = planes[1];
    allocation->second_plane = second;
    allocation->control = control;
    allocation->trailing_bytes = flags & UINT64_C(0x100000000) ? info->trailing_bytes : 0;
}
