// Apple Inc. N51 / 16H88 firmware image ranges and userspace mappings.
#pragma once
#include <libkern/c++/OSObject.h>
#include <IOKit/IOBufferMemoryDescriptor.h>

struct LegacyImageRange { UInt64 offset, length; };
struct LegacyImageRanges {
    LegacyImageRange firmware, provisioning, nvram, regulatory, txcap;
};
struct LegacyImageMap { UInt64 words[11]; };
static_assert(sizeof(LegacyImageRanges) == 80);
static_assert(sizeof(LegacyImageMap) == 88);

class AppleBCMWLANChipImage : public OSObject {
    OSDeclareDefaultStructors(AppleBCMWLANChipImage)
    OSObject *logger;
    IOBufferMemoryDescriptor *image;
    LegacyImageRanges ranges;
    [[maybe_unused]] UInt32 imageStatus;
    [[maybe_unused]] UInt32 originalReserved116;
    IOMemoryMap *firmwareMap, *nvramMap, *regulatoryMap, *txcapMap;
    [[maybe_unused]] UInt8 originalFlags152[8];
public:
    using Action = IOReturn (*)(OSObject *, IOBufferMemoryDescriptor *, LegacyImageRanges *);
    static AppleBCMWLANChipImage *create(UInt64 capacity, const LegacyImageRanges *ranges,
                                        OSObject *logger, UInt64 alignment);
    virtual bool initializeRanges14(UInt64 capacity, UInt64 firmwareOffset, UInt64 firmwareLength,
                                    UInt64 provisionOffset, UInt64 provisionLength,
                                    UInt64 nvramOffset, UInt64 nvramLength,
                                    UInt64 regOffset, UInt64 regLength,
                                    UInt64 txcapOffset, UInt64 txcapLength,
                                    OSObject *logger, UInt64 alignment);
    void free() override;
    IOReturn prepareMapping(task_t task, LegacyImageMap *output);
    IOReturn completeMapping(const LegacyImageMap *input);
    IOReturn invoke(OSObject *owner, Action action);
};

static_assert(sizeof(AppleBCMWLANChipImage) == 160);
