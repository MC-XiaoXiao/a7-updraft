#pragma once

#include "AppleBCMWLANHSICMbufAdapter.h"

class AppleBCMWLANHSICMbufBouncingAdapter : public AppleBCMWLANHSICMbufAdapter {
    OSDeclareDefaultStructors(AppleBCMWLANHSICMbufBouncingAdapter)

public:
    using Allocator = IOMemoryDescriptor *(*)(OSObject *, IOByteCount, IOOptionBits, void **, task_t);
    static AppleBCMWLANHSICMbufBouncingAdapter *create(IOByteCount capacity, IOOptionBits options,
                                                     OSObject *owner, Allocator allocator);
    bool initializeBuffer(IOByteCount capacity, IOOptionBits options, OSObject *owner, Allocator allocator);
    void free() override;
    IOReturn prepareMbuf(mbuf_t data, UInt32 tag, UInt8 references) override;
    IOMemoryDescriptor *memoryDescriptor() override;
    IOReturn finish(mbuf_t *data) override;
    IOMemoryDescriptor *createSubrange() override;
    bool hasData() override;
    UInt32 tag() override;
    UInt8 references() override;
    UInt8 releaseReference() override;

private:
    mbuf_t data;
    IOByteCount byteCount;
    IOOptionBits options;
    [[maybe_unused]] UInt32 originalReserved52;
    IOMemoryDescriptor *descriptor;
    void *bytes;
    IOOptionBits allocationOptions;
    [[maybe_unused]] UInt32 originalReserved76;
    OSObject *allocatorOwner;
    Allocator allocator;
    UInt8 referenceCount;
    [[maybe_unused]] UInt8 originalReserved97[3];
    UInt32 dataTag;

    IOReturn growBuffer(IOByteCount required, IOByteCount preserve);
    IOReturn readToMbufs(mbuf_t data);
    IOReturn copyFromMbufs(mbuf_t data);
    void measureMbufs();
};

static_assert(sizeof(AppleBCMWLANHSICMbufBouncingAdapter) == 104, "Original bouncing adapter layout");
