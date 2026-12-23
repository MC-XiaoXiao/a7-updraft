/* Native AppleARMFunction publication contract, shared by N51 display kexts. */
#pragma once
#include "NativeDisplay.h"
#include <IOKit/IODeviceTreeSupport.h>
#include <IOKit/IOLib.h>

namespace N51Display {
struct PanelCompletion { void *target; void (*action)(void *,bool); };
inline bool publishFunctions(IOService *provider, IOService *owner) {
    OSData *handle = OSDynamicCast(OSData, provider->getProperty(gIODTPHandleKey));
    if (!handle || handle->getLength() < 4) return false;
    UInt32 value; memcpy(&value, handle->getBytesNoCopy(), sizeof(value));
    char key[33]; snprintf(key, sizeof(key), "IOFunctionParent%08X", value);
    OSData *empty = OSData::withBytes(nullptr, 0);
    if (!empty) return false;
    const bool result = owner->setProperty(key, empty);
    empty->release();
    return result;
}
inline bool word(IORegistryEntry *entry, const char *key, UInt32 &value) {
    OSData *data = OSDynamicCast(OSData, entry->getProperty(key));
    if (!data || data->getLength() != sizeof(value)) return false;
    memcpy(&value, data->getBytesNoCopy(), sizeof(value));
    return true;
}
inline bool functionType(OSData *data, UInt32 &type) {
    if (!data || data->getLength() < 8) return false;
    memcpy(&type, static_cast<const UInt8 *>(data->getBytesNoCopy()) + 4, sizeof(type));
    return true;
}
}
