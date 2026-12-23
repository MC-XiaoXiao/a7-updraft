#ifndef A7_GPU_IOACCEL13_DEVICE_H
#define A7_GPU_IOACCEL13_DEVICE_H
#include <IOKit/IOUserClient.h>
class AGXG3Accelerator;

/* Retained17H35 IOAccelDevice2. The family initializes task232 before start;
 * its native start/stop helpers own the stamp descriptor, map and device list.
 */
class IOAccelDevice2 : public IOUserClient {
    OSDeclareAbstractStructors(IOAccelDevice2)
    UInt64 nativeState[19];
protected:
    AGXG3Accelerator *deviceAccelerator() const {
        return *reinterpret_cast<AGXG3Accelerator *const *>(
            reinterpret_cast<const UInt8 *>(this)+264);
    }
    void initializeDeviceProvider(IOService *provider) {
        auto bytes = reinterpret_cast<UInt8 *>(this);
        __builtin_memcpy(bytes+264, &provider, sizeof(provider));
        UInt16 flags = 256;
        __builtin_memcpy(bytes+272, &flags, sizeof(flags));
        __builtin_memset(bytes+280, 0, 16);
    }
public:
    void free() override;
    bool start(IOService *) override;
    void stop(IOService *) override;
    IOReturn clientClose() override;
    IOExternalMethod *getTargetAndMethodForIndex(IOService **, UInt32) override;
    virtual bool deviceStart();
    virtual void deviceStop();
};
static_assert(sizeof(IOAccelDevice2)==368, "retained13 device prefix");
#endif
