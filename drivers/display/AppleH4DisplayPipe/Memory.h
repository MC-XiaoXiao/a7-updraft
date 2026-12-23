/* iOS 13 IOKit allocation and preparation for the restored H4 MMU. */
#pragma once
#include <IOKit/IOBufferMemoryDescriptor.h>
#include <libkern/c++/OSObject.h>
#include "NativeDisplayMemory.h"
#include "Mmu.h"
#include "Scanout.h"
#include "Video.h"

class N51DisplayMmuMemory final : public OSObject {
    OSDeclareDefaultStructors(N51DisplayMmuMemory)
    N51H4::PageTable tables[N51H4::MmuTableCount];
    IOBufferMemoryDescriptor *buffers[N51H4::MmuTableCount] = {};
    bool prepared[N51H4::MmuTableCount] = {};
    N51H4::Mmu mappings{tables};
    bool initialized = false;
    void releaseBuffers();
public:
    bool init() override;
    void free() override;
    // All methods run under the display owner's command gate, together with
    // its register/FIFO changes. No allocation/prepare call runs in an IRQ.
    IOReturn prepareMapping(IOMemoryDescriptor *, UInt64 offset, UInt64 bytes,
                           UInt32 layer, UInt32 plane, N51H4::Registers &,bool replay=false);
    // Reads the selected iOS 13 surface ABI, maps its prepared UI plane,
    // and stages scanout in native FIFO order. A null surface disables a UI
    // layer. The caller owns the live surface under its swap command gate.
    // Multiple layers are one frame transaction: abortFrame() and restore
    // the register/FIFO checkpoint if a later layer fails before submission.
    // Replay restages the identical active pending lists.
    IOReturn prepareUILayer(OSObject *surface, UInt32 layer, N51H4::UILayer &,
                           N51H4::Registers &,bool replay=false);
    IOReturn prepareVideoLayer(OSObject *,const N51H4::VideoRequest &,N51H4::Registers &,bool replay=false);
    void completeFrame(UInt32 changed, const bool (&present)[3]);
    void abortFrame(UInt32 changed);
    const UInt32 *currentPageTable(unsigned layer,unsigned plane,unsigned table) const;
    bool hasCurrentMapping(unsigned layer) const;
    // Called only after scanout and interrupts are stopped. stop/free of the
    // display owner must halt hardware before releasing this object.
    void releaseAfterHalt();
};
