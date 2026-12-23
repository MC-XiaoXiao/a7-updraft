/* Apple Inc. 16H88 ARMFunction contracts, on the selected iOS 13 parent. */
#include "AppleD2045PMU.h"
#include "PowerSource.h"
#include <libkern/OSByteOrder.h>

class D2045Function : public AppleARMFunction {
    OSDeclareDefaultStructors(D2045Function)
protected:
    AppleD2045PMU *pmu;
    const UInt8 *parameters;
public:
    bool initFunction(IOService *provider, OSData *data, const OSSymbol *name) override {
        if (!AppleARMFunction::initFunction(provider, data, name)) return false;
        pmu = OSDynamicCast(AppleD2045PMU, provider);
        parameters = static_cast<const UInt8 *>(data->getBytesNoCopy());
        return pmu != nullptr;
    }
};
OSDefineMetaClassAndStructors(D2045Function, AppleARMFunction)

class AppleD2045PMUGPIOFunction : public D2045Function {
    OSDeclareDefaultStructors(AppleD2045PMUGPIOFunction)
public:
    bool initFunction(IOService *provider, OSData *data, const OSSymbol *name) override {
        if (!D2045Function::initFunction(provider, data, name)) return false;
        if (OSReadLittleInt32(parameters, 8) > 15) return false;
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
                UInt8 value;
                result = pmu->readGPIO(index, &value);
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
OSDefineMetaClassAndStructors(AppleD2045PMUGPIOFunction, D2045Function)

class AppleD2045PMULDOFunction : public D2045Function {
    OSDeclareDefaultStructors(AppleD2045PMULDOFunction)
public:
    bool initFunction(IOService *provider, OSData *data, const OSSymbol *name) override {
        if (!D2045Function::initFunction(provider, data, name)) return false;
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
OSDefineMetaClassAndStructors(AppleD2045PMULDOFunction, D2045Function)

class AppleD2045PMUADCFunction : public D2045Function {
    OSDeclareDefaultStructors(AppleD2045PMUADCFunction)
public:
    IOReturn callFunction(void *a, void *, void *) override {
        if (!a) return kIOReturnBadArgument;
        UInt32 tag = OSReadLittleInt32(parameters, 4);
        if (tag == 0x706d7541) {
            IOReturn result = pmu->readADC(parameters[8], parameters[9], static_cast<UInt32 *>(a));
            if (!result) *static_cast<UInt32 *>(a) >>= 4;
            return result;
        }
        return pmu->scaledADC(tag, OSReadLittleInt32(parameters, 8),
                              SInt32(OSReadLittleInt32(parameters, 12)), static_cast<SInt32 *>(a));
    }
};
OSDefineMetaClassAndStructors(AppleD2045PMUADCFunction, D2045Function)

class AppleD2045PMUSTATFunction : public D2045Function {
    OSDeclareDefaultStructors(AppleD2045PMUSTATFunction)
public:
    IOReturn callFunction(void *a, void *, void *) override {
        if (!a) return kIOReturnBadArgument;
        return pmu->readStatus(parameters[8], parameters[9], static_cast<UInt32 *>(a));
    }
};
OSDefineMetaClassAndStructors(AppleD2045PMUSTATFunction, D2045Function)

class AppleD2045PMUGPIOConfigFunction : public D2045Function {
    OSDeclareDefaultStructors(AppleD2045PMUGPIOConfigFunction)
public:
    bool initFunction(IOService *provider, OSData *data, const OSSymbol *name) override {
        return D2045Function::initFunction(provider, data, name) && OSReadLittleInt32(parameters, 8) < 16;
    }
    IOReturn callFunction(void *a, void *, void *) override {
        if (!a || *static_cast<UInt32 *>(a) > 1) return kIOReturnBadArgument;
        const UInt8 *config = parameters + 12 + 4 * *static_cast<UInt32 *>(a);
        return pmu->configureGPIOBits(OSReadLittleInt32(parameters, 8), config[0], config[1], config[2]);
    }
};
OSDefineMetaClassAndStructors(AppleD2045PMUGPIOConfigFunction, D2045Function)

class AppleD2045PMURegisterFunction : public D2045Function {
    OSDeclareDefaultStructors(AppleD2045PMURegisterFunction)
public:
    bool initFunction(IOService *provider, OSData *data, const OSSymbol *name) override {
        if (!D2045Function::initFunction(provider, data, name)) return false;
        if ((parameters[8] & 7) == 4) {
            UInt32 value = (parameters[8] & 8) != 0;
            IOReturn result = callFunction(&value, nullptr, nullptr);
            if (result) IOLog("AppleD2045PMU: register function initialization failed %08x\n", result);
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
            if (exit) panic("AppleD2045PMU: cannot exit PMU test mode (%x)", exit);
        }
        return result;
    }
};
OSDefineMetaClassAndStructors(AppleD2045PMURegisterFunction, D2045Function)

// The original UART helper also rejects initialization and returns Unsupported.
class AppleD2045PMUUARTFunction : public D2045Function {
    OSDeclareDefaultStructors(AppleD2045PMUUARTFunction)
public:
    bool initFunction(IOService *, OSData *, const OSSymbol *) override { return false; }
    IOReturn callFunction(void *, void *, void *) override { return kIOReturnUnsupported; }
};
OSDefineMetaClassAndStructors(AppleD2045PMUUARTFunction, D2045Function)

IOReturn AppleD2045PMU::newFunction(OSData *data, OSObject **output)
{
    if (!data || data->getLength() < 8 || !output) return kIOReturnBadArgument;
    UInt32 tag = OSReadLittleInt32(data->getBytesNoCopy(), 4);
    UInt32 length = data->getLength();
    OSObject *function = nullptr;
    switch (tag) {
    case 0x63687267: // chrg
        if (chargerFunction) return kIOReturnExclusiveAccess;
        function = chargerFunction = new AppleD2045PMUPowerSource;
        break;
    case 0x4750494f: // GPIO
        if (length < 16) return kIOReturnBadArgument;
        function = new AppleD2045PMUGPIOFunction;
        break;
    case 0x47504963: // GPIc
        if (length < 20) return kIOReturnBadArgument;
        function = new AppleD2045PMUGPIOConfigFunction;
        break;
    case 0x706d754c: // pmuL
        if (length < 12) return kIOReturnBadArgument;
        function = new AppleD2045PMULDOFunction;
        break;
    case 0x53544154: // STAT
        if (length < 12) return kIOReturnBadArgument;
        function = new AppleD2045PMUSTATFunction;
        break;
    case 0x706d7541: // pmuA
        if (length < 12) return kIOReturnBadArgument;
        function = new AppleD2045PMUADCFunction;
        break;
    case 0x61646349: case 0x61646354: case 0x61646356: // adcI/T/V
        if (length < 16) return kIOReturnBadArgument;
        function = new AppleD2045PMUADCFunction;
        break;
    case 0x706d7552: // pmuR
        if (length < 16) return kIOReturnBadArgument;
        function = new AppleD2045PMURegisterFunction;
        break;
    case 0x72616d55: // Original UART factory tag.
        if (length < 12) return kIOReturnBadArgument;
        function = new AppleD2045PMUUARTFunction;
        break;
    default: return kIOReturnUnsupported;
    }
    if (!function) return kIOReturnNoMemory;
    *output = function;
    return kIOReturnSuccess;
}

IOReturn AppleD2045PMU::modifyRegister(UInt32 address, UInt8 bits, UInt8 mask)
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

IOReturn AppleD2045PMU::readStatus(UInt8 selector, UInt8 polarity, UInt32 *value)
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

IOReturn AppleD2045PMU::configureGPIOBits(UInt32 index, UInt8 mask, UInt8 bits, UInt8 extra)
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

IOReturn AppleD2045PMU::scaledADC(UInt32 tag, UInt32 channel, SInt32 scale, SInt32 *value)
{
    struct Request { UInt32 tag, channel; SInt32 raw; } request{tag, channel, 0};
    IOReturn result = commandGate->runAction([](OSObject *owner, void *a, void *, void *, void *) -> IOReturn {
        auto *self = static_cast<AppleD2045PMU *>(owner);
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
