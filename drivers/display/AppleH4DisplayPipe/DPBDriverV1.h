/* Apple Inc., AppleH8ADBE0 20H392, DPBDriverV1 (5d4c02c..5d4cd78).
 * The 152-byte DPBDriver_Impl owns the gate, interrupt source and state.
 */
#pragma once
#include "NativeH4Backends.h"
#include "NativeColorBase.h"
#include "NativeControllerRuntime.h"
#include <IOKit/IOLib.h>

extern "C" void n51_dpb_publish_irq(DPBDriver_Impl *,UInt32);
extern "C" UInt32 n51_dpb_consume_irq(DPBDriver_Impl *);
extern "C" void n51_dpb_enable_irq(DPBDriver_Impl *);
extern "C" void n51_dpb_disable_irq(DPBDriver_Impl *);
extern "C" void n51_dpb_set_state(DPBDriver_Impl *,UInt32,bool);
extern "C" void n51_dpb_apply_params(DPBDriver_Impl *,N51H4::PixelBacklightParams *,UInt32);
extern "C" char n51_dpb_curve_view;
extern "C" void n51_dpb_curve_init(N51NativeGamma *,UInt32,UInt32,UInt32,const UInt32 *,size_t,bool,UInt32,UInt8);
extern "C" void n51_dpb_configure(DPBDriver_Impl *,UInt32,UInt32);

class DPBDriverV1 : public DPBDriver_Impl {
    OSDeclareDefaultStructors(DPBDriverV1)
    void writeControl(UInt32 value) {
        writeRegister(0,value);
        control=value;
    }
    UInt32 defaultLPF() override { return 0x72725050; }
    UInt32 defaultLPF2() override { return 4; }
    UInt32 defaultLPFSlope() override { return 0x300; }
    UInt32 defaultSlope() override { return 0x380; }
    bool filterInterrupt() override {
        if (!started) return false;
        const UInt32 status=readRegister(0x68);
        writeRegister(0x68,status);
        n51_dpb_publish_irq(this,status);
        return status&3;
    }
    void handleInterrupt() override {
        if (started && (n51_dpb_consume_irq(this)&2) && state==1) disable(true);
    }
    void turnOnGated(N51H4::PixelBacklightParams *params) override {
        const UInt32 previous=control;
        n51_dpb_set_state(this,2,false);
        n51_dpb_enable_irq(this);
        writeControl((previous&0xfffffe20)|0x43);
        n51_dpb_apply_params(this,params,1);
        commit(true,true,0);
        IOLog("%s, DPB enabled\n","virtual void DPBDriverV1::turnOn_gated(const PixelBacklightModulator::CustomParams *)");
    }
    void turnOffGated(bool fast,N51H4::PixelBacklightParams *params) override {
        if (state!=2) return;
        const UInt32 previous=control;
        n51_dpb_apply_params(this,params,fast ? 2 : 3);
        writeControl(previous|4);
        commit(true,true,0);
        n51_dpb_set_state(this,1,fast);
        IOLog("%s DPB disabled: fast: %d\n",
            "virtual void DPBDriverV1::turnOff_gated(bool, const PixelBacklightModulator::CustomParams *)",fast);
    }
    void uploadCurve(N51NativeGamma *curve,UInt32 start,UInt32 end) {
        const UInt8 *object=reinterpret_cast<const UInt8 *>(curve);
        UInt32 count;
        __builtin_memcpy(&count,object+N51ColorABI::Gamma_count,sizeof(count));
        for (UInt32 address=start;address<end;address+=0x400) {
            const void *data;
            __builtin_memcpy(&data,object+N51ColorABI::Gamma_data,sizeof(data));
            n51_block_copy(registers+address,data,count*4);
        }
        // The native curve's deleting destructor owns both allocations.
        using Destroy=void (*)(N51NativeGamma *);
        (*reinterpret_cast<Destroy **>(curve))[1](curve);
    }
    void loadCurves() override {
        static const UInt32 output[]={0,0,64,0x8001,96,0x10001,128,0x20002,
            160,0x40004,192,0x80008,224,0x100010,225,0x100010};
        static const UInt32 input[]={0,0,128,0x100400,129,0x100400};
        auto *out=static_cast<N51NativeGamma *>(n51_gamma_allocate(&n51_dpb_curve_view));
        n51_dpb_curve_init(out,226,0,10,output,8,true,0,0);
        auto *in=static_cast<N51NativeGamma *>(n51_gamma_allocate(&n51_dpb_curve_view));
        n51_dpb_curve_init(in,130,0,16,input,3,true,1,0);
        uploadCurve(in,0x4000,0x5000);
        uploadCurve(out,0x5000,0x5c00);
    }
    void disable(bool apply) override {
        const UInt32 previous=control;
        n51_dpb_disable_irq(this);
        writeControl(previous&~1U);
        n51_dpb_set_state(this,0,false);
        if (apply) commit(true,true,0);
    }
    void resetWindow() override { writeRegister(4,0); }
    void setFrameSize(UInt32 width,UInt32 height) override {
        writeRegister(8,0);
        writeRegister(12,((height-1)<<16)|((width-1)&0xffff));
    }
    void selectLPF(UInt32 mode) override {
        static const UInt32 values[]={0x72725050,0x74745050,0x77775050};
        setLPF(mode-1<3 ? values[mode-1] : 0,4);
    }
    void setLPF(UInt32 a,UInt32 b) override { writeRegister(0x10,a);writeRegister(0x14,b); }
    void configureHistogram() override { writeRegister(0x18,0x5009ba5); }
    void configureScale() override { writeRegister(0x20,0x1000000); }
    void setSlopes(UInt32 lpf,UInt32 slope) override {
        writeRegister(0x24,((lpf&0x3ff)<<16)|(slope&0x3ff));
    }
    IOReturn setBacklight(UInt32 value,UInt32 flags) override {
        if (value-1>4) return kIOReturnBadArgument;
        const UInt32 scaled=value*0x3fff/5;
        writeRegister(0x60,((readRegister(0x60)|flags)&0xc000ffff)|(scaled<<16));
        return kIOReturnSuccess;
    }
    void overrideBacklight(UInt32 enabled) override {
        writeRegister(0x60,(readRegister(0x60)&~1U)|enabled);
    }
    void configureGain() override { writeRegister(0x40,0x1000100); }
    void configureThreshold() override { writeRegister(0x44,0x15e); }
    void configureOffset() override { writeRegister(0x48,0x80); }
    void maskInterrupts() override { writeRegister(0x64,0);writeRegister(0x68,3); }
    void unmaskInterrupts() override { writeRegister(0x68,3);writeRegister(0x64,2); }
    UInt32 readDim() override { return readRegister(0x34)<<3; }
    void commit(bool live,bool async,UInt32 bank) override {
        UInt32 command=live ? 0x2000 : 0xa000;
        if (bank==1) command|=0x7f;
        if (bank==2) command|=0x1c00;
        writeRegister(0x1c,command);
        if (!async) {
            do { IOSleep(1); } while (readRegister(0x1c)&0x3c7f);
        }
    }
    void configure(UInt32 width,UInt32 height) override {
        control=readRegister(0);
        n51_dpb_configure(this,width,height);
    }
public:
    bool pwmEnabled() override { return readRegister(0)&1; }
    // Primary slots 72..76 also implement the five methods at this+64.
    bool hasGamma() override { return true; }
    bool gammaEnabled() override { return readRegister(0)&0x20; }
    IOReturn setGamma(bool enabled) override {
        writeControl((control&~0x20U)|(enabled ? 0x20 : 0));
        commit(true,true,0);
        return kIOReturnSuccess;
    }
    IOReturn getGammaTable(N51H4::GammaTable *table) override {
        if (!table) {
            IOLog("%s: NULL argument given\n","virtual IOReturn DPBDriverV1::getGammaCorrectionTable(IOMFBGammaTable *) const");
            return kIOReturnBadArgument;
        }
        UInt32 packed[3][129];
        for (unsigned i=0;i<129;++i)
            for (unsigned c=0;c<3;++c)
                packed[c][i]=readRegister(0x3000+c*0x400+i*4);
        for (unsigned i=0;i<129;++i) {
            for (unsigned c=0;c<3;++c) {
                table->channels[c][2*i]=packed[c][i]&0x3ff;
                if (i<128) table->channels[c][2*i+1]=(packed[c][i]>>16)&0x3ff;
            }
        }
        return kIOReturnSuccess;
    }
    IOReturn setGammaTable(const N51H4::GammaTable *table) override {
        if (!table) {
            IOLog("%s called with NULL LUT\n","virtual IOReturn DPBDriverV1::setGammaCorrectionTable(const IOMFBGammaTable *)");
            return kIOReturnBadArgument;
        }
        UInt32 packed[3][129];
        for (unsigned i=0;i<129;++i) {
            for (unsigned c=0;c<3;++c) {
                const auto *channel=table->channels[c];
                const UInt32 high=i<128 ? channel[2*i+1]&0x3ff : 0;
                packed[c][i]=(channel[2*i]&0x3ff)|(high<<16);
            }
        }
        for (unsigned i=0;i<129;++i)
            for (unsigned c=0;c<3;++c)
                writeRegister(0x3000+c*0x400+i*4,packed[c][i]);
        commit(true,true,2);
        return kIOReturnSuccess;
    }
};
static_assert(sizeof(DPBDriverV1)==152,"V1 reuses the entire DPBDriver_Impl state");
OSDefineMetaClassAndStructors(DPBDriverV1,DPBDriver_Impl)

OSObject *n51_profile_dpb(void *) { return new DPBDriverV1; }
bool n51_controller_dpb_pwm(OSObject *object) { return static_cast<DPBDriverV1 *>(object)->pwmEnabled(); }
bool n51_controller_dpb_gamma_enabled(void *gamma) { return static_cast<N51DPBGamma *>(gamma)->gammaEnabled(); }
IOReturn n51_controller_dpb_set_gamma(void *gamma,bool enabled) {
    return static_cast<N51DPBGamma *>(gamma)->setGamma(enabled);
}
IOReturn n51_controller_dpb_get_gamma_table(void *gamma,N51H4::GammaTable *table) {
    return static_cast<N51DPBGamma *>(gamma)->getGammaTable(table);
}
IOReturn n51_controller_dpb_set_gamma_table(void *gamma,const N51H4::GammaTable *table) {
    return static_cast<N51DPBGamma *>(gamma)->setGammaTable(table);
}
