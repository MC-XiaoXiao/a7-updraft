#pragma once

#include <libkern/c++/OSObject.h>
#include <IOKit/IOTypes.h>

// A view of the original Legacy Bus prefix, not the modern PCIe Bus class.
struct LegacyBusLoggerPrefix {
    UInt8 originalPrefix[168];
    OSObject *logger;
};
static_assert(__builtin_offsetof(LegacyBusLoggerPrefix, logger) == 168, "Original Legacy Bus logger offset");

class AppleBCMWLANChipManager : public OSObject {
    OSDeclareAbstractStructors(AppleBCMWLANChipManager)
    OSObject *logger;

public:
    void free() override;
    virtual UInt32 value14();
    virtual UInt32 value15();
    virtual const char *className16();
    virtual bool initializeBus17(const LegacyBusLoggerPrefix *bus);
};

static_assert(sizeof(AppleBCMWLANChipManager) == 24, "Original ChipManager layout");
