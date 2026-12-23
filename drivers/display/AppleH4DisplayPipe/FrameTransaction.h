/* Gated frame ownership for restored H4 staging, FIFO and MMU components.
 * Hardware behavior comes from Registers/Mmu; this transaction prevents a
 * failed partial frame from changing their software-visible shadow state.
 * Store in a heap-owned driver object, not on the kernel stack.
 */
#pragma once
#include "Scanout.h"
#include "Video.h"
#include "FrameOutput.h"

namespace N51H4 {
enum class FramePhase : uint8_t { Idle, Preparing, Submitted, Publishing, Primed };

class FrameTransaction {
    Registers &registers;
    ShadowRegisters checkpoint;
    FramePhase phase=FramePhase::Idle;
    uint32_t changed=0,prepared=0;
    bool present[3]={};
    bool controlStaged=false;
    bool specialMode=false,continuationStaged=false,continuationFlag=false;
    bool outputFinalized=false;
    uint16_t token=0;
    struct SubmittedFrame {
        uint32_t changed=0,prepared=0;
        bool present[3]={},controlStaged=false,specialMode=false;
        bool continuationStaged=false,continuationFlag=false,outputFinalized=false;
    } previous;
    bool replaying=false;
    UILayer layers[2];
    const uint32_t *currentTables[3][3][64]={};

    void idle() {
        phase=FramePhase::Idle;changed=0;prepared=0;controlStaged=false;
        specialMode=false;continuationStaged=false;continuationFlag=false;
        outputFinalized=false;
        replaying=false;
        for (auto &value:present) value=false;
    }
    void prepare(uint32_t mask,bool special) {
        checkpoint=static_cast<const ShadowRegisters &>(registers);
        changed=mask;prepared=0;controlStaged=false;
        specialMode=special;continuationStaged=false;continuationFlag=false;
        outputFinalized=false;
        for (auto &value:present) value=false;
        phase=FramePhase::Preparing;
    }
    void restoreSubmitted() {
        changed=previous.changed;prepared=previous.prepared;
        for (unsigned i=0;i<3;++i) present[i]=previous.present[i];
        controlStaged=previous.controlStaged;specialMode=previous.specialMode;
        continuationStaged=previous.continuationStaged;continuationFlag=previous.continuationFlag;
        outputFinalized=previous.outputFinalized;replaying=false;phase=FramePhase::Submitted;
    }
public:
    explicit FrameTransaction(Registers &value):registers(value) {}
    FrameTransaction(const FrameTransaction &)=delete;
    FrameTransaction &operator=(const FrameTransaction &)=delete;
    FramePhase state() const { return phase; }
    bool acceptsStaging() const { return phase==FramePhase::Preparing && !outputFinalized; }
    bool awaitsCompletion() const {
        return phase==FramePhase::Submitted || phase==FramePhase::Publishing
            || (phase==FramePhase::Preparing && replaying);
    }
    uint16_t frame() const { return token; }
    // The ordered power packet supersedes any ordinary packet/continuation,
    // but does not authorize releasing its DMA lists. A later active program
    // must restage the full frame, including fetch-format registers.
    void suspendForPower() {
        if (phase==FramePhase::Preparing && replaying) {
            static_cast<ShadowRegisters &>(registers)=checkpoint;
            restoreSubmitted();
        } else if (phase==FramePhase::Preparing || phase==FramePhase::Primed)
            phase=FramePhase::Submitted;
        registers.count=0;
    }
    uint32_t changedLayers() const { return changed; }
    // Caller has halted scanout and drained/flushed hardware. This is not a
    // cancellation of live DMA. Keep current mappings; discard only pending
    // preparation so the controller can reconstruct the native pending frame.
    template<class Memory> void discardAfterHalt(Memory &memory) {
        memory.abortFrame(changed);
        if (phase!=FramePhase::Idle) static_cast<ShadowRegisters &>(registers)=checkpoint;
        registers.count=0;
        for (auto &value:registers.packetHistory) value=0;
        resetHardwareFilterCache();idle();
    }
    unsigned changedUIBytesPerPixel() const {
        unsigned bytes=0;
        for (unsigned i=0;i<2;++i) if ((prepared&(1U<<i)) && layers[i].present)
            bytes+=uiBytesPerPixel(layers[i].format);
        return bytes;
    }
    const UILayer *uiLayer(unsigned layer) const { return layer<2 ? &layers[layer] : nullptr; }

    int32_t begin(uint32_t mask,bool special=false) {
        if (mask & ~7U) return BadArgument;
        if (phase!=FramePhase::Idle || registers.count) return NotReady;
        if (!registers.powered) return NotReady;
        prepare(mask,special);
        return Success;
    }

    // A missed packet reprograms the same pending request without completing
    // it. Its DMA lists stay active until a matching completion is observed.
    int32_t reprogram(uint32_t mask,bool special) {
        if (mask&~7U) return BadArgument;
        if (phase!=FramePhase::Submitted || registers.count || !registers.powered) return NotReady;
        previous.changed=changed;previous.prepared=prepared;
        for (unsigned i=0;i<3;++i) previous.present[i]=present[i];
        previous.controlStaged=controlStaged;previous.specialMode=specialMode;
        previous.continuationStaged=continuationStaged;previous.continuationFlag=continuationFlag;
        previous.outputFinalized=outputFinalized;
        replaying=true;prepare(mask,special);return Success;
    }

    // Original H4 inactive path (81e98b8 -> 81e7300): stop fetching layers
    // without retiring their mappings. The controller may need them again
    // during power restoration. Special mode still submits two packets, but
    // the inactive control value must not acquire the active 0x30000 bits.
    int32_t stageDisabledLayers() {
        if (!acceptsStaging() || changed || prepared) return NotReady;
        if (!registers.reserve(4)) return NoSpace;
        registers.stage(PipeControl,1);
        registers.stage(0x2040,0);
        registers.stage(0x2044,0);
        registers.stage(0x2048,0);
        controlStaged=true;
        return Success;
    }

    int32_t beginInactive(bool controller,bool display,uint32_t offColor,bool special=false) {
        if (controller && display) return NotReady;
        const int32_t result=begin(0,special);
        if (result) return result;
        registers.background(!controller && !display ? offColor : 0);
        // begin() requires an empty packet; these five valid single-register
        // commands fit unconditionally. submit() must preserve this control.
        return stageDisabledLayers();
    }

    int32_t invalidateFilterCache() {
        if (phase!=FramePhase::Preparing || prepared || registers.count) return NotReady;
        // A hardware reset already discarded the coefficient banks. Even
        // cancellation must not resurrect a cache that claims they survived.
        resetHardwareFilterCache();
        return Success;
    }

    // The owner's hardware reset can also occur outside frame preparation.
    // A later cancel must not restore coefficient banks lost by that reset.
    void resetHardwareFilterCache() {
        for (unsigned i=0;i<4;++i) registers.videoRatios[i]=checkpoint.videoRatios[i]=0;
    }

    // The framebuffer owner stages a video plane through its real hardware
    // path, then marks it prepared. This method itself programs no hardware.
    int32_t markPrepared(unsigned layer,bool visible) {
        if (layer>2 || !(changed&(1U<<layer))) return BadArgument;
        if (phase!=FramePhase::Preparing || (prepared&(1U<<layer))) return NotReady;
        present[layer]=visible;prepared|=1U<<layer;
        return Success;
    }

    template<class Memory,class Surface> int32_t prepareUI(Memory &memory,Surface *surface,
                                                          unsigned layer,const UILayer &input) {
        if (layer>1 || !(changed&(1U<<layer))) return BadArgument;
        if (phase!=FramePhase::Preparing || (prepared&(1U<<layer))) return NotReady;
        UILayer next=input;
        const int32_t result=memory.prepareUILayer(surface,layer,next,registers,replaying);
        if (result) { cancel(memory);return result; }
        layers[layer]=next;
        return markPrepared(layer,next.present);
    }

    template<class Memory> int32_t cancel(Memory &memory) {
        // Cancelling an unsent replacement leaves the previous submitted
        // packet live. Ordinary unsent preparation releases its pending lists.
        if (phase!=FramePhase::Preparing) return NotReady;
        if (!replaying) memory.abortFrame(changed);
        static_cast<ShadowRegisters &>(registers)=checkpoint;
        registers.count=0;
        if (replaying) restoreSubmitted();else idle();
        return Success;
    }

    template<class Memory,class Surface> int32_t prepareVideo(Memory &memory,Surface *surface,
                                                              const VideoRequest &request) {
        if (!(changed&4U)) return BadArgument;
        if (phase!=FramePhase::Preparing || (prepared&4U)) return NotReady;
        const int32_t result=memory.prepareVideoLayer(surface,request,registers,replaying);
        if (result) { cancel(memory);return result; }
        return markPrepared(2,surface!=nullptr);
    }

    // Finish only a complete resolved frame or an inactive power packet.
    // The controller has already resolved native CSC/cache/SoC policy.
    // Reserve the entire tail first: a full FIFO leaves no partial changes.
    int32_t finalizeOutput(bool active,const FrameOutputPolicy &policy) {
        if (phase!=FramePhase::Preparing || outputFinalized || prepared!=changed
            || (active ? changed!=7 || controlStaged : changed!=0 || !controlStaged)) return NotReady;
        if (!policy.width || policy.width>4095) return BadArgument;
        const size_t commands=(active ? 13U : 0U)+(policy.prefetch.skip ? 0U : 5U);
        if (!registers.reserve(commands)) return NoSpace;
        if (active) {
            registers.postBlendCSC(colorMatrix(policy.colorMethod));
            uint32_t control=1U|(specialMode ? 0x30000U : 0);
            for (unsigned layer=0;layer<3;++layer) if (present[layer]) control|=1U<<(8+layer);
            registers.stage(PipeControl,control);controlStaged=true;
            // Original resets all four filter ratios whenever the video
            // fetch bit is absent, after the control entry is staged.
            if (!(control&0x400U)) resetHardwareFilterCache();
        }
        stagePrefetch(registers,policy.width,policy.prefetch);
        outputFinalized=true;return Success;
    }

    template<class Bus> int32_t submit(Bus &bus,bool flag,bool immediate,uint16_t requested=0) {
        if ((phase!=FramePhase::Preparing && phase!=FramePhase::Primed) || prepared!=changed) return NotReady;
        if (phase==FramePhase::Preparing) {
            if (!controlStaged) {
                // Original H4 starts a complete three-layer program from its
                // default control value 1, then adds the visible layer bits.
                // Partial source transactions preserve unaffected enables.
                uint32_t control=(changed==7 ? 1U : (*registers.shadow(PipeControl)&~0x30000U))
                    |(specialMode ? 0x30000U : 0);
                for (unsigned layer=0;layer<3;++layer) if (changed&(1U<<layer)) {
                    const uint32_t enable=1U<<(8+layer);
                    control=(control&~enable)|(present[layer] ? enable : 0);
                }
                const int32_t staged=registers.stage(PipeControl,control);
                if (staged) return staged;
                controlStaged=true;
            }
            const int32_t result=specialMode ? registers.submit(bus,false,true,0)
                : registers.submit(bus,flag,immediate,requested);
            if (result) return result; // No hardware transfer: retry/cancel remains valid.
            replaying=false; // This packet supersedes the prior completion token.
            if (!specialMode) {
                token=registers.lastFrame;phase=FramePhase::Submitted;return Success;
            }
            // The first special-mode packet can already fetch new mappings.
            // A second-packet failure is not a cancellable preparation failure.
            token=uint16_t(registers.lastFrame+1);continuationFlag=flag;
            phase=FramePhase::Primed;
        }
        if (!continuationStaged) {
            const int32_t staged=registers.stage(PipeControl,*registers.shadow(PipeControl));
            if (staged) return staged;
            continuationStaged=true;
        }
        const int32_t result=registers.submit(bus,continuationFlag,false,token);
        if (result) return result; // Primed: retain mappings and retry only the control packet.
        token=registers.lastFrame;phase=FramePhase::Submitted;
        return Success;
    }

    template<class Memory,class Events> int32_t complete(Memory &memory,Events &events,uint16_t observed) {
        // A FIFO wait can time out before the replacement packet is sent.
        // The previous physical packet may still complete during that wait.
        if (phase==FramePhase::Preparing && replaying && observed==token) cancel(memory);
        if ((phase!=FramePhase::Submitted && phase!=FramePhase::Publishing) || observed!=token)
            return NotReady;
        if (phase==FramePhase::Submitted) {
            memory.completeFrame(changed,present);
            // Do this once, even if publication fails. Repeating completeFrame
            // would consume an empty pending slot and discard current mappings.
            phase=FramePhase::Publishing;
            for (unsigned layer=0;layer<3;++layer) for (unsigned plane=0;plane<3;++plane)
                for (unsigned page=0;page<64;++page)
                    currentTables[layer][plane][page]=memory.currentPageTable(layer,plane,page);
        }
        const int32_t result=events.publishCurrentTables(currentTables);
        if (result) return result;
        // Only now may preparation reclaim retired mappings, and only now may
        // the framebuffer owner invoke its native completion/client callback.
        idle();return Success;
    }
};
}
