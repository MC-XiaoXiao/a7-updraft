/* Original Apple Inc. / Imagination Technologies AppleVXE380 445.6.0. */
#include "DPBSoftwareRC.h"

namespace {
constexpr UInt32 invalidReference = 0xbaaaaaad;

UInt32 referenceIndex(const void *controller, UInt32 frameNumber) {
    auto entry = VXEField<const void *>(controller, 0x50);
    UInt32 count = VXEField<UInt8>(controller, 0x4a);
    for (UInt32 i = 0; i < count && entry; ++i) {
        if (!VXEField<UInt32>(entry, 0x1c)) break;
        if (VXEField<UInt32>(entry, 0x18) == frameNumber) return i;
        if (i + 1 < count) entry = VXEField<const void *>(entry, 0);
    }
    return invalidReference;
}
}

// 16H88 0xfffffff0086ff534.
UInt32 VXESoftwareRCPrimarySlot(const void *controller, UInt32 *width, UInt32 *height) {
    if (VXEField<UInt8>(controller, 0x5c)) {
        UInt32 newWidth = VXEField<UInt32>(controller, 0x64);
        bool originalExtent = newWidth == invalidReference;
        *width = originalExtent ? VXEField<UInt32>(controller, 0x38) : newWidth;
        *height = VXEField<UInt32>(controller, originalExtent ? 0x3c : 0x68);
        UInt32 slot = VXEField<UInt32>(controller, 0x70);
        if (slot != invalidReference) return slot;
    } else {
        *width = VXEField<UInt32>(controller, 0x38);
        *height = VXEField<UInt32>(controller, 0x3c);
    }
    return VXEField<UInt8>(controller, 0x40);
}

// 16H88 0xfffffff0086ff59c.
UInt32 VXESoftwareRCSecondarySlot(const void *controller) {
    if (!VXEField<UInt8>(controller, 0x5c)) return 0;
    UInt32 slot = VXEField<UInt32>(controller, 0x78);
    return slot == invalidReference ? 0 : slot;
}

// 16H88 0xfffffff0086ff5c4.
UInt32 VXESoftwareRCPrimaryReference(const void *controller) {
    if (!VXEField<UInt8>(controller, 0x5c)) return 0;
    UInt32 frameNumber = VXEField<UInt32>(controller, 0x6c);
    return frameNumber == invalidReference ? 0 : referenceIndex(controller, frameNumber);
}

// 16H88 0xfffffff0086ff638.
UInt32 VXESoftwareRCSecondaryReference(const void *controller) {
    if (!VXEField<UInt8>(controller, 0x5c)) return invalidReference;
    UInt32 frameNumber = VXEField<UInt32>(controller, 0x74);
    return frameNumber == invalidReference ? invalidReference : referenceIndex(controller, frameNumber);
}

// 16H88 0xfffffff0086ff6a4.
bool VXESoftwareRCReplaceLongTerm(const void *controller, UInt32 *index) {
    *index = invalidReference;
    bool replace = VXEField<UInt8>(controller, 0x5d) != 0;
    UInt32 frameNumber = VXEField<UInt32>(controller, 0x60);
    if (frameNumber != invalidReference) *index = referenceIndex(controller, frameNumber);
    return replace;
}
