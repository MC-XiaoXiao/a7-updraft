/* Apple Inc., IOMobileFramebuffer-166.6.1 / N51 filter restoration.
 * Integer divisions, 32-bit wraparound and phase mirroring follow the
 * original ARM64 code. No floating-point transcendental runtime is needed.
 */
#include "Filter.h"
#include "FilterTables.h"

namespace {
int32_t signedWord(uint32_t word) {
    int32_t value;__builtin_memcpy(&value,&word,sizeof(value));return value;
}
int32_t arithmeticShift(int32_t value,unsigned shift) {
    const uint32_t word=uint32_t(value);
    return signedWord((word>>shift)|(value<0 ? ~UINT32_C(0)<<(32-shift) : 0));
}
int32_t divide(int32_t numerator,int32_t denominator) {
    if (!denominator) return 0; // ARM64 SDIV behavior.
    if (numerator==INT32_MIN && denominator==-1) return INT32_MIN;
    return numerator/denominator;
}
}

int32_t N51H4::filterWeight(unsigned taps,int32_t position)
{
    if (taps!=5 && taps!=9) return 0;
    if (!position) return 65536;
    const uint32_t distance=uint32_t(position<0 ? -int64_t(position) : position);
    if (distance>((taps-1)/2)*4096U) return 0;
    const unsigned quarter=(taps-1)/4;
    const uint32_t fraction=(distance<<quarter)&1023U;
    const unsigned index=distance>>(quarter+2);
    const int32_t *table=taps==5 ? FilterKernel5 : FilterKernel9;
    if (fraction) {
        const int32_t upper=divide(table[index+1],position),lower=divide(table[index],position);
        const uint32_t blended=uint32_t(upper)*fraction+uint32_t(lower)*(1024-fraction);
        return arithmeticShift(divide(signedWord(blended),position),2);
    }
    const int32_t shifted=arithmeticShift(position,4);
    return table[index] ? divide(table[index],shifted*shifted) : 0;
}

int32_t N51H4::generateFilter(unsigned taps,double scale,uint32_t *coefficients,size_t words)
{
    if ((taps!=5 && taps!=9) || !coefficients || words<taps*16U || !(scale>=0 && scale<=1))
        return BadArgument;
    // FCVTZS Xn,D0,#8 reduces every supported scale to one of 257 inputs.
    const int32_t fixed=int32_t(scale*256);
    const int32_t half=int32_t((taps-1)/2);
    int32_t samples[9][9]={};
    for (unsigned tap=0;tap<taps;++tap) for (unsigned phase=0;phase<9;++phase) {
        const int32_t position=((int32_t(tap)-half)*16-int32_t(phase))*fixed;
        samples[tap][phase]=filterWeight(taps,position);
    }
    for (unsigned phase=0;phase<9;++phase) {
        double total=0;
        for (unsigned tap=0;tap<taps;++tap) total+=samples[tap][phase];
        for (unsigned tap=0;tap<taps;++tap) {
            const int32_t numerator=signedWord(uint32_t(samples[tap][phase])<<12);
            const uint32_t value=total==0 ? 0 : uint16_t(int32_t(double(numerator)/total));
            if (phase==8) coefficients[(taps-1-tap)*16+8]=value;
            else {
                coefficients[tap*16+phase]=value;
                if (phase) coefficients[(taps-1-tap)*16+16-phase]=value;
            }
        }
    }
    return Success;
}

int32_t N51H4::stageHorizontalFilter(Registers &registers,uint32_t offset,double scale)
{
    if (offset!=0x3100 && offset!=0x3500) return BadArgument;
    if (!registers.reserve(1)) return NoSpace;
    uint32_t coefficients[144];
    const int32_t result=generateFilter(9,scale,coefficients,144);
    return result ? result : registers.stageFilter(true,offset,coefficients,144);
}

int32_t N51H4::stageVerticalFilter(Registers &registers,uint32_t offset,double scale)
{
    if (offset!=0x3900 && offset!=0x3b00) return BadArgument;
    if (!registers.reserve(1)) return NoSpace;
    uint32_t coefficients[80];
    const int32_t result=generateFilter(5,scale,coefficients,80);
    return result ? result : registers.stageFilter(false,offset,coefficients,80);
}
