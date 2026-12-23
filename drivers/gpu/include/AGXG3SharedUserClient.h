#ifndef A7_GPU_G3_SHARED_USER_CLIENT_H
#define A7_GPU_G3_SHARED_USER_CLIENT_H
#include "IOAccel13SharedUserClient.h"

/* The donor and native sampler/notification calls use different selectors.
 * The family owns the start/stop/close lifecycle.
 */
class AGXG3SharedUserClient : public IOAccelSharedUserClient2 {
    OSDeclareDefaultStructors(AGXG3SharedUserClient)
    IOReturn performanceCounterControl(void *, void *, void *, void *, void *, void *);
    static IOReturn registerCompletionPort(OSObject *, void *, IOExternalMethodArguments *);
public:
    IOReturn externalMethod(UInt32, IOExternalMethodArguments *, IOExternalMethodDispatch *, OSObject *, void *) override;
    IOExternalMethod *getTargetAndMethodForIndex(IOService **, UInt32) override;
};
static_assert(sizeof(AGXG3SharedUserClient)==336,"A7 type2 has no additional native state");
#endif
