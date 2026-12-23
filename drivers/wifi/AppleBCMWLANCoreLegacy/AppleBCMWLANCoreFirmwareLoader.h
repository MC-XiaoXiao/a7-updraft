// Apple Inc. N51 / 16H88 firmware-loader publication service.
#pragma once
#include <IOKit/IOService.h>

class AppleBCMWLANCoreFirmwareLoader : public IOService {
    OSDeclareDefaultStructors(AppleBCMWLANCoreFirmwareLoader)
    IOService *core;
public:
    static AppleBCMWLANCoreFirmwareLoader *create(IOService *provider);
    void free() override;
    bool attach(IOService *provider) override;
    void detach(IOService *provider) override;
    virtual bool initializeCore167(IOService *provider);
};

static_assert(sizeof(AppleBCMWLANCoreFirmwareLoader) == 144);
