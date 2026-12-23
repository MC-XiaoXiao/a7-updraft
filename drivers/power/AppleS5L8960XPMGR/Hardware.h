/* Reconstructed from N51AP 16H88 AppleS5L8960XPMGR hardware methods.
 * Backend operations use the selected ApplePMGR implementation.
 */
#pragma once
#include <stdint.h>

template<uint32_t cpuMap = 3, uint32_t clockMap = 5>
struct S5L8960XPMGRHardware {
    uint32_t pll4Divisors[4] = {5, 7, 8, 9};
    bool voltageTransitions = false;
    uint64_t pll4Frequency = 0;

    template<class Backend> static void mapRegisters(Backend &b)
    {
        b.mapRegisters(0, 0);
        b.mapRegisters(cpuMap, 1);
    }

    template<class Backend> static void mapOffsets(Backend &b)
    {
        b.mapOffsets(0, 0, 0x10210);
        b.mapOffsets(clockMap, 0, 0x30000);
        b.mapOffsets(clockMap + 1, 0, 0x32000);
    }

    template<class Backend> static void initializeHardware(Backend &b)
    {
        b.write32(0x1004, (b.read32(0x1004) & 0x3fffffffU) | 0x40000000U);
        b.write32(0x4004, (b.read32(0x4004) & 0x3fffffffU) | 0x40000000U);
        b.initializeNativeHardware();
        const uint64_t source = b.read64(cpuMap, 0x78);
        const uint64_t previous = b.read64(cpuMap, 0x68);
        b.write64(cpuMap, 0x68, (source & 0xff00000000000000ULL) | (previous & 0x00ffffffffffffffULL));
        b.write64(cpuMap, 0x20, (b.read64(cpuMap, 0x20) & 0xffffffff9ff88fffULL) | 0x60002000ULL);
    }

    uint32_t referenceClock(uint32_t source, uint32_t divider) const
    {
        // ARM64 UDIV returns zero for a zero divisor. Avoid C++ undefined behavior.
        return source < 4 && divider ? uint32_t(pll4Frequency / pll4Divisors[source] / divider) : 0;
    }

    template<class Backend> static void enablePowerGating(bool enabled, Backend &b)
    {
        for (uint32_t offset = 0x20800; offset <= 0x208f0; offset += 16) {
            const uint32_t value = b.read32(offset);
            b.write32(offset, enabled ? value | 0x80000000U : value & 0x7fffffffU);
        }
    }

    template<class Backend> static void enableVoltageManagement(bool enabled, Backend &b)
    {
        const uint32_t value = b.read32(0x20c00);
        if (enabled) {
            b.write32(0x20c00, value & ~0x400U);
            const uint64_t control = b.read64(cpuMap, 0x20);
            const uint32_t index = uint32_t(control >> 19) & 0x38;
            b.write32(0x20c1c, uint32_t(b.read64(cpuMap, 0x68 + index) >> 56));
        } else {
            b.write32(0x20c00, value | 0x400U);
        }
    }

    template<class Backend> static void waitNotBusy32(uint32_t map, uint32_t offset, Backend &b)
    {
        while (b.readMapped32(map, offset) & 0x80000000U) {}
    }

    template<class Backend> static void enableTVM(uint32_t rail, bool enabled, bool synchronize, Backend &b)
    {
        const bool wait = rail == 0 && !enabled && synchronize;
        if (wait) waitNotBusy32(cpuMap, 0x50, b);
        b.enableNativeTVM(rail, enabled, synchronize);
        if (wait) {
            waitNotBusy32(cpuMap, 0x50, b);
            waitNotBusy32(cpuMap, 0x50, b);
        }
    }

    template<class Backend> static void waitCPUPerfStateChange(Backend &b)
    {
        // The original repeats the clear observation twice, including the
        // already-clear case. Do not fold these into one read.
        for (unsigned pass = 0; pass < 2; pass++)
            while (b.read64(cpuMap, 0x20) & 0x80000000ULL) {}
    }

    static uint32_t perfStateTableIndex(uint32_t state) { return state + 2; }

    template<class Backend> void setPerfState(uint32_t state, bool synchronize, Backend &b)
    {
        const uint32_t tableIndex = perfStateTableIndex(state);
        waitCPUPerfStateChange(b);
        const uint32_t encoded = tableIndex & 7;
        uint64_t control = (b.read64(cpuMap, 0x20) & 0xfffffffffc3fffffULL) |
                           (uint64_t(encoded) << 22) | 0x2000000ULL;
        if (voltageTransitions) {
            const uint64_t voltage = b.read64(cpuMap, 0x68 + 8 * tableIndex);
            const uint64_t previous = b.read64(cpuMap, 0x68);
            b.write64(cpuMap, 0x68, (voltage & 0xff00000000000000ULL) | (previous & 0x00ffffffffffffffULL));
            control = (control & 0xffffffffffff8fffULL) | (encoded << 12);
        }
        b.write64(cpuMap, 0x20, control);
        if (synchronize) waitCPUPerfStateChange(b);
    }

    static uint64_t estimatePower(uint64_t value, float coefficient, float voltage)
    {
        return uint64_t((float(value) * coefficient) * (((voltage * voltage) * voltage) * voltage));
    }
};
