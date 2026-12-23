#ifndef A7_GPU_FIRMWARE_KEXT_G3_H
#define A7_GPU_FIRMWARE_KEXT_G3_H

#include <IOKit/IOService.h>

/* Original A7 firmware service, rebuilt against the iOS 13 IOService ABI.
 * The getter is the first added virtual method: slot 168 on iOS 13.
 * Its source-level name is chosen from behavior; no original name was exported.
 */
class AGXFirmwareKextG3 : public IOService {
    OSDeclareDefaultStructors(AGXFirmwareKextG3)
public:
    bool start(IOService *provider) override;
    virtual bool getFirmware(const void **image, uint64_t *length);
};

#endif
