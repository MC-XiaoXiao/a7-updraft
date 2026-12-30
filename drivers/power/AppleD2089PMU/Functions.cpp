/* Apple Inc. 16H88 ARMFunction contracts, on the selected iOS 15 parent. */
#include "AppleD2089PMU.h"
#include "PowerSource.h"
#include <libkern/OSByteOrder.h>

#define D2089_PARAMETERS \
protected: \
    AppleD2089PMU *pmu; \
    const UInt8 *parameters; \
    bool initParameters(IOService *provider, OSData *data, const OSSymbol *name) { \
        if (!AppleARMFunction::initFunction(provider, data, name)) return false; \
        pmu = OSDynamicCast(AppleD2089PMU, provider); \
        parameters = static_cast<const UInt8 *>(data->getBytesNoCopy()); \
        return true; \
    }
#define D2089_INIT \
    bool initFunction(IOService *provider, OSData *data, const OSSymbol *name) override { \
        return initParameters(provider, data, name); \
    }

class AppleD2089PMUGPIOFunction : public AppleARMFunction {
    OSDeclareDefaultStructors(AppleD2089PMUGPIOFunction)
    D2089_PARAMETERS
public:
    bool initFunction(IOService *provider, OSData *data, const OSSymbol *name) override {
        if (!initParameters(provider, data, name)) return false;
        if (OSReadLittleInt32(parameters, 8) > 16) return false;
        callFunction(nullptr, nullptr, nullptr);
        return true;
    }
    IOReturn callFunction(void *a, void *b, void *c) override {
        UInt32 index = OSReadLittleInt32(parameters, 8);
        bool polarity = parameters[13] != 0;
        if (a || b) {
            IOReturn result = kIOReturnSuccess;
            if (a) result = pmu->setGPIOFunction(index, *static_cast<UInt32 *>(a) != 0, polarity);
            if (b) {
                bool value;
                result = pmu->readGPIO(index, &value, true);
                *static_cast<UInt32 *>(b) = value ^ parameters[13] ^ 1;
            }
            return result;
        }
        UInt32 action = c ? *static_cast<UInt32 *>(c) : parameters[12];
        if (!c && action == 1) action = 2;
        switch (action) {
            case 0: return pmu->configureGPIO(index, 1);
            case 1: return pmu->configureGPIO(index, 2);
            case 2: return pmu->setGPIOFunction(index, parameters[14], polarity);
            case 3: return pmu->setGPIOFunction(index, parameters[15], polarity);
            default: return kIOReturnBadArgument;
        }
    }
};
OSDefineMetaClassAndStructors(AppleD2089PMUGPIOFunction, AppleARMFunction)

class AppleD2089PMULDOFunction : public AppleARMFunction {
    OSDeclareDefaultStructors(AppleD2089PMULDOFunction)
    D2089_PARAMETERS
public:
    bool initFunction(IOService *provider, OSData *data, const OSSymbol *name) override {
        if (!initParameters(provider, data, name)) return false;
        UInt16 value = OSReadLittleInt16(parameters, 10);
        if ((parameters[9] & 2) && value) return false;
        if (parameters[9] & 0x80) return true; // Original placeholder function.
        return !pmu->setLDO(parameters[8], value & 0x7fff, value >> 15, parameters[9] & 1);
    }
    IOReturn callFunction(void *a, void *b, void *c) override {
        UInt8 flags = parameters[9];
        UInt16 value = OSReadLittleInt16(parameters, 10);
        UInt32 voltage, options;
        bool enabled;
        if (flags & 2) {
            if (!a || b || c) return kIOReturnBadArgument;
            enabled = *static_cast<UInt32 *>(a) != 0;
            voltage = options = 0;
        } else {
            voltage = value & 0x7fff;
            enabled = a != nullptr;
            if (!voltage) {
                if (!a) return kIOReturnBadArgument;
                enabled = *static_cast<UInt32 *>(a) != 0;
            }
            if (b) voltage = *static_cast<UInt32 *>(b);
            options = c ? (*static_cast<UInt32 *>(c) & 1) : ((flags >> 1) & 4) | (value >> 15);
        }
        options |= (flags >> 1) & 2;
        if (flags & 0x80) return kIOReturnSuccess;
        return pmu->setLDO(parameters[8], UInt16(voltage), options, enabled);
    }
};
OSDefineMetaClassAndStructors(AppleD2089PMULDOFunction, AppleARMFunction)

class AppleD2089PMUSensorFunction : public AppleARMFunction {
    OSDeclareDefaultStructors(AppleD2089PMUSensorFunction)
    D2089_PARAMETERS
public:
    D2089_INIT
    IOReturn callFunction(void *a, void *, void *) override {
        if (!a) return kIOReturnBadArgument;
        UInt32 tag = OSReadLittleInt32(parameters, 4);
        return pmu->scaledADC(tag, OSReadLittleInt32(parameters, 8),
                              SInt32(OSReadLittleInt32(parameters, 12)), static_cast<SInt32 *>(a));
    }
};
OSDefineMetaClassAndStructors(AppleD2089PMUSensorFunction, AppleARMFunction)

class AppleD2089PMUADCFunction : public AppleARMFunction {
    OSDeclareDefaultStructors(AppleD2089PMUADCFunction)
    D2089_PARAMETERS
public:
    D2089_INIT
    IOReturn callFunction(void *a, void *, void *) override {
        if (!a) return kIOReturnBadArgument;
        IOReturn result = pmu->readADC(parameters[8], parameters[9], static_cast<UInt32 *>(a));
        if (!result) *static_cast<UInt32 *>(a) >>= 4;
        return result;
    }
};
OSDefineMetaClassAndStructors(AppleD2089PMUADCFunction, AppleARMFunction)

class AppleD2089PMUSTATFunction : public AppleARMFunction {
    OSDeclareDefaultStructors(AppleD2089PMUSTATFunction)
    D2089_PARAMETERS
public:
    D2089_INIT
    IOReturn callFunction(void *a, void *, void *) override {
        if (!a) return kIOReturnBadArgument;
        return pmu->readStatus(parameters[8], parameters[9], static_cast<UInt32 *>(a));
    }
};
OSDefineMetaClassAndStructors(AppleD2089PMUSTATFunction, AppleARMFunction)

class AppleD2089PMUGPIOConfigFunction : public AppleARMFunction {
    OSDeclareDefaultStructors(AppleD2089PMUGPIOConfigFunction)
    D2089_PARAMETERS
public:
    bool initFunction(IOService *provider, OSData *data, const OSSymbol *name) override {
        return initParameters(provider, data, name) && OSReadLittleInt32(parameters, 8) < 17;
    }
    IOReturn callFunction(void *a, void *, void *) override {
        if (!a || *static_cast<UInt32 *>(a) > 1) return kIOReturnBadArgument;
        const UInt8 *config = parameters + 12 + 4 * *static_cast<UInt32 *>(a);
        return pmu->configureGPIOBits(OSReadLittleInt32(parameters, 8), config[0], config[1], config[2]);
    }
};
OSDefineMetaClassAndStructors(AppleD2089PMUGPIOConfigFunction, AppleARMFunction)

class AppleD2089PMURegisterAccessFunction : public AppleARMFunction {
    OSDeclareDefaultStructors(AppleD2089PMURegisterAccessFunction)
    D2089_PARAMETERS
public:
    bool initFunction(IOService *provider, OSData *data, const OSSymbol *name) override {
        if (!initParameters(provider, data, name)) return false;
        if ((parameters[8] & 7) == 4) {
            UInt32 value = (parameters[8] & 8) != 0;
            IOReturn result = callFunction(&value, nullptr, nullptr);
            if (result) IOLog("AppleD2089PMU: register function initialization failed %08x\n", result);
        }
        return true;
    }
    IOReturn callFunction(void *a, void *, void *) override {
        UInt16 flags = OSReadLittleInt16(parameters, 8);
        SInt32 selection = (flags >> 1) & 1;
        if (!(flags & 2) && a) {
            selection = *static_cast<SInt32 *>(a);
            if (selection > 1) return kIOReturnBadArgument;
        }
        UInt16 address = OSReadLittleInt16(parameters, 10);
        UInt32 operation = flags & 3;
        IOReturn result;
        if ((operation == 0 || operation == 2) && (flags & 4)) {
            result = pmu->testMode(true, false);
            if (result) return result;
        }
        switch (operation) {
        case 0:
            result = pmu->modifyRegister(address, parameters[12 + 2 * selection], parameters[13 + 2 * selection]);
            break;
        case 2: result = pmu->write(address, a, 1); break;
        case 3: result = pmu->read(address, a, 1); break;
        default: result = kIOReturnUnsupported; break;
        }
        if (flags & 4) {
            IOReturn exit = pmu->testMode(false, true);
            if (exit) panic("AppleD2089PMU: cannot exit PMU test mode (%x)", exit);
        }
        return result;
    }
};
OSDefineMetaClassAndStructors(AppleD2089PMURegisterAccessFunction, AppleARMFunction)

// The original RAM-access helper rejects initialization and returns Unsupported.
class AppleD2089PMURamAccessFunction : public AppleARMFunction {
    OSDeclareDefaultStructors(AppleD2089PMURamAccessFunction)
    UInt8 originalPrivateState[88];
public:
    bool initFunction(IOService *, OSData *, const OSSymbol *) override { return false; }
    IOReturn callFunction(void *, void *, void *) override { return kIOReturnUnsupported; }
};
OSDefineMetaClassAndStructors(AppleD2089PMURamAccessFunction, AppleARMFunction)

class AppleD2089PMUBacklightEnableFunction : public AppleARMFunction {
    OSDeclareDefaultStructors(AppleD2089PMUBacklightEnableFunction)
    AppleD2089PMU *pmu;
public:
    bool initFunction(IOService *provider, OSData *data, const OSSymbol *name) override {
        if (!AppleARMFunction::initFunction(provider, data, name)) return false;
        pmu = OSDynamicCast(AppleD2089PMU, provider);
        return true;
    }
    IOReturn callFunction(void *a, void *b, void *) override {
        return pmu->backlightEnable(static_cast<UInt32 *>(a), static_cast<UInt32 *>(b));
    }
};
OSDefineMetaClassAndStructors(AppleD2089PMUBacklightEnableFunction, AppleARMFunction)

class AppleD2089PMUBacklightUpdateFunction : public AppleARMFunction {
    OSDeclareDefaultStructors(AppleD2089PMUBacklightUpdateFunction)
    AppleD2089PMU *pmu;
public:
    bool initFunction(IOService *provider, OSData *data, const OSSymbol *name) override {
        if (!AppleARMFunction::initFunction(provider, data, name)) return false;
        pmu = OSDynamicCast(AppleD2089PMU, provider);
        pmu->disableAutomaticBacklight();
        return true;
    }
    IOReturn callFunction(void *a, void *b, void *) override {
        return b ? pmu->getIDAC(static_cast<UInt32 *>(b)) : pmu->setIDAC(UInt32(uintptr_t(a)));
    }
};
OSDefineMetaClassAndStructors(AppleD2089PMUBacklightUpdateFunction, AppleARMFunction)

class AppleD2089PMUBacklightRampFunction : public AppleARMFunction {
    OSDeclareDefaultStructors(AppleD2089PMUBacklightRampFunction)
    AppleD2089PMU *pmu;
public:
    bool initFunction(IOService *provider, OSData *data, const OSSymbol *name) override {
        if (!AppleARMFunction::initFunction(provider, data, name)) return false;
        pmu = OSDynamicCast(AppleD2089PMU, provider);
        return true;
    }
    // The original ramp helper returns kIOReturnError.
    IOReturn callFunction(void *, void *, void *) override { return kIOReturnError; }
};
OSDefineMetaClassAndStructors(AppleD2089PMUBacklightRampFunction, AppleARMFunction)

IOReturn AppleD2089PMU::newFunction(OSData *data, OSObject **output)
{
    if (!data) return kIOReturnBadArgument;
    UInt32 tag = OSReadLittleInt32(data->getBytesNoCopy(), 4);
    UInt32 length = data->getLength();
    OSObject *function = nullptr;
    switch (tag) {
    case 0x63687267: // chrg
        if (chargerFunction) return kIOReturnExclusiveAccess;
        function = chargerFunction = new AppleD2089PMUPowerSource;
        break;
    case 0x4750494f: // GPIO
        if (length < 16) return kIOReturnBadArgument;
        function = new AppleD2089PMUGPIOFunction;
        break;
    case 0x47504963: // GPIc
        if (length < 20) return kIOReturnBadArgument;
        function = new AppleD2089PMUGPIOConfigFunction;
        break;
    case 0x706d754c: // pmuL
        if (length < 12) return kIOReturnBadArgument;
        function = new AppleD2089PMULDOFunction;
        break;
    case 0x53544154: // STAT
        if (length < 12) return kIOReturnBadArgument;
        function = new AppleD2089PMUSTATFunction;
        break;
    case 0x706d7541: // pmuA
        if (length < 12) return kIOReturnBadArgument;
        function = new AppleD2089PMUADCFunction;
        break;
    case 0x61646349: case 0x61646354: case 0x61646356: // adcI/T/V
        if (length < 16) return kIOReturnBadArgument;
        function = new AppleD2089PMUSensorFunction;
        break;
    case 0x626b6c45: // bklE
        if (length < 8) return kIOReturnBadArgument;
        function = new AppleD2089PMUBacklightEnableFunction;
        break;
    case 0x626b6c55: // bklU
        if (length < 8) return kIOReturnBadArgument;
        function = new AppleD2089PMUBacklightUpdateFunction;
        break;
    case 0x626b6c52: // bklR
        if (length < 8) return kIOReturnBadArgument;
        function = new AppleD2089PMUBacklightRampFunction;
        break;
    case 0x706d7552: // pmuR
        if (length < 16) return kIOReturnBadArgument;
        function = new AppleD2089PMURegisterAccessFunction;
        break;
    case 0x72616d55: // Original UART factory tag.
        if (length < 12) return kIOReturnBadArgument;
        function = new AppleD2089PMURamAccessFunction;
        break;
    default: return kIOReturnBadArgument;
    }
    if (!function) return kIOReturnNoMemory;
    *output = function;
    return kIOReturnSuccess;
}

IOReturn AppleD2089PMU::modifyRegister(UInt32 address, UInt8 bits, UInt8 mask)
{
    // Match the native transport's recursive-owner convention, including
    // polled sleep/quiesce. Keep the read/modify/write under one bus lock.
    bool acquire = registerThread != IOThreadSelf();
    if (acquire) {
        IOLockLock(registerLock);
        registerThread = IOThreadSelf();
    }
    UInt8 value = 0;
    IOReturn result = mask == 0xff ? kIOReturnSuccess : readRegisters(address, &value, 1);
    if (!result) {
        value = (value & ~mask) | bits;
        result = writeRegisters(address, &value, 1);
    }
    if (acquire) {
        registerThread = nullptr;
        IOLockUnlock(registerLock);
    }
    return result;
}

IOReturn AppleD2089PMU::readStatus(UInt8 selector, UInt8 polarity, UInt32 *value)
{
    UInt32 bank = (selector >> 3) & 7, bit = selector & 7;
    UInt8 status;
    IOReturn result = kIOReturnSuccess;
    if (selector & 0x80) {
        if (bank == 1 && bit == 0) {
            *value = !(savedEvents[1] & 1) ? 0 : (savedEvents[1] & 0x10) ? 2 : 1;
            return kIOReturnSuccess;
        }
        status = savedEvents[bank];
    } else result = readRegisters(0x60 | bank, &status, 1);
    *value = ((status >> bit) & 1) ^ polarity ^ 1;
    return result;
}

IOReturn AppleD2089PMU::configureGPIOBits(UInt32 index, UInt8 mask, UInt8 bits, UInt8 extra)
{
    IOLockLock(powerLock);
    IOReturn result = kIOReturnSuccess;
    if (mask) {
        UInt16 address = gpioAddress(index);
        UInt8 value;
        result = address == 0xffff ? kIOReturnBadArgument : readRegisters(address, &value, 1);
        if (!result) {
            value = (value & ~mask) | bits;
            result = writeRegisters(address, &value, 1);
        }
    }
    if (!result && extra) result = kIOReturnUnsupported;
    IOLockUnlock(powerLock);
    return result;
}

IOReturn AppleD2089PMU::scaledADC(UInt32 tag, UInt32 channel, SInt32 scale, SInt32 *value)
{
    struct Request { UInt32 tag, channel; SInt32 raw; } request{tag, channel, 0};
    IOReturn result = commandGate->runAction([](OSObject *owner, void *a, void *, void *, void *) -> IOReturn {
        auto *self = static_cast<AppleD2089PMU *>(owner);
        auto *r = static_cast<Request *>(a);
        switch (r->tag) {
        case 0x61646349: return self->readCurrent(r->channel, &r->raw);
        case 0x61646354: return self->readTemperature(r->channel, &r->raw);
        case 0x61646356: return self->readVoltage(r->channel, &r->raw);
        default: return kIOReturnBadArgument;
        }
    }, &request);
    if (!result) *value = (SInt64(request.raw) * scale + 0x8000) / 0x10000;
    return result;
}
