#ifndef A7_GPU_AGXG3_ALLOCATION_H
#define A7_GPU_AGXG3_ALLOCATION_H
#include "AGXG3MemoryLayout.h"
#include "IOAccel13Memory.h"
#include <IOKit/IOTypes.h>

#if __has_include("IOAccelResourceCreateLayout.h")
#include "IOAccelResourceCreateLayout.h"
#else
#define AGX_TEXTURE_CREATE_OPTIONS_OFFSET 36
#define AGX_TEXTURE_CREATE_FLAGS_OFFSET 96
#endif

class IOAccelMemory;
class IOAccelResource2;

/* Views of the retained 17H35 allocation and the used create-info prefix.
 * They describe fields, not replacement C++ object/vtable implementations.
 */
struct AGXG3AllocationView {
    UInt8 before_size[64];
    UInt64 bytes;
    UInt8 remaining_sys_memory[400 - 72];
    UInt8 mode;
    UInt8 reserved[7];
    union {
        struct { UInt32 stride_pages, mapped_pages; } rows;
        AGXG3TextureLayout plane[2];
    } geometry;
    bool second_plane;
    UInt8 control;
    UInt8 reserved2[2];
    UInt64 trailing_bytes;
};
static_assert(sizeof(AGXG3AllocationView) == 464, "17H35 AGXAllocation size");
static_assert(__builtin_offsetof(AGXG3AllocationView, geometry) == 408, "17H35 allocation geometry");
static_assert(__builtin_offsetof(AGXG3AllocationView, trailing_bytes) == 456, "17H35 allocation tail");

struct AGXG3TextureCreateInfo {
    UInt8 prefix[AGX_TEXTURE_CREATE_OPTIONS_OFFSET];
    UInt32 options;
    UInt8 before_flags[AGX_TEXTURE_CREATE_FLAGS_OFFSET - AGX_TEXTURE_CREATE_OPTIONS_OFFSET - sizeof(UInt32)];
    UInt64 flags;
    UInt64 trailing_bytes;
};
static_assert(__builtin_offsetof(AGXG3TextureCreateInfo, options) == AGX_TEXTURE_CREATE_OPTIONS_OFFSET,
    "native texture create-info options");
static_assert(__builtin_offsetof(AGXG3TextureCreateInfo, flags) == AGX_TEXTURE_CREATE_FLAGS_OFFSET,
    "native texture create-info flags");
static_assert(sizeof(AGXG3TextureCreateInfo) == AGX_TEXTURE_CREATE_FLAGS_OFFSET + 16,
    "native texture create-info tail");

/* The resource owner supplies its existing allocation and serializes changes
 * before mapping. This reads the native resource's texture fields; allocation,
 * descriptor preparation, resource ownership and GPU retirement stay external.
 */
void agxg3_allocation_set_texture(IOAccelMemory *, const IOAccelResource2 *,
                                 const AGXG3TextureCreateInfo *, UInt8 control, UInt32 gpuPageBytes);

/* The accelerator's slot 217 supplies create(); native slot 180 initializes
 * that object. withDescriptor() retains the native descriptor factory;
 * resource ownership/events, actual wire/unwire and free remain family code.
 */
class AGXG3Allocation : public IOAccelSysMemory {
    OSDeclareDefaultStructors(AGXG3Allocation)
    struct Geometry {
        UInt8 mode;
        UInt8 reserved[7];
        union {
            struct { UInt32 stride_pages, mapped_pages; } rows;
            AGXG3TextureLayout plane[2];
        } layout;
        bool second_plane;
        UInt8 control;
        UInt8 reserved2[2];
        UInt64 trailing_bytes;
    } geometry;
    static_assert(sizeof(Geometry) == 64, "17H35 allocation geometry extension");
public:
    static AGXG3Allocation *create();
    static AGXG3Allocation *withDescriptor(IOGraphicsAccelerator2 *, IOAccelResource2 *,
                                          IOMemoryDescriptor *);
    static AGXG3Allocation *withOptions(IOGraphicsAccelerator2 *, task_t, IOAccelShared2 *,
                                       IOAccelResource2 *, IOOptionBits, UInt64 bytes, bool);
    IOMemoryDescriptor *memoryDescriptor() const;
};
static_assert(sizeof(AGXG3Allocation) == 464, "G3 allocation with native 17H35 prefix");
#endif
