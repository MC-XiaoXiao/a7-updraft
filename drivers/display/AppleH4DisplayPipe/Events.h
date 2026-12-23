/* iOS 13 interrupt delivery for the restored N51 H4 hardware state. */
#pragma once
#include <IOKit/IOFilterInterruptEventSource.h>
#include <IOKit/IOWorkLoop.h>
#include <IOKit/IOLocks.h>
#include <IOKit/IOMemoryDescriptor.h>
#include "Interrupts.h"
#include "NativeDisplayEvents.h"

class N51DisplayInterrupts final : public OSObject {
    OSDeclareDefaultStructors(N51DisplayInterrupts)
public:
    struct Callbacks {
        void (*event)(OSObject *,N51H4::IrqEvent,UInt64,UInt64,UInt64) = nullptr;
        void (*vblank)(OSObject *,UInt64,UInt32) = nullptr;
        bool (*schedule)(OSObject *) = nullptr;
        bool (*prepare)(OSObject *) = nullptr;
        UInt64 (*displayCRC)(OSObject *) = nullptr;
        void (*counter)(OSObject *,N51H4::Counter,UInt32) = nullptr;
        void (*underflow)(OSObject *,const N51H4::UnderflowSnapshot &) = nullptr;
        // Hard IRQ accounting only: must not sleep or enter the workloop gate.
        void (*fastVblank)(OSObject *,UInt64) = nullptr;
        bool (*completionReady)(OSObject *) = nullptr;
        UInt32 (*frameSequence)(OSObject *) = nullptr; // Gated IRQ tail, after all callbacks.
    };
    struct Configuration {
        bool powered=false, controllerPower=false, controllerState=false;
        bool specialMode=false, panicOnUnderflow=false, fatalMasterError=false;
        bool frameNotifications=false, completionArmed=false, suppressUnderflowLogs=false;
        UInt32 mask=N51H4::DefaultInterruptMask, notificationCount=0;
        UInt16 expectedFrame=0;
    };
private:
    friend struct N51InterruptBus;
    friend struct N51FrameBus;
    IOSimpleLock *lock=nullptr;
    IOFilterInterruptEventSource *source=nullptr;
    IOService *interruptProvider=nullptr;
    IOWorkLoop *loop=nullptr;
    IOMemoryMap *mapping=nullptr;
    volatile UInt32 *registers=nullptr;
    OSObject *client=nullptr;
    Callbacks callbacks;
    Configuration config;
    N51H4::InterruptState filterState, gatedState;
    UInt32 pending=0, deliveredVblanks=0;
    bool added=false;
    const UInt32 *currentTables[3][3][64]={};
    UInt32 *faultPages=nullptr;
    unsigned faultLayer=0,faultPlane=0,faultTableCount=0;
    static bool filter(OSObject *,IOFilterInterruptEventSource *);
    static void action(OSObject *,IOInterruptEventSource *,int);
    void readConfiguration(N51H4::InterruptState &);
public:
    bool init() override;
    void free() override;
    // Attach/configure/enable/publish/detach run on the display's workloop.
    // Normal client callbacks, including the retained vblank sample, run on
    // that gate. fastVblank is the native nonblocking hard-IRQ accounting hook.
    bool attach(IOService *,IOWorkLoop *,IOMemoryMap *,OSObject *,const Callbacks &);
    IOReturn configure(const Configuration &);
    // Domain access changes precede physical power removal. Publish live
    // controller requests as well, so gated IRQ callbacks observe them.
    IOReturn updatePowerState(bool,bool,bool);
    // Mask-only updates preserve the current frame/power configuration.
    // The block must be powered even if the CPU event source is stopped.
    IOReturn setInterruptMask(UInt32);
    IOReturn enable();
    IOReturn enable(UInt32);
    IOReturn frameReady(bool specialMode);
    IOReturn frameConfiguration(Configuration &);
    bool matchedCompletionFrame(UInt16 &) const;
    IOReturn setExpectedFrame(UInt16);
    IOReturn setFrameNotifications(bool);
    bool restoreReady();
    void disable();
    void detach();
    // Publish before releasing old frame mappings. The IRQ lock keeps
    // hard-filter fault capture from reading a reclaimed page-table pointer.
    IOReturn publishCurrentTables(const UInt32 *const (&tables)[3][3][64]);
    const N51H4::MmuFaultSnapshot *fault(unsigned index) const;
    const UInt32 *capturedTables(unsigned &layer,unsigned &plane,unsigned &count) const;
};
