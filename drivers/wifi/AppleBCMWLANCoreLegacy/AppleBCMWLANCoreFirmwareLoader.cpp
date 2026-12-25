// Apple Inc. N51 / 16H88 ownership and attach order, rebuilt for the iOS 13 IOService ABI.
#include "AppleBCMWLANCoreFirmwareLoader.h"

OSDefineMetaClassAndStructors(AppleBCMWLANCoreFirmwareLoader, IOService)

// Original assembly callers use these addresses for this same rebuilt class.
// Keep one MetaClass and one instance table, including the native Dispatch slot.
__asm__(
    ".globl _wl_firmware_metaclass\n"
    ".set _wl_firmware_metaclass, __ZN30AppleBCMWLANCoreFirmwareLoader10gMetaClassE\n"
    ".globl _wl_firmware_vtable\n"
    ".set _wl_firmware_vtable, __ZTV30AppleBCMWLANCoreFirmwareLoader\n");

AppleBCMWLANCoreFirmwareLoader *AppleBCMWLANCoreFirmwareLoader::create(IOService *provider)
{
    auto *service = new AppleBCMWLANCoreFirmwareLoader;
    if (service && !service->initializeCore167(provider)) {
        service->release();
        return nullptr;
    }
    return service;
}

void AppleBCMWLANCoreFirmwareLoader::free()
{
    detach(core);
    core->release();
    IOService::free();
}

bool AppleBCMWLANCoreFirmwareLoader::attach(IOService *provider)
{
    bool attached = IOService::attach(provider);
    if (attached) {
        IOService::publishResource("AppleBCMWLANCoreFirmwareLoader", nullptr);
        registerService(8);
    }
    return attached;
}

void AppleBCMWLANCoreFirmwareLoader::detach(IOService *provider)
{
    IOService::detach(provider);
}

bool AppleBCMWLANCoreFirmwareLoader::initializeCore167(IOService *provider)
{
    if (!IOService::init(nullptr))
        return false;
    provider->retain();
    core = provider;
    attach(provider);
    return true;
}

// Original Core call targets share the rebuilt service's implementation and metadata.
extern "C" AppleBCMWLANCoreFirmwareLoader *
wl_firmware_create(IOService *provider)
{
    return AppleBCMWLANCoreFirmwareLoader::create(provider);
}

extern "C" void
wl_firmware_free(AppleBCMWLANCoreFirmwareLoader *service)
{
    service->AppleBCMWLANCoreFirmwareLoader::free();
}

extern "C" bool
wl_firmware_attach(AppleBCMWLANCoreFirmwareLoader *service, IOService *provider)
{
    return service->AppleBCMWLANCoreFirmwareLoader::attach(provider);
}

extern "C" void
wl_firmware_detach(AppleBCMWLANCoreFirmwareLoader *service, IOService *provider)
{
    service->AppleBCMWLANCoreFirmwareLoader::detach(provider);
}

extern "C" bool
wl_firmware_init(AppleBCMWLANCoreFirmwareLoader *service, IOService *provider)
{
    return service->AppleBCMWLANCoreFirmwareLoader::initializeCore167(provider);
}
