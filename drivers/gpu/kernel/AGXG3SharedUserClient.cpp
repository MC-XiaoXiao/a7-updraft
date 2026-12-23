#include "AGXG3SharedUserClient.h"
#include "AGXG3Shared.h"
#include "AGXG3PerfCounterSampler.h"
#include "IOAccelSharedUserClientLayout.h"

OSDefineMetaClassAndStructors(AGXG3SharedUserClient, IOAccelSharedUserClient2)

IOReturn AGXG3SharedUserClient::externalMethod(UInt32 selector,
    IOExternalMethodArguments *arguments, IOExternalMethodDispatch *dispatch,
    OSObject *target, void *reference)
{
    // Donor selector 11 takes the sampler record; the family's selector 11
    // has no structure input. Donor selector 12 registers an async port;
    // the current family's selector 12 receives a scalar input.
    if (AGX_BRIDGE_DONOR_SHARED_SELECTORS) {
        if (selector == 11 && arguments->structureInputSize == sizeof(AGXG3PerfCounterControl)
            && arguments->structureOutputSize == sizeof(AGXG3PerfCounterControl))
            selector = AGX_SHARED_PRIVATE_SELECTOR;
        if (selector == 12 && arguments->asyncWakePort && arguments->asyncReferenceCount == 3
            && arguments->scalarInputCount == 0)
            selector = AGX_SHARED_PRIVATE_SELECTOR + 1;
    }
    static IOExternalMethodDispatch notification = {registerCompletionPort,0,0,0,0};
    if (selector == AGX_SHARED_PRIVATE_SELECTOR + 1) { dispatch = &notification; target = this; }
    return IOAccelSharedUserClient2::externalMethod(selector,arguments,dispatch,target,reference);
}

IOReturn AGXG3SharedUserClient::registerCompletionPort(OSObject *object, void *,
    IOExternalMethodArguments *arguments)
{
    auto self = static_cast<AGXG3SharedUserClient *>(object);
    return static_cast<AGXG3Shared *>(self->clientShared())->registerCompletionPort(arguments->asyncReference);
}

IOExternalMethod *AGXG3SharedUserClient::getTargetAndMethodForIndex(IOService **target, UInt32 index)
{
    static IOExternalMethod control = {nullptr,
        static_cast<IOMethod>(&AGXG3SharedUserClient::performanceCounterControl),
        kIOUCStructIStructO,24,24};
    if (index == AGX_SHARED_PRIVATE_SELECTOR) { *target = this; return &control; }
    return IOAccelSharedUserClient2::getTargetAndMethodForIndex(target,index);
}

IOReturn AGXG3SharedUserClient::performanceCounterControl(void *input, void *output,
    void *, void *, void *, void *)
{
    return static_cast<AGXG3Shared *>(clientShared())->performanceCounterControl(
        static_cast<const AGXG3PerfCounterControl *>(input),output);
}
