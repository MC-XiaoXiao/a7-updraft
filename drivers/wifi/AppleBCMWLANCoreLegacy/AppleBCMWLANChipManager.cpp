// Apple Inc. N51 / 16H88 shared ChipManager base. Numeric method names retain old ABI slots.
#include "AppleBCMWLANChipManager.h"
#include <libkern/c++/OSSymbol.h>
#include <IOKit/IOLib.h>

const OSSymbol *N51_WLAN_CHIP_FILES_DB __asm__("_n51_wifi_core_data_fffffff00893c240") =
    OSSymbol::withCStringNoCopy("FilesDB");

OSDefineMetaClassAndAbstractStructors(AppleBCMWLANChipManager, OSObject)

void AppleBCMWLANChipManager::free()
{
    if (logger)
        logger->release();
    logger = nullptr;
    OSObject::free();
}

UInt32 AppleBCMWLANChipManager::value14() { return 0x60000; }
UInt32 AppleBCMWLANChipManager::value15() { return 0x800; }
const char *AppleBCMWLANChipManager::className16() { return getMetaClass()->getClassName(); }

bool AppleBCMWLANChipManager::initializeBus17(const LegacyBusLoggerPrefix *bus)
{
    if (!OSObject::init()) {
        IOLog("%s:%s(): Super failed to init!\n", className16(), "init");
        return false;
    }
    logger = bus->logger;
    if (!logger) {
        IOLog("%s::%s(): Unable to get debug logger\n", className16(), "init");
        return false;
    }
    logger->retain();
    return true;
}
