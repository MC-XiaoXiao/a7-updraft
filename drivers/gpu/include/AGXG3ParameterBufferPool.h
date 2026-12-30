#ifndef A7_GPU_PARAMETER_BUFFER_POOL_H
#define A7_GPU_PARAMETER_BUFFER_POOL_H
#include "AGXG3WorkTypes.h"
#include "AGXG3NativeEvents.h"
#include <IOKit/IOTypes.h>

#if !AGX_IOGPU_FAMILY
class IOAccelEventMachine2;
#endif
class IOMemoryDescriptor;
class AGXG3ParameterBufferBlockPhysical;

struct AGXG3ParameterBufferPoolConfiguration {
    IOAccelEventMachine2 *events;
    UInt32 capacity;
    IOOptionBits cache_mode;
    UInt32 *page_lists_cpu;
    UInt64 page_lists_gpu;
    bool force_address_bit31;
};
static_assert(sizeof(AGXG3ParameterBufferPoolConfiguration) == 40, "source physical parameter pool inputs");

/* The parameter manager owns its block lists and serializes all pool calls.
 * It destroys a block's descriptor before returning its index/object, and
 * retires all outstanding GPU users before free. The descriptor array follows
 * the original physical manager's append/pop-last contract.
 */
class AGXG3ParameterBufferPool {
    IOAccelEventMachine2 *events;
    UInt32 capacity;
    IOOptionBits cache_mode;
    UInt32 *indices = nullptr;
    AGXG3ContextWaitList *waits = nullptr;
    IOMemoryDescriptor **memory = nullptr;
    UInt32 read, write, count;
    bool force_address_bit31;
    UInt64 stride;
    UInt32 *page_lists_cpu;
    UInt64 page_lists_gpu;
public:
    bool init(const AGXG3ParameterBufferPoolConfiguration *);
    void free();
    AGXG3ParameterBufferBlockPhysical *createBlock();
    void destroyBlock(AGXG3ParameterBufferBlockPhysical *);
    void returnIndex(AGXG3ParameterBufferBlockPhysical *, const AGXG3ContextWaitList *);
    void setPageLists(UInt32 *cpu, UInt64 gpu) { page_lists_cpu = cpu; page_lists_gpu = gpu; }
    IOMemoryDescriptor **descriptors() const { return memory; }
    UInt32 descriptorCount() const { return count; }
};
static_assert(sizeof(AGXG3ParameterBufferPool) == 80, "source-owned parameter block pool");
#endif
