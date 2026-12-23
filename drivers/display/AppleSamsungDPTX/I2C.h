/* Apple Inc. AppleSamsungDPTX-332.200.4, I2C-over-AUX transactions. */
#pragma once
#include "Transport.h"

namespace SamsungDPTX {
// Original __text+7b5c. Progress survives retries with an explicit offset;
// offset -1 starts a new address-only transaction on every attempt.
template<class Bus> int32_t readI2CInternal(Bus &bus, void *device, uint32_t address,
    uint32_t offset, uint8_t *data, uint32_t length)
{
    if (device && bus.device() != device) return error;
    if (!bus.powered()) return notReady;
    uint32_t done = 0, retries = 0;
    int32_t result = 0;
    for (;;) {
        if (result) bus.sleepMS(5);
        result = bus.waitAuxAvailability(device);
        if (result) return result;
        if (offset == UINT32_MAX) {
            result = issueI2CReadRequest(bus, 1, address, nullptr, 0);
            done = 0;
        } else {
            result = selectI2CAddress(bus, address, uint16_t(offset + done));
        }
        if (result != error && result != notReady) {
            if (!result) {
                while (done < length) {
                    uint32_t count = length - done < 16 ? length - done : 16;
                    result = issueI2CReadRequest(bus, 4, address, data + done, count);
                    if (result) break;
                    done += count;
                }
            }
            if (result != error && result != notReady) {
                int32_t stopped = issueI2CReadRequest(bus, 2, address, nullptr, 0);
                if (stopped) result = stopped;
            }
        }
        bus.signalAuxAvailability(device);
        // IOAV's original retry predicate rejects only success and these
        // two terminal errors. It does not restrict retries to AUX DEFER.
        if (!result || result == error || result == notReady || retries++ >= 5) return result;
    }
}

// Original __text+79c0. Even a terminal full-read result enters the stock
// segmented fallback when an offset was supplied; each segment rechecks power.
template<class Bus> int32_t readI2C(Bus &bus, void *device, uint32_t address,
    uint32_t offset, uint8_t *data, uint32_t length)
{
    if (device && bus.device() != device) return error;
    if (!bus.powered()) return notReady;
    int32_t result = readI2CInternal(bus, device, address, offset, data, length);
    if (offset != UINT32_MAX && result) {
        for (uint32_t done = 0; done < length;) {
            uint32_t count = length - done < 16 ? length - done : 16;
            result = readI2CInternal(bus, device, address, offset + done, data + done, count);
            if (result) break;
            done += count;
        }
    }
    return result;
}

// Original __text+84f8. A failed final STOP replaces the transfer result.
template<class Bus> int32_t writeI2C(Bus &bus, void *device, uint32_t address,
    uint32_t offset, const uint8_t *data, uint32_t length)
{
    if (device && bus.device() != device) return error;
    if (!bus.powered()) return notReady;
    uint32_t done = 0, retries = 0;
    int32_t result = 0;
    for (;;) {
        if (result) bus.sleepMS(5);
        result = bus.waitAuxAvailability(device);
        if (result) return result;
        if (offset == UINT32_MAX) {
            result = issueI2CWriteRequest(bus, 1, address, nullptr, 0);
            done = 0;
        } else {
            result = selectI2CAddress(bus, address, uint16_t(offset + done));
        }
        if (result != error && result != notReady) {
            if (!result) {
                while (done < length) {
                    uint32_t count = length - done < 16 ? length - done : 16;
                    result = issueI2CWriteRequest(bus, 4, address, data + done, count);
                    if (result) break;
                    done += count;
                }
            }
            if (result != error && result != notReady) {
                int32_t stopped = issueI2CWriteRequest(bus, 2, address, nullptr, 0);
                if (stopped) result = stopped;
            }
        }
        bus.signalAuxAvailability(device);
        if (!result || result == error || result == notReady || retries++ >= 5) return result;
    }
}
}
