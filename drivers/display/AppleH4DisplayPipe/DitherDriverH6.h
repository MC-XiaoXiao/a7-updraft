/* Apple Inc., AppleH8ADBE0 20H392, DitherDriverH6 (5d43104..5d4352c).
 * H9P retains the generic dither initializer and Block register access.
 */
#pragma once
#include "NativeH4Backends.h"
#include <IOKit/IOLib.h>
#include <sys/systm.h>

extern "C" void *IOMallocData(vm_size_t);
extern "C" void IOFreeData(void *,vm_size_t);
extern "C" bool n51_dither_init(OSObject *,IOService *,void *,UInt32,UInt32,UInt32);

class DitherDriverH6 : public DitherDriver_Impl {
    OSDeclareDefaultStructors(DitherDriverH6)
    void *bn;
    void *st;
    void free() override {
        if (bn) {
            void *saved=bn;
            bn=nullptr;
            IOFreeData(saved,12);
            bn=nullptr;
        }
        if (st) {
            void *saved=st;
            st=nullptr;
            IOFreeData(saved,120);
            st=nullptr;
        }
        DitherDriver_Impl::free();
    }
    void saveRegisters() override {
        n51_block_copy(st,registers,120);
        n51_block_copy(bn,registers+0x80,12);
    }
    void restoreRegisters() override {
        n51_block_copy(registers,st,120);
        n51_block_copy(registers+0x80,bn,12);
    }
public:
    bool initialize(IOService *provider,void *soc,UInt32 block,UInt32 width,UInt32 height) override {
        if (!n51_dither_init(this,provider,soc,block,width,height)) return false;
        bn=IOMallocData(12);
        if (!bn) return false;
        st=IOMallocData(120);
        return st!=nullptr;
    }
    UInt32 bypassDepth() override { return 2; }
    void setBitReduction(UInt32 depth) override {
        switch (depth) {
        case 2:case 3:
            writeRegister(0x84,readRegister(0x84)|0x20000000);
            writeRegister(4,(readRegister(4)&0xffff0080)|(depth==2 ? 0x4000 : 0x2042));
            break;
        case 4:
            writeRegister(0x88,0x20202);
            writeRegister(0x84,0x80000001);
            writeRegister(4,0x42);
            break;
        default:
            static const char *const names[]={"BitDepth::FourteenBits","BitDepth::TwelveBits",
                "BitDepth::TenBits","BitDepth::EightBits","BitDepth::SixBits","BitDepth::COUNT"};
            panic("\"%s called with %s\" @%s:%d","virtual void DitherDriverH6::setBitReduction(IOMFB::BitDepth)",
                UInt8(depth)<=5 ? names[UInt8(depth)] : "BitDepth::UNKNOWN","DitherDriverH6.cpp",125);
        }
    }
    UInt32 readDitherOutDepth() override {
        const char *method="virtual IOMFB::BitDepth DitherDriverH6::readDitherOutDepth()";
        const UInt32 config=readRegister(0x84);
        const UInt32 levels=readRegister(0x88);
        bool active=!(config&0x20000000);
        if (active && ((config&0x7770000) || (levels&0x3f3f3f)!=0x20202)) {
            IOLog("%s BN is unbypassed but not configured for 8bit, bypassing\n",method);
            writeRegister(0x84,config|0x20000000);
            active=false;
        }
        const UInt32 spatial=readRegister(4);
        const UInt32 depth=active ? 3 : 2;
        if ((spatial&0x70)!=0x40) return depth;
        const UInt32 width=(spatial>>13)&7;
        switch (width) {
        case 0:
            if (!active) return 4;
            IOLog("%s: dither BN + ST induce a 4Bit depth! Bypassing.\n",method);
            writeRegister(4,spatial&~0x70U);
            break;
        case 1:return depth+1;
        case 2:break;
        default:
            IOLog("%s: unknown configuration 0x%x for DITHER_ST_METHOD.width! Setting to 0x%x\n",method,width,2);
            writeRegister(4,(spatial&~0xe000U)|0x4000);
        }
        return depth;
    }
};
static_assert(sizeof(DitherDriverH6)==88,"H6 register snapshots");
OSDefineMetaClassAndStructors(DitherDriverH6,DitherDriver_Impl)

OSObject *n51_profile_dither(void *) { return new DitherDriverH6; }
bool n51_controller_dither_initialize(OSObject *object,IOService *provider,void *soc,UInt32 block,UInt32 width,UInt32 height) {
    return static_cast<DitherDriverH6 *>(object)->initialize(provider,soc,block,width,height);
}
UInt32 n51_controller_dither_depth(OSObject *object) {
    return static_cast<DitherDriverH6 *>(object)->readDitherOutDepth();
}
void n51_controller_dither_set_depth(OSObject *object,UInt32 depth) {
    static_cast<DitherDriverH6 *>(object)->setBitReduction(depth);
}
