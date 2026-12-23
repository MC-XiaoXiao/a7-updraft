/* Reconstructed from Apple's N51 16H88 Samsung DSI implementation. */
#pragma once
#include <stdint.h>
#include <stddef.h>

namespace N51DSI {
enum : int32_t {
    Success = 0, BadArgument = int32_t(0xe00002c2), NotReady = int32_t(0xe00002d8),
    Timeout = int32_t(0xe00002d6), IOFailure = int32_t(0xe00002ca),
    Unsupported = int32_t(0xe00002c7), BadMessage = int32_t(0xe00002e6)
};
enum Register : uint32_t {
    Status = 0x00, Reset = 0x04, Clock = 0x08, Configuration = 0x10,
    Escape = 0x14, Resolution = 0x18, Interrupt = 0x2c, PacketHeader = 0x34,
    Payload = 0x38, Receive = 0x3c, InterruptMask = 0x40, FIFO = 0x44, PLL = 0x4c
};

struct Hardware {
    uint32_t saved[32] = {};
    uint32_t lanes = 0, laneMask = 0, wireLanes = 0, activeMask = 0, version = 0;
    bool powered = false, pllEnabled = false, autoULPS = false;

    bool configure(uint32_t count, uint32_t revision, bool automatic) {
        if (count == 0 || count > 4) return false;
        lanes = count; laneMask = (1U << count) - 1;
        version = revision; autoULPS = automatic;
        return true;
    }
    template<class Bus> void snapshot(Bus &bus) {
        for (unsigned i = 0; i < 32; ++i) saved[i] = bus.read(i * 4);
        saved[6] &= 0x7fffffff;
        wireLanes = ((saved[4] >> 5) & 3) + 1;
        activeMask = (saved[4] >> 1) & 15;
        pllEnabled = (saved[19] & 0x800000) != 0;
        powered = !(saved[0] & 0x100);
    }
    template<class Bus> int32_t wait(Bus &bus, uint32_t reg, uint32_t mask,
                                    bool equal, uint32_t value) {
        const uint64_t begin = bus.timeUS();
        while (((bus.read(reg) & mask) == value) != equal) {
            if (bus.timeUS() - begin >= 5000000) return Timeout;
            bus.relax();
        }
        return Success;
    }
    template<class Bus> int32_t waitFIFO(Bus &bus, uint32_t mask = 0x800000) {
        // The original TX path uses 50,001 status observations. Bound RX too.
        for (unsigned i = 0; i <= 50000; ++i)
            if (!(bus.read(FIFO) & mask)) return Success;
        return Timeout;
    }
    template<class Bus> int32_t shortWrite(Bus &bus, uint8_t type, uint8_t a, uint8_t b) {
        int32_t result = waitFIFO(bus);
        if (result) return result;
        bus.write(PacketHeader, (type & 63U) | uint32_t(a) << 8 | uint32_t(b) << 16);
        bus.delayUS(1);
        return wait(bus, Status, 1, false, 0);
    }
    template<class Bus> int32_t longWrite(Bus &bus, uint8_t type, const uint8_t *data, uint64_t bytes) {
        if ((!data && bytes) || !wireLanes || wireLanes > 4 || bytes > 65512) return BadArgument;
        uint64_t position = 0;
        while (position + 4 <= bytes) {
            uint32_t word = 0;
            for (unsigned j = 0; j < 4; ++j) word |= uint32_t(data[position + j]) << (8 * j);
            int32_t result = waitFIFO(bus);
            if (result) return result;
            bus.write(Payload, word); position += 4;
        }
        unsigned remainder = unsigned(bytes - position);
        if (remainder) {
            uint32_t word = 0;
            for (unsigned j = 0; j < remainder; ++j) word |= uint32_t(data[position + j]) << (8 * j);
            int32_t result = waitFIFO(bus);
            if (result) return result;
            bus.write(Payload, word);
        }
        // Samsung's original driver includes these pad bytes in the header.
        // This is not interchangeable with a generic MIPI packet encoder.
        unsigned padding = 20 - remainder;
        padding += (wireLanes - unsigned((bytes + padding) % wireLanes)) % wireLanes;
        if (bytes + padding > 65535) return BadArgument;
        for (unsigned i = 0; i < padding / 4; ++i) {
            int32_t result = waitFIFO(bus);
            if (result) return result;
            bus.write(Payload, 0);
        }
        const unsigned count = unsigned(bytes) + padding;
        return shortWrite(bus, type, uint8_t(count), uint8_t(count >> 8));
    }
    template<class Bus> int32_t beginRead(Bus &bus, uint8_t type, uint8_t a, uint8_t b) {
        bus.write(Interrupt, 0xffffffff);
        int32_t result = shortWrite(bus, type, a, b);
        if (result) return result;
        for (unsigned i = 0; i < 5; ++i) {
            const uint32_t irq = bus.read(Interrupt);
            if (irq & 0x210000) return IOFailure;
            if (irq & 0x40000) return waitFIFO(bus, 0x1000000);
            if (i < 4) bus.sleepMS(50);
        }
        return Timeout;
    }
    template<class Bus> int32_t shortRead(Bus &bus, uint8_t type, uint8_t *data) {
        if (!data) return BadArgument;
        int32_t result = beginRead(bus, type, data[0], data[1]);
        if (result) return result;
        const uint32_t header = bus.read(Receive), reply = header & 63;
        if (reply != 17 && reply != 18 && reply != 33 && reply != 34) return BadMessage;
        data[0] = uint8_t(header >> 8);
        data[1] = (reply == 18 || reply == 34) ? uint8_t(header >> 16) : 0;
        return Success;
    }
    template<class Bus> int32_t longRead(Bus &bus, uint8_t type, uint8_t *data, uint64_t *bytes) {
        if (!data || !bytes || *bytes < 2 || *bytes > 65535) return BadArgument;
        const uint64_t capacity = *bytes;
        int32_t result = beginRead(bus, type, data[0], data[1]);
        if (result) return result;
        const uint32_t header = bus.read(Receive), reply = header & 63;
        if (reply != 0x1a && reply != 0x1c) return BadMessage;
        const unsigned count = (header >> 8) & 65535;
        uint32_t word = 0;
        for (unsigned i = 0; i < count; ++i) {
            if (!(i & 3)) {
                result = waitFIFO(bus, 0x1000000);
                if (result) return result;
                word = bus.read(Receive);
            }
            if (i < capacity) data[i] = uint8_t(word);
            word >>= 8;
        }
        *bytes = count < capacity ? count : capacity;
        return Success;
    }
    template<class Bus> int32_t highSpeed(Bus &bus, bool enabled) {
        uint32_t value = bus.read(Clock);
        bus.write(Clock, enabled ? value | 0x80000000 : value & 0x7fffffff);
        return wait(bus, Status, 1024, !enabled, 0);
    }
    template<class Bus> int32_t video(Bus &bus, bool enabled) {
        bus.write(Resolution, saved[6] | (enabled ? 0x80000000U : 0));
        return Success;
    }
    template<class Bus> int32_t power(Bus &bus, bool enabled) {
        if (enabled == powered) return Success;
        const uint32_t pll = saved[19];
        int32_t result;
        if (enabled) {
            result = bus.gates(true); if (result) return result;
            result = bus.adaptive(true); if (result) return result;
            bus.write(Clock, saved[2] & 0x1e00ffff);
            bus.write(PLL, pll & 0x0f000000);
            if (pllEnabled) {
                bus.write(0x54, saved[21]); bus.write(0x58, saved[22]);
                bus.write(0x50, saved[20]); bus.write(PLL, pll & 0xff7fffff); bus.write(PLL, pll);
                result = wait(bus, Status, 0x80000000, false, 0); if (result) return result;
            } else if (pll & 0xf0ffffff) bus.write(PLL, pll);
        } else bus.synchronizePower(false);
        bus.write(Reset, 1); bus.write(PLL, pll & 0xff7fffff);
        bus.write(0x54, saved[21]); bus.write(0x58, saved[22]);
        if (enabled) bus.write(0x6c, saved[27]);
        bus.write(PLL, pll);
        result = wait(bus, Status, 0x100000, false, 0); if (result) return result;
        if (enabled) {
            for (unsigned i = 6; i <= 10; ++i) bus.write(i * 4, saved[i]);
            if (version == 3) bus.write(0x70, saved[28]);
        }
        const uint32_t laneBits = (2 * (laneMask & 15)) | ((32 * lanes + 96) & 96);
        bus.write(Configuration, enabled ? (saved[4] & 0xffffff81) | laneBits :
                  (bus.read(Configuration) & 0xffffff80) | laneBits | 1);
        bus.write(Clock, ((enabled ? saved[2] & 0x7f0fffff : bus.read(Clock) & 0xff0fffff)) |
                  ((laneMask & 15) << 20));
        if (enabled) { bus.write(FIFO, 31); bus.write(InterruptMask, 511); }
        bus.write(Escape, 1048704); bus.sleepMS(1); bus.write(Escape, 128);
        uint32_t mask = (laneMask & 15) | 0x100;
        result = wait(bus, Status, mask, true, mask); if (result) return result;
        bus.write(Escape, 138); mask = ((laneMask & 15) << 4) | 0x200;
        result = wait(bus, Status, mask, true, mask); if (result) return result;
        if (enabled) {
            bus.write(Configuration, saved[4]); bus.write(Clock, saved[2] & 0x7fffffff);
            bus.write(Escape, 143); mask = ((activeMask & 15) << 4) | 0x200;
            result = wait(bus, Status, mask, true, 0); if (result) return result;
            bus.write(Escape, 138); bus.sleepMS(1); bus.write(Escape, 128);
            mask = (activeMask & 15) | 0x100;
            result = wait(bus, Status, mask, true, mask); if (result) return result;
            if (version == 3) {
                bus.write(0x60, saved[24]); bus.write(0x68, saved[26]); bus.write(0x64, saved[25]);
                if (autoULPS) bus.write(Escape, 896);
            }
            bus.synchronizePower(true);
        } else {
            bus.write(Clock, 0); bus.write(Configuration, 0x2000000); bus.write(Escape, 0);
            bus.write(PLL, 0); result = bus.adaptive(false); if (result) return result;
            result = bus.gates(false); if (result) return result;
        }
        powered = enabled;
        return Success;
    }
};
}
