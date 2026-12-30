#include <ApplePMGR/ApplePMGR.h>
#include <IOKit/IOLib.h>
#include <libkern/libkern.h>
#include "Hardware.h"

class AppleS5L8960XPMGR : public ApplePMGR {
    OSDeclareDefaultStructors(AppleS5L8960XPMGR)
    S5L8960XPMGRHardware<NATIVE_PMGR_CPU_MAP, NATIVE_PMGR_CLOCK_MAP> hardware;
public:
    void initRegisterMappings() override;
    void initRegisterOffsets() override;
    void initDriver(IOService *) override;
    void initHardware() override;
    UInt32 getISPRefClockFrequency(UInt32, UInt32, UInt32) override;
    void enablePowerGating(bool) override;
    void enableCPUVoltageManagement(bool) override;
#if NATIVE_PMGR_TVM_INDEX
    void enableTVM(UInt32, bool, bool, UInt32) override;
#else
    void enableTVM(UInt32, bool, bool) override;
#endif
    void setPerfState(UInt32, UInt32, bool) override;
    bool perfStateChangePending(UInt32) override;
    UInt32 getPerfStateTableIndex(UInt32, UInt32) override;
    UInt64 estimatePower(UInt64, float, float) override;
    void waitCPUPerfStateChange() override;
    void initializeNativeHardware() { ApplePMGR::initHardware(); }
    void enableNativeTVM(UInt32 rail, bool enabled, bool sync) {
#if NATIVE_PMGR_TVM_INDEX
        ApplePMGR::enableTVM(rail, enabled, sync, 0);
#else
        ApplePMGR::enableTVM(rail, enabled, sync);
#endif
    }
};

OSDefineMetaClassAndStructors(AppleS5L8960XPMGR, ApplePMGR)

namespace {
struct Backend {
    AppleS5L8960XPMGR *pmgr;
    void mapRegisters(UInt32 map, UInt32 index) { n51_pmgr_map_registers(pmgr, map, index); }
    void mapOffsets(UInt32 map, UInt32 base, UInt32 offset) { n51_pmgr_map_offsets(pmgr, map, base, offset); }
    UInt32 read32(UInt32 offset) { return n51_pmgr_read32(pmgr, offset); }
    void write32(UInt32 offset, UInt32 value) { n51_pmgr_write32(pmgr, offset, value); }
    UInt32 readMapped32(UInt32 map, UInt32 offset) { return n51_pmgr_read_mapped32(pmgr, map, offset); }
    UInt64 read64(UInt32 map, UInt32 offset) { return n51_pmgr_read64(pmgr, map, offset); }
    void write64(UInt32 map, UInt32 offset, UInt64 value) { n51_pmgr_write64(pmgr, map, offset, value); }
    void initializeNativeHardware() {
        IOLog("AppleS5L8960XPMGR: retention configured, entering native hardware initialization\n");
        pmgr->initializeNativeHardware();
        IOLog("AppleS5L8960XPMGR: native hardware initialized, configuring CPU bank\n");
    }
    void enableNativeTVM(UInt32 rail, bool enabled, bool sync) { pmgr->enableNativeTVM(rail, enabled, sync); }
};

void requireCPU(UInt32 domain)
{
    if (domain != NATIVE_PMGR_CPU_DOMAIN)
        panic("AppleS5L8960XPMGR: unsupported performance domain %u", domain);
}
}

void AppleS5L8960XPMGR::initRegisterMappings()
{
    Backend b {this};
    hardware.mapRegisters(b);
}

void AppleS5L8960XPMGR::initRegisterOffsets()
{
    Backend b {this};
    hardware.mapOffsets(b);
}

void AppleS5L8960XPMGR::initDriver(IOService *provider)
{
    ApplePMGR::initDriver(provider);
    hardware.voltageTransitions = n51_pmgr_feature(this, NATIVE_PMGR_VOLTAGE_FEATURE) != 0;
    hardware.pll4Frequency = n51_pmgr_clock(provider, 0);
    if (!hardware.pll4Frequency) panic("AppleS5L8960XPMGR: PLL4 frequency is zero");
    IOLog("AppleS5L8960XPMGR: native base initialized, PLL4=%llu voltage transitions=%u\n",
          hardware.pll4Frequency, hardware.voltageTransitions);
}

void AppleS5L8960XPMGR::initHardware()
{
    IOLog("AppleS5L8960XPMGR: hardware initialization entered\n");
    Backend b {this};
    hardware.initializeHardware(b);
    IOLog("AppleS5L8960XPMGR: hardware initialization completed\n");
}

UInt32 AppleS5L8960XPMGR::getISPRefClockFrequency(UInt32 index, UInt32 source, UInt32 divider)
{
    if (index > 2 || source > 3) panic("AppleS5L8960XPMGR: invalid ISP clock %u/%u", index, source);
    return hardware.referenceClock(source, divider);
}

void AppleS5L8960XPMGR::enablePowerGating(bool enabled)
{
    Backend b {this};
    hardware.enablePowerGating(enabled, b);
}

void AppleS5L8960XPMGR::enableCPUVoltageManagement(bool enabled)
{
    Backend b {this};
    hardware.enableVoltageManagement(enabled, b);
}

#if NATIVE_PMGR_TVM_INDEX
void AppleS5L8960XPMGR::enableTVM(UInt32 rail, bool enabled, bool synchronize, UInt32)
#else
void AppleS5L8960XPMGR::enableTVM(UInt32 rail, bool enabled, bool synchronize)
#endif
{
    Backend b {this};
    hardware.enableTVM(rail, enabled, synchronize, b);
}

void AppleS5L8960XPMGR::setPerfState(UInt32 domain, UInt32 state, bool synchronize)
{
    requireCPU(domain);
    Backend b {this};
    hardware.setPerfState(state, synchronize, b);
}

bool AppleS5L8960XPMGR::perfStateChangePending(UInt32 domain)
{
    requireCPU(domain);
    return (n51_pmgr_read64(this, NATIVE_PMGR_CPU_MAP, 0x20) & 0x80000000ULL) != 0;
}

UInt32 AppleS5L8960XPMGR::getPerfStateTableIndex(UInt32 domain, UInt32 state)
{
    requireCPU(domain);
    return hardware.perfStateTableIndex(state);
}

UInt64 AppleS5L8960XPMGR::estimatePower(UInt64 value, float coefficient, float voltage)
{
    return hardware.estimatePower(value, coefficient, voltage);
}

void AppleS5L8960XPMGR::waitCPUPerfStateChange()
{
    Backend b {this};
    hardware.waitCPUPerfStateChange(b);
}
