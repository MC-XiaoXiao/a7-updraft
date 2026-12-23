#include "Pipeline.h"
#include "Frames.h"
#include <IOKit/IOService.h>

IOReturn N51DisplayPipeline::attach(IOService *provider,IOWorkLoop *workloop,OSObject *target,
    const N51DisplayInterrupts::Callbacks &callbacks)
{
    if (!provider || !workloop || !target || !callbacks.event) return kIOReturnBadArgument;
    if (busy || attached || loop || mapping || pageTables || interrupts || frameRuntime || !workloop->inGate())
        return kIOReturnNotReady;
    busy=true;loop=workloop;loop->retain();client=target;client->retain();
    auto fail=[&](IOReturn result) { clearAfterHalt();return result; };
    mapping=provider->mapDeviceMemoryWithIndex(0,kIOMapInhibitCache);
    if (!mapping) return fail(kIOReturnNoResources);
    if (mapping->getLength()<0x6000 || !mapping->getVirtualAddress()) return fail(kIOReturnBadArgument);
    pageTables=new N51DisplayMmuMemory;
    if (!pageTables) return fail(kIOReturnNoMemory);
    if (!pageTables->init()) return fail(kIOReturnNoResources);
    interrupts=new N51DisplayInterrupts;
    if (!interrupts) return fail(kIOReturnNoMemory);
    if (!interrupts->init()) return fail(kIOReturnNoResources);
    if (!interrupts->attach(provider,loop,mapping,client,callbacks)) return fail(kIOReturnNoResources);
    frameRuntime=new N51DisplayFrames;
    if (!frameRuntime) return fail(kIOReturnNoMemory);
    if (!frameRuntime->initWithComponents(pageTables,interrupts,loop,mapping)) return fail(kIOReturnNoResources);
    attached=true;busy=false;return kIOReturnSuccess;
}

void N51DisplayPipeline::clearAfterHalt()
{
    // All member pointers are unpublished before their release callbacks.
    // Keep the workloop/client holds through child teardown and MMIO unmap.
    attached=false;
    if (interrupts) interrupts->detach();
    N51DisplayFrames *oldFrames=frameRuntime;frameRuntime=nullptr;
    if (oldFrames) oldFrames->release();
    N51DisplayInterrupts *oldEvents=interrupts;interrupts=nullptr;
    if (oldEvents) oldEvents->release();
    N51DisplayMmuMemory *oldMemory=pageTables;pageTables=nullptr;
    if (oldMemory) oldMemory->release();
    IOMemoryMap *oldMap=mapping;mapping=nullptr;
    if (oldMap) oldMap->release();
    IOWorkLoop *oldLoop=loop;loop=nullptr;
    OSObject *oldClient=client;client=nullptr;
    busy=false;
    // Releasing client can destroy its embedded pipeline. Only local values
    // are used afterwards; the loop remains alive throughout that callback.
    if (oldClient) oldClient->release();
    if (oldLoop) oldLoop->release();
}

IOReturn N51DisplayPipeline::detachAfterHalt()
{
    if (busy) return kIOReturnNotReady;
    if (!loop) return kIOReturnSuccess;
    if (!loop->inGate()) return kIOReturnNotReady;
    busy=true;clearAfterHalt();return kIOReturnSuccess;
}
