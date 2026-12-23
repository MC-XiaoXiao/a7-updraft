#ifndef A7_GPU_FIRMWARE_CHANNEL_RING_H
#define A7_GPU_FIRMWARE_CHANNEL_RING_H
#include <stdint.h>

/* Shared A7 channel state, distinct from the retained13 host FIFO. The
 * firmware consumer and storage lifetime belong to the enclosing channel.
 */
struct AGXG3FirmwareChannelIndices {
    volatile uint32_t read;
    uint32_t reserved4[15];
    volatile uint32_t write;
    uint32_t reserved68[3];
    volatile uint32_t count;
    uint32_t reserved84[3];
};

class AGXG3FirmwareChannelRing {
    AGXG3FirmwareChannelIndices *indices;
    volatile uint32_t *records;
    bool force_address_bit31;
public:
    void init(AGXG3FirmwareChannelIndices *, volatile uint32_t *records,
              bool forceAddressBit31);
    /* The owner serializes producers. Full rings wait for the actual consumer,
     * as in original34; append publishes the address, without a device kick.
     */
    uint32_t append(uint64_t recordGPUAddress);
};
static_assert(sizeof(AGXG3FirmwareChannelIndices) == 96, "A7 channel indices");
#endif
