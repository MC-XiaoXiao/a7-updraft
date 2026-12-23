/* Reconstructed from Apple Inc., IOMobileFramebuffer-166.6.1, N51/16H88.
 * Hardware state only. IOKit object layouts are supplied by the iOS 13 adapter.
 */
#pragma once
#include <stddef.h>
#include <stdint.h>

namespace N51H4 {
constexpr int32_t Success = 0;
constexpr int32_t BadArgument = int32_t(0xe00002c2U);
constexpr int32_t NotReady = int32_t(0xe00002d8U);
constexpr int32_t NoSpace = int32_t(0xe00002dbU);
constexpr int32_t Timeout = int32_t(0xe00002d6U);

enum Register : uint32_t {
    PipeStatus = 0x101c, InterruptMask = 0x1028, InterruptAck = 0x102c,
    FrameSize = 0x1030, FrameNumber = 0x1034, PipeControl = 0x1038,
    ParameterCount = 0x1044, Flush = 0x1050, ParameterFIFO = 0x10c0,
    Background = 0x203c, FrameNotification = 0x204c, UnderrunColor = 0x2064
};

struct Command {
    uint32_t offset = 0, count = 0;
    const uint32_t *values = nullptr;
};

struct ShadowRegisters {
    // Original allocations: 256, 176, 408, 408 and 3664 bytes.
    uint32_t pipe[64] = {}, blend[44] = {}, ui[2][102] = {}, video[916] = {};
    // Native filter commands reference one shared table per orientation.
    // These values participate in a frame checkpoint just like shadows.
    uint32_t horizontalFilter[144]={},verticalFilter[80]={};
    double videoRatios[4]={};
    uint16_t videoComponents[4]={};
};

struct PowerPacket;
struct Registers : ShadowRegisters {
    friend struct PowerPacket;
    Registers() = default;
    Registers(const Registers &) = delete;
    Registers &operator=(const Registers &) = delete;
    Command commands[500];
    size_t count = 0;
    uint32_t packetHistory[10] = {};
    uint16_t lastFrame = 0;
    bool powered = false;

    uint32_t *shadow(uint32_t offset, size_t words = 1) {
        if (offset & 3U || !words) return nullptr;
        uint32_t *base = nullptr, begin = 0;
        size_t capacity = 0;
        if (offset >= 0x1000 && offset < 0x1100) { base=pipe; begin=0x1000; capacity=64; }
        else if (offset >= 0x2000 && offset < 0x20b0) { base=blend; begin=0x2000; capacity=44; }
        else if (offset >= 0x3000 && offset < 0x3e50) { base=video; begin=0x3000; capacity=916; }
        else if (offset >= 0x4000 && offset < 0x4198) { base=ui[0]; begin=0x4000; capacity=102; }
        else if (offset >= 0x5000 && offset < 0x5198) { base=ui[1]; begin=0x5000; capacity=102; }
        if (!base || words > capacity - (offset - begin) / 4) return nullptr;
        return base + (offset - begin) / 4;
    }

    bool reserve(size_t extra) const {
        // The original panics after appending entry 500. Reject before mutation.
        return count < 500 && extra <= 499 - count;
    }

    int32_t stage(uint32_t offset, uint32_t value) {
        uint32_t *cell = shadow(offset);
        if (!cell) return BadArgument;
        if (!reserve(1)) return NoSpace;
        *cell = value;
        commands[count++] = {offset, 1, cell};
        return Success;
    }

    int32_t stageBlock(uint32_t offset, const uint32_t *values, size_t words) {
        uint32_t *destination = shadow(offset, words);
        if (!destination || !values || words > 511) return BadArgument;
        if (!reserve(1)) return NoSpace;
        for (size_t i=0; i<words; ++i) destination[i] = values[i];
        commands[count++] = {offset, uint32_t(words), destination};
        return Success;
    }

    int32_t stageFilter(bool horizontal,uint32_t offset,const uint32_t *values,size_t words) {
        if (!values || words!=(horizontal ? 144U : 80U)
            || (horizontal ? (offset!=0x3100 && offset!=0x3500)
                           : (offset!=0x3900 && offset!=0x3b00))) return BadArgument;
        if (!reserve(1)) return NoSpace;
        uint32_t *table=horizontal ? horizontalFilter : verticalFilter;
        for (size_t i=0;i<words;++i) table[i]=values[i];
        commands[count++]={offset,uint32_t(words),table};
        return Success;
    }

    template<class Bus> int32_t maskedWrite(Bus &bus, uint32_t offset, uint32_t value, uint32_t mask) {
        if (!powered) return NotReady;
        if (offset & 3U || offset >= 0x6000) return BadArgument;
        bus.write(offset, (bus.read(offset) & ~mask) | (value & mask));
        return Success;
    }

    int32_t background(uint32_t rgb) { return stage(Background, rgb & 0xffffffU); }

    // CSC table: three input offsets, nine row-major coefficients, three
    // output offsets. Coefficients retain their original fixed-point encoding.
    int32_t preBlendCSC(unsigned layer, const uint32_t (&table)[15]) {
        if (layer != 2) return BadArgument;
        if (!reserve(12)) return NoSpace;
        for (unsigned i=0; i<3; ++i) stage(0x3020+4*i, table[i] & 0x7ffU);
        for (unsigned i=0; i<9; ++i) stage(0x302c+4*i, table[i+3] & 0xffffU);
        return Success;
    }

    int32_t postBlendCSC(const uint32_t (&table)[15]) {
        if (!reserve(12)) return NoSpace;
        for (unsigned i=0; i<9; ++i) stage(0x2068+4*i, table[i+3] & 0xffffU);
        for (unsigned i=0; i<3; ++i) stage(0x208c+4*i, table[i+12] & 0x7ffU);
        return Success;
    }

    template<class Bus> int32_t submit(Bus &bus, bool flag, bool immediate,
                                       uint16_t frame, uint32_t *written = nullptr) {
        if (!powered) return NotReady;
        if (count > 499) return BadArgument;
        uint32_t words = 0, values = 0;
        for (size_t i=0; i<count; ++i) {
            const Command &c = commands[i];
            const uint32_t *expected = shadow(c.offset, c.count);
            const bool filter=(c.values==horizontalFilter && c.count==144
                               && (c.offset==0x3100 || c.offset==0x3500))
                || (c.values==verticalFilter && c.count==80 && (c.offset==0x3900 || c.offset==0x3b00));
            if (!c.count || c.count > 511 || !expected || (!filter && c.values != expected)) return BadArgument;
            values += c.count;
            words += c.count + 1;
        }
        if (words >= 0x7ff) return NoSpace;
        const int32_t result=transmit(bus,commands,count,words,values,flag,immediate,frame,written);
        if (!result) count=0;
        return result;
    }

private:
    // Both ordinary frames and fixed power packets share this physical FIFO,
    // its frame counter and the native packet-history accounting.
    template<class Bus> int32_t transmit(Bus &bus,const Command *packet,size_t entries,
        uint32_t words,uint32_t values,bool flag,bool immediate,uint16_t frame,uint32_t *written=nullptr) {
        const uint64_t begin = bus.timeUS();
        unsigned polls = 0;
        for (;;) {
            const uint32_t packets = bus.read(ParameterCount);
            if (!packets) break;
            uint32_t occupied = 2048;
            if (packets <= 10) {
                occupied = 0;
                for (uint32_t i=0; i<packets; ++i) {
                    if (packetHistory[i] > 2048 - occupied) { occupied=2048; break; }
                    occupied += packetHistory[i];
                }
            }
            if (2048 - occupied > words + 1) break;
            if (++polls >= 5000 || bus.timeUS() - begin >= 5000000) return Timeout;
            bus.sleepMS(1);
        }
        polls = 0;
        while ((bus.read(PipeStatus) & 0xf0U) == 0x20) {
            if (++polls >= 50000 || bus.timeUS() - begin >= 5000000) return Timeout;
            bus.relax();
        }
        // Runtime holds the IRQ-state lock only across the bounded FIFO
        // writes. Polling/sleeping above must never hold a spin lock. This
        // closes the fatal-filter race between preflight and packet commit.
        if (!bus.beginPacket()) return NotReady;
        if (immediate) frame = uint16_t(bus.read(FrameNumber) + 9);
        bus.write(ParameterFIFO, 0x80000000U | (flag ? 0x20000000U : 0)
                  | (words << 16) | frame);
        for (size_t i=0; i<entries; ++i) {
            const Command &c = packet[i];
            bus.write(ParameterFIFO, (c.count << 16) | c.offset);
            // Entries refer to shared shadow cells. Multiple staged writes
            // to one register transmit its final value, as on the original.
            for (uint32_t j=0; j<c.count; ++j) bus.write(ParameterFIFO, c.values[j]);
        }
        if (immediate) bus.write(FrameNumber, uint32_t(frame) - 1);
        lastFrame = frame;
        // Preserve the native LD1R/STR Q behavior, rather than assuming a
        // conventional history shift. Only entries 1..4 receive entry 0.
        for (unsigned i=1; i<=4; ++i) packetHistory[i] = packetHistory[0];
        packetHistory[0] = words + 1;
        bus.endPacket();
        if (written) *written = values;
        return Success;
    }

public:
    template<class Bus> int32_t underrun(Bus &bus, uint32_t rgb, bool debugEnabled) {
        if (!powered) return NotReady;
        return programUnderrun(bus,rgb,debugEnabled);
    }
    template<class Bus> static int32_t programUnderrun(Bus &bus,uint32_t rgb,bool debugEnabled) {
        uint32_t encoded = 0;
        if (debugEnabled) {
            for (unsigned channel=0; channel<3; ++channel) {
                const uint32_t byte = (rgb >> (channel*8)) & 255U;
                encoded |= ((byte << 2) | (byte >> 6)) << (channel*10);
            }
            encoded |= 0x80000000U;
        }
        bus.write(UnderrunColor, encoded);
        return Success;
    }

    template<class Bus> static int32_t programBusLimits(Bus &bus,uint32_t width,bool earlyRevision,bool skipTuning) {
        if (skipTuning) return Success;
        bus.write(0x1054, earlyRevision ? 65537U : (width > 640 ? 2097409U : 2101505U));
        bus.write(0x105c, width > 640 ? 1468006407U : (earlyRevision ? 262144007U : 262144263U));
        bus.write(0x205c, width > 640 ? 117966840U : 31524856U);
        bus.write(0x2060, width > 640 ? 65537500U : 20578775U);
        return Success;
    }
    template<class Bus> int32_t busLimits(Bus &bus,uint32_t width,bool earlyRevision,bool skipTuning) {
        if (skipTuning) return Success;
        if (!powered) return NotReady;
        return programBusLimits(bus,width,earlyRevision,skipTuning);
    }
};
}
