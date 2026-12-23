#ifndef A7_GPU_IOACCEL13_SHARED_H
#define A7_GPU_IOACCEL13_SHARED_H
#include "IOAccel13Memory.h"
#include "AGXG3NativeEvents.h"
#if __has_include("IOAccelSharedTokenLayout.h")
#include "IOAccelSharedTokenLayout.h"
#else
// Original 17H35 layout used by the standalone GPU fixtures.
#define AGX_SHARED_TOKEN_PREFIX_BYTES 40
#define AGX_SHARED_OWNER_BYTES 3344
#define AGX_SHARED_STRIDE_FROM_END 228
#define AGX_SHARED_CHECK_TABLE_BASE 0
#endif
class IOAccelSharedMemory;

/* Retained 17H35 framework shared object. AGX-specific submission state is
 * separate; this class owns native task/namespace/resource-pool lifetime.
 */
class IOAccelShared2 : public OSObject {
    OSDeclareDefaultStructors(IOAccelShared2)
    UInt64 nativeState[28];
    struct TokenTable {
        UInt64 base;
        UInt32 count, reserved;
        const UInt8 *owner;
    };
public:
    using OSObject::init;
    void free() override;
    virtual bool init(IOGraphicsAccelerator2 *, task_t);
    virtual void retainedNativeMethod_16();
    virtual void retainedNativeMethod_17();
    bool lookupResource(UInt32 handle, IOAccelResource2 **);
    IOReturn createSharedMemory(UInt32 bytes, UInt64 *address, UInt32 *actual_bytes, UInt32 *handle);
    IOReturn deleteSharedMemory(UInt32 handle);
    IOAccelSharedMemory *lookupSharedMemory(UInt32 handle);
    IOAccelTask *task() const {
        return *reinterpret_cast<IOAccelTask *const *>(reinterpret_cast<const UInt8 *>(this)+88);
    }
    task_t clientTask() const {
        return *reinterpret_cast<task_t const *>(reinterpret_cast<const UInt8 *>(this)+80);
    }
    UInt32 processID() const {
        auto process = *reinterpret_cast<const UInt8 *const *>(reinterpret_cast<const UInt8 *>(this)+32);
        return *reinterpret_cast<const UInt32 *>(process+64);
    }
    // The family token table stores 64-byte event entries.
    AGXG3ContextWaitList *kernelEventToken(UInt32 token) const {
        auto bytes = reinterpret_cast<const UInt8 *>(this);
        const auto &table = *reinterpret_cast<const TokenTable *>(bytes + sizeof(OSObject) + AGX_SHARED_TOKEN_PREFIX_BYTES);
        if (!token || token >= table.count)
            return nullptr;
#if AGX_SHARED_CHECK_TABLE_BASE
        if (!table.base)
            return nullptr;
#endif
        UInt32 stride = *reinterpret_cast<const UInt32 *>(table.owner + (AGX_SHARED_OWNER_BYTES - AGX_SHARED_STRIDE_FROM_END));
        UInt32 slot = stride*token;
        return reinterpret_cast<AGXG3ContextWaitList *>(table.base+(UInt64(slot)<<6));
    }
    static IOAccelShared2 *create();
    static IOAccelShared2 *withAccelerator(IOGraphicsAccelerator2 *, task_t);
};
static_assert(sizeof(IOAccelShared2) == 240, "17H35 shared object size");
#endif
