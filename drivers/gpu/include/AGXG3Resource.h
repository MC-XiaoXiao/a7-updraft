#ifndef A7_GPU_AGXG3_RESOURCE_H
#define A7_GPU_AGXG3_RESOURCE_H
#include "IOAccel13Resource.h"
#include "AGXG3NativeEvents.h"
#include "AGXG3Allocation.h"

class AGXG3Resource : public IOAccelResource2 {
    OSDeclareDefaultStructors(AGXG3Resource)
    IOMemoryMap *kernel_mapping;
    UInt32 gpu_page_bytes;
    UInt32 reserved;
    bool option13;
    UInt8 padding[7];
    AGXG3ContextWaitList events[2];
public:
    /* Accelerator slot 219 supplies this object to native factory 182.
     * The owner supplies its GPU page geometry and serializes operations.
     */
    static AGXG3Resource *create(UInt32 gpuPageBytes);
    static AGXG3Resource *withOptions(IOGraphicsAccelerator2 *, IOAccelShared2 *, UInt32 kind,
        UInt64 flags, IOByteCount bytes, IOOptionBits, IOByteCount dataBytes,
        UInt64 *userAddress, const AGXG3TextureCreateInfo *);
    static AGXG3Resource *newKernelResource(IOGraphicsAccelerator2 *, IOAccelShared2 *,
        IOByteCount bytes, UInt32 mappingOptions, UInt32 region, IOOptionBits cacheMode);
    mach_vm_address_t kernelAddress(IOOptionBits cacheMode);
    AGXG3ContextWaitList *useEvents() { return &events[0]; }
    AGXG3ContextWaitList *writeEvents() { return &events[1]; }
    void free() override;
    bool init(IOGraphicsAccelerator2 *, IOAccelShared2 *, UInt32 kind) override;
    bool initialize(const AGXG3TextureCreateInfo *) override;
    /* Retained original AGX defaults: panics for unsupported APIs, original
     * forwarding shims and original zero/no-op results. No invented success.
     */
    void retainedNativeMethod_32() override;
    void retainedNativeMethod_33() override;
    void retainedNativeMethod_34() override;
    void retainedNativeMethod_35() override;
    void retainedNativeMethod_36() override;
    void retainedNativeMethod_37() override;
    void retainedNativeMethod_38() override;
    void retainedNativeMethod_39() override;
    void retainedNativeMethod_40() override;
    void retainedNativeMethod_41() override;
    void retainedNativeMethod_42() override;
    void retainedNativeMethod_43() override;
};
static_assert(sizeof(AGXG3Resource) == 456, "G3 resource with 17H35 family prefix");
#endif
