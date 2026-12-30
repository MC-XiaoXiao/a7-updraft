#ifndef A7_GPU_RENDER_TARGET_MEMORY_H
#define A7_GPU_RENDER_TARGET_MEMORY_H
#include "AGXG3WorkTypes.h"
#include "AGXG3NativeEvents.h"
#include "AGXG3Work.h"
#include <IOKit/IOTypes.h>
#include <libkern/c++/OSObject.h>

#if !AGX_IOGPU_FAMILY
class AGXG3Accelerator;
class IOAccelShared2;
#endif

struct AGXG3RenderTargetParameters {
    UInt32 width, height, samples;
    UInt32 positions[16];
    UInt32 remaining[7];
};
static_assert(sizeof(AGXG3RenderTargetParameters) == 104, "A7 render target parameters");

/*13 OSObject slots, A7 hardware geometry and four independent auxiliary
 * buffers. The creator resolves the configured depth before init15. Caller
 * holds the accelerator gate and retires outstanding work before cleanup.
 */
class AGXG3RenderTargetMemory : public OSObject {
    OSDeclareDefaultStructors(AGXG3RenderTargetMemory)
    UInt64 main_bytes;
    UInt32 word24;
    UInt32 reserved28;
    UInt64 geometry_word;
    UInt64 reserved40;
    UInt64 extra_bytes;
    AGXG3RenderTargetParameters parameters;
    struct Encoding {
        UInt64 positions;
        UInt32 mode, dimensions;
        UInt64 zero[3];
    } encoded;
    UInt64 sample_flags;
    UInt64 packed_positions;
    UInt32 dimensions, tile_dimensions, grid_x, grid_y, grid_area;
    UInt32 reserved236;
    AGXG3Accelerator *accelerator;
    IOAccelShared2 *shared;
    AGXG3WorkResource *main_resource;
    UInt64 auxiliary_bytes;
    struct Auxiliary {
        AGXG3WorkResource *resource;
        UInt64 capacity;
        UInt64 cpu;
    } auxiliary[4];
    UInt64 main_capacity, ring_bytes;
    UInt32 depth, read_index, write_index;
    UInt32 reserved396;
    struct Entry {
        UInt32 main_bytes, extra_bytes;
        AGXG3ContextWaitList waits;
    } *ring;
    UInt32 read_cursor, write_cursor, current_offset, extra_offset;
    static_assert(sizeof(Entry) == 72, "A7 render target frame slot");
public:
    using OSObject::init;
    static AGXG3RenderTargetMemory *create(UInt32 depth);
    void free() override;
    virtual bool init(AGXG3Accelerator *, IOAccelShared2 *);
    virtual AGXG3ContextWaitList *acquireFrame(const AGXG3RenderTargetParameters *, AGXG3ContextWaitList *);
    virtual UInt64 auxiliaryBuffer(UInt32 index);
    virtual void reset();
    virtual bool validate(const AGXG3RenderTargetParameters *);
    virtual UInt32 update();
    void cleanup();
    void clearAuxiliaryForFirmwareRestart();
    AGXG3WorkResource *mainResource() const { return main_resource; }
    AGXG3WorkResource *auxiliaryResource(UInt32 index) const { return auxiliary[index].resource; }
    void bindTAWork(AGXG3TAWork *, UInt32 auxiliaryIndex) const;
    void bindRenderWork(AGXG3RenderWork *) const;
};
static_assert(sizeof(AGXG3RenderTargetMemory) == 424, "G3 render target on13 OSObject");
#endif
