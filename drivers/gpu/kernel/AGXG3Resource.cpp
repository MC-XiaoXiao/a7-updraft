#include "AGXG3Resource.h"
#include <IOKit/IOLib.h>
#include <kern/task.h>
#include <mach/vm_param.h>

extern "C" UInt32 agxg3_native_surface_tiled(void *surface);
extern "C" UInt64 agxg3_native_surface_row_bytes(void *surface, UInt32 plane);

OSDefineMetaClassAndStructors(AGXG3Resource, IOAccelResource2)

AGXG3Resource *AGXG3Resource::create(UInt32 gpuPageBytes)
{
    auto *resource = new AGXG3Resource;
    resource->gpu_page_bytes = gpuPageBytes;
    return resource;
}

AGXG3Resource *AGXG3Resource::withOptions(IOGraphicsAccelerator2 *accelerator, IOAccelShared2 *shared,
    UInt32 kind, UInt64 flags, IOByteCount bytes, IOOptionBits options, IOByteCount dataBytes,
    UInt64 *userAddress, const AGXG3TextureCreateInfo *info)
{
    return static_cast<AGXG3Resource *>(IOAccelResource2::newResourceWithOptions(
        accelerator, shared, kind, flags, bytes, options, dataBytes, userAddress, info));
}

AGXG3Resource *AGXG3Resource::newKernelResource(IOGraphicsAccelerator2 *accelerator,
    IOAccelShared2 *shared, IOByteCount bytes, UInt32 mappingOptions, UInt32 region,
    IOOptionBits cacheMode)
{
    IOOptionBits options = cacheMode | 0x63;
    UInt64 userAddress;
    auto *resource = withOptions(accelerator, shared, 0, 0, bytes, options, 0, &userAddress, nullptr);
    const char *stage = "create";
    if (resource) {
        stage = "initialize";
        if (resource->initialize(nullptr)) {
            stage = "allocate memory for";
            if (resource->allocMemory(shared)) {
                resource->privateFlags() = (mappingOptions & 0xc00010) | ((region & 0xff) << 16) | 7;
                if (mappingOptions & 0x200000)
                    reinterpret_cast<AGXG3AllocationView *>(resource->activeMemory())->mode = 3;
                stage = "map";
                if (resource->map())
                    return resource;
            }
        }
    }
    IOLog("AGXG3Resource::newKernelResource: failed to %s resource (size:%llu range:%u opts:%X mappingOpts:%X/%X)\n",
        stage, bytes, region, options, mappingOptions, resource ? resource->privateFlags() : 0);
    if (resource) {
        if (shared)
            resource->releaseFromShared(shared);
        else
            resource->release();
    }
    return nullptr;
}

mach_vm_address_t AGXG3Resource::kernelAddress(IOOptionBits cacheMode)
{
    auto *memory = activeMemory();
    auto *descriptor = memory ? static_cast<AGXG3Allocation *>(memory)->memoryDescriptor() : nullptr;
    if (!descriptor)
        return 0;
    if (!kernel_mapping)
        kernel_mapping = descriptor->createMappingInTask(kernel_task, 0, cacheMode | 1, 0, 0);
    return kernel_mapping ? kernel_mapping->getVirtualAddress() : 0;
}

bool AGXG3Resource::init(IOGraphicsAccelerator2 *accelerator, IOAccelShared2 *shared, UInt32 kind)
{
    bool result = IOAccelResource2::init(accelerator, shared, kind);
    auto *event_machine = *reinterpret_cast<OSObject **>(reinterpret_cast<UInt8 *>(accelerator) + 888);
    agxg3_native_event_init(event_machine, &events[0]);
    agxg3_native_event_init(event_machine, &events[1]);
    kernel_mapping = nullptr;
    option13 = false;
    return result;
}

bool AGXG3Resource::initialize(const AGXG3TextureCreateInfo *info)
{
    if (!IOAccelResource2::initialize(info))
        return false;
    UInt8 kind = resourceKind();
    if (kind == 0 || (kind == 0x80 && !surfaceReference())) {
        if (blockBytes()) {
            if (info->flags & 1)
                agxg3_allocation_set_texture(getBackingResource()->activeMemory(), this, info, 0, gpu_page_bytes);
            if (info->flags & 0x8000000) {
                UInt32 request = (info->flags >> 28) & 3;
                static const UInt32 format[3] = {1, 0x110001, 0x110003};
                UInt32 bits;
                if (request == 3) {
                    IOLog("AGXk: *** Unhandled special request type %u!\n", request);
                    bits = 1;
                } else {
                    bits = format[request];
                }
                privateFlags() = (privateFlags() & 0xfffc) | bits;
            }
        }
    } else if (kind == 0x82 || (kind == 0x80 && surfaceReference())) {
        IOAccelResource2 *backing = getBackingResource();
        auto *allocation = reinterpret_cast<AGXG3AllocationView *>(backing->activeMemory());
        void *reference = *reinterpret_cast<void **>(reinterpret_cast<UInt8 *>(backing) + 216);
        void *surface = *reinterpret_cast<void **>(reinterpret_cast<UInt8 *>(reference) + 16);
        if (agxg3_native_surface_tiled(surface)) {
            UInt32 plane = *reinterpret_cast<UInt32 *>(reinterpret_cast<UInt8 *>(reference) + 76);
            UInt32 row_bytes = (UInt32)agxg3_native_surface_row_bytes(surface, plane);
            if (row_bytes & (PAGE_MASK >> 4))
                return false;
            UInt32 pages = row_bytes >> 8;
            if (pages > 32)
                return false;
            UInt32 stride = pages > 16 ? 32 : 16;
            allocation->mode = 1;
            allocation->geometry.rows.stride_pages = stride;
            allocation->geometry.rows.mapped_pages = pages;
            privateFlags() |= stride == 16 ? 0x20000 : 0x30000;
        } else if (info && (info->flags & 1)) {
            agxg3_allocation_set_texture(backing->activeMemory(), this, info, 1, gpu_page_bytes);
        } else {
            allocation->mode = 0;
        }
    }
    if (info)
        option13 = (info->options & 0x2000) != 0;
    return true;
}

void AGXG3Resource::free()
{
    if (kernel_mapping) {
        kernel_mapping->release();
        kernel_mapping = nullptr;
    }
    IOAccelResource2::free();
}
