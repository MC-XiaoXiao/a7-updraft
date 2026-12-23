/* Rebuilt A7 public service: real retained13 family, source G3 hardware and
 * original GL/Metal plugin identities. No synthetic firmware completion. */
#include "AGXG3Service.h"
#include "AGXFirmwareKextG3.h"
#include "AGXG3NativeBus.h"
#include "AGXG3Device.h"
#include "AGXG3SharedUserClient.h"
#include <IOKit/pwr_mgt/IOPMpowerState.h>
#include <libkern/c++/OSDictionary.h>
#include <libkern/c++/OSBoolean.h>
#include <libkern/c++/OSData.h>
#include <libkern/c++/OSNumber.h>
#include <libkern/c++/OSString.h>
#include <mach/kmod.h>
#include <string.h>

OSDefineMetaClassAndStructors(AGXAcceleratorG3_B0, AGXG3B0Accelerator)

// Retained13 lifecycle hooks, called by the original AGX start/stop paths.
// They update the native resource-access bit and its report timer together.
extern "C" void agx13_family_device_started(IOGraphicsAccelerator2 *);
extern "C" void agx13_family_device_stopped(IOGraphicsAccelerator2 *);

namespace {
using Memory = AGXG3FirmwareSharedMemory;

template<class T = UInt32>
T readField(const UInt8 *base, unsigned offset)
{
    T value;
    __builtin_memcpy(&value, base + offset, sizeof(value));
    return value;
}

void writeField(Memory *memory, unsigned offset, UInt32 value)
{
    auto bytes = static_cast<UInt8 *>(memory->cpuAddress(Memory::SharedParameters));
    __builtin_memcpy(bytes + offset, &value, sizeof(value));
}

void insertNumber(OSDictionary *dict, const char *name, UInt64 value, unsigned width = 32)
{
    auto number = OSNumber::withNumber(value, width);
    dict->setObject(name, number);
    number->release();
}

// 16H88 875c0a0 and 875c260. The sample index brackets live firmware reads.
OSDictionary *copyCounters(const UInt8 *data, bool uv)
{
    auto result = OSDictionary::withCapacity(1);
    unsigned sample = uv ? 0x878 : 0x630;
    insertNumber(result, "pre_sample_idx", readField(data, sample));
    if (uv) {
        insertNumber(result, "UV Warn 0", readField(data, 0x8fc));
        insertNumber(result, "UV Warn 1", readField(data, 0x900));
    } else {
        char key[] = "Perf 0";
        for (unsigned i = 0; i < 8; ++i) {
            key[5] = '0' + i;
            insertNumber(result, key, readField<UInt64>(data, 0x5f0 + i * 8), 64);
        }
    }
    insertNumber(result, "duration", readField(data, 0x103c));
    insertNumber(result, "post_sample_idx", readField(data, sample));
    return result;
}

struct ControllerLayout {
    const char *name;
    unsigned sample, base;
};

OSDictionary *copyController(const UInt8 *data, const ControllerLayout &layout)
{
    auto result = OSDictionary::withCapacity(1);
    insertNumber(result, "pre_sample_idx", readField(data, layout.sample));
    if (layout.base == 0xadc) {
        UInt32 count = readField(data, 0xa2c);
        auto zones = OSData::withCapacity(104);
        zones->appendBytes(&count, 4);
        constexpr unsigned offsets[] = {8, 4, 0, 16, 20};
        for (unsigned i = 0; i < count; ++i)
            for (unsigned offset : offsets)
                zones->appendBytes(data + 0xa50 + 28 * i + offset, 4);
        result->setObject("PwrZones", zones);
        zones->release();
    }
    // 875c588 returns float bit patterns as 32-bit OSNumbers.
    const auto base = data + layout.base;
    constexpr struct { const char *name; unsigned offset; } fields[] = {
        {"FilterOutput", 0x44}, {"Target", 0x48}, {"PlantOutput", 0x4c},
        {"Error", 0x50}, {"ErrorIntegral", 0x54}, {"TransferOutput", 0x60},
        {"PlantFilterFn", 0x68}, {"PlantFilterFi", 0x6c}, {"IntegralGain", 0x70},
        {"ProportionalGain", 0x74}, {"ControlEffort", 0x58}, {"OutputOverride", 0x5c},
        {"ConfigIntegralMinClamp", 0x24}, {"ConfigIntegralMaxClamp", 0x28},
        {"ConfigTransferGain", 0x34}, {"ConfigTransferMinClamp", 0x38},
        {"ConfigTransferMaxClamp", 0x3c}
    };
    for (auto &field : fields) {
        if (field.offset == 0x68)
            insertNumber(result, "post_sample_idx", readField(data, layout.sample));
        UInt32 bits = readField(base, field.offset);
        if (field.offset == 0x38 || field.offset == 0x3c) {
            float clamp = static_cast<SInt32>(bits);
            __builtin_memcpy(&bits, &clamp, 4);
        }
        insertNumber(result, field.name, bits);
    }
    return result;
}
}

OSObject *AGXAcceleratorG3_B0::copyProperty(const char *key) const
{
    if (strlen(key) <= 3)
        return AGXG3B0Accelerator::copyProperty(key);
    const char *name = !strncmp(key, "Get", 3) ? key + 3 : key;
    auto is = [name](const char *property) { return !strcmp(name, property); };
    auto number = [](UInt32 value) { return OSNumber::withNumber(value, 32); };
    auto region = [this](unsigned index) {
        return static_cast<const UInt8 *>(runtime.resources.shared()->cpuAddress(index));
    };
    const auto &power = *runtime.configuration.powerConfiguration();
    if (is("GPUUtilization")) {
        float value = readField<float>(region(Memory::Opaque4), 0x678) * 100.0f / power.maximum_power;
        UInt32 utilization;
        __asm__("fcvtzu %w0, %s1" : "=r"(utilization) : "w"(value));
        return number(utilization);
    }
    if (is("MaxGPUUtilization"))
        return number(power_override ? power_override : agxg3_max_utilization(&power));
    if (is("MaxGPUAbsolutePower"))
        return number(readField(region(Memory::SharedParameters), power_override ? 0xc72 : 0xc66));
    if (is("CLTMPerfMax")) return number(power.cltm_limit.current);
    if (is("PPMPerfMax")) return number(power.ppm_limit.current);
    if (is("GPUAccumulatedEnergy")) {
        runtime.drainStatistics();
        return OSNumber::withNumber(runtime.statistics.energy(), 64);
    }
    if (is("GPUMaxPower")) return number(power.maximum_power);
    if (is("FilteredGPUPower")) return number(readField(region(Memory::SharedParameters), 0x4e));
    if (is("ParamBufferMinSize")) return number(pb_minimum ? pb_minimum : default_minimum);
    if (is("DefaultParamBufferMinSize")) return number(default_minimum);
    if (is("ParamBufferMaxSize")) return number(pb_maximum ? pb_maximum : default_maximum);
    if (is("DefaultParamBufferMaxSize")) return number(default_maximum);
    if (is("ParamBufferMaxSizeMemless")) return number(pb_memoryless ? pb_memoryless : memoryless_limit);
    if (is("DefaultParamBufferSizeMemless")) return number(memoryless_limit);
    if (is("ParamBufferMinRTHeuristicEnable")) return OSBoolean::withBoolean(minimum_rt_enabled);
    if (is("CLTaskTimeout")) return number(0);
    if (is("UVWarnCounters") || is("PowerCounters"))
        return copyCounters(region(Memory::Opaque4), is("UVWarnCounters"));
    constexpr ControllerLayout layouts[] = {
        {"PerfControllerValues", 0x728, 0x730}, {"PowerControllerValues", 0x630, 0x634},
        {"PowerZoneControllerValues", 0xa28, 0xadc}, {"FastDieControllerValues", 0x7f4, 0x800},
        {"PPMControllerValues", 0x6ac, 0x6b0}
    };
    for (auto &layout : layouts)
        if (is(layout.name)) return copyController(region(Memory::Opaque4), layout);
    if (is("BaseAddressAlignmentRequirement")) return number(4);
    if (is("PerfStateValues")) {
        auto states = runtime.configuration.performanceConfiguration()->states;
        auto property = OSDynamicCast(OSData, getProvider()->getProperty("gpu-num-perf-states"));
        UInt32 count = property ? *static_cast<const UInt32 *>(property->getBytesNoCopy()) : 0;
        auto data = OSData::withCapacity(count * 8);
        for (unsigned i = 0; i < count; ++i) {
            UInt32 mhz = states[i].frequency_hz / 1000000;
            data->appendBytes(&mhz, 4);
            data->appendBytes(&states[i].voltage, 4);
        }
        return data;
    }
    if (is("GPUIdlePoweroffState")) return number(device_configuration_flags & 1);
    if (is("NoiseSuppressionGPUIdlePowerOffState")) return number((device_configuration_flags >> 1) & 1);
    if (is("GPURecoveryAction")) return number(runtime.configuration.platformConfiguration()->runtime_flags & 3);
    if (is("PerfCtrPartitionInfoList")) return runtime.copyPerfCounterPartitionInfo();
    if (is("DisableOverlap")) return OSBoolean::withBoolean(device_configuration_flags & 16);
    if (is("TimerCSwitchMask"))
        return runtime.firmware_ready ? number(readField(region(Memory::SharedParameters), 4)) : nullptr;
    if (is("GPUMtrAverageTemp")) return runtime.statistics.copyTemperature();
    if (is("PowerTargetEnable")) return OSBoolean::withBoolean(power.power_target.enabled);
    if (is("CLTMLimitEnable")) return OSBoolean::withBoolean(power.cltm_limit.enabled);
    if (is("PPMLimitEnable")) return OSBoolean::withBoolean(power.ppm_limit.enabled);
    if (is("PPMTargetEnable")) return OSBoolean::withBoolean(ppm_target_enabled);
    if (is("FastDieControllerConfig") || is("PPMControllerConfig") || is("PPMGPUPowerMax") ||
        is("GPUAvgPowerInputFilterTc") || is("GPUAvgPowerKi") || is("GPUAvgPowerKp") ||
        is("GPUAvgPowerMinDutyCycle") || is("GPUAvgPowerTargetFilterTc") ||
        is("GPUPowerZoneTarget") || is("GPUPowerZoneTargetOffset") || is("GPUPowerZoneFilterTc"))
        return nullptr;
    return AGXG3B0Accelerator::copyProperty(key);
}

IOReturn AGXAcceleratorG3_B0::setProperties(OSObject *properties)
{
    auto dict = OSDynamicCast(OSDictionary, properties);
    if (!dict) return kIOReturnBadArgument;
    auto memory = runtime.resources.shared();
    auto power = runtime.configuration.powerConfiguration();
    auto apply = [&](AGXG3PowerInterface *limit) {
        auto shared = memory->cpuAddress(Memory::SharedParameters);
        if (limit == &power->power_target)
            runtime.statistics.setInitialPowerTarget(agxg3_apply_power_target(shared, power));
        else
            agxg3_apply_performance_limit(shared, memory->cpuAddress(Memory::MetaParameters), power, limit);
    };
    auto marker = dict->getObject("SetMaxGPUUtilization");
    bool percent = marker != nullptr;
    if (percent || (marker = dict->getObject("SetMaxGPUAbsolutePower"))) {
        if (!OSDynamicCast(OSBoolean, marker)) return kIOReturnBadArgument;
        auto target = dict->getObject(percent ? "Target" : "AbsoluteTarget");
        if (!target) return kIOReturnBadArgument;
        auto number = OSDynamicCast(OSNumber, target);
        if (!percent && !number) return kIOReturnBadArgument;
        UInt32 value = number->unsigned32BitValue();
        if (percent && value > 100) return kIOReturnBadArgument;
        if (!runtime.firmware_ready) return kIOReturnNotReady;
        power->power_target.current = percent ? power->maximum_power * value / 100 : value;
        apply(&power->power_target);
        return kIOReturnSuccess;
    }
    if (auto target = dict->getObject("LifetimeServoFastDieTemperatureTarget")) {
        auto number = OSDynamicCast(OSNumber, target);
        if (!number) return kIOReturnBadArgument;
        if (!runtime.firmware_ready) return kIOReturnNotReady;
        (void)number->unsigned32BitValue();
        return kIOReturnUnsupported; // G3 firmware slot 71, 8760b04
    }
    if (auto request = dict->getObject("SetCLTMPerfMax")) {
        if (!OSDynamicCast(OSBoolean, request)) return kIOReturnBadArgument;
        auto target = OSDynamicCast(OSNumber, dict->getObject("PerfMaxTarget"));
        if (!target) return kIOReturnBadArgument;
        UInt32 value = target->unsigned32BitValue();
        if (value > 65536) return kIOReturnBadArgument;
        if (!runtime.firmware_ready) return kIOReturnNotReady;
        power->cltm_limit.current = value;
        apply(&power->cltm_limit);
        return kIOReturnSuccess;
    }
    if (auto request = dict->getObject("EnableDevicePower")) {
        auto flag = OSDynamicCast(OSBoolean, request);
        if (!flag || (runtime.dispatch.debug_flags & 0x12) == 0x10) return kIOReturnBadArgument;
        if (flag->isTrue()) {
            changePowerStateTo(1);
            unsigned elapsed = 0;
            while (!client_access_enabled && elapsed < 1000) {
                IOSleep(10);
                elapsed += 10;
            }
            if (!client_access_enabled)
                IOLog("AGXk: agxk_accelerator.cpp:3214:setProperties: *** command submission not enabled after %ums!\n", elapsed);
        } else {
            setClientAccessEnabled(false);
            changePowerStateTo(0);
        }
        return kIOReturnSuccess;
    }
    if (auto request = dict->getObject("SetControllerOverride")) {
        if (!OSDynamicCast(OSBoolean, request)) return kIOReturnBadArgument;
        auto controller = OSDynamicCast(OSString, dict->getObject("Controller"));
        auto variable = OSDynamicCast(OSString, dict->getObject("Variable"));
        auto number = OSDynamicCast(OSNumber, dict->getObject("Value"));
        if (!controller || !variable || !number) return kIOReturnBadArgument;
        UInt32 value = number->unsigned32BitValue();
        bool target = variable->isEqualTo("target");
        if (!target && !variable->isEqualTo("transfer")) return kIOReturnUnsupported;
        if (controller->isEqualTo("power")) {
            if (target) {
                power_override = value;
                writeField(memory, 0xc72, power->maximum_power * value / 100);
            } else {
                if (value && (value > power->power_upper ||
                              value < power->power_upper + power->power_lower))
                    return kIOReturnBadArgument;
                writeField(memory, 0xc76, value);
            }
        } else if (controller->isEqualTo("perf")) {
            if (target) {
                if (value > 100) return kIOReturnBadArgument;
                writeField(memory, 0xcd2, value);
            } else {
                if (value && (value < power->performance_lower ||
                              value > power->performance_lower + power->performance_range))
                    return kIOReturnBadArgument;
                writeField(memory, 0xcd6, value);
            }
        } else return kIOReturnUnsupported;
        return kIOReturnSuccess;
    }
    if (dict->getObject("PowerInterfaceEnable")) {
        const struct { const char *key; AGXG3PowerInterface *limit; } interfaces[] = {
            {"PowerTargetEnable", &power->power_target}, {"CLTMLimitEnable", &power->cltm_limit},
            {"PPMLimitEnable", &power->ppm_limit}, {"PPMTargetEnable", nullptr}
        };
        for (auto &item : interfaces) {
            auto object = dict->getObject(item.key);
            if (!object) continue;
            auto flag = OSDynamicCast(OSBoolean, object);
            if (!flag) return kIOReturnBadArgument;
            bool enabled = flag->isTrue();
            if (!item.limit) ppm_target_enabled = enabled;
            else if (item.limit->enabled != enabled) {
                item.limit->enabled = enabled;
                apply(item.limit);
            }
        }
        return kIOReturnSuccess;
    }
    constexpr struct { const char *key; unsigned offset; } writes[] = {
        {"SetTimerCSwitchMask", 4}, {"SetDisableCSwitchMask", 24}, {"SetTemperatureLimit", 52}
    };
    for (auto &entry : writes) {
        auto request = dict->getObject(entry.key);
        if (!request) continue;
        if (!OSDynamicCast(OSBoolean, request)) return kIOReturnBadArgument;
        bool temperature = entry.offset == 52;
        auto arg = dict->getObject(temperature ? "TemperatureLimit" : "Mask");
        if (!arg) return kIOReturnBadArgument;
        auto number = OSDynamicCast(OSNumber, arg);
        if (!temperature && !number) return kIOReturnBadArgument;
        if (!runtime.firmware_ready) return kIOReturnNotReady;
        UInt32 value = number->unsigned32BitValue();
        if (temperature && value - 25 > 95) return kIOReturnBadArgument;
        writeField(memory, entry.offset, value);
        return kIOReturnSuccess;
    }
    lockFamilyAccess();
    IOReturn result = setLockedProperties(dict);
    unlockFamilyAccess();
    return result;
}

IOReturn AGXAcceleratorG3_B0::idlePolicyAction(OSObject *, void *context, void *, void *, void *)
{
    auto self = static_cast<AGXAcceleratorG3_B0 *>(context);
    auto &state = self->runtime.dispatch;
    if (!self->idlePowerOffEnabled()) return self->power_management->wake();
    if (!state.idle_timer_pending && (state.debug_flags & 0x12) != 0x10) {
        state.idle_timer_pending = true;
        self->runtime.timers.idleTimer()->setTimeoutMS(5);
    }
    return kIOReturnSuccess;
}

IOReturn AGXAcceleratorG3_B0::setLockedProperties(OSDictionary *dict)
{
    if (auto request = dict->getObject("SetParamBufferSizeOverride")) {
        if (!OSDynamicCast(OSBoolean, request)) return kIOReturnBadArgument;
        auto low = dict->getObject("MinSize");
        auto high = dict->getObject("MaxSize");
        auto rt = dict->getObject("EnableRTMin");
        auto ignore = dict->getObject("IgnorePBSizeLimits");
        if (!low || !high || !rt || !ignore) return kIOReturnBadArgument;
        UInt32 minimum = OSDynamicCast(OSNumber, low)->unsigned32BitValue();
        UInt32 maximum = OSDynamicCast(OSNumber, high)->unsigned32BitValue();
        bool enabled = OSDynamicCast(OSBoolean, rt)->isTrue();
        UInt32 limit = OSDynamicCast(OSBoolean, ignore)->isTrue() ? 0xc000000 : default_maximum;
        if (minimum > maximum || maximum > limit || minimum < default_minimum)
            return kIOReturnBadArgument;
        pb_minimum = minimum == default_minimum ? 0 : minimum;
        pb_maximum = maximum == default_maximum ? 0 : maximum;
        minimum_rt_enabled = enabled;
        if (pb_maximum > memoryless_limit)
            IOLog("AGXk: %s: Maximum PB size exceeds HAL limit. This might not be supported by the HW.\n", getMetaClass()->getClassName());
        return kIOReturnSuccess;
    }
    if (auto request = dict->getObject("SetPBMaxSizeMemlessOverride")) {
        if (!OSDynamicCast(OSBoolean, request)) return kIOReturnBadArgument;
        auto size = dict->getObject("MaxSizeMemless");
        if (!size) return kIOReturnBadArgument;
        UInt32 value = OSDynamicCast(OSNumber, size)->unsigned32BitValue();
        if (value < default_maximum || value < pb_maximum || value > memoryless_limit)
            return kIOReturnBadArgument;
        pb_memoryless = value;
        return kIOReturnSuccess;
    }
    if (dict->getObject("SetCLTaskTimeout")) return kIOReturnUnsupported;
    if (auto request = dict->getObject("ResetPowerZones")) {
        if (!OSDynamicCast(OSBoolean, request)) return kIOReturnBadArgument;
        auto memory = runtime.resources.shared();
        if (memory->cpuAddress(Memory::SharedParameters)) writeField(memory, 0xc7a, 1);
    } else if (auto request = dict->getObject("SetGPUIdlePoweroffState")) {
        auto flag = OSDynamicCast(OSBoolean, request);
        if (!flag || (runtime.dispatch.debug_flags & 0x12) == 0x10) return kIOReturnBadArgument;
        if (idlePowerOffEnabled() != flag->isTrue()) {
            device_configuration_flags = (device_configuration_flags & ~1ULL) | flag->isTrue();
            auto memory = runtime.resources.shared();
            if (memory->cpuAddress(Memory::SharedParameters)) writeField(memory, 40, idlePowerOffEnabled());
            __asm__ volatile("dmb ish" ::: "memory");
            runtime.firmware.commandGate()->runAction(idlePolicyAction, this);
        }
    } else if (auto request = dict->getObject("SetGPURecoveryAction")) {
        auto number = OSDynamicCast(OSNumber, request);
        if (!number) return kIOReturnBadArgument;
        UInt32 action = number->unsigned32BitValue() & 3;
        auto &flags = runtime.configuration.platformConfiguration()->runtime_flags;
        flags = (flags & ~3u) | action;
        if (!runtime.firmware_ready) return kIOReturnNotReady;
        writeField(runtime.resources.shared(), 74, action == 0);
    } else if (auto request = dict->getObject("DisableOverlap")) {
        auto flag = OSDynamicCast(OSBoolean, request);
        if (!flag) return kIOReturnBadArgument;
        device_configuration_flags = (device_configuration_flags & ~16ULL) | (flag->getValue() << 4);
    } else if (auto request = dict->getObject("SetIOFenceMode")) {
        auto number = OSDynamicCast(OSNumber, request);
        if (!number) return kIOReturnBadArgument;
        UInt32 mode = number->unsigned32BitValue();
        if (mode >= 3) return kIOReturnBadArgument;
        fence_mode = mode;
    } else return kIOReturnBadArgument;
    return kIOReturnSuccess;
}

// A7 table881de50: version1; off0/0/0, on2/2/2. The native13 structure
// retains the same12 machine-word fields; no added capability bits.
// This is the AGX driver-local counter (G4P held its equivalent at78c2f70).
// Submission IDs remain shared with the retained IOAcceleratorFamily2.
extern "C" { UInt32 agxg3_ioaccel_gpu_submissions = 0; }

static IOPMPowerState powerStates[2] = {
    {1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0},
    {1, 2, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0}
};

IOService *AGXAcceleratorG3_B0::probe(IOService *provider, SInt32 *score)
{
    if (!IOService::probe(provider, score)) return nullptr;
    AGXG3PlatformDevice device = {};
    if (!device.init(provider)) {
        IOLog("AGXG3: Probe device mappings failed\n");
        return nullptr;
    }
    AGXG3PlatformPower power = {};
    power.init(provider, &device);
    power.start();
    auto bus = agxg3_native_bus(device.gpuMapping());
    UInt64 identification;
    UInt32 cores;
    bool matched = AGXG3StartupConfiguration::readIdentity(&bus, &identification, &cores);
    IOLog("AGXG3: Probe revision=%08x core=%08x matched=%u\n",
        bus.read32(bus.context, 32), bus.read32(bus.context, 24), matched);
    power.stop();
    device.free();
    if (!matched) return nullptr;
    *score = 10000;
    return this;
}

bool AGXAcceleratorG3_B0::start(IOService *provider)
{
    const char *phase = "prepare";
    IOLog("AGXG3: Starting runtime preparation\n");
    prepared = true;
    if (!runtime.prepare(this)) goto failed;
    phase = "native family start";
    if (!AGXG3B0Accelerator::start(provider)) goto failed;
    family_started = true;
    IOLog("AGXG3: Native family started\n");
    phase = "firmware service";
    {
        auto matching = serviceMatching("AGXFirmwareKextG3");
        if (!matching) goto failed;
        auto service = waitForMatchingService(matching, UINT64_C(10000000000));
        matching->release();
        if (!service) goto failed;
        auto firmware = OSDynamicCast(AGXFirmwareKextG3, service);
        const void *payload = nullptr;
        UInt64 length = 0;
        bool ready = firmware && firmware->getFirmware(&payload, &length);
        if (ready) {
            phase = "runtime initialization";
            ready = runtime.init(provider, payload);
        }
        service->release();
        if (!ready) goto failed;
    }
    IOLog("AGXG3: Runtime initialized\n");
    phase = "firmware boot";
    if (!runtime.boot()) goto failed;
    IOLog("AGXG3: Firmware booted\n");
    setProperty("MetalPluginClassName", "AGXA7Device");
    // Native family.start has already performed PMinit. Bind this driver only
    // after its real PM backend and firmware gate are ready for callbacks.
    provider->joinPMtree(this);
    registerPowerDriver(this, powerStates, 2);
    power_registered = true;
    changePowerStateTo(1);
    agx13_family_device_started(this);
    registerService();
    IOLog("AGXG3: Service published\n");
    return true;
failed:
    IOLog("AGXG3: Start failed at %s\n", phase);
    unwind(provider);
    return false;
}

void AGXAcceleratorG3_B0::unwind(IOService *provider)
{
    if (family_started) agx13_family_device_stopped(this);
    if (power_registered) { PMstop(); power_registered = false; }
    if (family_started) {
        runtime.releaseBeforeFamilyStop();
        AGXG3B0Accelerator::stop(provider);
        family_started = false;
    }
    if (prepared) {
        // A false native family.start already calls its own stop at685f640.
        runtime.releaseAfterFamilyStop();
        prepared = false;
    }
}

void AGXAcceleratorG3_B0::stop(IOService *provider) { unwind(provider); }

void AGXAcceleratorG3_B0::systemWillShutdown(UInt32 specifier)
{
    setClientAccessEnabled(false);
    runtime.shutdown();
    IOService::systemWillShutdown(specifier);
}

IOUserClient *AGXAcceleratorG3_B0::newDeviceUserClient() { return new AGXG3Device; }
IOUserClient *AGXAcceleratorG3_B0::newSharedUserClient() { return new AGXG3SharedUserClient; }

void AGXAcceleratorG3_B0::free()
{
    unwind(getProvider());
    AGXG3B0Accelerator::free();
}

IOReturn AGXAcceleratorG3_B0::configureReport(IOReportChannelList *channels,
    IOReportConfigureAction action, void *result, void *destination)
{
    return runtime.reporting()->configureReport(channels, action, result, destination);
}

IOReturn AGXAcceleratorG3_B0::updateReport(IOReportChannelList *channels,
    IOReportUpdateAction action, void *result, void *destination)
{
    runtime.drainStatistics();
    return runtime.reporting()->updateReport(channels, action, result, destination);
}

extern "C" kern_return_t a7_gpu_start(kmod_info_t *, void *) { return KERN_SUCCESS; }
// kdebug has no callback-unregister API; the module remains resident after stop.
extern "C" kern_return_t a7_gpu_stop(kmod_info_t *, void *) { return KERN_FAILURE; }
extern "C" {
KMOD_EXPLICIT_DECL(com.apple.AGXG3, "1.0.0", a7_gpu_start, a7_gpu_stop)
}
