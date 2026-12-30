/* Reconstructed from Apple Inc., N51/16H88 SoC profile routing.
 * H9P supplies the generic parents for the source H6 and V1 factories.
 */
#include "A7Profile.h"
#include "H6Driver.h"
#include "ColorDriver.h"
#include "NativeControllerObjects.h"

N51A7Profile N51A7Profile::instance;
N51A7Profile *N51A7Profile::shared() { return &instance; }
N51A7Profile *N51A7Profile::attach(void *framebuffer) {
    auto *profile=shared();return N51ProfileABI::install(framebuffer,profile) ? profile : nullptr;
}
N51A7Profile *N51A7Profile::resetOverrides() {
    uint32_t count=0;
    __builtin_memcpy(nativeOverrides+N51ProfileABI::override_counter-sizeof(void *),&count,sizeof(count));
    return this;
}
OSObject *N51A7Profile::createAAP() { return n51_profile_aap(this); }
OSObject *N51A7Profile::createTiming() { return new N51ADBE0H6Driver; }
N51NativeADBE0 *N51A7Profile::createInitializedTiming(IOService *provider) {
    if (!provider) return nullptr;
    auto *driver=static_cast<N51NativeADBE0 *>(createTiming());
    if (driver && !driver->initialize(provider,this)) { driver->release();return nullptr; }
    return driver;
}
void *N51A7Profile::createFIFO(void *owner) { return n51_profile_fifo(this,owner); }
OSObject *N51A7Profile::createDither() { return n51_profile_dither(this); }
OSObject *N51A7Profile::createDPB() { return n51_profile_dpb(this); }
OSObject *N51A7Profile::createInitializedAAP(IOService *provider) {
    OSObject *driver=createAAP();
    if (driver && !n51_controller_aap_initialize(driver,provider,this,6)) {
        driver->release();return nullptr;
    }
    return driver;
}
OSObject *N51A7Profile::createInitializedDPB(IOService *provider,N51NativeDisplayPipe *owner) {
    OSObject *driver=createDPB();
    if (driver && !n51_controller_dpb_initialize(driver,provider,this,owner)) {
        driver->release();return nullptr;
    }
    return driver;
}
OSObject *N51A7Profile::createInitializedDither(IOService *provider,UInt32 width,UInt32 height) {
    OSObject *driver=createDither();
    if (driver && !n51_controller_dither_initialize(driver,provider,this,8,width,height)) {
        driver->release();return nullptr;
    }
    return driver;
}
OSObject *N51A7Profile::createColor() { return new N51H6ColorManager; }
N51H6ColorManager *N51A7Profile::createInitializedColor(IOService *provider,N51NativeDisplayPipe *framebuffer,N51NativeADBE0 *timing) {
    if (!provider || !framebuffer || !timing) return nullptr;
    auto *driver=static_cast<N51H6ColorManager *>(createColor());
    if (driver && !driver->initialize(provider,this,framebuffer,timing)) { driver->release();return nullptr; }
    return driver;
}
uint32_t N51A7Profile::blockIndex(uint32_t type) {
    static constexpr uint32_t regions[]={0,1,UINT32_MAX,UINT32_MAX,UINT32_MAX,UINT32_MAX,2,
        UINT32_MAX,4,UINT32_MAX,UINT32_MAX,3,UINT32_MAX,1};
    return type<sizeof(regions)/sizeof(regions[0]) ? regions[type] : UINT32_MAX;
}
uint32_t N51A7Profile::clockIndex(uint32_t type) { return type==11 ? 1 : UINT32_MAX; }

#ifdef N51_SOURCE_H4_BACKENDS
#include "DitherDriverH6.h"
#include "DPBDriverV1.h"
#endif
