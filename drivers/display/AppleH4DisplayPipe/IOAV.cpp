/* Native IOAV interface handling with explicit source ownership.
 * The native initializer discards notification handles and borrows a
 * provider that native free() releases. Keep both lifetimes in the adapter.
 */
#include "IOAV.h"
#include "NativeDisplayAsync.h"
#include <IOKit/IOWorkLoop.h>
#include <libkern/c++/OSString.h>

OSDefineMetaClassAndStructors(N51DisplayIOAV,N51NativeIOAV)

IOReturn N51DisplayIOAV::setFrameFrequency(UInt32 frequency)
{
    if (frequency==frameFrequency) return kIOReturnSuccess;
    const IOReturn result=n51_controller_ioav_frequency(this,frequency);
    if (!result) frameFrequency=frequency;
    return result;
}

OSObject *N51DisplayIOAV::create(IOService *provider)
{
    auto *handler=new N51DisplayIOAV;
    if (handler && !handler->initialize(provider)) { handler->release();return nullptr; }
    return handler;
}

bool N51DisplayIOAV::initialize(IOService *provider)
{
    using namespace N51IOAVABI;
    clear(this);
    if (!OSObject::init() || !provider) return false;
    provider->retain();
    write(this,N51IOAVABI::provider,provider);
    write<UInt32>(this,mode,1);
    auto *command=IOCommandGate::commandGate(this);
    write(this,gate,command);
    if (!command) return false;
    auto *workloop=IOWorkLoop::workLoop();
    write(this,loop,workloop);
    if (!workloop || workloop->addEventSource(command)!=kIOReturnSuccess) return false;
    auto *queue=n51_display_async_create(dispatch);
    write(this,serializer,queue);
    if (!queue) return false;
    auto *name=OSDynamicCast(OSString,provider->getProperty("video-tx"));
    auto *matching=IOService::serviceMatching("IOAVVideoInterface");
    if (!matching) return false;
    if (name && !IOService::nameMatching(name,matching)) { matching->release();return false; }
    notifications[0]=IOService::addMatchingNotification(gIOFirstMatchNotification,matching,
        notification,this,nullptr);
    notifications[1]=IOService::addMatchingNotification(gIOTerminatedNotification,matching,
        notification,this,reinterpret_cast<void *>(uintptr_t(1)));
    matching->release();
    return true; // Preserve native startup when registration returns no notifier.
}

bool N51DisplayIOAV::notification(void *context,void *kind,IOService *interface,IONotifier *)
{
    auto *handler=static_cast<N51DisplayIOAV *>(context);
    // The matching dictionary selects IOAVVideoInterface; mode 1 is the
    // native internal-display mode. The scheduler borrows all arguments.
    if (N51IOAVABI::interfaceMode(interface)!=1) return true;
    handler->retain();interface->retain();
    auto *scheduler=N51IOAVABI::read<OSObject *>(handler,N51IOAVABI::serializer);
    const IOReturn result=n51_display_async_start(scheduler,nullptr,handler,kind,interface,nullptr);
    if (result) { interface->release();handler->release(); }
    return true;
}

void N51DisplayIOAV::dispatch(void *context,void *kind,void *object,void *)
{
    auto *handler=static_cast<N51DisplayIOAV *>(context);
    auto *interface=static_cast<IOService *>(object);
    auto *command=N51IOAVABI::read<IOCommandGate *>(handler,N51IOAVABI::gate);
    (void)command->runAction(dispatchGated,kind,interface);
    interface->release();handler->release();
}

IOReturn N51DisplayIOAV::dispatchGated(OSObject *owner,void *kind,void *object,void *,void *)
{
    auto *handler=static_cast<N51DisplayIOAV *>(owner);
    if (!handler->stopped) {
        auto *interface=static_cast<IOService *>(object);
        if (!kind) handler->interfaceMatched(interface);
        else handler->interfaceTerminated(interface);
    }
    return kIOReturnSuccess;
}

void N51DisplayIOAV::removeNotifications()
{
    // Matching notifier remove() waits for invocations and releases its
    // caller/global references. It must precede native callback-state free.
    for (auto *&entry:notifications) {
        auto *notifier=entry;entry=nullptr;
        if (notifier) notifier->remove();
    }
}

IOReturn N51DisplayIOAV::stopGated(OSObject *owner,void *,void *,void *,void *)
{
    auto *handler=static_cast<N51DisplayIOAV *>(owner);
    if (handler->stopped) return kIOReturnSuccess;
    handler->stopped=true;
    return handler->disconnectInterface();
}

IOReturn N51DisplayIOAV::stop()
{
    removeNotifications();
    auto *command=N51IOAVABI::read<IOCommandGate *>(this,N51IOAVABI::gate);
    return command->runAction(stopGated);
}

void N51DisplayIOAV::free()
{
    removeNotifications();
    N51NativeIOAV::free();
}
