#pragma once

#include <IOKit/IOCommand.h>
#include <IOKit/IOMemoryDescriptor.h>
#include <sys/kpi_mbuf.h>

// Recovered 16H88 interface. Added method names describe their observed behavior.
class AppleBCMWLANHSICMbufAdapter : public IOCommand {
    OSDeclareAbstractStructors(AppleBCMWLANHSICMbufAdapter)

public:
    virtual IOReturn prepareMbuf(mbuf_t data, UInt32 tag, UInt8 references) = 0;
    virtual IOMemoryDescriptor *memoryDescriptor() = 0;
    virtual IOReturn finish(mbuf_t *data) = 0;
    virtual IOMemoryDescriptor *createSubrange() = 0;
    virtual bool hasData() = 0;
    virtual UInt32 tag() = 0;
    virtual UInt8 references() = 0;
    virtual UInt8 releaseReference() = 0;
};

class AppleBCMWLANHSICMbufWrappingAdapter : public AppleBCMWLANHSICMbufAdapter {
    OSDeclareDefaultStructors(AppleBCMWLANHSICMbufWrappingAdapter)
    IOOptionBits direction;
    UInt8 referenceCount;
    [[maybe_unused]] UInt8 originalReserved37[3];
    IOAddressRange *ranges;
    UInt32 rangeCapacity;
    UInt32 rangeCount;
    mbuf_t data;
    UInt32 dataTag;
    [[maybe_unused]] UInt32 originalReserved68;
    IOMemoryDescriptor *descriptor;

public:
    static AppleBCMWLANHSICMbufWrappingAdapter *create(UInt32 ranges, IOOptionBits direction);
    void free() override;
    IOReturn prepareMbuf(mbuf_t data, UInt32 tag, UInt8 references) override;
    IOMemoryDescriptor *memoryDescriptor() override;
    IOReturn finish(mbuf_t *data) override;
    IOMemoryDescriptor *createSubrange() override;
    bool hasData() override;
    UInt32 tag() override;
    UInt8 references() override;
    UInt8 releaseReference() override;
    virtual bool initializeStorage(UInt32 ranges, IOOptionBits direction);

private:
    IOReturn collectRanges(mbuf_t data);
    IOReturn appendRange(void *address, IOByteCount length);
    IOReturn growRanges();
};

class AppleBCMWLANHSICCommandMbufWrappingAdapter : public AppleBCMWLANHSICMbufWrappingAdapter {
    OSDeclareDefaultStructors(AppleBCMWLANHSICCommandMbufWrappingAdapter)
    [[maybe_unused]] UInt64 originalPrivateTail[3];

public:
    static AppleBCMWLANHSICCommandMbufWrappingAdapter *create(UInt32 ranges, IOOptionBits direction);
};

static_assert(sizeof(AppleBCMWLANHSICMbufAdapter) == 32, "Original abstract adapter layout");
static_assert(sizeof(AppleBCMWLANHSICMbufWrappingAdapter) == 80, "Original wrapping adapter layout");
static_assert(sizeof(AppleBCMWLANHSICCommandMbufWrappingAdapter) == 104, "Original command adapter layout");
static_assert(sizeof(IOAddressRange) == 16, "Original range array element size");
