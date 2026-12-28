/* KTRW-style separate USB transport, adapted to the N51 IOKit lifecycle.
 * Native AppleARMIODevice/PMGR own clock requests. The transport owns MMIO,
 * DMA and its work loop. Kernel console writes only append to the log ring.
 */
#include <IOKit/IOService.h>
#include <IOKit/IOUserClient.h>
#include <IOKit/IOWorkLoop.h>
#include <IOKit/IOTimerEventSource.h>
#include <IOKit/IOBufferMemoryDescriptor.h>
#include <IOKit/IODeviceTreeSupport.h>
#include <IOKit/IOLib.h>
#include <libkern/c++/OSData.h>
#include <pexpert/pexpert.h>
#include <pexpert/arm/a7_debug.h>
#include "NativeUSBLayout.h"
#include "Transport.h"
#include "ShellChannel.h"

extern "C" IOReturn n51_usb_set_clock(IOService *, UInt32 state, UInt32 index);
static_assert(sizeof(IOService) == NATIVE_USB_SERVICE_SIZE, "selected native IOService layout");

class A7DebugUSBUserClient : public IOUserClient {
    OSDeclareDefaultStructors(A7DebugUSBUserClient)
    static IOReturn gated(OSObject *, void *, void *, void *, void *);
    static IOReturn receive(OSObject *, void *, IOExternalMethodArguments *);
    static IOReturn send(OSObject *, void *, IOExternalMethodArguments *);
public:
    bool start(IOService *provider) override {
        if (!IOUserClient::start(provider)) return false;
        return provider->getWorkLoop()->runAction(gated, this, reinterpret_cast<void *>(2)) == kIOReturnSuccess;
    }
    IOReturn clientClose() override {
        getProvider()->getWorkLoop()->runAction(gated, this, reinterpret_cast<void *>(3));
        terminate();
        return kIOReturnSuccess;
    }
    IOReturn externalMethod(UInt32, IOExternalMethodArguments *, IOExternalMethodDispatch *, OSObject *, void *) override;
};
OSDefineMetaClassAndStructors(A7DebugUSBUserClient, IOUserClient)

IOReturn A7DebugUSBUserClient::gated(OSObject *, void *operation, void *arguments, void *, void *)
{
    auto *args = static_cast<IOExternalMethodArguments *>(arguments);
    switch (reinterpret_cast<uintptr_t>(operation)) {
    case 0:
        args->structureOutputSize = a7_shell_receive(args->structureOutput, args->structureOutputSize);
        return kIOReturnSuccess;
    case 1:
        return a7_shell_send(args->structureInput, args->structureInputSize) ? kIOReturnSuccess : kIOReturnNoSpace;
    case 2: {
        A7ShellInfo info;
        a7_shell_info(&info);
        if (info.online) return kIOReturnExclusiveAccess;
        a7_shell_connect(true);
        return kIOReturnSuccess;
    }
    case 3: a7_shell_connect(false); return kIOReturnSuccess;
    default: return kIOReturnUnsupported;
    }
}

IOReturn A7DebugUSBUserClient::receive(OSObject *object, void *, IOExternalMethodArguments *args)
{
    auto *client = static_cast<A7DebugUSBUserClient *>(object);
    return client->getProvider()->getWorkLoop()->runAction(gated, client, nullptr, args);
}

IOReturn A7DebugUSBUserClient::send(OSObject *object, void *, IOExternalMethodArguments *args)
{
    auto *client = static_cast<A7DebugUSBUserClient *>(object);
    return client->getProvider()->getWorkLoop()->runAction(gated, client, reinterpret_cast<void *>(1), args);
}

IOReturn A7DebugUSBUserClient::externalMethod(UInt32 selector, IOExternalMethodArguments *args,
    IOExternalMethodDispatch *, OSObject *, void *)
{
    static const IOExternalMethodDispatch methods[] = {
        {receive, 0, 0, 0, kIOUCVariableStructureSize},
        {send, 0, kIOUCVariableStructureSize, 0, 0}
    };
    if (selector >= sizeof(methods) / sizeof(methods[0])) return kIOReturnUnsupported;
    if (args->structureInputSize > A7_SHELL_CHUNK || args->structureOutputSize > A7_SHELL_CHUNK)
        return kIOReturnBadArgument;
    return IOUserClient::externalMethod(selector, args, const_cast<IOExternalMethodDispatch *>(&methods[selector]), this);
}

class A7DebugUSB : public IOService {
    OSDeclareDefaultStructors(A7DebugUSB)
    IOService *device = nullptr;
    IOWorkLoop *loop = nullptr;
    IOTimerEventSource *timer = nullptr;
    IOBufferMemoryDescriptor *dma = nullptr;
    IOMemoryDescriptor *descriptors[4] = {};
    IOMemoryMap *maps[4] = {};
    UInt32 clocks = 0;
    bool prepared = false, opened = false, peripheralOnly = false, peripheralPowered = false;
    UInt32 lastError = 0;
    UInt32 hostCurrentLimit = 0;
    UInt32 panicTestPolls = 0;
    UInt32 idlePolls = 0;
    UInt32 consoleTick = 0;
    static void poll(OSObject *, IOTimerEventSource *);
    static void panicPoll();
    void setPeripheralPower(bool);
    bool mapRegister(unsigned, const char *, unsigned, IOPhysicalLength);
    void releaseResources();
public:
    bool start(IOService *) override;
    void stop(IOService *) override;
    IOWorkLoop *getWorkLoop() const override { return loop; }
    IOReturn newUserClient(task_t, void *, UInt32, IOUserClient **) override;
};
OSDefineMetaClassAndStructors(A7DebugUSB, IOService)

void A7DebugUSB::setPeripheralPower(bool enabled)
{
    using Control = void (*)(IOService *, bool);
    auto slots = *reinterpret_cast<Control **>(device);
    if (enabled) {
        slots[NATIVE_USB_NUB_CLOCK_SLOT](device, true);
        slots[NATIVE_USB_NUB_POWER_SLOT](device, true);
        IOSleep(100);
    } else {
        slots[NATIVE_USB_NUB_POWER_SLOT](device, false);
        slots[NATIVE_USB_NUB_CLOCK_SLOT](device, false);
    }
    peripheralPowered = enabled;
}

IOReturn A7DebugUSB::newUserClient(task_t task, void *security, UInt32 type, IOUserClient **handler)
{
    if (type != A7_SHELL_CLIENT_TYPE) return kIOReturnUnsupported;
    const IOReturn privilege = IOUserClient::clientHasPrivilege(task, kIOClientPrivilegeAdministrator);
    if (privilege != kIOReturnSuccess) return privilege;
    auto *client = new A7DebugUSBUserClient;
    if (!client) return kIOReturnNoMemory;
    if (!client->initWithTask(task, security, type) || !client->attach(this)) {
        client->release(); return kIOReturnError;
    }
    if (!client->start(this)) {
        client->detach(this); client->release(); return kIOReturnExclusiveAccess;
    }
    *handler = client;
    return kIOReturnSuccess;
}

bool A7DebugUSB::mapRegister(unsigned slot, const char *path, unsigned index, IOPhysicalLength required)
{
    IORegistryEntry *entry = IORegistryEntry::fromPath(path, gIODTPlane);
    if (!entry) {
        IOLog("A7DebugUSB: missing device-tree entry %s\n", path);
        return false;
    }
    // The cells describe a child address in its parent's bus. Passing the
    // child itself skips that bus's ranges translation (XNU IODT contract).
    IORegistryEntry *parent = entry->copyParentEntry(gIODTPlane);
    OSData *reg = OSDynamicCast(OSData, entry->getProperty("reg"));
    IOPhysicalAddress address = 0;
    IOPhysicalLength length = 0;
    bool valid = parent && reg && reg->getLength() >= (index + 1) * 16 &&
        IODTResolveAddressCell(parent, (UInt32 *)reg->getBytesNoCopy() + 4 * index, &address, &length) &&
        length >= required;
    if (parent) parent->release();
    entry->release();
    if (!valid) {
        IOLog("A7DebugUSB: invalid %s reg[%u], physical=0x%llx length=0x%llx need=0x%llx\n",
              path, index, (UInt64)address, (UInt64)length, (UInt64)required);
        return false;
    }
    descriptors[slot] = IOMemoryDescriptor::withAddressRange(address, required,
        kIODirectionInOut | kIOMemoryMapperNone, TASK_NULL);
    if (!descriptors[slot]) {
        IOLog("A7DebugUSB: descriptor failed for %s at 0x%llx\n", path, (UInt64)address);
        return false;
    }
    maps[slot] = descriptors[slot]->map(kIOMapInhibitCache);
    bool mapped = maps[slot] && maps[slot]->getLength() >= required;
    IOLog("A7DebugUSB: %s reg[%u] physical=0x%llx mapped=%u\n", path, index, (UInt64)address, mapped);
    return mapped;
}

bool A7DebugUSB::start(IOService *provider)
{
    unsigned enabled = 0;
    PE_parse_boot_argn("a7.usb", &enabled, sizeof(enabled));
    if (!enabled || !IOService::start(provider)) return false;
    device = provider;
    peripheralOnly = getProperty("A7DebugUSBPeripheralOnly") != nullptr;
    setProperty("A7USBHostCurrentLimit", (UInt64)0, 32);
    const char *phase = "provider and clock-gates";
    IOLog("A7DebugUSB: starting independent transport\n");
    opened = provider->open(this);
    OSData *gates = OSDynamicCast(OSData, provider->getProperty("clock-gates"));
    if (!opened) goto failed;
    // The index is resolved by the native provider against its clock-gates.
    // Retain every complex clock for this exclusive debug-controller owner.
    phase = "native clock requests";
    if (peripheralOnly) {
        setPeripheralPower(true);
    } else {
        if (!gates || !gates->getLength() || gates->getLength() % 4) goto failed;
        for (UInt32 count = gates->getLength() / 4; clocks < count; ++clocks) {
            if (n51_usb_set_clock(provider, 1, clocks) != kIOReturnSuccess) goto failed;
        }
    }
    IOLog("A7DebugUSB: acquired %u native clock requests\n", clocks);
    phase = "device-tree MMIO mappings";
    if (!mapRegister(0, "/arm-io/usb-complex/usb-device", 0, 0x1000) ||
        !mapRegister(1, "/arm-io/otgphyctrl", 0, 0x20)) goto failed;
    if (!peripheralOnly && (!mapRegister(2, "/arm-io/usb-complex", 0, 0x80) ||
        !mapRegister(3, "/arm-io/pmgr", 0, 0x2018c))) goto failed;
    phase = "DMA allocation";
    dma = IOBufferMemoryDescriptor::inTaskWithPhysicalMask(kernel_task,
        kIODirectionInOut | kIOMemoryPhysicallyContiguous | kIOMemoryMapperNone,
        16384, 0xffffffffffffc000ULL);
    if (!dma || dma->prepare() != kIOReturnSuccess) goto failed;
    prepared = true;
    {
        phase = "DMA physical range";
        IOByteCount length = 0;
        UInt64 physical = dma->getPhysicalSegment(0, &length, kIOMemoryMapperNone);
        if (length < 16384 || (physical & 16383) || (physical & 0xffffffffULL) > 0xffffc000ULL)
            goto failed;
        phase = "PHY properties";
        IORegistryEntry *phy = IORegistryEntry::fromPath("/arm-io/otgphyctrl", gIODTPlane);
        if (!phy) goto failed;
        UInt32 config[2] = {};
        bool valid = true;
        const char *keys[] = {"cfg0-device", "cfg1-device"};
        for (unsigned i = 0; i < 2; ++i) {
            OSData *property = OSDynamicCast(OSData, phy->getProperty(keys[i]));
            if (!property || property->getLength() != sizeof(UInt32)) valid = false;
            else memcpy(&config[i], property->getBytesNoCopy(), sizeof(UInt32));
        }
        phy->release();
        if (!valid) goto failed;
        A7USBResources resources = {maps[0]->getVirtualAddress(), maps[1]->getVirtualAddress(),
            peripheralOnly ? 0 : maps[2]->getVirtualAddress(),
            peripheralOnly ? 0 : maps[3]->getVirtualAddress() + 0x20000,
            (unsigned char *)dma->getBytesNoCopy(), physical, {config[0], config[1]}};
        phase = "work loop";
        loop = IOWorkLoop::workLoop();
        timer = IOTimerEventSource::timerEventSource(this, poll);
        if (!loop || !timer || loop->addEventSource(timer) != kIOReturnSuccess) goto failed;
        phase = "controller initialization";
        if (!a7_usb_transport_start(&resources)) {
            IOLog("A7DebugUSB: controller initialization status 0x%x\n", a7_usb_transport_poll());
            goto failed;
        }
    }
    a7_debug_transport_failure(0);
    IOLog("A7DebugUSB: independent kext ready, USB 05ac:4142\n");
    phase = "poll timer";
    if (timer->setTimeoutUS(250) != kIOReturnSuccess) goto failed;
    {
        unsigned panicUSB = 1, panicTest = 0;
        PE_parse_boot_argn("a7.usb-panic", &panicUSB, sizeof(panicUSB));
        PE_parse_boot_argn("a7.usb-panic-test", &panicTest, sizeof(panicTest));
        if (panicUSB) a7_debug_set_panic_transport(panicPoll);
        if (panicUSB && panicTest) {
            panicTestPolls = 1000;
            IOLog("A7DebugUSB: panic self-test armed; waiting for host panic-info query\n");
        }
    }
    registerService();
    return true;
failed:
    IOLog("A7DebugUSB: transport start failed at %s\n", phase);
    releaseResources();
    IOService::stop(provider);
    return false;
}

void A7DebugUSB::panicPoll()
{
    /* The debugger owns execution; do not acquire the console or IOKit locks. */
    (void)a7_usb_transport_poll();
}

void A7DebugUSB::poll(OSObject *owner, IOTimerEventSource *source)
{
    // Keep short gaps responsive, then back off after a second without traffic.
    constexpr UInt32 shortIdle = 16;
    constexpr UInt32 longIdle = shortIdle + 200;
    A7DebugUSB *self = static_cast<A7DebugUSB *>(owner);
    bool sync = self->idlePolls >= shortIdle || ++self->consoleTick == 20;
    if (sync) {
        self->consoleTick = 0;
        a7_usb_console_update();
    }
    bool active = false;
    UInt32 error = a7_usb_transport_poll_active(&active);
    if (!a7_usb_is_configured() || active || self->panicTestPolls)
        self->idlePolls = 0;
    else if (self->idlePolls < longIdle)
        ++self->idlePolls;
    if (sync) {
        UInt32 current = a7_usb_host_current_limit();
        if (current != self->hostCurrentLimit) {
            self->hostCurrentLimit = current;
            self->setProperty("A7USBHostCurrentLimit", (UInt64)current, 32);
        }
    }
    if (error != self->lastError) {
        self->lastError = error;
        a7_debug_transport_failure(error);
        IOLog("A7DebugUSB: transport status 0x%x\n", error);
    }
    if (self->panicTestPolls && a7_usb_panic_host_connected() && !--self->panicTestPolls)
        panic("A7 USB panic transport self-test");
    source->setTimeoutUS(self->idlePolls >= longIdle ? 20000 :
                         self->idlePolls >= shortIdle ? 5000 : 250);
}

void A7DebugUSB::releaseResources()
{
    hostCurrentLimit = 0;
    setProperty("A7USBHostCurrentLimit", (UInt64)0, 32);
    a7_debug_set_panic_transport(nullptr);
    if (timer) {
        timer->cancelTimeout();
        if (loop && timer->getWorkLoop() == loop) loop->removeEventSource(timer);
        timer->release(); timer = nullptr;
    }
    bool stopped = a7_usb_transport_stop();
    if (dma && stopped) {
        if (prepared) dma->complete();
        dma->release(); dma = nullptr; prepared = false;
    }
    // An unacknowledged controller stop must not leave DMA targeting freed RAM.
    if (!stopped) IOLog("A7DebugUSB: DMA retained because controller stop was not acknowledged\n");
    for (unsigned i = 0; i < 4; ++i) {
        if (maps[i]) { maps[i]->release(); maps[i] = nullptr; }
        if (descriptors[i]) { descriptors[i]->release(); descriptors[i] = nullptr; }
    }
    if (peripheralPowered) setPeripheralPower(false);
    while (clocks) n51_usb_set_clock(device, 0, --clocks);
    if (opened) { device->close(this); opened = false; }
    if (loop) { loop->release(); loop = nullptr; }
}

void A7DebugUSB::stop(IOService *provider)
{
    releaseResources();
    IOService::stop(provider);
}
