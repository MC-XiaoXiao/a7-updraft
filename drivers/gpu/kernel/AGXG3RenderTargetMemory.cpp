#include "AGXG3RenderTargetMemory.h"
#if AGX_IOGPU_FAMILY
#include "AGXG3IOGPU.h"
#else
#include "AGXG3Accelerator.h"
#include "AGXG3Resource.h"
#include "IOAccel13Shared.h"
#include "IOAccel13EventMachine.h"
#endif
#include "AGXG3WorkBindings.h"
#include <IOKit/IOLib.h>

OSDefineMetaClassAndStructors(AGXG3RenderTargetMemory, OSObject)

AGXG3RenderTargetMemory *AGXG3RenderTargetMemory::create(UInt32 count)
{
    auto *memory = new AGXG3RenderTargetMemory;
    memory->depth = count;
    return memory;
}

bool AGXG3RenderTargetMemory::init(AGXG3Accelerator *owner, IOAccelShared2 *client)
{
    if (!OSObject::init())
        return false;
    accelerator = owner;
    shared = client;
    shared->retain();
    auto *events = accelerator->eventMachine();
    read_index = write_index = 0;
    ring_bytes = 72ULL * depth;
    ring = static_cast<Entry *>(IOMalloc(ring_bytes));
    for (UInt64 i = 0; i < depth; ++i)
        events->initializeEvents(&ring[i].waits);
    word24 = 0;
    extra_bytes = 0;
    main_resource = nullptr;
    auxiliary_bytes = 0;
    bzero(auxiliary, sizeof(auxiliary));
    return true;
}

AGXG3ContextWaitList *AGXG3RenderTargetMemory::acquireFrame(
    const AGXG3RenderTargetParameters *p, AGXG3ContextWaitList *waits)
{
    if (!p->width || !p->height || !p->samples || !validate(p))
        return nullptr;
    memcpy(&parameters, p, sizeof(parameters));
    update();
    main_bytes = UInt32(UInt32(main_bytes) + 4095) & 0xfffff000;
    UInt64 required = main_bytes + extra_bytes;
    if (main_capacity < 16 * required) {
        if (main_resource) {
            main_resource->releaseFromShared(shared);
            main_resource->release();
            main_resource = nullptr;
            main_capacity = 0;
        }
        auto *events = accelerator->eventMachine();
        read_index = write_index = 0;
        for (UInt64 i = 0; i < depth; ++i)
            events->resetEvents(&ring[i].waits);
        read_cursor = write_cursor = 0;
        UInt64 capacity = 1;
        while (capacity < 16 * required)
            capacity *= 2;
        main_capacity = capacity;
        main_resource = AGXG3WorkResource::newKernelResource(accelerator, shared,
            capacity, 0x200003, 0, accelerator->commandBufferCacheMode());
        if (!main_resource) {
            main_capacity = 0;
            return nullptr;
        }
        main_resource->retain();
    }
    UInt32 end = write_cursor;
    UInt32 start = read_cursor;
    UInt32 write = write_index;
    UInt32 read = read_index;
    UInt32 available = UInt32(main_capacity) + start - end;
    while (required > available || UInt32(write-read) == depth) {
        auto *entry = &ring[read % depth];
        read_cursor = entry->main_bytes + entry->extra_bytes + start;
        accelerator->eventMachine()->mergeEvents(&entry->waits, waits);
        accelerator->eventMachine()->resetEvents(&ring[read_index % depth].waits);
        read = ++read_index;
        start = read_cursor;
        end = write_cursor;
        UInt32 adjustment = end < start ? ~start : -start;
        write = write_index;
        available = UInt32(main_capacity) - (adjustment + end);
    }
    auto *entry = &ring[write % depth];
    entry->main_bytes = UInt32(main_bytes);
    entry->extra_bytes = UInt32(extra_bytes);
    write_index = write + 1;
    UInt32 mask = UInt32(main_capacity) - 1;
    current_offset = mask & end;
    extra_offset = mask & (end + UInt32(main_bytes));
    write_cursor = end + UInt32(main_bytes) + UInt32(extra_bytes);
    return &entry->waits;
}

UInt64 AGXG3RenderTargetMemory::auxiliaryBuffer(UInt32 index)
{
    auto &buffer = auxiliary[index];
    if (auxiliary_bytes <= buffer.capacity)
        return buffer.resource->metadataAddress();
    if (buffer.resource) {
        buffer.resource->releaseFromShared(shared);
        buffer.resource->release();
        buffer.resource = nullptr;
        buffer.capacity = buffer.cpu = 0;
    }
    buffer.resource = AGXG3WorkResource::newKernelResource(accelerator, shared,
        auxiliary_bytes, 3, 0, accelerator->commandBufferCacheMode());
    if (!buffer.resource)
        return 0;
    buffer.resource->retain();
    buffer.capacity = auxiliary_bytes;
    buffer.cpu = buffer.resource->kernelAddress(accelerator->commandBufferCacheMode());
    return buffer.resource->metadataAddress();
}

void AGXG3RenderTargetMemory::bindTAWork(AGXG3TAWork *work, UInt32 index) const
{
    AGXG3ShaderWorkVariant selected = {auxiliary[index].resource->memoryMap(), auxiliary[index].capacity};
    AGXG3ShaderWorkBinding binding;
    binding.shared_mapping = main_resource->memoryMap();
    binding.variants = &selected;
    binding.offsets[0] = current_offset;
    binding.offsets[1] = extra_offset;
    binding.word24 = word24;
    binding.word40 = UInt32(reserved40);
    binding.word144 = parameters.remaining[3];
    memcpy(binding.ta_words200, &sample_flags, 8);
    memcpy(binding.ta_words200+2, &packed_positions, 8);
    binding.ta_words200[4] = dimensions;
    binding.ta_words200[5] = tile_dimensions;
    binding.ta_words200[6] = grid_x;
    binding.ta_words200[7] = grid_y;
    binding.ta_words200[8] = grid_area;
    agxg3_ta_work_bind_shader(work, &binding, 0);
}

void AGXG3RenderTargetMemory::bindRenderWork(AGXG3RenderWork *work) const
{
    AGXG3ShaderWorkBinding binding;
    binding.shared_mapping = main_resource->memoryMap();
    binding.offsets[0] = current_offset;
    binding.offsets[1] = extra_offset;
    binding.word24 = word24;
    binding.word144 = parameters.remaining[3];
    binding.render_word32 = geometry_word;
    binding.render_word160 = encoded.positions;
    binding.render_words168[0] = encoded.mode;
    binding.render_words168[1] = encoded.dimensions;
    memcpy(binding.render_words168+2, encoded.zero, 24);
    binding.render_word236 = reserved236;
    agxg3_render_work_bind_shader(work, &binding);
}

void AGXG3RenderTargetMemory::clearAuxiliaryForFirmwareRestart()
{
    for (auto &buffer : auxiliary)
        if (buffer.cpu)
            bzero(reinterpret_cast<void *>(buffer.cpu), buffer.capacity);
}

void AGXG3RenderTargetMemory::cleanup()
{
    if (main_resource) {
        main_resource->releaseFromShared(shared);
        main_resource->release();
        main_resource = nullptr;
    }
    for (auto &buffer : auxiliary) {
        if (buffer.resource) {
            buffer.resource->releaseFromShared(shared);
            buffer.resource->release();
            buffer.resource = nullptr;
            buffer.capacity = buffer.cpu = 0;
        }
    }
    if (ring) {
        IOFree(ring, ring_bytes);
        ring = nullptr;
        ring_bytes = 0;
    }
}

void AGXG3RenderTargetMemory::free()
{
    cleanup();
    if (shared)
        shared->release();
    OSObject::free();
}

void AGXG3RenderTargetMemory::reset() {}

bool AGXG3RenderTargetMemory::validate(const AGXG3RenderTargetParameters *p)
{
    return p->width <= 0x4000 && p->height <= 0x4000;
}

/* ARM CLZ/variable-shift semantics, including CLZ(0)==32 and shift mod32. */
static UInt32 renderTargetPowerOfTwo(UInt32 value)
{
    UInt32 previous = value - 1;
    UInt32 leading = previous ? __builtin_clz(previous) : 32;
    return value ? UInt32(1) << ((-leading) & 31) : 1;
}

UInt32 AGXG3RenderTargetMemory::update()
{
    UInt32 width = parameters.width, height = parameters.height;
    UInt32 tilesX = (width + 31) >> 5, tilesY = (height + 31) >> 5;
    UInt32 samples = parameters.samples;
    UInt32 xScale = samples >= 2 && (samples == 4 || samples == 8) ? 2 : 1;
    UInt32 yScale = samples >= 2 ? (samples == 8 ? 4 : 2) : 1;
    UInt32 x = (((tilesX+3) >> 2)+3) & 0x7fffffc;
    UInt32 y = (((tilesY+3) >> 2)+3) & 0x7fffffc;
    UInt32 scaledX = 4*x*xScale, scaledY = 4*y*yScale;
    main_bytes = UInt32(5*scaledX*scaledY);
    geometry_word = UInt32(5*y*x*xScale*yScale);
    UInt32 squareX = renderTargetPowerOfTwo(scaledX), squareY = renderTargetPowerOfTwo(scaledY);
    UInt32 square = squareX > squareY ? squareX : squareY;
    auxiliary_bytes = 8ULL * square * square;
    dimensions = ((height << 16)-0x10000) | (width-1);
    tile_dimensions = ((tilesY << 12)-4096) | (tilesX-1);
    grid_x = (x << 18) | (x << 10) | (3*x);
    grid_y = (y << 18) | (y << 10) | (3*y);
    grid_area = y*x;
    sample_flags = samples == 2 ? 1 : samples == 4 ? 5 : samples == 8 ? 7 : 0;
    UInt32 count = 0;
    switch (samples) {
    case 1: count = 2; break;
    case 2: count = 4; break;
    case 4: count = 8; break;
    case 8: count = 16; break;
    }
    packed_positions = 0;
    for (UInt32 i = 0; i < count; ++i)
        packed_positions |= UInt64(parameters.positions[i]) << (4*i);
    // A7 helper876a5d4 produces40 bytes, unlike FastRenderTarget's48-byte state.
    if (xScale == 2) {
        y *= 2;
        if (yScale == 4)
            x *= 2;
    }
    encoded.positions = packed_positions;
    static const UInt32 modes[4] = {0,1,2,3};
    encoded.mode = modes[UInt32(31)-UInt32(__builtin_clz(samples))];
    encoded.dimensions = (x ? (x & 0x3ff) << 16 : 0x10000) | (y ? y & 0x3ff : 1);
    bzero(encoded.zero, sizeof(encoded.zero));
    return x;
}
