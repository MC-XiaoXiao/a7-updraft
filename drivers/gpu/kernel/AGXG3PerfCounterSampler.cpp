/* A7 16H88 agxk_perf_ctr.cpp / agxk_hal_perf_ctr_pre_g10.cpp semantics.
 * Native13 memory/map ownership and source firmware transport are used here.
 */
#include "AGXG3PerfCounterSampler.h"
#include "AGXG3Accelerator.h"
#include "AGXG3ServiceRuntime.h"
#include "AGXG3Allocation.h"
#include "AGXG3FirmwareImage.h"
#include "IOAccel13MemoryMap.h"
#include <IOKit/IOBufferMemoryDescriptor.h>
#include <libkern/c++/OSDictionary.h>
#include <libkern/c++/OSNumber.h>
#include <libkern/c++/OSString.h>
#include <kern/task.h>
#include <sys/systm.h>

namespace {
struct Registers { UInt32 select, value; };
struct Partition {
    UInt32 instances, shift, first, limit, control, extra;
    const Registers *registers;
    const char *name;
};
// Original881e710 partition list and its register pairs. RAST shares TA's
// register bank: its first==limit intentionally leaves no independent slots.
const Registers ta[] = {{30216,30288},{30224,30296},{30232,30304},{30240,30312}};
const Registers rast[] = {{30472,30544},{30480,30552},{30488,30560},{30496,30568}};
const Registers bif[] = {{30728,30800},{30736,30808},{30744,30816},{30752,30824}};
const Registers tpu[] = {{30984,31056},{30992,31064},{31000,31072},{31008,31080}};
const Registers usc[] = {{33032,33104},{33040,33112},{33048,33120},{33056,33128}};
const Partition partitions[] = {
    {1,0,0,8,0,0,nullptr,"SOFTWARE"},
    {1,0,0,64,0,0,nullptr,"GLOBAL"},
    {1,1,0,4,30208,0,ta,"TA"},
    {1,1,4,4,30464,0,rast,"RAST"},
    {1,1,0,4,30720,0,bif,"HUB_BIFPM"},
    {2,1,2,4,30976,32808,tpu,"TPU"},
    {4,1,2,4,33024,32816,usc,"USC"}
};
struct __attribute__((packed)) SharedWord { UInt32 value; };
UInt32 loadWord(const volatile UInt8 *p) {
    return reinterpret_cast<const volatile SharedWord *>(p)->value;
}
void storeWord(volatile UInt8 *p, UInt32 v) {
    reinterpret_cast<volatile SharedWord *>(p)->value = v;
}
bool addNumber(OSDictionary *dictionary, const char *key, UInt32 value) {
    auto number = OSNumber::withNumber(value, 32);
    if (!number) return false;
    bool result = dictionary->setObject(key, number);
    number->release();
    return result;
}
}

void AGXG3PerfCounterSampler::init(AGXG3Accelerator *service,
    AGXG3ServiceRuntime *execution, void *sharedParameters)
{
    accelerator = service;
    runtime = execution;
    parameters = static_cast<volatile UInt8 *>(sharedParameters);
    reset();
}

void AGXG3PerfCounterSampler::publishState()
{
    runtime->updatePerfCounterState(active,mode,flags);
}

void AGXG3PerfCounterSampler::reset()
{
    bzero(used, sizeof(used));
    bzero(counters, sizeof(counters));
    count = 0;
}

bool AGXG3PerfCounterSampler::registerOwner(AGXG3Shared *shared, bool enabled)
{
    if ((enabled && owner) || (!enabled && owner!=shared)) return false;
    if (enabled && owns_buffer && !bindBuffer(nullptr)) return false;
    owner = enabled ? shared : nullptr;
    reset();
    return true;
}

void AGXG3PerfCounterSampler::releaseOwner(AGXG3Shared *shared)
{
    if (owner==shared) { owner = nullptr; reset(); }
}

OSArray *AGXG3PerfCounterSampler::copyPartitionInfo() const
{
    auto result = OSArray::withCapacity(7);
    if (!result) return nullptr;
    for (UInt32 i=0; i<7; ++i) {
        const auto &p = partitions[i];
        auto entry = OSDictionary::withCapacity(5);
        auto name = OSString::withCString(p.name);
        bool okay = entry && name
            && addNumber(entry,"index",i) && entry->setObject("name",name)
            && addNumber(entry,"instance_num",p.instances)
            && addNumber(entry,"counter_num",p.limit-p.first)
            && addNumber(entry,"free_num",p.limit-p.first-used[i])
            && result->setObject(entry);
        if (name) name->release();
        if (entry) entry->release();
        if (!okay) { result->release(); return nullptr; }
    }
    return result;
}

bool AGXG3PerfCounterSampler::addCounter(const AGXG3PerfCounterControl *control)
{
    UInt32 index = control->words[1]&255;
    // The donor's >count comparison permits index7 into a seven-item table.
    // Keep the valid ABI while preventing that kernel out-of-bounds access.
    if (index>=7 || index==1 || count>=64) return false;
    const auto &p = partitions[index];
    UInt32 slot = p.first+used[index];
    if (slot==p.limit) return false;
    Counter counter = {};
    __builtin_memcpy(&counter.selection, &control->words[2], 8);
    counter.partition = index;
    counter.slot = slot;
    counter.output = count;
    UInt32 position = count++;
    ++used[index];
    while (position && counters[position-1].partition>index) {
        counters[position] = counters[position-1];
        --position;
    }
    counters[position] = counter;
    return true;
}

bool AGXG3PerfCounterSampler::generateCommands(void *output, UInt32 capacity, UInt32 *bytes) const
{
    if (!output || !bytes || capacity<count*32) return false;
    bzero(output, capacity);
    auto next = static_cast<UInt8 *>(output);
    for (UInt32 i=0; i<count; ++i, next+=32) {
        const auto &c = counters[i];
        const auto &p = partitions[c.partition];
        bool chained = p.shift!=0 && p.first!=0;
        UInt32 select = p.registers ? p.registers[c.slot].select : 0;
        UInt32 value = p.registers ? p.registers[c.slot].value : 0;
        UInt64 header = UInt64(c.partition&63) | (UInt64((p.control>>2)&0x3ffff)<<6)
            | (UInt64(value&0xfffff)<<24) | (UInt64(select)<<44);
        UInt32 enable = (UInt32(1)<<((p.shift+c.slot)&31)) | UInt32(chained);
        UInt32 shift = p.shift | UInt32(chained);
        __builtin_memcpy(next, &header, 8);
        __builtin_memcpy(next+8, &c.selection, 8);
        __builtin_memcpy(next+16, &enable, 4);
        __builtin_memcpy(next+20, &shift, 4);
        __builtin_memcpy(next+24, &p.extra, 4);
        next[28] = p.instances;
        next[29] = c.output;
    }
    *bytes = count*32;
    return true;
}

bool AGXG3PerfCounterSampler::commitCounters()
{
    UInt8 commands[2048];
    UInt32 bytes;
    if (!generateCommands(commands, sizeof(commands), &bytes)) return false;
    // Original AGXFirmware slot77: bytes90..2137 and count2138, followed by
    // the real type8 control publication and consumption wait.
    __builtin_memcpy(const_cast<UInt8 *>(parameters)+90, commands, bytes);
    storeWord(parameters+2138, bytes>>5);
    __asm__ volatile("dmb ish" ::: "memory");
    AGXG3DeviceControlRecord record = {{8,0,0,0,0}};
    return runtime->submitDeviceControl(&record,2)==kIOReturnSuccess;
}

bool AGXG3PerfCounterSampler::copyCommands(const AGXG3PerfCounterControl *control) const
{
    struct { UInt64 bytes; UInt8 commands[2048]; } output;
    UInt64 address;
    __builtin_memcpy(&address, &control->words[2], 8);
    UInt32 bytes;
    if (!address || !generateCommands(output.commands,sizeof(output.commands),&bytes)) return false;
    output.bytes = UInt64(bytes)+8;
    if (output.bytes>control->words[1]) return false;
    return copyout(&output,address,output.bytes)==0;
}

bool AGXG3PerfCounterSampler::allocateSnapshot()
{
    if (snapshot) return true;
    snapshot_allocation = AGXG3Allocation::withOptions(accelerator,kernel_task,
        nullptr,nullptr,accelerator->commandBufferCacheMode()|0x22,8192,false);
    if (!snapshot_allocation) return false;
    snapshot = snapshot_allocation->getMemoryMap(accelerator->globalTask(),0x70007);
    if (!snapshot || !snapshot->prepare()) {
        if (snapshot) { snapshot->complete(); snapshot->release(); snapshot = nullptr; }
        snapshot_allocation->release(); snapshot_allocation = nullptr;
        return false;
    }
    auto descriptor = static_cast<IOBufferMemoryDescriptor *>(snapshot_allocation->memoryDescriptor());
    bzero(descriptor->getBytesNoCopy(),8192);
    descriptor->performOperation(kIOMemoryIncoherentIOStore,0,8192);
    __asm__ volatile("dmb ish" ::: "memory");
    return true;
}

void AGXG3PerfCounterSampler::freeSnapshot()
{
    if (snapshot) { snapshot->complete(); snapshot->release(); snapshot = nullptr; }
    if (snapshot_allocation) { snapshot_allocation->release(); snapshot_allocation = nullptr; }
}

bool AGXG3PerfCounterSampler::bindBuffer(IOAccelMemoryMap *mapping)
{
    // Changing owners may leave the former Shared's buffer mapped. Confirm
    // firmware unbinding before reusing the fixed snapshot for the new one.
    if (mapping && buffer && mapping!=buffer && !bindBuffer(nullptr)) return false;
    UInt64 gpu = mapping ? mapping->getGPUAddress() : 0;
    UInt32 bytes = mapping ? UInt32(mapping->getLength()) : 0;
    AGXG3DeviceControlRecord record = {{4,0,0,0,0}};
    if (gpu && bytes) {
        if (!allocateSnapshot()) return false;
        record.words[1] = agxg3_firmware_meta_address(gpu,0,0);
        record.words[2] = bytes;
        record.words[3] = agxg3_firmware_meta_address(snapshot->getGPUAddress(),0,0);
        record.words[4] = UInt32(snapshot->getLength());
    } else {
        mode = flags = 0;
    }
    active = false;
    publishState();
    IOReturn result = runtime->submitDeviceControl(&record,2);
    if (!gpu || !bytes) {
        if (result) return false;
        freeSnapshot();
        if (owns_buffer) {
            buffer->complete(); buffer->release(); owns_buffer = false;
        }
    }
    buffer = mapping;
    buffer_bytes = bytes;
    return true;
}

bool AGXG3PerfCounterSampler::releaseBuffer(IOAccelMemoryMap *mapping, bool firmwareRunning)
{
    if (buffer!=mapping) return true;
    if (firmwareRunning) {
        if (!bindBuffer(nullptr)) {
            // A timed-out unbind does not authorize unmapping GPU memory.
            // Adopt the prepared map until unbind succeeds or firmware stops.
            if (!owns_buffer) { buffer->retain(); owns_buffer = true; }
            return false;
        }
    }
    else {
        freeSnapshot();
        buffer = nullptr; buffer_bytes = 0;
        mode = flags = 0; active = false;
        publishState();
    }
    return true;
}

void AGXG3PerfCounterSampler::flushBufferRange(UInt32 start, UInt32 bytes)
{
    if (!buffer || !bytes) return;
    auto allocation = static_cast<AGXG3Allocation *>(buffer->memoryObject());
    auto descriptor = allocation->memoryDescriptor();
    UInt64 size = descriptor->getLength();
    if (start>=size) return;
    UInt64 length = size-start;
    if (length>bytes) length = bytes;
    descriptor->performOperation(kIOMemoryIncoherentIOFlush,start,length);
}

void AGXG3PerfCounterSampler::flushBufferSpan(UInt32 read, UInt32 write, UInt32 bytes)
{
    if (read>write) { flushBufferRange(read,buffer_bytes-read); read = 0; bytes = write; }
    flushBufferRange(read,bytes);
    __asm__ volatile("dmb ish" ::: "memory");
}

bool AGXG3PerfCounterSampler::control(AGXG3PerfCounterControl *control)
{
    auto words = control->words;
    AGXG3DeviceControlRecord record = {};
    switch (words[0]) {
    case 2: reset(); return true;
    case 3: return addCounter(control);
    case 4: return commitCounters();
    case 5:
        words[1] = (words[1]&0xffffff00) | (count&255);
        words[2] = count*32+8;
        return true;
    case 6: return copyCommands(control);
    case 7:
        if (words[1]-1>3 || words[2]-1>6 || words[3]>=8) return false;
        mode = words[1]; flags = words[3]; active = false;
        publishState();
        record.words[0] = 5;
        record.words[1] = words[4]; // Original HAL interval conversion is identity.
        record.words[2] = UInt32(mode) | ((words[2]&255)<<8) | (UInt32(flags)<<16);
        return runtime->submitDeviceControl(&record,2)==kIOReturnSuccess;
    case 8:
        if (!buffer_bytes) return true;
        record.words[0] = 6; active = true; publishState();
        return runtime->submitDeviceControl(&record,1)==kIOReturnSuccess;
    case 9:
        record.words[0] = 7; active = false; publishState();
        return runtime->submitDeviceControl(&record,2)==kIOReturnSuccess;
    case 10: {
        if (!buffer_bytes) { words[1] = words[2] = 0; return true; }
        UInt32 read = loadWord(parameters+82), write = loadWord(parameters+86);
        UInt32 available = (buffer_bytes-read+write)%buffer_bytes;
        words[1] = read; words[2] = available;
        if (available && buffer) flushBufferSpan(read,write,available);
        return true;
    }
    case 11: {
        if (words[1]&7) return false;
        if (!words[1] || !buffer_bytes) return true;
        UInt32 read = loadWord(parameters+82), write = loadWord(parameters+86);
        UInt32 available = (write+buffer_bytes-read)%buffer_bytes;
        UInt32 consumed = words[1]<available ? words[1] : available;
        if (consumed) {
            UInt32 next = (read+consumed)%buffer_bytes;
            if (buffer) flushBufferSpan(read,next,consumed);
            storeWord(parameters+82,next);
        }
        return true;
    }
    default:
        IOLog("AGXG3: Unhandled performance counter command %u\n", words[0]);
        return false;
    }
}

void AGXG3PerfCounterSampler::free()
{
    // Service teardown follows firmware stop and native client release. It
    // must not send a control command after META has already stopped.
    freeSnapshot();
    if (owns_buffer) {
        buffer->complete(); buffer->release(); owns_buffer = false;
    }
    owner = nullptr; buffer = nullptr; buffer_bytes = 0;
    parameters = nullptr; runtime = nullptr; accelerator = nullptr;
    mode = flags = 0; active = false;
    reset();
}
