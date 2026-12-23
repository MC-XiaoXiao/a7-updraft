/* A7 SoC capabilities and backend selection, using the iOS 13 protocol. */
#pragma once
#include "NativeProfileABI.h"
class IOService;
class N51NativeADBE0;
class N51H6ColorManager;
class N51NativeDisplayPipe;

class N51A7Profile {
    uint8_t nativeOverrides[N51ProfileABI::instance_size-sizeof(void *)]={};
    constexpr N51A7Profile()=default;
    static N51A7Profile instance;
public:
    static N51A7Profile *shared();
    static N51A7Profile *attach(void *framebuffer);
    // Retained source H6 backend initialized by the selected generic Block.
    // The controller must power its register domain before this reads MMIO.
    N51NativeADBE0 *createInitializedTiming(IOService *);
    // Retained color backend; the framebuffer and initialized timing are borrowed.
    N51H6ColorManager *createInitializedColor(IOService *,N51NativeDisplayPipe *,N51NativeADBE0 *);
    OSObject *createInitializedAAP(IOService *);
    OSObject *createInitializedDPB(IOService *,N51NativeDisplayPipe *);
    OSObject *createInitializedDither(IOService *,uint32_t,uint32_t);
    // No virtual destructor: the native interface begins with reset.
    virtual N51A7Profile *resetOverrides(); // 0
    virtual bool feature1() { return true; }
    virtual bool feature2() { return false; }
    virtual bool feature3() { return false; }
    virtual bool feature4() { return false; }
    virtual bool feature5() { return true; }
    virtual bool feature6() { return false; }
    virtual OSObject *createAAP(); // 7: retained native PreH8 implementation
    virtual OSObject *createTiming(); // 8: source H6 timing implementation
    virtual void *createFIFO(void *); // 9: native iOS 13 wrapper interface
    virtual void *factory10() { return nullptr; }
    virtual OSObject *createDither(); // 11: retained native H6 implementation
    virtual OSObject *createDPB(); // 12: retained native V1 implementation
    virtual OSObject *createColor(); // 13: source H6 color implementation
    virtual void *factory14() { return nullptr; }
    virtual void *factory15() { return nullptr; }
    virtual void *factory16() { return nullptr; }
    virtual void *factory17() { return nullptr; }
    virtual void *factory18() { return nullptr; }
    virtual void *factory19() { return nullptr; }
    virtual void *factory20() { return nullptr; } // Added by iOS 13.
    virtual uint32_t blockIndex(uint32_t); // 21: old A7 slot 20
    virtual uint32_t clockIndex(uint32_t); // 22: old A7 slot 21
    virtual void *factory23() { return nullptr; }
    virtual void *factory24() { return nullptr; }
    virtual bool feature25() { return false; }
    virtual bool feature26() { return false; }
    virtual bool feature27() { return false; }
    virtual bool feature28() { return false; }
    virtual bool feature29() { return false; }
    virtual bool feature30() { return false; }
};
static_assert(sizeof(N51A7Profile)==N51ProfileABI::instance_size,"selected native SoC profile state extent");
