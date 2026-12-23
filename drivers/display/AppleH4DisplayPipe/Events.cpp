#include "Events.h"
#include <IOKit/IOLib.h>
#include <IOKit/IOService.h>
#include <libkern/OSAtomic.h>
#include <kern/clock.h>

OSDefineMetaClassAndStructors(N51DisplayInterrupts,OSObject)

struct N51InterruptBus {
    N51DisplayInterrupts &owner;
    N51H4::InterruptState *state;
    bool hard;
    UInt32 read(UInt32 offset) { return owner.registers[offset/4]; }
    void write(UInt32 offset,UInt32 value) { owner.registers[offset/4]=value;OSSynchronizeIO(); }
    UInt64 time() { return mach_absolute_time(); }
    void timestamp(UInt64) {} // InterruptState retains the exact filter sample.
    UInt32 latch(UInt32 value) { owner.pending|=value;return owner.pending; }
    UInt32 take() {
        IOInterruptState saved=IOSimpleLockLockDisableInterrupt(owner.lock);
        const UInt32 value=owner.pending;owner.pending=0;
        state->fatal=owner.filterState.fatal;
        for (unsigned i=0;i<5;++i) state->faults[i]=owner.filterState.faults[i];
        state->underflow=owner.filterState.underflow;
        IOSimpleLockUnlockEnableInterrupt(owner.lock,saved);return value;
    }
    void restore(UInt32 value) {
        IOInterruptState saved=IOSimpleLockLockDisableInterrupt(owner.lock);
        owner.pending|=value;
        IOSimpleLockUnlockEnableInterrupt(owner.lock,saved);
    }
    void fastVblank(UInt64 timestamp) {
        if (owner.callbacks.fastVblank) owner.callbacks.fastVblank(owner.client,timestamp);
    }
    bool completionReady(bool armed) {
        return owner.callbacks.completionReady ? owner.callbacks.completionReady(owner.client) : armed;
    }
    UInt32 frameSequence(UInt32 fallback) {
        return owner.callbacks.frameSequence ? owner.callbacks.frameSequence(owner.client) : fallback;
    }
    void fatal(N51H4::FatalReason,UInt32) { write(N51H4::InterruptMask,0); }
    const UInt32 *currentTable(unsigned layer,unsigned plane,unsigned index) {
        return owner.currentTables[layer][plane][index];
    }
    void copyTables(unsigned layer,unsigned plane,unsigned count) {
        N51H4::copyFaultTables(*this,layer,plane,count,owner.faultPages,64*1024);
        owner.faultLayer=layer;owner.faultPlane=plane;owner.faultTableCount=count;
    }
    bool allowSchedule() { return owner.callbacks.schedule && owner.callbacks.schedule(owner.client); }
    bool canPrepare() { return owner.callbacks.prepare && owner.callbacks.prepare(owner.client); }
    UInt64 displayCRC() { return owner.callbacks.displayCRC ? owner.callbacks.displayCRC(owner.client) : 0; }
    void counter(N51H4::Counter c,UInt32 value) {
        if (owner.callbacks.counter) owner.callbacks.counter(owner.client,c,value);
    }
    void event(N51H4::IrqEvent e,UInt64 a=0,UInt64 b=0,UInt64 c=0) {
        owner.readConfiguration(*state);
        if (state->fatal!=N51H4::FatalReason::None && e!=N51H4::IrqEvent::Fatal) return;
        if (owner.callbacks.event) owner.callbacks.event(owner.client,e,a,b,c);
        // SwapComplete/ProgramFrame callbacks may power down or change the
        // next notification count. Subsequent decisions use the current value.
        if (!hard) owner.readConfiguration(*state);
    }
    void reportUnderflow(const N51H4::UnderflowSnapshot &snapshot) {
        if (owner.callbacks.underflow) owner.callbacks.underflow(owner.client,snapshot);
    }
};

bool N51DisplayInterrupts::init()
{
    if (!OSObject::init()) return false;
    lock=IOSimpleLockAlloc();
    faultPages=static_cast<UInt32 *>(IOMalloc(64*4096));
    if (!lock || !faultPages) return false;
    bzero(faultPages,64*4096);
    return true;
}

bool N51DisplayInterrupts::attach(IOService *provider,IOWorkLoop *workloop,IOMemoryMap *map,
    OSObject *target,const Callbacks &actions)
{
    if (!lock || !faultPages || source || interruptProvider || loop || !provider || !workloop || !workloop->inGate()
        || !map || map->getLength()<0x6000 || !map->getVirtualAddress() || !target || !actions.event)
        return false;
    // IOInterruptEventSource borrows its provider. Its OSObject owner must
    // keep that provider alive through disable, removal and unregister.
    interruptProvider=provider;interruptProvider->retain();
    loop=workloop;loop->retain();mapping=map;mapping->retain();
    registers=reinterpret_cast<volatile UInt32 *>(map->getVirtualAddress());
    client=target;client->retain();callbacks=actions;
    source=IOFilterInterruptEventSource::filterInterruptEventSource(this,action,filter,provider,0);
    if (!source) { detach();return false; }
    source->disable();
    if (loop->addEventSource(source)!=kIOReturnSuccess) { detach();return false; }
    added=true;
    return true;
}

void N51DisplayInterrupts::readConfiguration(N51H4::InterruptState &state)
{
    IOInterruptState saved=IOSimpleLockLockDisableInterrupt(lock);
    state.powered=config.powered;state.controllerPower=config.controllerPower;
    state.controllerState=config.controllerState;state.specialMode=config.specialMode;
    state.panicOnUnderflow=config.panicOnUnderflow;state.fatalMasterError=config.fatalMasterError;
    state.frameNotifications=config.frameNotifications;state.completionArmed=config.completionArmed;
    state.suppressUnderflowLogs=config.suppressUnderflowLogs;state.mask=config.mask;
    state.expectedFrame=config.expectedFrame;state.nextNotificationCount=config.notificationCount;
    state.stopped=filterState.stopped;
    state.fatal=filterState.fatal;
    if (state.fatal!=N51H4::FatalReason::None) state.powered=false;
    IOSimpleLockUnlockEnableInterrupt(lock,saved);
}

IOReturn N51DisplayInterrupts::configure(const Configuration &value)
{
    if (!loop || !loop->inGate() || !source) return kIOReturnNotReady;
    IOInterruptState saved=IOSimpleLockLockDisableInterrupt(lock);
    if (filterState.fatal!=N51H4::FatalReason::None && value.powered) {
        IOSimpleLockUnlockEnableInterrupt(lock,saved);return kIOReturnNotReady;
    }
    // Power-off must first disable delivery while registers are accessible.
    if (!value.powered && !filterState.stopped) {
        IOSimpleLockUnlockEnableInterrupt(lock,saved);return kIOReturnBusy;
    }
    const bool writeMask=value.powered && !filterState.stopped && value.mask!=config.mask;
    config=value;
    filterState.powered=value.powered;filterState.specialMode=value.specialMode;
    filterState.mask=value.mask;filterState.panicOnUnderflow=value.panicOnUnderflow;
    filterState.fatalMasterError=value.fatalMasterError;
    if (writeMask) {
        registers[N51H4::InterruptMask/4]=value.mask;OSSynchronizeIO();
    }
    IOSimpleLockUnlockEnableInterrupt(lock,saved);
    return kIOReturnSuccess;
}

IOReturn N51DisplayInterrupts::updatePowerState(bool powered,bool controller,bool soft)
{
    if (!loop || !loop->inGate() || !source) return kIOReturnNotReady;
    if (!powered) {
        IOInterruptState saved=IOSimpleLockLockDisableInterrupt(lock);
        const bool running=!filterState.stopped;
        IOSimpleLockUnlockEnableInterrupt(lock,saved);
        if (running) disable();
    }
    IOInterruptState saved=IOSimpleLockLockDisableInterrupt(lock);
    if (powered && filterState.fatal!=N51H4::FatalReason::None) {
        IOSimpleLockUnlockEnableInterrupt(lock,saved);return kIOReturnNotReady;
    }
    config.powered=powered;config.controllerPower=controller;config.controllerState=soft;
    filterState.powered=powered;
    IOSimpleLockUnlockEnableInterrupt(lock,saved);
    return kIOReturnSuccess;
}

IOReturn N51DisplayInterrupts::enable()
{
    if (!loop || !loop->inGate()) return kIOReturnNotReady;
    return enable(config.mask);
}

IOReturn N51DisplayInterrupts::setInterruptMask(UInt32 mask)
{
    if (!loop || !loop->inGate() || !source) return kIOReturnNotReady;
    IOInterruptState saved=IOSimpleLockLockDisableInterrupt(lock);
    if (!config.powered || filterState.fatal!=N51H4::FatalReason::None) {
        IOSimpleLockUnlockEnableInterrupt(lock,saved);return kIOReturnNotReady;
    }
    config.mask=mask;filterState.mask=mask;
    registers[N51H4::InterruptMask/4]=mask;OSSynchronizeIO();
    IOSimpleLockUnlockEnableInterrupt(lock,saved);return kIOReturnSuccess;
}

IOReturn N51DisplayInterrupts::enable(UInt32 mask)
{
    if (!loop || !loop->inGate() || !source) return kIOReturnNotReady;
    IOInterruptState saved=IOSimpleLockLockDisableInterrupt(lock);
    if (!config.powered || filterState.fatal!=N51H4::FatalReason::None) {
        IOSimpleLockUnlockEnableInterrupt(lock,saved);return kIOReturnNotReady;
    }
    config.mask=mask;filterState.mask=mask;
    registers[N51H4::InterruptAck/4]=UINT32_MAX;
    registers[N51H4::InterruptMask/4]=config.mask;OSSynchronizeIO();
    filterState.stopped=false;
    IOSimpleLockUnlockEnableInterrupt(lock,saved);
    source->enable();return kIOReturnSuccess;
}

IOReturn N51DisplayInterrupts::frameReady(bool specialMode)
{
    if (!source || !loop || !loop->inGate()) return kIOReturnNotReady;
    IOInterruptState saved=IOSimpleLockLockDisableInterrupt(lock);
    const bool ready=config.powered && !filterState.stopped
        && filterState.fatal==N51H4::FatalReason::None && config.specialMode==specialMode;
    IOSimpleLockUnlockEnableInterrupt(lock,saved);
    return ready ? kIOReturnSuccess : kIOReturnNotReady;
}

IOReturn N51DisplayInterrupts::frameConfiguration(Configuration &value)
{
    if (!source || !loop || !loop->inGate()) return kIOReturnNotReady;
    IOInterruptState saved=IOSimpleLockLockDisableInterrupt(lock);
    const bool ready=config.powered && !filterState.stopped && filterState.fatal==N51H4::FatalReason::None;
    if (ready) value=config;
    IOSimpleLockUnlockEnableInterrupt(lock,saved);
    return ready ? kIOReturnSuccess : kIOReturnNotReady;
}

bool N51DisplayInterrupts::matchedCompletionFrame(UInt16 &value) const
{
    // gatedState belongs exclusively to action(). A hard filter never
    // writes this context, and it expires as soon as SwapComplete returns.
    if (!loop || !loop->inGate() || !gatedState.completionMatched) return false;
    value=gatedState.completedFrame;return true;
}

bool N51DisplayInterrupts::restoreReady()
{
    if (!source || !loop || !loop->inGate()) return false;
    IOInterruptState saved=IOSimpleLockLockDisableInterrupt(lock);
    // Cold startup enables IRQ delivery before restoring the H4 registers.
    const bool ready=filterState.fatal==N51H4::FatalReason::None;
    IOSimpleLockUnlockEnableInterrupt(lock,saved);return ready;
}

IOReturn N51DisplayInterrupts::setFrameNotifications(bool enabled)
{
    if (!source || !loop || !loop->inGate()) return kIOReturnNotReady;
    IOInterruptState saved=IOSimpleLockLockDisableInterrupt(lock);
    config.frameNotifications=enabled;
    IOSimpleLockUnlockEnableInterrupt(lock,saved);return kIOReturnSuccess;
}

IOReturn N51DisplayInterrupts::setExpectedFrame(UInt16 frame)
{
    if (!source || !loop || !loop->inGate()) return kIOReturnNotReady;
    IOInterruptState saved=IOSimpleLockLockDisableInterrupt(lock);
    config.expectedFrame=frame;
    IOSimpleLockUnlockEnableInterrupt(lock,saved);
    return kIOReturnSuccess;
}

void N51DisplayInterrupts::disable()
{
    if (!source || !loop || !loop->inGate()) return;
    source->disable();
    IOInterruptState saved=IOSimpleLockLockDisableInterrupt(lock);
    filterState.stopped=true;
    if (config.powered) {
        registers[N51H4::InterruptMask/4]=0;
        registers[N51H4::InterruptAck/4]=UINT32_MAX;OSSynchronizeIO();
    }
    IOSimpleLockUnlockEnableInterrupt(lock,saved);
}

bool N51DisplayInterrupts::filter(OSObject *object,IOFilterInterruptEventSource *)
{
    auto &owner=*static_cast<N51DisplayInterrupts *>(object);
    IOInterruptState saved=IOSimpleLockLockDisableInterrupt(owner.lock);
    N51InterruptBus bus{owner,&owner.filterState,true};
    const bool deliver=owner.filterState.filter(bus);
    IOSimpleLockUnlockEnableInterrupt(owner.lock,saved);
    return deliver;
}

void N51DisplayInterrupts::action(OSObject *object,IOInterruptEventSource *,int)
{
    auto &owner=*static_cast<N51DisplayInterrupts *>(object);
    owner.retain(); // A client callback may detach its event source.
    OSObject *client=owner.client;
    if (client) client->retain(); // detach() drops the member's client hold.
    IOInterruptState saved=IOSimpleLockLockDisableInterrupt(owner.lock);
    owner.gatedState.fatal=owner.filterState.fatal;
    owner.gatedState.filterTime=owner.filterState.filterTime;
    owner.gatedState.vblankTime=owner.filterState.vblankTime;
    owner.gatedState.vblankCount=owner.filterState.vblankCount;
    const UInt32 vblanks=owner.filterState.vblankCount;
    const UInt64 timestamp=owner.filterState.vblankTime;
    for (unsigned i=0;i<5;++i) owner.gatedState.faults[i]=owner.filterState.faults[i];
    owner.gatedState.underflow=owner.filterState.underflow;
    IOSimpleLockUnlockEnableInterrupt(owner.lock,saved);
    owner.readConfiguration(owner.gatedState);
    if (vblanks!=owner.deliveredVblanks) {
        owner.deliveredVblanks=vblanks;
        if (owner.callbacks.vblank) owner.callbacks.vblank(owner.client,timestamp,vblanks);
        owner.readConfiguration(owner.gatedState);
    }
    N51InterruptBus bus{owner,&owner.gatedState,false};
    owner.gatedState.handle(bus);
    if (client) client->release();
    owner.release();
}

IOReturn N51DisplayInterrupts::publishCurrentTables(const UInt32 *const (&tables)[3][3][64])
{
    if (!loop || !loop->inGate()) return kIOReturnNotReady;
    IOInterruptState saved=IOSimpleLockLockDisableInterrupt(lock);
    for (unsigned layer=0;layer<3;++layer) for (unsigned plane=0;plane<3;++plane)
        for (unsigned i=0;i<64;++i) currentTables[layer][plane][i]=tables[layer][plane][i];
    IOSimpleLockUnlockEnableInterrupt(lock,saved);
    return kIOReturnSuccess;
}

const N51H4::MmuFaultSnapshot *N51DisplayInterrupts::fault(unsigned index) const
{
    return loop && loop->inGate() && index<5 ? &gatedState.faults[index] : nullptr;
}

const UInt32 *N51DisplayInterrupts::capturedTables(unsigned &layer,unsigned &plane,unsigned &count) const
{
    if (!loop || !loop->inGate()) return nullptr;
    // Access only after fatal delivery disabled the hardware mask. A driver
    // wanting a durable dump copies it on its workloop before enabling anew.
    if (gatedState.fatal==N51H4::FatalReason::None) return nullptr;
    layer=faultLayer;plane=faultPlane;count=faultTableCount;return faultPages;
}

void N51DisplayInterrupts::detach()
{
    IOWorkLoop *workloop=loop;
    if (workloop && !workloop->inGate()) {
        workloop->retain();
        workloop->runAction([](OSObject *target,void *,void *,void *,void *) -> IOReturn {
            static_cast<N51DisplayInterrupts *>(target)->detach();return kIOReturnSuccess;
        },this);
        workloop->release();return;
    }
    disable();
    IOFilterInterruptEventSource *oldSource=source;source=nullptr;
    const bool wasAdded=added;added=false;
    IOMemoryMap *oldMap=mapping;mapping=nullptr;
    OSObject *oldClient=client;client=nullptr;
    IOService *oldProvider=interruptProvider;interruptProvider=nullptr;
    loop=nullptr;
    registers=nullptr;
    callbacks={};
    if (oldSource) {
        if (wasAdded) workloop->removeEventSource(oldSource);
        oldSource->release();
    }
    // disable() published stopped under the IRQ lock. Preserve that state
    // until unregister has synchronized any in-flight hard filter.
    filterState={};gatedState={};config={};pending=0;deliveredVblanks=0;
    bzero(currentTables,sizeof(currentTables));
    faultTableCount=0;
    if (oldMap) oldMap->release();
    if (oldProvider) oldProvider->release();
    // Client release can destroy an owner that embeds this component. Only
    // local values are used after it; the workloop survives the callback.
    if (oldClient) oldClient->release();
    if (workloop) workloop->release();
}

void N51DisplayInterrupts::free()
{
    detach();
    if (faultPages) { IOFree(faultPages,64*4096);faultPages=nullptr; }
    if (lock) { IOSimpleLockFree(lock);lock=nullptr; }
    OSObject::free();
}
