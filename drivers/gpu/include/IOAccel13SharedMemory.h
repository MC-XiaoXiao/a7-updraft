#ifndef A7_GPU_IOACCEL13_SHARED_MEMORY_H
#define A7_GPU_IOACCEL13_SHARED_MEMORY_H
#include <libkern/c++/OSObject.h>
#include <IOKit/IOTypes.h>

class IOAccelKernelMappedMemory : public OSObject {
    OSDeclareAbstractStructors(IOAccelKernelMappedMemory)
    UInt64 nativeState[6];
public:
    void free() override;
    virtual void *getKernelData();
    virtual void releaseKernelData();
    virtual UInt64 getLength();
};
static_assert(sizeof(IOAccelKernelMappedMemory)==64,"native13 mapped command memory");

class IOAccelSharedMemory : public IOAccelKernelMappedMemory {
    OSDeclareAbstractStructors(IOAccelSharedMemory)
    UInt64 nativeState[7];
public:
    void free() override;
    void *getKernelData() override;
    UInt64 getLength() override;
    virtual void *getFullKernelData();
    virtual UInt64 getFullLength();
};
static_assert(sizeof(IOAccelSharedMemory)==120,"native13 shared command memory");
#endif
