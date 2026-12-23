/* Apple Inc. 16H88 D2089 boot-state and debug property transactions. */
#include "AppleD2089PMU.h"
#include <libkern/OSByteOrder.h>
#include <libkern/c++/OSNumber.h>
#include <libkern/c++/OSString.h>
#include <libkern/c++/OSArray.h>
#include <libkern/crypto/sha1.h>

void AppleD2089PMU::publishBootState(bool initial)
{
    const struct { const char *key; UInt16 address; UInt8 count; } fields[] = {
        {"IOPMUBootStage", 0x4001, 1},
        {"IOPMUBootErrorStage", 0x4003, 1},
        {"IOPMUBootDebug", 0x4000, 1},
        {"IOPMUBootUPOState", 0x4018, 1},
        {"IOPMUBootUPOCounter", 0x4019, 2},
        {"IOPMUBootBatteryHealthMetric", 0x401d, 2},
        {"IOPMUBootPosm", 0x4020, 1}
    };
    UInt32 values[7];
    auto readField = [&](unsigned i) {
        UInt32 value = 0;
        if (readRegisters(fields[i].address, &value, fields[i].count)) value = 0;
        values[i] = value;
    };
    readField(0);
    readField(1);
    UInt8 errors;
    UInt32 fails = 0, panics = 0;
    if (!readRegisters(0x4002, &errors, 1)) { fails = errors & 15; panics = errors >> 4; }
    readField(3);
    readField(4);
    readField(5);
    readField(2);
    UInt32 app;
    if (readRegisters(0x4008, &app, sizeof(app))) app = 0;
    else app = OSSwapInt32(app);
    readField(6);
    if (initial) {
        setProperty("IOPMUBootErrorAppName", UInt64(app), 64);
        app = 0;
        writeRegisters(0x4008, &app, sizeof(app));
        UInt8 raw[2];
        if (!readRegisters(0x40, raw, sizeof(raw))) {
            auto *faults = OSArray::withCapacity(2);
            if (values[1] || debugFlags) {
                const struct { UInt8 bank, mask; const char *name; } names[] = {
                    {0, 0x80, "wdog"}, {0, 0x10, "wdog"}, {0, 0x20, "dbg_rst"},
                    {0, 0x40, "sochot"}, {0, 8, "rst"}, {0, 4, "por"},
                    {0, 2, "over_temp"}, {0, 1, "vdd_under"},
                    {1, 1, "ntc_shdn"}, {1, 4, "btn_shdn"}, {1, 2, "btn_rst"}
                };
                char log[128] = {};
                for (const auto &name : names) if (raw[name.bank] & name.mask) {
                    auto *string = OSString::withCString(name.name);
                    faults->setObject(string);
                    string->release();
                    strlcat(log, " ", sizeof(log)); strlcat(log, name.name, sizeof(log));
                }
                if (log[0]) IOLog("pmu fault log:%s\n", log);
            }
            setProperty("IOPMUBootErrorFaults", faults);
            faults->release();
        }
    }
    setProperty("IOPMUBootErrorClear", 0ULL, 32);
    setProperty("IOPMUBootStage", UInt64(values[0]), 32);
    setProperty("IOPMUBootAppName", UInt64(app), 64);
    setProperty("IOPMUBootErrorStage", UInt64(values[1]), 32);
    setProperty("IOPMUBootErrorFailCount", UInt64(fails), 32);
    setProperty("IOPMUBootErrorPanicCount", UInt64(panics), 32);
    setProperty("IOPMUBootDebug", UInt64(values[2]), 32);
    setProperty("IOPMUBootPosm", UInt64(values[6]), 32);
    setProperty("IOPMUBootUPOState", UInt64(values[3]), 32);
    setProperty("IOPMUBootUPOCounter", UInt64(values[4]), 32);
    setProperty("IOPMUBootBatteryHealthMetric", UInt64(values[5]), 32);
}

IOReturn AppleD2089PMU::setProperties(OSObject *object)
{
    auto *dict = OSDynamicCast(OSDictionary, object);
    if (halting) return kIOReturnSuccess;
    if (!dict) return kIOReturnBadArgument;
    IOLockLock(propertiesLock);
    UInt8 clear = 0;
    auto number = [&](const char *key) { return OSDynamicCast(OSNumber, dict->getObject(key)); };
    auto *clearAll = number("IOPMUBootErrorClear");
    bool clearStage = clearAll && clearAll->unsigned32BitValue();
    if (clearStage) clear = 0xff;
    if (auto *n = number("IOPMUBootErrorFailCount")) if (!n->unsigned32BitValue()) clear |= 15;
    if (auto *n = number("IOPMUBootErrorPanicCount")) if (!n->unsigned32BitValue()) clear |= 0xf0;
    if (auto *n = number("IOPMUBootUPOState")) {
        UInt8 value = 0;
        if (!n->unsigned32BitValue() || upoDelay != -1) {
            if (n->unsigned32BitValue() && !readRegisters(0x4018, &value, 1)) value |= 0x80;
            writeRegisters(0x4018, &value, 1);
        }
    }
    if (auto *n = number("IOPMUBootUPOCounter")) {
        UInt16 value = 0;
        if (n->unsigned32BitValue() && !readRegisters(0x4019, &value, 2) && value != 0xffff) ++value;
        writeRegisters(0x4019, &value, 2);
    }
    if (auto *n = number("IOPMUBootPosm")) {
        UInt8 value = n->unsigned8BitValue(); writeRegisters(0x4020, &value, 1);
    }
    if (auto *n = number("IOPMUBootBatteryHealthMetric")) {
        UInt16 value = n->unsigned32BitValue(); writeRegisters(0x401d, &value, 2);
    }
    if (auto *n = number("IOPMUBootStage")) {
        UInt8 value = n->unsigned32BitValue(); writeRegisters(0x4001, &value, 1);
        if (value == 0xff) clear |= 15;
    }
    const struct { const char *key; UInt16 address; UInt8 bit; } bools[] = {
        {"IOPMUBootForcePrecharge", 0x4000, 0x10}, {"IOPMUBootForceThermalTrap", 0x400f, 1}
    };
    for (const auto &entry : bools) if (auto *n = dict->getObject(entry.key)) {
        UInt8 value;
        if (!readRegisters(entry.address, &value, 1)) {
            value = n == kOSBooleanTrue ? value | entry.bit : value & ~entry.bit;
            writeRegisters(entry.address, &value, 1);
        }
    }
    if (auto *n = number("IOPMUBootDebug")) {
        UInt8 value = n->unsigned32BitValue(); writeRegisters(0x4000, &value, 1);
    }
    if (auto *object = dict->getObject("IOPMUBootAppName")) {
        UInt32 app = 0;
        if (auto *n = OSDynamicCast(OSNumber, object)) app = OSSwapInt32(n->unsigned32BitValue());
        else {
            auto *s = OSDynamicCast(OSString, object);
            SHA1_CTX context;
            UInt32 digest[5];
            SHA1Init(&context);
            SHA1Update(&context, s->getCStringNoCopy(), s->getLength());
            SHA1Final(digest, &context);
            app = digest[0] ^ digest[1] ^ digest[2] ^ digest[3] ^ digest[4];
        }
        writeRegisters(0x4008, &app, sizeof(app));
    }
    if (clear) {
        UInt8 value = 0;
        if (clear == 0xff || !readRegisters(0x4002, &value, 1)) {
            value &= ~clear;
            writeRegisters(0x4002, &value, 1);
        }
    }
    if (clearStage) { UInt8 zero = 0; writeRegisters(0x4003, &zero, 1); }
    publishBootState(false);
    IOLockUnlock(propertiesLock);
    setDebugProperties(dict);
    return kIOReturnSuccess;
}

OSObject *AppleD2089PMU::copyDebugProperty(const char *key)
{
    if (!strcmp(key, "AppleVoltageDictionary")) {
        auto *dict = OSDictionary::withCapacity(2);
        if (!dict) return nullptr;
        SInt32 temperature;
        if (!scaledADC(0x61646354, 2, 100, &temperature)) {
            auto *value = OSNumber::withNumber(SInt64(temperature), 32);
            dict->setObject("TBAT", value);
            value->release();
        }
        return dict;
    }
    UInt8 registers[128];
    if (!strcmp(key, "AppleRegisterDump"))
        return readRegisters(0, registers, sizeof(registers)) ? nullptr : OSData::withBytes(registers, sizeof(registers));
    if (!strcmp(key, "AppleEFIDump"))
        return readRegisters(0x8040, registers, 8) ? nullptr : OSData::withBytes(registers, 8);
    return nullptr;
}
