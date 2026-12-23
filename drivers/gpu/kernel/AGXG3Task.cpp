#include "AGXG3Task.h"
#include "AGXG3SharedPageTables.h"
#include "AGXG3FirmwareResources.h"
#include "IOAccel13MemoryMap.h"
#include <IOKit/IOLib.h>

OSDefineMetaClassAndStructors(AGXG3Task, IOAccelTask)

AGXG3Task *AGXG3Task::withAccelerator(IOGraphicsAccelerator2 *accelerator, OSObject *events,
                                     AGXG3SharedPageTables *shared, AGXG3ContextManager *manager,
                                     IOOptionBits cacheMode, uint8_t pageShift)
{
    AGXG3Task *task = new AGXG3Task;
    if (!task->initTask(accelerator, events, shared, manager, cacheMode, pageShift)) {
        task->release();
        return nullptr;
    }
    return task;
}

AGXG3Task *AGXG3Task::withFirmwareResources(IOGraphicsAccelerator2 *accelerator, OSObject *events,
    AGXG3FirmwareResources *resources, AGXG3ContextManager *manager)
{
    auto task = new AGXG3Task;
    if (!task->initDeviceTask(accelerator, events, resources, manager)) {
        task->release();
        return nullptr;
    }
    return task;
}

bool AGXG3Task::initDeviceTask(IOGraphicsAccelerator2 *accelerator, OSObject *events,
    AGXG3FirmwareResources *resources, AGXG3ContextManager *manager)
{
    device_resources = resources;
    context.init(resources->addressSpace());
    context.ids[3] = 0;
    context_manager = manager;
    event_machine = events;
    address_bindings = nullptr;
    dummy_page = nullptr;
    if (!IOAccelTask::init(accelerator, 10, nullptr))
        return false;
    for (unsigned region = 0; region < 10; ++region)
        setRegionBytes(region, AGXG3VirtualAddressAllocator::regions()[region].bytes);
    return initDummyPage();
}

bool AGXG3Task::initTask(IOGraphicsAccelerator2 *accelerator, OSObject *events,
                        AGXG3SharedPageTables *shared, AGXG3ContextManager *manager,
                        IOOptionBits cacheMode, uint8_t pageShift)
{
    context.init(&address_space);
    context_manager = manager;
    event_machine = events;
    address_bindings = nullptr;
    dummy_page = nullptr;
    if (!IOAccelTask::init(accelerator, 10, nullptr))
        return false;
    if (!virtual_addresses.init(pageShift))
        return false;
    for (unsigned region = 0; region < 10; ++region)
        setRegionBytes(region, AGXG3VirtualAddressAllocator::regions()[region].bytes);
    if (!address_space.init(cacheMode, pageShift))
        return false;
    if (!address_space.attachSharedTables(shared))
        return false;
    return initDummyPage();
}

bool AGXG3Task::initDummyPage()
{
    dummy_page = IOBufferMemoryDescriptor::withOptions(0, 1, 1);
    if (!dummy_page)
        return false;
    if (dummy_page->prepare(kIODirectionNone) != kIOReturnSuccess) {
        dummy_page->release();
        dummy_page = nullptr;
        return false;
    }
    bzero(dummy_page->getBytesNoCopy(), 1);
    return true;
}

int32_t AGXG3Task::acquireContext(uint32_t channel)
{
    int32_t id = context_manager->acquire(&context, channel);
    if (id != -1)
        recordChannel(event_machine, channel);
    return id;
}

bool AGXG3Task::publishPageTables()
{
    return context_manager->publishTask(&context);
}

AGXG3AddressSpace *AGXG3Task::addressSpace() { return context.space; }
AGXG3VirtualAddressAllocator *AGXG3Task::virtualAddresses()
{
    return device_resources ? device_resources->virtualAddresses() : &virtual_addresses;
}
AGXG3ContextTask *AGXG3Task::contextTask() { return &context; }
IOPhysicalAddress AGXG3Task::dummyPhysicalAddress() const { return dummy_page->getPhysicalAddress(); }

bool AGXG3Task::allocateRange(unsigned region, uint64_t bytes, AGXG3MapAlignment alignment,
                             AGXG3VirtualRange *range)
{
    if (!virtualAddresses()->allocate(region, bytes, alignment, range))
        return false;
    return addressSpace()->retainRange(range->address, range->bytes);
}

void AGXG3Task::deallocateRange(const AGXG3VirtualRange *range)
{
    virtualAddresses()->deallocate(range);
    addressSpace()->releaseRange(range->address, range->bytes);
}

UInt64 AGXG3Task::allocateGPUAddress(IOAccelMemoryMap *map)
{
    AddressBinding *binding = static_cast<AddressBinding *>(IOMalloc(sizeof(AddressBinding)));
    if (!binding)
        return 0;
    if (!allocateRange(map->addressRegion(), map->getLength(), map->addressAlignment(), &binding->range)) {
        IOFree(binding, sizeof(AddressBinding));
        return 0;
    }
    binding->map = map;
    binding->next = address_bindings;
    address_bindings = binding;
    addUsedBytes(binding->range.context, binding->range.bytes);
    return binding->range.address;
}

void AGXG3Task::deallocateGPUAddress(IOAccelMemoryMap *map, UInt64 address)
{
    AddressBinding **link = &address_bindings;
    while ((*link)->map != map)
        link = &(*link)->next;
    AddressBinding *binding = *link;
    *link = binding->next;
    virtualAddresses()->deallocate(&binding->range);
    removeUsedBytes(binding->range.context, binding->range.bytes);
    addressSpace()->releaseRange(address, binding->range.bytes);
    IOFree(binding, sizeof(AddressBinding));
}

void AGXG3Task::free()
{
    if (!device_resources)
        address_space.free();
    if (dummy_page) {
        dummy_page->complete(kIODirectionNone);
        dummy_page->release();
    }
    if (!device_resources) {
        context_manager->releaseTask(&context);
        virtual_addresses.free();
    }
    IOAccelTask::free();
}
