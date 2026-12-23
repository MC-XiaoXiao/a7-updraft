#ifndef A7_GPU_IOACCEL13_TASK_H
#define A7_GPU_IOACCEL13_TASK_H

#include <libkern/c++/OSObject.h>
#include <IOKit/IORangeAllocator.h>
#include "AGXG3NativeEvents.h"

class IOGraphicsAccelerator2;
class IOAccelMemoryMap;

/* 17H35 IOAcceleratorFamily2 private base. Definitions are retained native
 * bodies, bound by project.analysis.gpu_bindings. Opaque declarations reserve
 * the real virtual slots for unrecovered methods.
 */
class IOAccelTask : public OSObject {
    OSDeclareAbstractStructors(IOAccelTask)
    struct NativeState {
        IOGraphicsAccelerator2 *accelerator;
        void *taskLink;
        AGXG3ContextWaitList events;
        UInt32 flags;
        UInt32 padding;
        UInt64 regionBytes[16];
        UInt64 usedBytes[16];
        IORangeAllocator *allocators[16];
        UInt8 remaining[600 - 488];
    } nativeState;
    static_assert(sizeof(NativeState) == 584, "17H35 task state");
    static_assert(__builtin_offsetof(NativeState, events) + sizeof(OSObject) == 32,
                  "17H35 task event list");
    static_assert(__builtin_offsetof(NativeState, regionBytes) + sizeof(OSObject) == 104,
                  "17H35 task region capacities");
    static_assert(__builtin_offsetof(NativeState, usedBytes) + sizeof(OSObject) == 232,
                  "17H35 task region usage");

protected:
    void recordChannel(OSObject *events, UInt32 channel) {
        agxg3_native_event_include(events, channel, &nativeState.events);
    }
    void setRegionBytes(UInt32 region, UInt64 bytes) { nativeState.regionBytes[region] = bytes; }
    void addUsedBytes(UInt32 region, UInt64 bytes) { nativeState.usedBytes[region] += bytes; }
    void removeUsedBytes(UInt32 region, UInt64 bytes) { nativeState.usedBytes[region] -= bytes; }

public:
    IOAccelTask *nextInFamily() const { return static_cast<IOAccelTask *>(nativeState.taskLink); }
    using OSObject::init;
    using OSObject::release;
    void release() const override;
    void free() override;
    virtual bool init(IOGraphicsAccelerator2 *accelerator, UInt32 count,
                      IORangeAllocator **allocators);
    virtual void retainedNativeMethod_16();
    virtual void retainedNativeMethod_17();
    virtual void retainedNativeMethod_18();
    virtual void retainedNativeMethod_19();
    virtual UInt64 allocateGPUAddress(IOAccelMemoryMap *map);
    virtual void deallocateGPUAddress(IOAccelMemoryMap *map, UInt64 address);
    virtual void retainedNativeMethod_22();
    virtual void retainedNativeMethod_23();
    virtual void retainedNativeMethod_24();
};

static_assert(sizeof(OSObject) == 16, "iOS 13 OSObject layout");
static_assert(sizeof(IOAccelTask) == 600, "17H35 IOAccelTask layout");

#endif
