#ifndef A7_GPU_IOACCEL13_SHARED_USER_CLIENT_H
#define A7_GPU_IOACCEL13_SHARED_USER_CLIENT_H
#include <IOKit/IOUserClient.h>
class IOAccelShared2;

/* Native17H35 type2 parent. The family factory initializes task224, then
 * attach/start invokes186 to create the source Shared through owner179/210.
 * Native stop87/187 owns list removal, detach and Shared release.
 */
class IOAccelSharedUserClient2 : public IOUserClient {
    OSDeclareAbstractStructors(IOAccelSharedUserClient2)
    UInt64 nativeState[15];
protected:
    IOAccelShared2 *clientShared() const {
        return *reinterpret_cast<IOAccelShared2 *const *>(reinterpret_cast<const UInt8 *>(this)+256);
    }
public:
    void free() override;
    bool start(IOService *) override;
    void stop(IOService *) override;
    IOReturn externalMethod(UInt32, IOExternalMethodArguments *, IOExternalMethodDispatch *, OSObject *, void *) override;
    IOReturn clientClose() override;
    IOExternalMethod *getTargetAndMethodForIndex(IOService **, UInt32) override;
    virtual bool sharedStart();
    virtual void sharedStop();
};
static_assert(sizeof(IOAccelSharedUserClient2)==336,"retained13 type2 user client");
#endif
