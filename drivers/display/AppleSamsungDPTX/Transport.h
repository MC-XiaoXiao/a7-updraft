/* Reconstructed from AppleSamsungDPTX-332.200.4, Apple Inc.
 * The bus supplies the controller's command gate and register access.
 */
#pragma once
#include <stdint.h>

namespace SamsungDPTX {
constexpr int32_t error = int32_t(0xe00002c0);
constexpr int32_t badArgument = int32_t(0xe00002c2);
constexpr int32_t notReady = int32_t(0xe00002e3);
constexpr int32_t timeout = int32_t(0xe00002d6);
constexpr int32_t shortRead = int32_t(0xe0114103);

// Original __text+89ac. The final decrement and i!=0 are intentional.
template<class Bus> int32_t waitAuxIdle(Bus &bus)
{
    int i;
    for (i = 19; i != -1; --i) {
        if (!(bus.readReg(0x780, true) & 0x10)) break;
        bus.delayUS(50);
    }
    return i != 0 ? 0 : timeout;
}

// Original __text+7340. A successful wake consumes auxStatus exactly once.
template<class Bus> int32_t commitAuxTransactionWithRetries(Bus &bus, uint32_t milliseconds,
                                                          bool deferOnly)
{
    int32_t result = 0;
    uint32_t retries = milliseconds / 5;
    int attempt = -1;
    for (;;) {
        if (result != int32_t(0xe00002ed) && result != 0) bus.sleepMS(5);
        result = waitAuxIdle(bus);
        if (result == 0) {
            bus.writeReg(0x3dc, 3);
            bus.writeReg(0x3f8, bus.readReg(0x3f8, false) | 3);
            bus.writeReg(0x7a4, bus.readReg(0x7a4, false) | 1);
            int wait = bus.waitAuxStatus(5000);
            if (!bus.powered()) return notReady;
            if (wait != 0) {
                uint32_t interrupts = bus.readReg(0x3dc, false);
                uint32_t channel = bus.readReg(0x780, false);
                uint32_t reply = bus.readReg(0x78c, false);
                bus.panicAuxWait(wait, interrupts, channel, reply);
            }
            result = bus.takeAuxStatus();
            if (result == int32_t(0xe00002c0) || result == int32_t(0xe00002e3)) return result;
            if (result == int32_t(0xe0114000)) break;
            if (result == 0) {
                result = waitAuxIdle(bus);
                if (result == 0) break;
            } else {
                if ((uint32_t(result) | 0x100) != 0xe0114101 && deferOnly) break;
                if (result == int32_t(0xe0114001)) {
                    uint32_t command = bus.readReg(0x794, false);
                    if (!(command & 0xb)) bus.writeReg(0x794, (command & 0xfffffffc) | 2);
                }
            }
        }
        if (uint32_t(++attempt) >= retries) break;
    }
    bus.writeReg(0x3dc, 3);
    bus.writeReg(0x3f8, bus.readReg(0x3f8, false) & 0xfffffffc);
    return result;
}

// Original __text+7edc and +87e8. Zero-length command arithmetic is preserved.
template<class Bus> int32_t issueI2CReadRequest(Bus &bus, uint32_t flags, uint32_t address,
                                              uint8_t *data, uint32_t length)
{
    int32_t result = badArgument;
    if (length <= 16) {
        if (!bus.powered()) return notReady;
        bus.writeReg(0x790, 0x80);
        bus.writeReg(0x7a4, 2 * (length == 0));
        bus.writeReg(0x798, address & 255);
        bus.writeReg(0x79c, (address >> 8) & 255);
        bus.writeReg(0x7a0, (address >> 16) & 15);
        bus.writeReg(0x794, (16 * length - 16) | 1);
        if (!(flags & 2)) bus.writeReg(0x794, bus.readReg(0x794, false) | 4);
        result = commitAuxTransactionWithRetries(bus, 500, flags & 4);
        if (result == 0) {
            uint32_t received = bus.readReg(0x790, false) & 31;
            if (received == length) {
                for (uint32_t i = 0; i != length; ++i) data[i] = bus.readReg(0x7c0 + 4 * i, false);
            } else result = shortRead;
        }
    }
    if (bus.powered()) bus.writeReg(0x7a4, 0);
    return result;
}

template<class Bus> int32_t issueI2CWriteRequest(Bus &bus, uint32_t flags, uint32_t address,
                                               const uint8_t *data, uint32_t length)
{
    int32_t result = badArgument;
    if (length <= 16) {
        if (!bus.powered()) return notReady;
        bus.writeReg(0x790, 0x80);
        bus.writeReg(0x7a4, 2 * (length == 0));
        bus.writeReg(0x798, address & 255);
        bus.writeReg(0x79c, (address >> 8) & 255);
        bus.writeReg(0x7a0, (address >> 16) & 15);
        for (uint32_t i = 0; i != length; ++i) bus.writeReg(0x7c0 + 4 * i, data[i]);
        bus.writeReg(0x794, 16 * length - 16);
        if (!(flags & 2)) bus.writeReg(0x794, bus.readReg(0x794, false) | 4);
        result = commitAuxTransactionWithRetries(bus, 500, flags & 4);
    }
    if (bus.powered()) bus.writeReg(0x7a4, 0);
    return result;
}

// Original __text+7e60. Address 0x30 carries the high byte only when nonzero.
template<class Bus> int32_t selectI2CAddress(Bus &bus, uint32_t address, uint16_t offset)
{
    uint8_t byte = offset >> 8;
    uint32_t flags = 1;
    if (byte) {
        int32_t result = issueI2CWriteRequest(bus, 1, 0x30, &byte, 1);
        if (result) return result;
        flags = 0;
    }
    byte = offset;
    return issueI2CWriteRequest(bus, flags, address, &byte, 1);
}

// Original __text+6e98 and +8208. Bus owns AUX arbitration and selected device.
template<class Bus> int32_t readDPCD(Bus &bus, void *device, uint32_t address,
                                   uint8_t *data, uint32_t length, uint32_t milliseconds)
{
    if (device && bus.device() != device) return error;
    if (!bus.powered()) return notReady;
    int32_t result = bus.waitAuxAvailability(device);
    if (result) return result;
    uint32_t offset = 0, emptyReads = 0;
    while (offset < length) {
        uint32_t count = length - offset < 16 ? length - offset : 16;
        uint32_t current = address + offset;
        bus.writeReg(0x798, current & 255);
        bus.writeReg(0x79c, (current >> 8) & 255);
        bus.writeReg(0x7a0, (current >> 16) & 15);
        bus.writeReg(0x794, (16 * count - 16) | 9);
        bus.writeReg(0x790, 128);
        result = commitAuxTransactionWithRetries(bus, milliseconds, false);
        if (result) break;
        uint32_t received = bus.readReg(0x790, false) & 31;
        if (!received) {
            if (++emptyReads > 5) { result = shortRead; break; }
            continue;
        }
        if (received < count) count = received;
        for (uint32_t i = 0; i != count; ++i) data[offset + i] = bus.readReg(0x7c0 + 4 * i, false);
        offset += count;
    }
    bus.signalAuxAvailability(device);
    return result;
}

template<class Bus> int32_t writeDPCD(Bus &bus, void *device, uint32_t address,
                                    const uint8_t *data, uint32_t length, uint32_t milliseconds)
{
    if (device && bus.device() != device) return error;
    if (!bus.powered()) return notReady;
    int32_t result = bus.waitAuxAvailability(device);
    if (result) return result;
    for (uint32_t offset = 0; offset < length;) {
        uint32_t current = address + offset;
        bus.writeReg(0x790, 128);
        bus.writeReg(0x798, current & 255);
        bus.writeReg(0x79c, (current >> 8) & 255);
        bus.writeReg(0x7a0, (current >> 16) & 15);
        uint32_t count = length - offset < 16 ? length - offset : 16;
        for (uint32_t i = 0; i != count; ++i) bus.writeReg(0x7c0 + 4 * i, data[offset + i]);
        bus.writeReg(0x794, (16 * count - 16) | 8);
        result = commitAuxTransactionWithRetries(bus, milliseconds, false);
        if (result) break;
        offset += count;
    }
    bus.signalAuxAvailability(device);
    return result;
}
}
