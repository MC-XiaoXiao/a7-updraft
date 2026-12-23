/* Reconstructed from Apple Inc., N51/16H88 IOMFBColorManagerDriverH6.
 * Hardware values and formats only. Native object fields and lifetime are
 * supplied by the iOS 13 adapter, never by legacy object offsets.
 */
#pragma once
#include <stddef.h>
#include <stdint.h>

namespace N51ColorH6 {
constexpr uint32_t Control=0x103c;
constexpr int32_t BadArgument=int32_t(0xe00002c2U);
constexpr int32_t Timeout=int32_t(0xe00002d6U);

struct RegisterLayout {
    // The donor writes selected fields even when it returns false. Preserve
    // holes and untouched fields instead of clearing the complete descriptor.
    uint8_t bytes[48];
    void half(unsigned offset,uint16_t value) { __builtin_memcpy(bytes+offset,&value,2); }
    void word(unsigned offset,uint32_t value) { __builtin_memcpy(bytes+offset,&value,4); }
    uint32_t word(unsigned offset) const { uint32_t value;__builtin_memcpy(&value,bytes+offset,4);return value; }
};
static_assert(sizeof(RegisterLayout)==48,"H6 register-format prefix");

constexpr uint32_t MatrixRegisters[9]={0x1000,0x1004,0x1008,0x1014,0x1018,0x101c,0x1028,0x102c,0x1030};
constexpr uint32_t Identity[9]={0x1000,0,0,0,0x1000,0,0,0,0x1000};
constexpr uint32_t Default[9]={0x1000,0,0,0,0,0,0,0,0};

inline bool describeGammaChannel(uint32_t location,uint32_t channel,RegisterLayout &out) {
    out.half(0,1);out.word(44,2);out.word(4,0);out.word(8,1);
    if(location==2)return false;
    if(location>2)return true;
    out.word(20,location ? 10 : 16);out.word(32,location ? 257 : 65);
    out.word(12,16);out.word(16,0);
    if(channel==3)return false;
    if(channel<3)out.word(24,location ? 0x1200+channel*0x1000 : 0x400+channel*0x400);
    return true;
}

inline bool describeGamma(uint32_t location,uint32_t component,RegisterLayout &out) {
    const uint32_t channel=component==2 ? 0 : (component==3 ? 1 : (component==4 ? 2 : 3));
    return describeGammaChannel(location,channel,out);
}

inline bool describeMatrix(uint32_t location,uint32_t row,uint32_t column,uint8_t alternate,RegisterLayout &out) {
    if(location || row>2 || column>2 || (alternate&1))return false;
    out.half(0,256);out.word(44,2);out.word(4,0);out.word(8,0);
    out.word(16,4);out.word(20,12);out.word(32,1);out.word(24,MatrixRegisters[3*row+column]);
    return true;
}

inline uint32_t curveElements(uint32_t location) { return location==2 ? 0 : (location==1 ? 514 : 130); }
inline bool supportsCurve(uint32_t location,uint32_t component) {
    return location<2 && uint32_t(component-2)<3;
}

// The native converter rounds a negative value by adding -1 before ASR.
// Preserve that bias, including exactly representable negative coefficients.
inline uint64_t decodeCoefficient(uint32_t value) {
    const int64_t signedValue=(value&0x8000) ? int64_t(value&0xffff)-65536 : int64_t(value&0xffff);
    return uint64_t(signedValue*0x100000-(signedValue<0 ? 1 : 0));
}
template<unsigned Amount> inline uint64_t arithmeticShift(uint64_t value) {
    static_assert(Amount>0 && Amount<64,"fixed-point arithmetic shift");
    return (value>>Amount)|((value>>63) ? (~uint64_t(0)<<(64-Amount)) : 0);
}
inline uint32_t encodeCoefficient(uint64_t value) {
    int64_t intermediate;const uint64_t shifted=arithmeticShift<19>(value);
    __builtin_memcpy(&intermediate,&shifted,8);
    intermediate+=value>>63 ? -1 : 1;
    uint64_t bits;__builtin_memcpy(&bits,&intermediate,8);bits=arithmeticShift<1>(bits);
    int64_t rounded;__builtin_memcpy(&rounded,&bits,8);
    if(rounded>=32768)return 32767;
    if(rounded< -32768)return 32768;
    return uint32_t(bits)&0xffff;
}
inline void decodeMatrix(uint64_t *out,const uint32_t *in) {
    for(unsigned i=0;i<9;++i)out[i]=decodeCoefficient(in[i]);
}
inline void encodeMatrix(uint32_t *out,const uint64_t *in) {
    for(unsigned i=0;i<9;++i)out[i]=encodeCoefficient(in[i]);
}

template<class Bus> uint32_t readRegister(Bus &bus,uint32_t address) {
    return bus.available() ? bus.readDirect(address) : 0;
}
template<class Bus> void writeRegister(Bus &bus,uint32_t address,uint32_t value) {
    if(bus.available())bus.writeDirect(address,value);
}
template<class Bus> int32_t writeWords(Bus &bus,uint32_t address,size_t count,const uint32_t *values) {
    // The legacy 32-bit loop wraps forever if its last increment overflows.
    // Reject that malformed input before any register writes.
    if((count && !values) || (address&3) || count>(uint64_t(UINT32_MAX)-address)/4)return BadArgument;
    for(size_t i=0;i<count;++i)bus.write(address+uint32_t(i*4),values[i]);
    return 0;
}
template<class Bus> void programIdentity(Bus &bus,uint32_t location,bool enabled) {
    if(location || !bus.available() || !enabled)return;
    for(unsigned i=0;i<9;++i)bus.write(MatrixRegisters[i],Identity[i]);
}
template<class Bus> bool matrixIsZero(Bus &bus,uint32_t location) {
    RegisterLayout layout;
    for(unsigned row=0;row<3;++row)for(unsigned column=0;column<3;++column)
        if(describeMatrix(location,row,column,false,layout) && bus.read(layout.word(24)))return false;
    return true;
}
template<class Bus> bool readBypassed(Bus &bus,uint32_t location) {
    if(!location && bus.available() && !(bus.read(Control)&0x222222U))
        if(!matrixIsZero(bus,0))return false;
    return true;
}
template<class Bus> bool readBypassedWithGate(Bus &bus,uint32_t location) {
    if(location || !bus.available())return true;
    return readBypassed(bus,0);
}

struct GammaSpan {
    const uint32_t *words;
    uint32_t count;
    bool packed;
};

// Native LUT objects are decoded by the adapter. This view borrows their
// words only for the gated synchronous upload. It owns no native object.
template<class Bus> int32_t uploadGamma(Bus &bus,uint8_t encoding) {
    for(unsigned location=0;location<2;++location)for(unsigned channel=0;channel<3;++channel) {
        const GammaSpan table=bus.gamma(location,channel+2,encoding);
        if(table.count>257 || (table.count && !table.words))return BadArgument;
        uint32_t scaled[257];const uint32_t *words=table.words;
        if(location==1) {
            // The original selected-location callback is observable even
            // with a unity multiplier. The adapter retains that callback.
            const int32_t scale=bus.gammaScale();
            if(scale!=0x10000 && table.count) {
                const unsigned samples=table.count*(table.packed ? 2U : 1U);
                const uint64_t denominator=uint64_t(samples-1)<<16;
                uint64_t delta=0;
                for(unsigned sample=0;sample<samples;++sample) {
                    const uint32_t value=table.packed ? uint16_t(table.words[sample/2]>>(16*(sample&1))) : table.words[sample];
                    const uint32_t output=uint32_t(uint64_t(value)-(denominator ? delta*value/denominator : 0));
                    if(table.packed) {
                        if(sample&1)scaled[sample/2]=(scaled[sample/2]&0xffff)|(uint32_t(uint16_t(output))<<16);
                        else scaled[sample/2]=output;
                    } else scaled[sample]=output;
                    delta+=uint64_t(0x10000-int64_t(scale));
                }
                words=scaled;
            }
        }
        RegisterLayout layout;describeGammaChannel(location,channel,layout);
        const int32_t result=writeWords(bus,layout.word(24),table.count,words);
        if(result)return result;
    }
    return 0;
}

template<class Bus> int32_t selectBanks(Bus &bus,uint32_t control,bool selected,unsigned waitLimit=10000) {
    bus.write(Control,(control&0xff333333U)|(selected ? 0x444444U : 0)|0x888888U);
    if(selected)for(unsigned waits=0;;++waits) {
        if(!(bus.read(Control)&0x888888U))break;
        if(waits==waitLimit)return Timeout;
        bus.sleepMS(1);
    }
    return 0;
}
}
