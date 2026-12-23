#ifndef A7_GPU_IOACCEL13_MEMORY_H
#define A7_GPU_IOACCEL13_MEMORY_H
#include <libkern/c++/OSObject.h>
#include <IOKit/IOMemoryDescriptor.h>
#if __has_include("IOAccelMemoryLayout.h")
#include "IOAccelMemoryLayout.h"
#else
// Standalone fixtures use the original 17H35 interface.
#define AGX_MEMORY_HAS_EXTENDED_LOOKUP 0
#endif

class IOGraphicsAccelerator2;
class IOAccelResource2;
class IOAccelShared2;
class IOAccelTask;
class IOAccelMemoryMap;

/* Retained 17H35 family implementations. Opaque methods reserve native slots
 * and are not callable interfaces for unrecovered operations.
 */
class IOAccelMemory : public OSObject {
    OSDeclareAbstractStructors(IOAccelMemory)
    UInt64 nativeState[19];
public:
    using OSObject::init;
    using OSObject::release;
    void release() const override;
    void free() override;
    virtual bool init(IOGraphicsAccelerator2 *);
    virtual UInt64 getSize();
    virtual void retainedNativeMethod_17() = 0;
    virtual void retainedNativeMethod_18() = 0;
    virtual IOAccelMemoryMap *getMemoryMap(IOAccelTask *, UInt32 options);
#if AGX_MEMORY_HAS_EXTENDED_LOOKUP
private:
    // Inherited only. The native two-argument method supplies x3 and x4.
    virtual void extendedMemoryLookup();
public:
#endif
    virtual bool lockMemory();
    virtual void unlockMemory();
    virtual void retainedNativeMethod_22() = 0;
    virtual IOReturn setPurgeable(UInt32 state, UInt32 *oldState) = 0;
    virtual void retainedNativeMethod_24() = 0;
    virtual void retainedNativeMethod_25() = 0;
    virtual void retainedNativeMethod_26() = 0;
    virtual bool wire() = 0;
    virtual void unwire() = 0;
    virtual void retainedNativeMethod_29();
    virtual void retainedNativeMethod_30();
    virtual void retainedNativeMethod_31() = 0;
    virtual void retainedNativeMethod_32() = 0;
};
static_assert(sizeof(IOAccelMemory) == 168, "17H35 IOAccelMemory size");

class IOAccelSysMemory : public IOAccelMemory {
    OSDeclareAbstractStructors(IOAccelSysMemory)
    UInt64 nativeState[29];
protected:
    IOMemoryDescriptor *backingDescriptor() const {
        return reinterpret_cast<IOMemoryDescriptor *>(nativeState[4]);
    }
public:
    using IOAccelMemory::init;
    void free() override;
    bool init(IOGraphicsAccelerator2 *) override;
    UInt64 getSize() override;
    void retainedNativeMethod_17() override;
    void retainedNativeMethod_18() override;
    void unlockMemory() override;
    void retainedNativeMethod_22() override;
    IOReturn setPurgeable(UInt32 state, UInt32 *oldState) override;
    void retainedNativeMethod_24() override;
    void retainedNativeMethod_25() override;
    void retainedNativeMethod_26() override;
    bool wire() override;
    void unwire() override;
    void retainedNativeMethod_29() override;
    void retainedNativeMethod_30() override;
    void retainedNativeMethod_31() override;
    void retainedNativeMethod_32() override;
    static IOAccelSysMemory *withMemoryDescriptor(IOGraphicsAccelerator2 *, IOAccelResource2 *,
                                                  IOMemoryDescriptor *);
    static IOAccelSysMemory *withOptions(IOGraphicsAccelerator2 *, task_t, IOAccelShared2 *,
                                         IOAccelResource2 *, IOOptionBits, UInt64 bytes, bool);
    static IOAccelSysMemory *withClientBuffer(IOGraphicsAccelerator2 *, task_t, IOAccelShared2 *,
                                             mach_vm_address_t, UInt64 bytes);
};
static_assert(sizeof(IOAccelSysMemory) == 400, "17H35 IOAccelSysMemory size");
/* Source alias for the retained13 reporter process-registration helper.
 * The opaque report is owned and initialized by the native reporting caller.
 */
extern "C" void agxg3_ioaccel_report_process_memory(void *report, IOAccelMemory *, UInt32 processID);
#endif
