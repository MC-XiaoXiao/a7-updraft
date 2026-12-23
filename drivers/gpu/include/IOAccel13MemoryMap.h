#ifndef A7_GPU_IOACCEL13_MEMORY_MAP_H
#define A7_GPU_IOACCEL13_MEMORY_MAP_H

#include <libkern/c++/OSObject.h>
#include <IOKit/IOTypes.h>
#include "AGXG3NativeEvents.h"
#include "AGXG3MapABI.h"

class IOAccelMemory;
class IOAccelTask;
class IOGraphicsAccelerator2;

/* Retained family base. Unknown methods preserve native slots; concrete
 * hardware subclasses implement the three original physical-mapping hooks.
 */
class IOAccelMemoryMap : public OSObject {
    OSDeclareAbstractStructors(IOAccelMemoryMap)
    struct NativeState {
        UInt32 flags;
        UInt32 padding;
        IOAccelMemory *memory;
        UInt32 sequence;
        UInt32 padding2;
        void *links[2];
        AGXG3ContextWaitList events;
        UInt32 region;
        AGXG3MapAlignment alignment;
        IOGraphicsAccelerator2 *accelerator;
        IOAccelTask *task;
        UInt64 address;
        UInt8 remaining[AGX_MAP_TAIL_BYTES];
    } nativeState;
    static_assert(sizeof(NativeState) == AGX_MAP_NATIVE_BYTES - sizeof(OSObject), "memory-map state");
    static_assert(__builtin_offsetof(NativeState, region) + sizeof(OSObject) == 120,
                  "memory-map region");
protected:
    IOAccelMemory *mappedMemory() const { return nativeState.memory; }
    IOAccelTask *mappedTask() const { return nativeState.task; }
    UInt32 mappingFlags() const { return nativeState.flags; }
    void configureAddress(UInt32 region, AGXG3MapAlignment alignment) {
        nativeState.region = region;
        nativeState.alignment = alignment;
    }
public:
    using OSObject::init;
    using OSObject::release;
    void release() const override;
    void free() override;
    virtual bool init(IOGraphicsAccelerator2 *, IOAccelTask *, IOAccelMemory *, UInt32 options);
    virtual void retainedNativeMethod_16();
    virtual UInt64 getGPUAddress();
    virtual UInt64 retainedNativeMethod_18();  // GPU address returned to the resource client
    virtual bool prepare();
    virtual void complete();
    virtual void retainedNativeMethod_21();
    virtual bool allocateGPUAddress();
#if AGX_MAP_HAS_ADDRESS_METHOD
private:
    virtual void retainedNativeAddressMethod();
public:
#endif
    virtual void deallocateGPUAddress();
    virtual UInt64 getLength();
    virtual bool mapGPUPageTable() = 0;
    virtual bool unmapGPUPageTable() = 0;
    virtual bool updateGPUPageTable() = 0;
    virtual void retainedNativeMethod_28();
    virtual void retainedNativeMethod_29();

    UInt32 addressRegion() const { return nativeState.region; }
    AGXG3MapAlignment addressAlignment() const { return nativeState.alignment; }
    IOAccelMemory *memoryObject() const { return nativeState.memory; }
    AGXG3ContextWaitList *eventWaits() { return &nativeState.events; }
    UInt32 useCount() const;
    bool nativeFlag1() const { return (nativeState.flags & 1) != 0; }
    bool nativeFlag4() const { return (nativeState.flags & 4) != 0; }
};

static_assert(sizeof(IOAccelMemoryMap) == AGX_MAP_NATIVE_BYTES, "IOAccelMemoryMap layout");
#endif
