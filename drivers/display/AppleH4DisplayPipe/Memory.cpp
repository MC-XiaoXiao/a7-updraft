/* Apple N51 H4 page-table ownership, using public iOS 13 IOKit interfaces. */
#include "Memory.h"
#include "Surface.h"
#include "VideoMapping.h"
#include <IOKit/IOLib.h>
#include <libkern/OSAtomic.h>
#include <kern/task.h>

OSDefineMetaClassAndStructors(N51DisplayMmuMemory, OSObject)

namespace {
struct MemoryBus {
    bool translate(uintptr_t identity, uint64_t offset, uint64_t &physical) {
        auto *memory = reinterpret_cast<IOMemoryDescriptor *>(identity);
        IOByteCount contiguous = 0;
        physical = memory->getPhysicalSegment(offset,&contiguous,kIOMemoryMapperNone);
        const UInt64 remaining=memory->getLength()-offset;
        const UInt64 pageBytes=4096-(offset&4095);
        return physical && contiguous >= (remaining<pageBytes ? remaining : pageBytes);
    }
    void sync(N51H4::PageTable &) {
        // Page tables use inhibited-cache mappings, like the original 0x113
        // IOBuffer allocation. Publish PTE stores before FIFO address writes.
        OSSynchronizeIO();
    }
};
}

bool N51DisplayMmuMemory::init()
{
    if (initialized) return false;
    if (!OSObject::init()) return false;
    const IOOptionBits options = kIODirectionInOut | kIOMemoryPhysicallyContiguous
        | kIOMemoryMapperNone | kIOMapInhibitCache;
    for (size_t i=0; i<N51H4::MmuTableCount; ++i) {
        auto *buffer = IOBufferMemoryDescriptor::inTaskWithPhysicalMask(
            kernel_task,options,N51H4::MmuPageBytes,UINT64_C(0xffffff000));
        buffers[i] = buffer;
        if (!buffer || buffer->prepare(kIODirectionInOut) != kIOReturnSuccess) {
            releaseBuffers(); return false;
        }
        prepared[i] = true;
        IOByteCount contiguous = 0;
        const UInt64 physical = buffer->getPhysicalSegment(0,&contiguous,kIOMemoryMapperNone);
        auto *entries = static_cast<UInt32 *>(buffer->getBytesNoCopy());
        if (!entries || !physical || (physical & 4095) || physical >= (UINT64_C(1)<<36)
            || contiguous < N51H4::MmuPageBytes) {
            releaseBuffers(); return false;
        }
        // Stock uses memset: bzero's DC ZVA faults on this inhibited mapping.
        memset(entries,0,N51H4::MmuPageBytes);
        tables[i].entries = entries;
        tables[i].physical = physical;
        tables[i].used = false;
    }
    OSSynchronizeIO();
    initialized = true;
    return true;
}

IOReturn N51DisplayMmuMemory::prepareMapping(IOMemoryDescriptor *memory, UInt64 offset, UInt64 bytes,
    UInt32 layer, UInt32 plane, N51H4::Registers &registers,bool replay)
{
    if (!initialized) return kIOReturnNotReady;
    if (!memory || offset > memory->getLength() || bytes > memory->getLength()-offset)
        return kIOReturnBadArgument;
    MemoryBus bus;
    const uintptr_t identity = reinterpret_cast<uintptr_t>(memory);
    // IOMobileFramebuffer owns the preparation across pending and current
    // frames (J96 17H35 6682d70 / 66858a0). H4 borrows the live descriptor.
    const N51H4::SurfaceMemory surface{identity,memory->getLength(),offset,bytes,memory->getPreparationID()};
    return mappings.prepare(surface,layer,plane,registers,bus,replay);
}

IOReturn N51DisplayMmuMemory::prepareUILayer(OSObject *surface, UInt32 layer,
    N51H4::UILayer &input, N51H4::Registers &registers,bool replay)
{
    if (!initialized) return kIOReturnNotReady;
    if (layer>1) return kIOReturnBadArgument;
    if (!replay && mappings.pending[layer][0]) return kIOReturnNotReady;
    N51H4::UILayer next=input;
    N51Display::SurfacePlane plane;
    if (surface) {
        const IOReturn result=N51Display::readUISurface(surface,next,plane);
        if (result) return result;
    } else next.present=false;
    N51H4::UIProgram program;
    const IOReturn result=N51H4::buildUI(layer,next,program);
    if (result) return result;
    const UInt64 extent=(UInt64(plane.offset)&4095)+plane.bytes;
    if (extent>64*N51H4::MmuTableBytes) return kIOReturnBadArgument;
    struct Mapper {
        N51DisplayMmuMemory &owner;
        const N51Display::SurfacePlane &plane;
        size_t commands;
        bool replay;
        size_t commandCount(unsigned,bool needed) const { return needed ? commands : 0; }
        int32_t stage(N51H4::Registers &r,unsigned layer) {
            return owner.prepareMapping(plane.memory,plane.offset,plane.bytes,layer,0,r,replay);
        }
    } mapper{*this,plane,size_t((extent+N51H4::MmuTableBytes-1)/N51H4::MmuTableBytes),replay};
    const IOReturn staged=program.stage(registers,mapper,layer);
    if (!staged) input=next;
    return staged;
}

void N51DisplayMmuMemory::completeFrame(UInt32 changed, const bool (&present)[3])
{
    mappings.complete(changed,present);
}

IOReturn N51DisplayMmuMemory::prepareVideoLayer(OSObject *surface,const N51H4::VideoRequest &request,
    N51H4::Registers &registers,bool replay)
{
    if (!initialized) return kIOReturnNotReady;
    if (!replay) for (auto *list:mappings.pending[2]) if (list) return kIOReturnNotReady;
    N51H4::VideoLayer input;
    N51Display::SurfacePlane planes[2];
    if (surface) {
        const IOReturn result=N51Display::readVideoSurface(surface,request,input,planes);
        if (result) return result;
        const uint32_t widths[2]={planes[0].width,planes[1].width};
        const uint32_t heights[2]={planes[0].height,planes[1].height};
        if (!N51H4::admitVideo(input,widths,heights,request.budget)) return kIOReturnUnsupported;
    }
    for (unsigned i=0;i<4;++i)
        input.components[i]=request.replaceComponents ? request.components[i] : registers.videoComponents[i];
    unsigned counts[2]={};
    const unsigned planeCount=surface ? N51H4::videoPlanes(input.format) : 0;
    for (unsigned i=0;i<planeCount;++i) {
        const UInt64 extent=(UInt64(planes[i].offset)&4095)+planes[i].bytes;
        if (extent>(32U>>i)*N51H4::MmuTableBytes) return kIOReturnBadArgument;
        counts[i]=unsigned((extent+N51H4::MmuTableBytes-1)/N51H4::MmuTableBytes);
    }
    N51H4::VideoMapping<N51DisplayMmuMemory,N51Display::SurfacePlane> mapper(*this,planes,counts,planeCount,replay);
    const IOReturn result=N51H4::stageVideo(registers,mapper,input);
    if (!result && request.replaceComponents)
        for (unsigned i=0;i<4;++i) registers.videoComponents[i]=request.components[i];
    return result;
}

void N51DisplayMmuMemory::abortFrame(UInt32 changed)
{
    mappings.abort(changed);
}

const UInt32 *N51DisplayMmuMemory::currentPageTable(unsigned layer,unsigned plane,unsigned table) const
{
    if (!initialized || layer>2 || plane>2 || table>=64) return nullptr;
    const auto *list=mappings.current[layer][plane];
    return list && list->tables[table] ? list->tables[table]->entries : nullptr;
}

bool N51DisplayMmuMemory::hasCurrentMapping(unsigned layer) const
{
    return initialized && layer<3 && mappings.current[layer][0];
}

void N51DisplayMmuMemory::releaseAfterHalt()
{
    MemoryBus bus;
    for (auto &layer : mappings.pending) for (auto &list : layer) list = nullptr;
    for (auto &layer : mappings.current) for (auto &list : layer) list = nullptr;
    for (auto &list : mappings.lists) mappings.clear(list,bus);
    releaseBuffers();
}

void N51DisplayMmuMemory::releaseBuffers()
{
    initialized = false;
    for (size_t i=0; i<N51H4::MmuTableCount; ++i) {
        tables[i].entries = nullptr; tables[i].physical = 0; tables[i].used = false;
        if (!buffers[i]) continue;
        if (prepared[i]) { buffers[i]->complete(kIODirectionInOut); prepared[i] = false; }
        buffers[i]->release(); buffers[i] = nullptr;
    }
}

void N51DisplayMmuMemory::free()
{
    releaseAfterHalt();
    OSObject::free();
}
