#ifndef A7_GPU_IOACCEL13_RESOURCE_H
#define A7_GPU_IOACCEL13_RESOURCE_H
#include "IOAccel13Memory.h"

struct AGXG3TextureCreateInfo;
class IOAccelTask;
class IOAccelMemoryMap;
class IOAccelChannel2;

/* 17H35 IOAccelResource2 prefix and retained family methods. Opaque methods
 * reserve native slots and are not source-level interfaces for unknown APIs.
 */
class IOAccelResource2 : public OSObject {
    OSDeclareAbstractStructors(IOAccelResource2)
    UInt64 nativeState[36];
protected:
    IOGraphicsAccelerator2 *accelerator() const {
        return *reinterpret_cast<IOGraphicsAccelerator2 *const *>(reinterpret_cast<const UInt8 *>(this) + 24);
    }
    UInt8 resourceKind() const { return *(reinterpret_cast<const UInt8 *>(this) + 20); }
    UInt16 blockBytes() const { return *reinterpret_cast<const UInt16 *>(reinterpret_cast<const UInt8 *>(this) + 208); }
    void *surfaceReference() const { return *reinterpret_cast<void *const *>(reinterpret_cast<const UInt8 *>(this) + 216); }
    UInt32 &privateFlags() { return *reinterpret_cast<UInt32 *>(reinterpret_cast<UInt8 *>(this) + 248); }
public:
    using OSObject::init;
    using OSObject::release;
    int getRetainCount() const override;
    void retain() const override;
    void release() const override;
    void free() override;
    virtual bool allocMemory(IOAccelShared2 *);
    virtual bool allocDataBufferMemory(IOAccelShared2 *, bool, IOOptionBits);
    virtual void retainedNativeMethod_17();
    virtual bool init(IOGraphicsAccelerator2 *, IOAccelShared2 *, UInt32 kind);
    virtual bool initialize(const AGXG3TextureCreateInfo *);
    virtual void retainedNativeMethod_20();
    virtual void retainedNativeMethod_21();
    virtual void retainedNativeMethod_22();
    /* Recovered slot23: detach native handle/list/CPU map and return the
     * shared owner's reference. Plain release cannot free an owned resource.
     */
    virtual void releaseFromShared(IOAccelShared2 *);
    virtual void dirtyLevel(UInt32 level, UInt32 layer);
    virtual bool prepare();
    virtual void complete();
    virtual void retainedNativeMethod_27();
    virtual void retainedNativeMethod_28();
    virtual void beginChannelUse(IOAccelChannel2 *, UInt32 usage);
    virtual void endChannelUse(IOAccelChannel2 *);
    virtual void retainedNativeMethod_31();
    virtual void retainedNativeMethod_32();
    virtual void retainedNativeMethod_33();
    virtual void retainedNativeMethod_34();
    virtual void retainedNativeMethod_35();
    virtual void retainedNativeMethod_36() = 0;
    virtual void retainedNativeMethod_37();
    virtual void retainedNativeMethod_38() = 0;
    virtual void retainedNativeMethod_39() = 0;
    virtual void retainedNativeMethod_40() = 0;
    virtual void retainedNativeMethod_41() = 0;
    virtual void retainedNativeMethod_42() = 0;
    virtual void retainedNativeMethod_43() = 0;
    virtual void retainedNativeMethod_44();
    virtual void retainedNativeMethod_45();
    virtual void retainedNativeMethod_46();
    virtual void retainedNativeMethod_47();
    virtual void retainedNativeMethod_48();
    IOAccelResource2 *getBackingResource();
    void releaseClientReference(IOAccelShared2 *);
    IOAccelMemoryMap *prepareInTaskWithOption(IOAccelTask *, UInt32 options);
    bool map();
    /* Source alias for the retained17H35 nonvirtual helper at685608c. */
    bool mappingChanged();
    IOAccelMemoryMap *memoryMap() const {
        return *reinterpret_cast<IOAccelMemoryMap *const *>(reinterpret_cast<const UInt8 *>(this) + 64);
    }
    UInt32 useCount() const {
        return *reinterpret_cast<const UInt32 *>(reinterpret_cast<const UInt8 *>(this) + 40);
    }
    bool requiresReadDependency() const {
        return (reinterpret_cast<const UInt8 *>(this)[14] & 0x80) != 0;
    }
    IOByteCount backingSize() const {
        auto *bytes = reinterpret_cast<const UInt8 *>(this);
        return *reinterpret_cast<const UInt64 *>(bytes +
            (*reinterpret_cast<const UInt64 *>(bytes + 136) ? 192 : 200));
    }
    UInt64 metadataAddress() const {
        return metadataAddress(true);
    }
    UInt64 metadataAddress(bool write) const {
        auto *bytes = reinterpret_cast<const UInt8 *>(this);
        return *reinterpret_cast<const UInt64 *>(bytes + 56) + (UInt64(bytes[write ? 21 : 22]) << 6);
    }
    IOAccelMemory *activeMemory() const {
        auto *memory = *reinterpret_cast<IOAccelMemory *const *>(reinterpret_cast<const UInt8 *>(this) + 136);
        return memory ? memory : *reinterpret_cast<IOAccelMemory *const *>(reinterpret_cast<const UInt8 *>(this) + 128);
    }
    void setDataBufferFlags(UInt32 flags) { privateFlags() = flags; }
    static IOAccelResource2 *newResourceWithOptions(IOGraphicsAccelerator2 *, IOAccelShared2 *,
        UInt32 kind, UInt64 flags, IOByteCount bytes, IOOptionBits, IOByteCount dataBytes,
        UInt64 *userAddress, const AGXG3TextureCreateInfo *);
};
static_assert(sizeof(IOAccelResource2) == 304, "17H35 IOAccelResource2 size");
#endif
