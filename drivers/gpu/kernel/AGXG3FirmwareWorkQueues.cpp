/* AppleEmbeddedGPUDrivers133.6 TA/3D/CL wire format, on native13 memory/gate.
 * Exact original functions are pinned in g3-firmware-work-queues-abi.json.
 */
#include "AGXG3FirmwareWorkQueues.h"
#include "AGXG3FirmwareImage.h"
#include <IOKit/IOLib.h>

void AGXG3FirmwareWorkQueues::init(const AGXG3DeviceControlRing *storage)
{
    for (unsigned i=0; i<3; ++i)
        rings[i]=storage[i];
}

void AGXG3FirmwareWorkQueues::enqueueChannel(const AGXG3FirmwareChannelSubmission *submission)
{
    auto &ring = rings[submission->lane];
    while (UInt8(ring.indices->write+1)==ring.indices->read)
        IODelay(10);
    auto &record = ring.records[ring.indices->write];
    record.words[0] = submission->lane;
    record.words[1] = agxg3_firmware_meta_address(submission->metadata_gpu, 0,
                                                submission->force_address_bit31);
    record.words[2] = submission->write_index;
    record.words[3] = submission->first_channel_submission;
    __asm__ volatile("dmb ish" ::: "memory");
    ring.indices->write = UInt8(ring.indices->write+1);
}
