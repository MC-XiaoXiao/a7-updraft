#include "AGXG3TimeStampQueue.h"
#include "AGXG3FirmwareChannelStorage.h"
#include "AGXG3FirmwareImage.h"
#include <IOKit/IOLib.h>

OSDefineMetaClassAndStructors(AGXG3TimeStampQueue, OSObject)

AGXG3TimeStampQueue *AGXG3TimeStampQueue::withStorage(AGXG3FirmwareChannelStorage *pool, bool force)
{
    auto *queue = new AGXG3TimeStampQueue;
    if (!queue->init(pool, force)) {
        queue->release();
        return nullptr;
    }
    return queue;
}

bool AGXG3TimeStampQueue::init(AGXG3FirmwareChannelStorage *pool, bool force)
{
    if (!OSObject::init())
        return false;
    storage = pool;
    element = 0xffffffff;
    cpu = nullptr;
    gpu = 0;
    mode = 0;
    force_address_bit31 = force;
    cpu = static_cast<UInt32 *>(storage->take(&element, &gpu));
    if (!cpu)
        return false;
    reset();
    return true;
}

void AGXG3TimeStampQueue::free()
{
    if (element != 0xffffffff)
        storage->put(element);
    cpu = nullptr;
    gpu = 0;
    OSObject::free();
}

void AGXG3TimeStampQueue::setMode(UInt32 enabled)
{
    if (mode == 0) {
        mode = 1;
        if (enabled) {
            cpu[2] = 1;
            mode = 2;
        }
    }
}

UInt32 AGXG3TimeStampQueue::reset()
{
    bzero(cpu, 12);
    UInt32 address = agxg3_firmware_meta_address(gpu, 0, force_address_bit31);
    cpu[0] = 0;
    cpu[1] = address;
    cpu[2] = mode == 2;
    return address;
}
