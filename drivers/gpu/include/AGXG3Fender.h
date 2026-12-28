#ifndef A7_GPU_AGXG3_FENDER_H
#define A7_GPU_AGXG3_FENDER_H
#include "AGXG3Control.h"

class AGXG3Fender {
    const AGXG3Bus *bus;
    uint32_t requested_state;
    uint32_t script_offset;
    bool powered;

    uint32_t read(uint32_t offset) const { return bus->read32(bus->context, offset); }
    void write(uint32_t offset, uint32_t value);
public:
    void init(const AGXG3Bus *);
    void requestPerformanceState(uint32_t state);
    uint32_t performanceState() const;
    void setPowerInterruptEnable(uint32_t mode);
    void ackPowerInterrupt();
    void setPowered(bool state);
    bool isPowered() const { return powered; }
    bool powerInterruptEnabled() const { return read(0x10) & 1; }
    void writeSleepControlDefault() { write(0, 0x40000000); }
    void setPerformanceOverride(uint32_t value);
    uint32_t sleepControl() const { return read(0); }
    bool sleepControlBit29() const { return sleepControl() & 0x20000000; }
    void clearInterruptStatus() { write(0x14, 7); }
    uint32_t interruptStatus() const { return read(0x14); }
    bool interruptStatusBit1() const { return interruptStatus() & 2; }
    bool hardwareIdle() const;
    bool isStableOff() const;
    void resetScript() { script_offset = 0x10000; }
    void emit32(uint32_t value);
    void finishScript() { write(script_offset, 0xffff0000); }
    void emitWrite32(uint32_t reg, uint32_t value, uint8_t tag);
    void emitWrite64(uint32_t reg, uint64_t value, uint8_t tag);
};
#endif
