#ifndef A7_GPU_AGXG3_TASK_H
#define A7_GPU_AGXG3_TASK_H

#include "IOAccel13Task.h"
#include "AGXG3ContextManager.h"
#include "AGXG3AddressSpace.h"
#include "AGXG3VirtualAddressAllocator.h"

class AGXG3SharedPageTables;
class AGXG3FirmwareResources;

/* Ordinary tasks own their G3 page tables, VA regions and IDs. The global task
 * borrows the firmware resource root/allocator and uses reserved device ID0.
 * The accelerator retains resources/events/manager and serializes operations.
 * acquireContext uses the native channel's already assigned submission stamp.
 * Publish page-table generations and finish invalidation before acquisition.
 * All resource users and invalidation finish before final release, as for the
 * stock GART. Native IOAccelTask::release handles pending task event stamps.
 * AGXG3MemoryMap implements normal physical resource-map hooks. Accelerator
 * factories202/207 choose the task role; this is not native AGXGart's ABI.
 */
class AGXG3Task : public IOAccelTask {
    OSDeclareDefaultStructors(AGXG3Task)

public:
    static AGXG3Task *withAccelerator(IOGraphicsAccelerator2 *accelerator, OSObject *events,
                                     AGXG3SharedPageTables *shared, AGXG3ContextManager *manager,
                                     IOOptionBits cacheMode, uint8_t pageShift);
    static AGXG3Task *withFirmwareResources(IOGraphicsAccelerator2 *, OSObject *events,
                                           AGXG3FirmwareResources *, AGXG3ContextManager *);
    void free() override;
    UInt64 allocateGPUAddress(IOAccelMemoryMap *map) override;
    void deallocateGPUAddress(IOAccelMemoryMap *map, UInt64 address) override;
    int32_t acquireContext(uint32_t channel);
    /* Advance generations/tags before invalidation and context acquisition.
     * No context ID allocation, command-ring notification or hardware wait.
     */
    bool publishPageTables();
    /* Normal, non-lazy resource address ownership. Physical pages are mapped
     * separately; unmap/fence/invalidate before returning the range.
     */
    bool allocateRange(unsigned region, uint64_t bytes, AGXG3MapAlignment alignment,
                        AGXG3VirtualRange *range);
    void deallocateRange(const AGXG3VirtualRange *range);
    AGXG3AddressSpace *addressSpace();
    AGXG3VirtualAddressAllocator *virtualAddresses();
    AGXG3ContextTask *contextTask();
    IOPhysicalAddress dummyPhysicalAddress() const;

private:
    bool initTask(IOGraphicsAccelerator2 *accelerator, OSObject *events,
                  AGXG3SharedPageTables *shared, AGXG3ContextManager *manager,
                  IOOptionBits cacheMode, uint8_t pageShift);
    bool initDeviceTask(IOGraphicsAccelerator2 *, OSObject *, AGXG3FirmwareResources *, AGXG3ContextManager *);
    bool initDummyPage();
    AGXG3ContextTask context;
    AGXG3ContextManager *context_manager;
    OSObject *event_machine;
    AGXG3AddressSpace address_space;
    AGXG3VirtualAddressAllocator virtual_addresses;
    struct AddressBinding {
        AddressBinding *next;
        IOAccelMemoryMap *map;
        AGXG3VirtualRange range;
    };
    AddressBinding *address_bindings;
    IOBufferMemoryDescriptor *dummy_page;
    AGXG3FirmwareResources *device_resources = nullptr;
};

#endif
