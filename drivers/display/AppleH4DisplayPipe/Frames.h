/* iOS 13 gated adapter joining H4 frame staging, MMU and IRQ publication. */
#pragma once
#include "Memory.h"
#include "Events.h"
#include "FrameTransaction.h"
#include "PowerPacket.h"
#include "VideoDither.h"

class N51NativeDisplayPipe;
namespace N51Display { struct SwapView; }

class N51DisplayFrames final : public OSObject {
    OSDeclareDefaultStructors(N51DisplayFrames)
    N51H4::Registers registers;
    N51H4::FrameTransaction transaction{registers};
    N51H4::PowerPacket powerPacket;
    bool lastPacketPower=false;
    N51DisplayMmuMemory *memory=nullptr;
    N51DisplayInterrupts *events=nullptr;
    IOWorkLoop *loop=nullptr;
    IOMemoryMap *mapping=nullptr;
    volatile UInt32 *mmio=nullptr;
    bool packetSpecialMode=false;
    UInt32 videoDownscaleLimit=2048; // Original H4 initial limit; timing code may recompute it.
    N51H4::VideoDither videoDither;
    // Owner is borrowed under its swap gate. The native request is retained
    // until cancel/completion/teardown so its allocation cannot be reused.
    // The owner retains this component and halts hardware before teardown.
    N51NativeDisplayPipe *nativeOwner=nullptr;
    OSObject *nativeRequest=nullptr;
    IOReturn prepareFrame(const N51Display::SwapView &,const N51DisplayInterrupts::Configuration &,
                          bool expandedVideoRange,bool restoring=false,bool stageFrameSize=true,bool replay=false);
public:
    // Owner initializes/attaches the memory and IRQ components first. All
    // calls below, including releasing this object, occur under its gate.
    // Hardware scanout and IRQs must be halted before owner teardown/free.
    bool initWithComponents(N51DisplayMmuMemory *,N51DisplayInterrupts *,IOWorkLoop *,IOMemoryMap *);
    void free() override;
    IOReturn begin(UInt32 changed,const N51DisplayInterrupts::Configuration &);
    IOReturn prepareUI(OSObject *surface,UInt32 layer,const N51H4::UILayer &);
    IOReturn prepareVideo(OSObject *,const N51H4::VideoRequest &);
    IOReturn setVideoDownscaleLimit(UInt32);
    IOReturn setVideoDither(UInt32);
    IOReturn resetFilterCache();
    IOReturn discardAfterHalt();
    IOReturn finalizeOutput(bool active,const N51H4::FrameOutputPolicy &);
    IOReturn stageDisabledLayers();
    IOReturn prepareSwap(const void *request,size_t bytes,const N51DisplayInterrupts::Configuration &,
                        bool expandedVideoRange=false);
    // Merge changed pending layers with the native current state and program
    // all three fetch paths. restoring also invalidates lost filter banks.
    IOReturn prepareNativeSwap(N51NativeDisplayPipe *,const N51DisplayInterrupts::Configuration &,
                              bool expandedVideoRange=false,bool restoring=false);
    // Restage the same submitted native request. Its existing component hold
    // and all pending DMA lists remain owned until physical completion.
    IOReturn reprogramNativeSwap(N51NativeDisplayPipe *,const N51DisplayInterrupts::Configuration &,
                                bool expandedVideoRange=false);
    IOReturn reprogramCurrent(N51NativeDisplayPipe *,const N51DisplayInterrupts::Configuration &,
                             bool expandedVideoRange=false);
    // Power FIFO traffic is independent of the ordinary frame transaction.
    // Keep its held request and DMA lists until completion or physical halt.
    IOReturn submitPowerPacket(N51NativeDisplayPipe *,const N51DisplayInterrupts::Configuration &,
                               const N51H4::FrameOutputPolicy &,bool);
    bool lastPacketIsPower() const { return lastPacketPower; }
    // Restages all current surfaces after reset. No pending swap is consumed;
    // use complete(), which transfers/publishes mappings without native completion.
    // The ordinary no-pending hardware entry passes restoring=false: retain
    // valid filter caches and omit the stock path's absent frame-size command.
    IOReturn prepareCurrent(N51NativeDisplayPipe *,const N51DisplayInterrupts::Configuration &,
                           bool expandedVideoRange=false,bool restoring=true);
    // Startup only, after iBoot timing detection and before native slot 253
    // constructs the inherited framebuffer surface. Does not write MMIO.
    IOReturn inheritBootFramebuffer(N51NativeDisplayPipe *,const N51DisplayInterrupts::Configuration &);
    // Cancelling an unsent replacement restores Submitted and preserves the
    // original pending request/mappings; ordinary preparation returns Idle.
    IOReturn cancel();
    // An error after FIFO transmission leaves state Primed/Submitted/Publishing.
    // Such a frame remains pinned; cancel() is deliberately unavailable.
    IOReturn submit(bool flag,bool immediate,UInt16 frame=0);
    IOReturn complete(UInt16 observed);
    // Publishes MMU ownership first, then invokes the real iOS 13 successful
    // completion entry. Publication failure keeps the native request pending.
    IOReturn completeNativeSwap(UInt16 observed);
    IOReturn completeObservedFrame(UInt16 observed);
    N51H4::FramePhase state() const { return transaction.state(); }
    bool awaitsCompletion() const { return !lastPacketPower && transaction.awaitsCompletion(); }
    UInt16 frame() const { return transaction.frame(); }
    UInt16 lastSubmittedFrame() const { return registers.lastFrame; }
    // Extra CSC/timing/background writes may be staged only while Preparing.
    N51H4::Registers *staging();
};
