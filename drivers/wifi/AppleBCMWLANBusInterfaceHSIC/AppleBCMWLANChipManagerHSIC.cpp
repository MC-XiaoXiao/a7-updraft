// Apple Inc. N51 / 16H88 model constants and retained logger lifetime.
#include "AppleBCMWLANChipManagerHSIC.h"
#include <IOKit/IOLib.h>

OSDefineMetaClassAndAbstractStructors(AppleBCMWLANChipManagerHSIC, AppleBCMWLANChipManager)
OSDefineMetaClassAndStructors(AppleBCMWLANChipManagerHSIC4330, AppleBCMWLANChipManagerHSIC)
OSDefineMetaClassAndStructors(AppleBCMWLANChipManagerHSIC4334, AppleBCMWLANChipManagerHSIC)
OSDefineMetaClassAndStructors(AppleBCMWLANChipManagerHSIC43342, AppleBCMWLANChipManagerHSIC)
OSDefineMetaClassAndStructors(AppleBCMWLANChipManagerHSIC4324, AppleBCMWLANChipManagerHSIC)

void AppleBCMWLANChipManagerHSIC::free() { AppleBCMWLANChipManager::free(); }

bool AppleBCMWLANChipManagerHSIC::initializeHsic20(const LegacyBusLoggerPrefix *bus)
{
    if (AppleBCMWLANChipManager::initializeBus17(bus))
        return true;
    IOLog("%s:%s(): Super failed to init!\n", className16(), "init");
    return false;
}

static UInt32 indexedAddress4330(SInt32 index)
{
    static const UInt32 addresses[] = {0x18000800, 0x18000828, 0x1800082a};
    if (index > 2)
        return 0;
    return addresses[UInt32(index)];
}

static UInt32 indexedAddress4334(SInt32 index)
{
    static const UInt32 addresses[] = {0x18000800, 0x18000838, 0x1800083a};
    if (index > 2)
        return 0;
    return addresses[UInt32(index)];
}

#define N51_DEFINE_HSIC_CHIP_MODEL(model, first, identifier, lookup) \
AppleBCMWLANChipManagerHSIC##model *AppleBCMWLANChipManagerHSIC##model::create(const LegacyBusLoggerPrefix *bus) \
{ \
    auto *object = new AppleBCMWLANChipManagerHSIC##model; \
    if (object && !object->initializeHsic20(bus)) { \
        object->release(); \
        return nullptr; \
    } \
    return object; \
} \
UInt32 AppleBCMWLANChipManagerHSIC##model::value14() { return first; } \
const char *AppleBCMWLANChipManagerHSIC##model::className16() { return getMetaClass()->getClassName(); } \
UInt32 AppleBCMWLANChipManagerHSIC##model::indexedAddress18(SInt32 index) { return lookup(index); } \
UInt32 AppleBCMWLANChipManagerHSIC##model::identifier19() { return identifier; }

N51_DEFINE_HSIC_CHIP_MODEL(4330, 0x48000, 0x4330, indexedAddress4330)
N51_DEFINE_HSIC_CHIP_MODEL(4334, 0x80000, 0x4334, indexedAddress4334)
N51_DEFINE_HSIC_CHIP_MODEL(43342, 0x80000, 43342, indexedAddress4334)
N51_DEFINE_HSIC_CHIP_MODEL(4324, 0x90000, 0x4324, indexedAddress4334)
#undef N51_DEFINE_HSIC_CHIP_MODEL

UInt32 AppleBCMWLANChipManagerHSIC43342::value15() { return 0xc00; }
UInt32 AppleBCMWLANChipManagerHSIC4324::value15() { return 0xc00; }
