// Board-specific methods of Apple Inc.'s AppleBasebandN41, N51 16H88.
// The instance prefix, work loop, transport and user client come from the selected provider.
#include <IOKit/IOService.h>
#include <IOKit/IOWorkLoop.h>
#include <IOKit/IOLib.h>
#include <libkern/c++/OSData.h>
#include "BasebandNativeLayout.h"

class AppleARMFunction : public OSObject {
    OSDeclareAbstractStructors(AppleARMFunction)
public:
    virtual bool initFunction(IOService *, OSData *, const OSSymbol *);
    virtual IOReturn callFunction(void *, void *, void *);
};

class AppleBasebandHSICDevice : public IOService {
    OSDeclareAbstractStructors(AppleBasebandHSICDevice)
protected:
    UInt8 logFlags;
private:
    UInt8 nativeState[BASEBAND_HSIC_PARENT_SIZE - sizeof(IOService) - sizeof(logFlags)];
public:
    void free() override;
    OSObject *getProperty(const char *) const override;
#if BASEBAND_HSIC_COPY_PROPERTY
    OSObject *copyProperty(const char *) const override;
#endif
    bool start(IOService *) override;
    void stop(IOService *) override;
    IOWorkLoop *getWorkLoop() const override;
#include "BasebandNativeSlots.inc"
};
static_assert(sizeof(AppleBasebandHSICDevice) == BASEBAND_HSIC_PARENT_SIZE);

extern "C" AppleARMFunction *n51_baseband_function(IOService *, const char *);
extern "C" IOReturn n51_baseband_set_power_pin(AppleBasebandHSICDevice *, bool);
extern "C" void clock_get_system_microtime(unsigned long *, unsigned int *);

class AppleBasebandN41 : public AppleBasebandHSICDevice {
    OSDeclareDefaultStructors(AppleBasebandN41)
    IOWorkLoop::Action diagAction;
    IOWorkLoop::Action secondaryDiagAction;
    AppleARMFunction *diagReady;
    void logFunction(const char *);
public:
    bool initialize(IOService *) override;
    void free() override;
    IOReturn readDiag16(UInt64 *) override;
    IOReturn readDiag17(UInt64 *) override;
    virtual IOReturn readDiag17Gated(UInt64 *);
    virtual IOReturn readDiag16Gated(UInt64 *);
};
static_assert(sizeof(AppleBasebandN41) == sizeof(AppleBasebandHSICDevice) +
              2 * sizeof(IOWorkLoop::Action) + sizeof(AppleARMFunction *));
OSDefineMetaClassAndStructors(AppleBasebandN41, AppleBasebandHSICDevice)

static const char diagKey[] = "function-bb_diag_ready";

void AppleBasebandN41::logFunction(const char *format)
{
    if (logFlags & 2) {
        unsigned long seconds;
        unsigned int microseconds;
        clock_get_system_microtime(&seconds, &microseconds);
        IOLog(format, seconds, microseconds, getName(), "initialize", diagKey);
    }
}

bool AppleBasebandN41::initialize(IOService *provider)
{
    if (!provider || !AppleBasebandHSICDevice::initialize(provider))
        return false;
    logFunction("%06ld.%06d %s::%s: Looking for %s\n");
    diagReady = nullptr;
    diagReady = n51_baseband_function(provider, diagKey);
    logFunction(diagReady ? "%06ld.%06d %s::%s: Successfully created %s\n"
                          : "%06ld.%06d %s::%s: Could not find optional %s\n");
    diagAction = OSMemberFunctionCast(IOWorkLoop::Action, this, &AppleBasebandN41::readDiag17Gated);
    secondaryDiagAction = OSMemberFunctionCast(IOWorkLoop::Action, this, &AppleBasebandN41::readDiag16Gated);
    n51_baseband_set_power_pin(this, true);
    return true;
}

void AppleBasebandN41::free()
{
    if (diagReady)
        diagReady->release();
    diagReady = nullptr;
    AppleBasebandHSICDevice::free();
}

IOReturn AppleBasebandN41::readDiag16(UInt64 *value)
{
    if (!value)
        return kIOReturnBadArgument;
    *value = 0;
    return getWorkLoop()->runAction(secondaryDiagAction, this, value);
}

IOReturn AppleBasebandN41::readDiag17(UInt64 *value)
{
    if (!value)
        return kIOReturnBadArgument;
    *value = 0;
    return getWorkLoop()->runAction(diagAction, this, value);
}

IOReturn AppleBasebandN41::readDiag17Gated(UInt64 *value)
{
    if (!value)
        return kIOReturnBadArgument;
    *value = 0;
    if (!diagReady)
        return kIOReturnUnsupported;
    UInt32 pin = 0;
    IOReturn status = diagReady->callFunction(nullptr, &pin, nullptr);
    if (status == kIOReturnSuccess)
        *value = pin;
    return status;
}

IOReturn AppleBasebandN41::readDiag16Gated(UInt64 *value)
{
    if (!diagReady)
        return kIOReturnUnsupported;
    UInt32 pin = 0;
    IOReturn status = diagReady->callFunction(nullptr, &pin, nullptr);
    *value = status == kIOReturnSuccess ? pin : 0;
    return status;
}
