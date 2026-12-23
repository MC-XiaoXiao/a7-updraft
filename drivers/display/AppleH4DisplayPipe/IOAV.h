/* Internal-display IOAV with source-owned IOKit notification lifetime. */
#pragma once
#include "NativeIOAV.h"

class N51DisplayIOAV final : public N51NativeIOAV {
    OSDeclareDefaultStructors(N51DisplayIOAV)
    IONotifier *notifications[2]={};
    bool stopped=false; // Accessed under the IOAV command gate.
    UInt32 frameFrequency=0; // Updated under the owning framebuffer gate.
    bool initialize(IOService *);
    void removeNotifications();
    static bool notification(void *,void *,IOService *,IONotifier *);
    static void dispatch(void *,void *,void *,void *);
    static IOReturn dispatchGated(OSObject *,void *,void *,void *,void *);
    static IOReturn stopGated(OSObject *,void *,void *,void *,void *);
    void free() override;
public:
    static OSObject *create(IOService *);
    IOReturn stop();
    IOReturn setFrameFrequency(UInt32);
};
static_assert(sizeof(N51DisplayIOAV)==104,"IOAV native prefix, notifications and gated stop state");
