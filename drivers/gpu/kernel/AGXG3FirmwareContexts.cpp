/* AppleEmbeddedGPUDrivers 158.9.8 accelerator/firmware context registration,
 * with the G3 shared table and control-record protocol retained.
 */
#include "AGXG3FirmwareRuntime.h"
#include "AGXG3FirmwareResources.h"
#include "AGXG3ContextManager.h"

bool AGXG3FirmwareRuntime::publishTask(AGXG3ContextTask *device, AGXG3ContextTask *task)
{
    return task->space->publishContextTags(device->space, device->ids, task->ids,
                                           firmware_resources->shared()->contextTags());
}

IOReturn AGXG3FirmwareRuntime::registerContext(uint32_t context, AGXG3AddressSpace *space,
                                              const AGXG3FirmwareKick *kick,
                                              uint32_t intervalSeconds, bool running)
{
    uint64_t physicalAddress = space ? space->catalogPhysicalAddress() : 0;
    uint32_t token = space ? space->generationToken() : 0;
    firmware_resources->shared()->setContextCatalog(context, physicalAddress, token);
    if (!running)
        return kIOReturnSuccess;
    /* 18H17 clears the final three words. 16H88 and 17H35 set only type and context. */
    AGXG3DeviceControlRecord record = {{3, context, 0, 0, 0}};
    return submitDeviceControlSync(kick, &record, 1, intervalSeconds);
}
