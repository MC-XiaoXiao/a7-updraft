/* Gated ownership of the source H4 MMU, interrupt and frame components. */
#pragma once
#include "Events.h"
class N51DisplayMmuMemory;
class N51DisplayFrames;

class N51DisplayPipeline {
    IOWorkLoop *loop=nullptr;
    OSObject *client=nullptr;
    IOMemoryMap *mapping=nullptr;
    N51DisplayMmuMemory *pageTables=nullptr;
    N51DisplayInterrupts *interrupts=nullptr;
    N51DisplayFrames *frameRuntime=nullptr;
    bool attached=false,busy=false;
    void clearAfterHalt();
public:
    N51DisplayPipeline()=default;
    N51DisplayPipeline(const N51DisplayPipeline &)=delete;
    N51DisplayPipeline &operator=(const N51DisplayPipeline &)=delete;
    // Mapping and allocation only. Does not enable IRQs, submit a frame or
    // change iBoot scanout. The controller powers the register domain first.
    IOReturn attach(IOService *,IOWorkLoop *,OSObject *,const N51DisplayInterrupts::Callbacks &);
    // Owner halts scanout/timings first and keeps the register domain alive
    // until IRQ detach completes. Also valid when a prior sleep disabled
    // IRQs and configured them unpowered before removing the domain.
    // Releases component holds only; native parent stop still owns its
    // pending/queued requests and surfaces.
    IOReturn detachAfterHalt();
    bool hasComponents() const { return attached && !busy; }
    bool ready() const { return attached && !busy && loop && loop->inGate(); }
    bool usesWorkLoop(const IOWorkLoop *value) const { return ready() && loop==value; }
    N51DisplayFrames *frames() const { return ready() ? frameRuntime : nullptr; }
    N51DisplayInterrupts *events() const { return ready() ? interrupts : nullptr; }
    N51DisplayMmuMemory *memory() const { return ready() ? pageTables : nullptr; }
    IOMemoryMap *registerMap() const { return ready() ? mapping : nullptr; }
    // No destructor I/O. The service explicitly detaches before destruction.
};
