#ifndef A7_GPU_PARAMETER_BUFFER_RESOURCES_H
#define A7_GPU_PARAMETER_BUFFER_RESOURCES_H
#include "AGXG3WorkTypes.h"
#include <IOKit/IOTypes.h>

#if !AGX_IOGPU_FAMILY
class IOGraphicsAccelerator2;
class IOAccelShared2;
#endif
class AGXG3ParameterBufferBlock;

struct AGXG3ParameterFrame {
    UInt64 words0[13];
    UInt8 reserved104[40];
    UInt64 word144;
    UInt64 word152;
    UInt64 raster_gpu;
    UInt64 tile_gpu;
    UInt64 common_gpu;
    UInt32 counters_meta;
    UInt32 word188;
};
static_assert(sizeof(AGXG3ParameterFrame) == 192, "A7 parameter frame record");

void agxg3_parameter_initialize_frames(AGXG3ParameterFrame *, UInt32 count,
    UInt64 backingGPU, UInt64 countersGPU, bool forceAddressBit31);

struct AGXG3ParameterHeader {
    UInt32 word0, reserved4, reserved8, flags;
    UInt32 word16, word20;
    UInt64 lookup_gpu;
    UInt32 lookup_bytes, word36, word40, word44, word48, word52;
    UInt32 page_bytes, word60, word64, page_state_meta;
    UInt64 word72, word80;
    UInt32 word88, maximum_pages, never_memless_pages;
    UInt8 reserved100[28];
};
static_assert(sizeof(AGXG3ParameterHeader) == 128, "A7 parameter header");

struct AGXG3ParameterResetInputs {
    UInt64 lookup_gpu;
    IOByteCount lookup_bytes;
    UInt64 page_state_gpu;
    UInt32 maximum_blocks, never_memless_blocks;
    bool force_address_bit31;
};
static_assert(sizeof(AGXG3ParameterResetInputs) == 40, "resolved A7 record reset inputs");

/* The enclosing manager owns the reset lock, grow-list assertion and dirty
 * flag. This helper writes only the native A7 firmware records under that lock.
 */
void agxg3_parameter_reset_records(AGXG3ParameterHeader *, UInt32 *pageState,
    const AGXG3ParameterResetInputs *);
void agxg3_parameter_build_lookup(AGXG3ParameterHeader *, UInt32 *lookup,
    AGXG3ParameterBufferBlock *first, UInt32 activeBytes);

struct AGXG3ParameterBufferResourceConfiguration {
    UInt32 frames;
    UInt32 capacity;
    IOOptionBits cache_mode;
    bool force_address_bit31;
};
static_assert(sizeof(AGXG3ParameterBufferResourceConfiguration) == 16, "resolved parameter resource inputs");

/* Four native resources owned by the parameter manager. Owner/shared are
 * borrowed for this lifetime. Complete/quiesce users before free, as native;
 * resource preparation and parameter policy belong to the enclosing manager.
 */
class AGXG3ParameterBufferResources {
    IOGraphicsAccelerator2 *owner;
    IOAccelShared2 *shared;
    AGXG3WorkResource *resources[4] = {};
    UInt8 *frame_cpu;
    UInt8 *state_cpu;
    UInt64 frame_gpu, state_gpu;
    UInt32 frame_count, capacity;
    IOOptionBits cache_mode;
    bool force_address_bit31;
    UInt64 stride;
public:
    enum Kind { Lookup, FrameState, PageLists, FrameBacking };
    static constexpr UInt64 MaximumBytes = 0x6000000;
    bool init(IOGraphicsAccelerator2 *, IOAccelShared2 *, const AGXG3ParameterBufferResourceConfiguration *);
    /* Split manager initialization retains partial resources on failure so
     * the manager can destroy initial blocks before releasing these resources.
     */
    bool initStorage(IOGraphicsAccelerator2 *, IOAccelShared2 *, const AGXG3ParameterBufferResourceConfiguration *);
    bool initFrameBacking();
    void free();
    void resetRecords(UInt32 maximumBlocks, UInt32 neverMemlessBlocks);
    void buildLookup(AGXG3ParameterBufferBlock *first, UInt32 activeBytes);
    AGXG3WorkResource *resource(Kind kind) const { return resources[kind]; }
    AGXG3ParameterFrame *frame(UInt32 index) const {
        return reinterpret_cast<AGXG3ParameterFrame *>(frame_cpu + 128 + 192ULL*index);
    }
    UInt64 frameGPU(UInt32 index) const { return frame_gpu + 128 + 192ULL*index; }
    UInt64 frameStateGPU() const { return frame_gpu; }
    UInt32 *frameStateCPU() const { return reinterpret_cast<UInt32 *>(frame_cpu); }
    UInt32 *pageStateCPU() const { return reinterpret_cast<UInt32 *>(state_cpu); }
    UInt64 pageStateGPU() const { return state_gpu; }
    UInt32 *pageListsCPU() const { return reinterpret_cast<UInt32 *>(state_cpu + 128); }
    UInt64 pageListsGPU() const { return state_gpu + 128; }
    UInt64 pageListStride() const { return stride; }
};
static_assert(sizeof(AGXG3ParameterBufferResources) == 104, "source-owned parameter resources");
#endif
