/* Reconstructed from Apple Inc., AppleMobileADBE0, N51/16H88. */
#include "PanelConnection.h"
#include "NativeDisplayAsync.h"

OSDefineMetaClassAndStructors(N51PanelConnection,OSObject)

IOReturn N51PanelConnection::create(IOService *provider,IOCommandGate *gate,N51PanelConnection *&output)
{
    auto *connection=new N51PanelConnection;
    if (!connection) return kIOReturnNoMemory;
    if (!connection->init()) { connection->release();return kIOReturnNoMemory; }
    connection->provider=provider;provider->retain();
    connection->gate=gate;gate->retain();
    connection->loop=gate->getWorkLoop();connection->loop->retain();
    OSObject *scheduler=n51_display_async_create(search);
    if (!scheduler) { connection->release();return kIOReturnNoMemory; }
    connection->retain(); // IOAsynchronousScheduler owns its queue, not its raw arguments.
    IOReturn result=n51_display_async_start(scheduler,nullptr,connection,nullptr,nullptr,nullptr);
    scheduler->release(); // A successfully queued entry holds the native scheduler alive.
    if (result) { connection->release();connection->release();return result; }
    output=connection;
    return kIOReturnSuccess;
}

void N51PanelConnection::search(void *context,void *,void *,void *)
{
    auto *connection=static_cast<N51PanelConnection *>(context);
    AppleARMFunction *found=n51_display_function_with_provider(connection->provider,"function-lcd_enable");
    if (found) {
        IOReturn result=connection->gate->runAction(publish,connection,found);
        if (result) found->release();
    } else IOLog("N51 display: function-lcd_enable not found\n");
    connection->release();
}

IOReturn N51PanelConnection::publish(OSObject *,void *context,void *found,void *,void *)
{
    auto *connection=static_cast<N51PanelConnection *>(context);
    if (!connection->acceptingFunction) return kIOReturnAborted;
    connection->function=static_cast<AppleARMFunction *>(found);
    return kIOReturnSuccess;
}

IOReturn N51PanelConnection::power(bool enabled,N51Display::PanelCompletion *completion,UInt64 *deadline)
{
    if (!function) return kIOReturnNotReady;
    return function->callFunction(reinterpret_cast<void *>(static_cast<uintptr_t>(enabled)),completion,deadline);
}

void N51PanelConnection::disconnect()
{
    acceptingFunction=false;
    if (function) { function->release();function=nullptr; }
}

void N51PanelConnection::free()
{
    if (function) function->release();
    if (gate) gate->release();
    if (loop) loop->release();
    if (provider) provider->release();
    OSObject::free();
}
