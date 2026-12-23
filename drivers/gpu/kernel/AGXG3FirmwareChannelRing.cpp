#include "AGXG3FirmwareChannelRing.h"
#include "AGXG3FirmwareImage.h"

void AGXG3FirmwareChannelRing::init(AGXG3FirmwareChannelIndices *state,
    volatile uint32_t *storage, bool forceAddressBit31)
{
    indices = state;
    records = storage;
    force_address_bit31 = forceAddressBit31;
}

uint32_t AGXG3FirmwareChannelRing::append(uint64_t recordGPUAddress)
{
    uint32_t count = indices->count;
    while (uint32_t(indices->write+1)%count == indices->read) {}
    uint32_t address = agxg3_firmware_meta_address(recordGPUAddress, 0, force_address_bit31);
    records[indices->write] = address;
    __asm__ volatile("dmb ish" ::: "memory");
    indices->write = uint32_t(indices->write+1)%indices->count;
    return address;
}
