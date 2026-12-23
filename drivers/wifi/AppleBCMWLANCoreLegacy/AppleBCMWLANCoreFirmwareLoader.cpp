// Apple Inc. N51 / 16H88 ownership and attach order, rebuilt for the iOS 13 IOService ABI.
#include "AppleBCMWLANCoreFirmwareLoader.h"

OSDefineMetaClassAndStructors(AppleBCMWLANCoreFirmwareLoader, IOService)

// Original assembly callers use these addresses for this same rebuilt class.
// Keep one MetaClass and one instance table, including the native Dispatch slot.
__asm__(
    ".globl _n51_wifi_core_data_fffffff0088e4868\n"
    ".set _n51_wifi_core_data_fffffff0088e4868, __ZN30AppleBCMWLANCoreFirmwareLoader10gMetaClassE\n"
    ".globl _n51_wifi_core_data_fffffff0074845f0\n"
    ".set _n51_wifi_core_data_fffffff0074845f0, __ZTV30AppleBCMWLANCoreFirmwareLoader\n");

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
n51_wifi_core_code_fffffff00801d344(IOService *provider)
{
    return AppleBCMWLANCoreFirmwareLoader::create(provider);
}

extern "C" void
n51_wifi_core_code_fffffff00801d3f8(AppleBCMWLANCoreFirmwareLoader *service)
{
    service->AppleBCMWLANCoreFirmwareLoader::free();
}

extern "C" bool
n51_wifi_core_code_fffffff00801d444(AppleBCMWLANCoreFirmwareLoader *service, IOService *provider)
{
    return service->AppleBCMWLANCoreFirmwareLoader::attach(provider);
}

extern "C" void
n51_wifi_core_code_fffffff00801d4a0(AppleBCMWLANCoreFirmwareLoader *service, IOService *provider)
{
    service->AppleBCMWLANCoreFirmwareLoader::detach(provider);
}

extern "C" bool
n51_wifi_core_code_fffffff00801d4b0(AppleBCMWLANCoreFirmwareLoader *service, IOService *provider)
{
    return service->AppleBCMWLANCoreFirmwareLoader::initializeCore167(provider);
}
