#ifndef A7_GPU_FIRMWARE_WORK_QUEUES_H
#define A7_GPU_FIRMWARE_WORK_QUEUES_H
#include "AGXG3DeviceControl.h"

struct AGXG3FirmwareChannelSubmission {
    UInt64 metadata_gpu;
    UInt32 write_index;
    UInt32 lane;
    bool first_channel_submission;
    bool force_address_bit31;
};

/* A7 TA/3D/CL transport rings. The firmware owner serializes producers under
 * its native13 command gate and retains all three mapped rings. Scheduling,
 * channel ownership and the first-submission flag belong to its caller.
 */
class AGXG3FirmwareWorkQueues {
    AGXG3DeviceControlRing rings[3];
public:
    void init(const AGXG3DeviceControlRing *);
    void enqueueChannel(const AGXG3FirmwareChannelSubmission *);
};
static_assert(sizeof(AGXG3FirmwareChannelSubmission)==24, "source channel transport input");
static_assert(sizeof(AGXG3FirmwareWorkQueues)==48, "three borrowed A7 transport rings");
#endif
