/* Reconstructed from Apple Inc., N51/16H88 ADBE0H6Driver.
 * No H7-specific implementation, object tail or register sequence is used.
 */
#include "H6Driver.h"
OSDefineMetaClassAndStructors(N51ADBE0H6Driver,N51NativeADBE0)

struct N51ADBE0H6Driver::Bus {
    N51ADBE0H6Driver &driver;
    UInt32 read(UInt32 address) { return driver.readRegister(address); }
    void write(UInt32 address,UInt32 value) { driver.writeRegister(address,value); }
    void timings(bool value) { driver.timings(value); }
    bool timingsEnabled() { return driver.timingsEnabled(); }
    int32_t updateBlockState(UInt32 block,bool value,bool *changed) {
        return driver.N51NativeADBE0::setBlockState(block,value,changed);
    }
    bool blockSupported(UInt32 block) { return driver.blockSupported(block); }
    void markBlockEnabled(UInt32 block) { driver.markNativeBlockEnabled(block); }
    void recordInterrupt(UInt32 status) { driver.recordNativeInterrupt(status); }
};

void N51ADBE0H6Driver::saveRegisters() { Bus bus{*this};N51H6::save(saved,bus); }
void N51ADBE0H6Driver::restoreRegisters() { Bus bus{*this};N51H6::restore(saved,bus); }
void N51ADBE0H6Driver::setOutputMode(UInt32 value) { Bus bus{*this};N51H6::setOutputMode(bus,value); }
void N51ADBE0H6Driver::setChannels(UInt32 a,UInt32 b,UInt32 c) { Bus bus{*this};N51H6::setChannels(bus,a,b,c); }
void N51ADBE0H6Driver::enableInterrupt() { Bus bus{*this};N51H6::enableInterrupt(bus); }
void N51ADBE0H6Driver::setControl23(bool value) { Bus bus{*this};N51H6::setFlag<23>(bus,value); }
void N51ADBE0H6Driver::setControl19(bool value) { Bus bus{*this};N51H6::setFlag<19>(bus,value); }
void N51ADBE0H6Driver::setControl18(bool value) { Bus bus{*this};N51H6::setFlag<18>(bus,value); }
bool N51ADBE0H6Driver::timingsEnabled() { return readRegister(N51H6::Control)&1; }
bool N51ADBE0H6Driver::hardwareCondition43() { return readRegister(N51H6::Control)&0x200000; }
IOReturn N51ADBE0H6Driver::setBlockState(UInt32 block,bool value,bool *changed) {
    Bus bus{*this};return N51H6::setBlockState(bus,block,value,changed);
}
void N51ADBE0H6Driver::setCRCEnabled(bool value) { Bus bus{*this};N51H6::setFlag<7>(bus,value); }
UInt32 N51ADBE0H6Driver::readCRC() { Bus bus{*this};return N51H6::readCRC(bus); }
UInt32 N51ADBE0H6Driver::acknowledgeInterrupt() { Bus bus{*this};return N51H6::acknowledgeInterrupt(bus); }
void N51ADBE0H6Driver::readBlockStates() { Bus bus{*this};N51H6::readBlockStates(bus); }
void N51ADBE0H6Driver::setControl31(bool value) { Bus bus{*this};N51H6::setFlag<31>(bus,value); }
