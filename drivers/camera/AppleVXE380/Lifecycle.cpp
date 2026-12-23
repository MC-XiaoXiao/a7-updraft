#include "AppleVXE380.h"
#include "NativeProviders.h"
#include <libkern/libkern.h>

OSDefineMetaClassAndStructors(AppleVXE380Driver, IOService)
OSDefineMetaClassAndStructors(AppleVXE380UserClient, IOUserClient)

// 16H88 0xfffffff0086e476c
bool AppleVXE380Driver::init(OSDictionary *properties) {
    bool result = IOService::init(properties);
    if (!result) printf("VXE380 ERROR: super::init failed\n");
    return result;
}
// 16H88 0xfffffff0086e47ac / 0xfffffff0086e47bc
void AppleVXE380Driver::free() { IOService::free(); }
IOService *AppleVXE380Driver::probe(IOService *provider, SInt32 *score) {
    return IOService::probe(provider, score);
}

// 16H88 0xfffffff0086e5210
IOReturn AppleVXE380Driver::newUserClient(task_t task, void *security, UInt32 type,
                                        OSDictionary *properties, IOUserClient **out) {
    *out = nullptr;
    auto *client = AppleVXE380UserClient::withDriver(this, task, security, type, properties);
    if (!client) {
        printf("VXE380D ERROR: could not create the client\n");
        return kIOReturnNoMemory;
    }
    if (!client->attach(this)) {
        client->release();
        printf("VXE380D ERROR: could not attach the userclient\n");
        return kIOReturnError;
    }
    if (!client->start(this)) {
        client->detach(this);
        client->release();
        printf("VXE380D ERROR: could not start the user client\n");
        return kIOReturnError;
    }
    *out = client;
    return kIOReturnSuccess;
}

// 16H88 0xfffffff0086e3508; the two power-state records are 96 bytes each.
IOReturn AppleVXE380Driver::initializePowerManagement(IOService *provider) {
    static IOPMPowerState powerStates[2] = {
        {1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0},
        {1, 0x8000, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0}
    };
    PMinit();
    provider->joinPMtree(this);
    return registerPowerDriver(this, powerStates, 2);
}
// 16H88 0xfffffff0086e3564 / 0xfffffff0086e6e20 / 0xfffffff0086e74c8
IOReturn AppleVXE380Driver::setPowerState(unsigned long ordinal, IOService *device) {
    return state.commandGate->runAction(gatedSetPowerState, reinterpret_cast<void *>(ordinal), device);
}
bool AppleVXE380Driver::openClient(AppleVXE380UserClient *client) {
    return state.commandGate->runAction(gatedOpenClient, client) != 0;
}
IOReturn AppleVXE380Driver::closeClient(AppleVXE380UserClient *client) {
    return state.commandGate->runAction(gatedCloseClient, client);
}
// 16H88 0xfffffff0086e52fc is an original one-instruction return.
void AppleVXE380Driver::originalNoOperation() {}
// 16H88 0xfffffff0086e4d24 is the original default command-gate action.
IOReturn AppleVXE380Driver::commandGateAction(OSObject *, void *, void *, void *, void *) { return 0; }
// 16H88 0xfffffff0086e4758 / 0xfffffff0086e475c / 0xfffffff0086e4764
IOReturn AppleVXE380Driver::requestPrivatePower(unsigned long ordinal) { return changePowerStateToPriv(ordinal); }
void AppleVXE380Driver::lock() { IOLockLock(state.lock); }
void AppleVXE380Driver::unlock() { IOLockUnlock(state.lock); }
// 16H88 0xfffffff0086ecc1c; 0xfffffff0086ed84c/850 load surface ID/task into x1/x2.
IOSurface *AppleVXE380Driver::lookupSurface(UInt32 surfaceID, task_t task) {
    return state.surfaceRoot->lookupSurface(surfaceID, task);
}
// 16H88 0xfffffff0086eb490 / 0xfffffff0086ea68c
IOReturn AppleVXE380Driver::submitCommand(AppleVXE380UserClient *client, UInt32 command, void *data) {
    return state.commandGate->runAction(gatedSubmitCommand, client, reinterpret_cast<void *>(UInt64(command)), data);
}
IOReturn AppleVXE380Driver::releaseClientResources(AppleVXE380UserClient *client) {
    return state.commandGate->runAction(gatedReleaseClientResources, client);
}

// 16H88 0xfffffff0086ed094
AppleVXE380UserClient *AppleVXE380UserClient::withDriver(AppleVXE380Driver *driver, task_t task,
        void *security, UInt32 type, OSDictionary *properties) {
    auto *client = new AppleVXE380UserClient;
    if (client) {
        if (!client->initWithDriver(driver, task, security, type, properties)) {
            client->release();
            return nullptr;
        }
    } else {
        printf("VXE380UC ERROR: could not create the object user client driver\n");
    }
    return client;
}
// 16H88 0xfffffff0086ed004
bool AppleVXE380UserClient::initWithDriver(AppleVXE380Driver *driver, task_t task,
        void *security, UInt32 type, OSDictionary *properties) {
    if (driver) {
        if (initWithTask(task, security, type, properties)) {
            state.driver = driver;
            state.task = task;
            driver->retain();
            return true;
        }
        printf("VXE380UC ERROR: initwithtask returned error. fail\n");
    } else {
        printf("H264UserC: driver is null\n");
    }
    return false;
}
// 16H88 0xfffffff0086ecd54
bool AppleVXE380UserClient::start(IOService *provider) {
    if (IOUserClient::start(provider)) {
        state.workLoop = provider ? provider->getWorkLoop() : nullptr;
        return true;
    }
    printf("VXE380UC: super::start(provider) failed.\n");
    return false;
}
// These five donor overrides forward directly to their parent implementations.
void AppleVXE380UserClient::stop(IOService *provider) { IOUserClient::stop(provider); }
bool AppleVXE380UserClient::terminate(IOOptionBits options) { return IOUserClient::terminate(options); }
bool AppleVXE380UserClient::finalize(IOOptionBits options) { return IOUserClient::finalize(options); }
IOReturn AppleVXE380UserClient::message(UInt32 type, IOService *provider, void *argument) {
    return IOUserClient::message(type, provider, argument);
}
// 16H88 0xfffffff0086ed144
void AppleVXE380UserClient::free() {
    if (state.driver) {
        state.driver->release();
        state.driver = nullptr;
    }
    IOUserClient::free();
}
// 16H88 0xfffffff0086ed20c
IOReturn AppleVXE380UserClient::clientClose() {
    if (state.task) state.task = nullptr;
    if (state.driver && !state.driver->isInactive() && !isInactive()) state.driver->close(this);
    terminate(0);
    return kIOReturnSuccess;
}
// 16H88 0xfffffff0086ed1a8
IOReturn AppleVXE380UserClient::clientDied() {
    if (state.driver->state.debugFlags & 0x200000)
        printf("VXE380UC: client [%p] died. Start cleaning up.\n", this);
    state.driver->releaseClientResources(this);
    closeEncoder();
    return IOUserClient::clientDied();
}
// 16H88 0xfffffff0086ed27c
IOReturn AppleVXE380UserClient::registerNotificationPort(mach_port_t port, UInt32, io_user_reference_t) {
    state.notificationPort = port;
    return kIOReturnSuccess;
}

// 16H88 0xfffffff0086e4f10
UInt32 VXE380DeviceInfo::getDeviceType(bool powered, bool clocked) {
    UInt32 result = deviceType;
    if (result == 240) {
        if (!powered) {
            printf("VXE380D ERROR: getDeviceType with driver not powered\n");
            return 240;
        }
        if (!clocked) {
            printf("VXE380D ERROR: getDeviceType with driver not clocked\n");
            return 240;
        }
        UInt32 revision = registers[244];
        coreRevision = revision;
        UInt32 config = registers[22];
        hardwareConfig = config;
        pipelineCount = config & 31;
        preH6 = revision < 0x30600;
        UInt32 detected = revision < 0x30600 ? 245 : 246;
        if ((revision >> 9) < 0x181) { detected = 244; preH6 = true; }
        deviceType = detected;
        hardwareConfig2 = registers[248];
        if (revision < 0x30400) hardwareConfig2 &= 0xfffff000;
        hardwareConfig3 = registers[252];
    } else {
        preH6 = result != 246;
    }
    if (deviceTypeOverride != 240) {
        pipelineCount = deviceTypeOverride == 246 ? 3 : 2;
        return deviceTypeOverride;
    }
    return result;
}

// 16H88 0xfffffff0086edd58; other MMU fields retain their allocator contents.
VXE380MMUManager::VXE380MMUManager() { extendedMMU = false; }
