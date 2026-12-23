#include "AppleVXE380.h"
#include "NativeProviders.h"
#include <libkern/libkern.h>
#include <pexpert/pexpert.h>

// 16H88 0xfffffff0086e47cc. Preserve the donor's branch destinations and writes.
bool AppleVXE380Driver::start(IOService *provider) {
    bool result = false;
    UInt32 flags = 0;
    UInt32 throughputOverride = 0;
    OSDictionary *matching;
    VXE380DeviceInfo *info;
    UInt32 type;
    if (!IOService::start(provider)) {
        printf("VXE380D ERROR: cannot start the super\n");
        goto done;
    }
    PE_parse_boot_argn("VXEflags", &flags, sizeof(flags));
    state.debugFlags = 0x200000;
    state.reserved244 = 0;
    if (flags & 1) {
        state.debugFlags = 0x40000;
        printf("VXE::start - boot-args override - boot_flags = 0x%x - VXE_BOOT_FLAGS_VERBOSE_START\n", flags);
    }
    if (flags & 2) {
        state.debugFlags = 0x80000;
        printf("VXE::start - boot-args override - boot_flags = 0x%x - VXE_BOOT_FLAGS_VERBOSE_POWER\n", flags);
    }
    if (flags & 4) {
        printf("VXE::start - boot-args override - boot_flags = 0x%x - VXE_BOOT_FLAGS_H6_ENABLE_TOPAZHP_LIMITED_THROUGHPUT\n", flags);
        throughputOverride = 1;
    }
    if (flags & 8) {
        printf("VXE::start - boot-args override - boot_flags = 0x%x - VXE_BOOT_FLAGS_H6_DISABLE_TOPAZHP_LIMITED_THROUGHPUT\n", flags);
        throughputOverride = 2;
    }
    if (state.debugFlags & 0x40000) {
        printf("+ VXE380: start (provider %p)\n", provider);
        printf("+ VXE380: compiled on %s %s\n", "Aug 20 2022", "00:45:56");
    }
    state.provider = provider;
    state.workLoop = IOWorkLoop::workLoop();
    if (!state.workLoop) {
        printf("VXE380D ERROR: cannot create new workloop\n");
        goto done;
    }
    state.commandGate = IOCommandGate::commandGate(this, commandGateAction);
    if (!state.commandGate) {
        printf("VXE380D ERROR: cannot create new command gate\n");
        goto done;
    }
    state.workLoop->addEventSource(state.commandGate);
    state.powerProvider = OSDynamicCast(AppleARMIODevice, provider);
    if (!state.powerProvider) {
        printf("VXE380D ERROR: cannot cast mPowerProvider\n");
        goto done;
    }
    state.powerProvider->retain();
    state.registerMap = provider->mapDeviceMemoryWithIndex(0, 0);
    if (!state.registerMap) {
        printf("VXE380D ERROR: cannot retrieve registers memory object\n");
        result = true; // The donor's LABEL_27 returns true on this path.
        goto done;
    }
    state.registers = reinterpret_cast<volatile UInt32 *>(state.registerMap->getVirtualAddress());
    if (!state.registers) {
        printf("VXE380D ERROR: cannot map registers memory object\n");
        goto done;
    }
    if (state.debugFlags & 0x40000)
        printf("+ VXE380: m_RegisterMemoryMap[%p]: v addr = %p ph adr = %p\n",
               state.registerMap, state.registers,
               reinterpret_cast<void *>(state.registerMap->getPhysicalAddress()));
    state.firmwareOffsets[0] = 0;
    state.firmwareOffsets[1] = 0x1000;
    state.firmwareOffsets[2] = 0x2000;
    state.firmwareOffsets[3] = 0x3000;
    if (createInterruptSource()) {
        printf("VXE380D ERROR: createFilterInterruptEventSource failed\n");
        goto done;
    }
    if (createTimerSource()) {
        printf("VXE380D ERROR: cannot create timer event source\n");
        goto done;
    }
    matching = nameMatching("IOCoreSurfaceRoot", nullptr);
    if (!matching) {
        printf("VXE380D ERROR: cannot nameMatching the core surface root\n");
        goto done;
    }
    state.surfaceRoot = static_cast<IOSurfaceRoot *>(waitForMatchingService(matching, ~UInt64(0)));
    matching->release();
    if (!state.surfaceRoot) {
        printf("VXE380D ERROR: cannot get the core surface root\n");
        goto done;
    }
    state.lock = IOLockAlloc();
    info = new VXE380DeviceInfo;
    info->deviceType = 240;
    info->deviceTypeOverride = 240;
    state.deviceInfo = info;
    if (!info) {
        printf("VXE380D ERROR: H264VideoEncoderHWDeviceInfo new failed\n");
        goto done;
    }
    info->registers = state.registers;
    state.mmu = new VXE380MMUManager;
    if (!state.mmu) {
        printf("VXE380D ERROR: m_MMUManager new failed\n");
        goto done;
    }
    state.powerProvider->powerGate(true, 0);
    state.powerProvider->clockGate(true, &state.clockRate, 0);
    info->getDeviceType(true, true);
    if (!state.mmu->initialize(state.registers)) {
        printf("VXE380D ERROR: m_MMUManager->initialize failed\n");
        goto done;
    }
    state.powerProvider->clockGate(false, &state.clockRate, 0);
    state.powerProvider->powerGate(false, 0);
    state.clients = 0;
    state.started = 1;
    state.reserved320 = 0;
    state.automaticPower = true;
    state.reserved250[0] = 0;
    state.clocked = false;
    state.schedulingFlags[0] = 0;
    state.schedulingFlags[1] = 1;
    state.pending = 0;
    type = info->getDeviceType(state.powered, false);
    if (type == 244 || type == 245) setProperty("H264EncoderCanDo1080p60", false);
    else if (type == 246) setProperty("H264EncoderCanDo1080p60", true);
    state.supportsH4 = (info->getDeviceType(state.powered, state.clocked) & ~1U) == 244;
    state.supportsH5 = info->getDeviceType(state.powered, state.clocked) == 245;
    state.schedulingLimit = 0xffff;
    state.limitedThroughput = info->getDeviceType(state.powered, state.clocked) == 246 && throughputOverride != 2;
    powerOffHardware(0);
    initializePowerManagement(provider);
    changePowerStateTo(0);
    registerService(0);
    result = true;
done:
    if (state.debugFlags & 0x40000) printf("+ VXE380: start done. return = %s\n", result ? "true" : "false");
    return result;
}

// 16H88 0xfffffff0086e5050
void AppleVXE380Driver::stop(IOService *provider) {
    if (state.lock) IOLockFree(state.lock);
    PMstop();
    if (state.mmu) {
        state.mmu->release();
        // Its donor destructor is an inert return; 17H35 exports unsized delete only.
        if (state.mmu) ::operator delete(state.mmu);
    }
    if (state.powerProvider) { state.powerProvider->release(); state.powerProvider = nullptr; }
    if (state.surfaceRoot) { state.surfaceRoot->release(); state.surfaceRoot = nullptr; }
    if (state.registerMap) { state.registerMap->release(); state.registerMap = nullptr; }
    releaseTimerSource();
    releaseInterruptSource();
    if (state.commandGate) {
        if (state.workLoop) state.workLoop->removeEventSource(state.commandGate);
        state.commandGate->release();
        state.commandGate = nullptr;
    }
    if (state.workLoop) { state.workLoop->release(); state.workLoop = nullptr; }
    IOService::stop(provider);
}

// 16H88 0xfffffff0086e4d2c
IOReturn AppleVXE380Driver::createInterruptSource() {
    if (state.interrupt) {
        printf("VXE380D ERROR: event source already created. quit\n");
        return kIOReturnError;
    }
    if (!state.provider) {
        printf("VXE380D ERROR: no provider registered yet. quit\n");
        return kIOReturnError;
    }
    if (!state.workLoop) {
        printf("VXE380D ERROR: work loop not created. quit\n");
        return kIOReturnError;
    }
    state.interrupt = IOFilterInterruptEventSource::filterInterruptEventSource(
        this, interruptAction, interruptFilter, state.provider, 0);
    if (!state.interrupt) {
        printf("VXE380D ERROR: filterInterruptEventSource failed\n");
        return kIOReturnError;
    }
    if (state.workLoop->addEventSource(state.interrupt)) {
        printf("VXE380D ERROR: addEventSource failed\n");
        return kIOReturnError;
    }
    return kIOReturnSuccess;
}

// 16H88 0xfffffff0086e4e34
IOReturn AppleVXE380Driver::createTimerSource() {
    if (state.timer) {
        printf("VXE380D ERROR: event source already created. quit\n");
        return kIOReturnError;
    }
    if (!state.provider) {
        printf("VXE380D ERROR: no provider registered yet. quit\n");
        return kIOReturnError;
    }
    if (!state.workLoop) {
        printf("VXE380D ERROR: work loop not created. quit\n");
        return kIOReturnError;
    }
    state.timer = IOTimerEventSource::timerEventSource(this, timerAction);
    if (!state.timer) {
        printf("VXE380D ERROR: Could not get the timer source. quit\n");
        return kIOReturnError;
    }
    IOReturn result = state.workLoop->addEventSource(state.timer);
    if (result) printf("VXE380D ERROR: Could not add the timer source\n");
    return result;
}

// 16H88 0xfffffff0086e5160 / 0xfffffff0086e51b8
void AppleVXE380Driver::releaseTimerSource() {
    if (!state.timer) { printf("VXE380D ERROR: interrupt even source already null\n"); return; }
    state.workLoop->removeEventSource(state.timer);
    state.timer->release();
    state.timer = nullptr;
}
void AppleVXE380Driver::releaseInterruptSource() {
    if (!state.interrupt) { printf("VXE380D ERROR: m_H264FilterInterruptEventSource NULL\n"); return; }
    state.workLoop->removeEventSource(state.interrupt);
    state.interrupt->release();
    state.interrupt = nullptr;
}
