#ifndef A7_GPU_AGXG3_DEVICE_H
#define A7_GPU_AGXG3_DEVICE_H
#include "IOAccel13Device.h"

/* A7 device control on the selected native family. The native table starts
 * at the family's first private selector. Donor queries retain their sizes.
 */
class AGXG3Device : public IOAccelDevice2 {
    OSDeclareDefaultStructors(AGXG3Device)
    bool device_ready = false;
    static IOExternalMethod *methods();
    static IOReturn legacyInformation(OSObject *, void *, IOExternalMethodArguments *);
public:
    bool start(IOService *) override;
    IOReturn clientClose() override;
    IOReturn externalMethod(UInt32, IOExternalMethodArguments *, IOExternalMethodDispatch *, OSObject *, void *) override;
    IOExternalMethod *getTargetAndMethodForIndex(IOService **, UInt32) override;
    void deviceStop() override;
    virtual bool tryDeviceStart();
    virtual bool waitDeviceStart();
    virtual IOReturn getLegacyInformation(void *, void *, void *, void *, void *, void *);
    virtual IOReturn getHardwareInformation(void *, void *, void *, void *, void *, void *);
    virtual IOReturn getDriverInformation(void *, void *, void *, void *, void *, void *);
    virtual IOReturn getMemoryRegions(void *, void *, void *, void *, void *, void *);
    virtual IOReturn getExtraInformation(void *, void *, void *, void *, void *, void *);
};
static_assert(sizeof(AGXG3Device)==376, "native13 device plus original ready byte");
#endif
