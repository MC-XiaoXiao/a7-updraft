/* Reconstructed from Apple Inc., N51/16H88 IOMFBColorManagerDriverH6.
 * Generic state, curves and matrix bookkeeping use the same iOS 13 provider.
 * Source hardware failures latch until object teardown; callers can inspect
 * hardwareError(). A failed native initialization is never published.
 */
#include "ColorDriver.h"
#include <IOKit/IOLib.h>
OSDefineMetaClassAndStructors(N51H6ColorManager,N51NativeColor)

bool N51H6ColorManager::available() {
    // A cached enabled-block bit survives domain shutdown. Permission must
    // be checked before any owner query or generic Block MMIO operation.
    return lastError==kIOReturnSuccess && nativeRead<UInt8>(RegisterAccessField)
        && owner && owner->blockEnabled(blockType());
}
UInt32 N51H6ColorManager::readRegister(UInt32 address) {
    return available() ? N51NativeColor::readRegister(address) : 0;
}
void N51H6ColorManager::writeRegister(UInt32 address,UInt32 value) {
    if(available())N51NativeColor::writeRegister(address,value);
}

struct N51H6ColorManager::Bus {
    N51H6ColorManager &driver;
    bool available() { return driver.available(); }
    UInt32 read(UInt32 address) { return driver.readRegister(address); }
    void write(UInt32 address,UInt32 value) { driver.writeRegister(address,value); }
    void sleepMS(unsigned ms) { IOSleep(ms); }
    N51ColorH6::GammaSpan gamma(unsigned location,unsigned component,UInt8 encoding) {
        const auto *table=static_cast<const UInt8 *>(n51_color_get_lut(&driver,location,component,encoding));
        if(!table)return {nullptr,1,false};
        N51ColorH6::GammaSpan result{};UInt8 packed;
        __builtin_memcpy(&result.words,table+N51ColorABI::Gamma_data,sizeof(result.words));
        __builtin_memcpy(&result.count,table+N51ColorABI::Gamma_count,sizeof(result.count));
        __builtin_memcpy(&packed,table+N51ColorABI::Gamma_packed,sizeof(packed));
        result.packed=packed!=0;return result;
    }
    int32_t gammaScale() {
        driver.hasNativeState(); // Original selected-location callback, even for unity scale.
        return driver.nativeRead<int32_t>(Field_gamma_scale);
    }
};
void N51H6ColorManager::uploadGamma() {
    Bus bus{*this};fail(N51ColorH6::uploadGamma(bus,nativeRead<UInt8>(Field_requested)));
}
void N51H6ColorManager::resetHardware() {
    if(!available())return;
    n51_color_apply_matrix(this,0,0);
    writeRegister(N51ColorH6::Control,0x222222);
    uploadGamma();if(lastError)return;
    Bus bus{*this};fail(N51ColorH6::selectBanks(bus,readRegister(N51ColorH6::Control),true));
    if(lastError)return;
    uploadGamma();if(lastError)return;
    writeRegister(N51ColorH6::Control,0);
    for(unsigned i=0;i<3;++i)nativeWrite(Field_applied+i,nativeRead<UInt8>(Field_requested+i));
}
IOReturn N51H6ColorManager::applyEncoding() {
    if(!available())return lastError ? lastError : kIOReturnUnsupported;
    if(nativeRead<UInt8>(Field_requested)!=nativeRead<UInt8>(Field_applied)
       || nativeRead<float>(Field_applied_gain)!=nativeRead<float>(Field_requested_gain)) {
        n51_color_apply_matrix(this,0,0);
        if(lastError)return lastError;
        nativeWrite(Field_applied,nativeRead<UInt8>(Field_requested));
    }
    return kIOReturnSuccess;
}
bool N51H6ColorManager::describeGamma(UInt32 location,UInt32 component,void *layout) {
    return N51ColorH6::describeGamma(location,component,*static_cast<N51ColorH6::RegisterLayout *>(layout));
}
bool N51H6ColorManager::describeMatrix(UInt32 location,UInt32 row,UInt32 column,UInt8 alternate,void *layout) {
    return N51ColorH6::describeMatrix(location,row,column,alternate,*static_cast<N51ColorH6::RegisterLayout *>(layout));
}
void N51H6ColorManager::programIdentity(void *,UInt32 location,bool enabled) {
    Bus bus{*this};N51ColorH6::programIdentity(bus,location,enabled);
}
bool N51H6ColorManager::readBypassedWithGate(UInt32 location) {
    Bus bus{*this};return N51ColorH6::readBypassedWithGate(bus,location);
}
bool N51H6ColorManager::readBypassed(UInt32 location) {
    Bus bus{*this};return N51ColorH6::readBypassed(bus,location);
}
bool N51H6ColorManager::initDriver(void *provider,void *profile,void *context,void *timingOwner) {
    if(!provider || !profile || !context || !timingOwner || lastError || initialized || initializing)return false;
    initializing=true;
    auto finish=[&](bool success) { initialized=success;initializing=false;return success; };
    owner=static_cast<N51NativeADBE0 *>(timingOwner);
    // The native initializer ignores the void curve callbacks' results.
    // Prepare all four first, so native initialization never sees an OOM
    // between clearing its curve fields and invoking those callbacks.
    createCurves(false);createCurves(true);
    if(lastError)return finish(false);
    const bool result=N51NativeColor::initDriver(provider,profile,context,timingOwner);
    if(!result)fail(kIOReturnNotReady);
    return finish(result && !lastError);
}
IOReturn N51H6ColorManager::setEncoding(UInt32 location,UInt32 value) {
    if(!available())return lastError ? lastError : kIOReturnUnsupported;
    if(!location && !value)value=nativeRead<UInt8>(Field_requested);
    return N51NativeColor::setEncoding(location,value);
}
IOReturn N51H6ColorManager::getEncoding(UInt32 location,UInt8 *value) {
    return available() ? N51NativeColor::getEncoding(location,value) : (lastError ? lastError : kIOReturnUnsupported);
}
IOReturn N51H6ColorManager::setMatrix(UInt32 location,const UInt64 *value) {
    return available() ? N51NativeColor::setMatrix(location,value) : (lastError ? lastError : kIOReturnUnsupported);
}
IOReturn N51H6ColorManager::getMatrix(UInt32 location,UInt64 *value) {
    return available() ? N51NativeColor::getMatrix(location,value) : (lastError ? lastError : kIOReturnUnsupported);
}
const UInt32 *N51H6ColorManager::matrixData(UInt32 location,UInt32 mode) {
    if(location)return nullptr;
    if(!mode || mode==8)return nullptr;
    if(mode<=4)return N51ColorH6::Identity;
    if(mode==5)return reinterpret_cast<const UInt32 *>(reinterpret_cast<const UInt8 *>(this)+Field_working_matrix);
    if(mode==6)return reinterpret_cast<const UInt32 *>(reinterpret_cast<const UInt8 *>(this)+Field_default_matrix);
    return N51ColorH6::Default;
}
void N51H6ColorManager::writeWords(void *,UInt32 address,UInt32 count,const UInt32 *values) {
    Bus bus{*this};fail(N51ColorH6::writeWords(bus,address,count,values));
}
void N51H6ColorManager::decodeMatrix(UInt64 *out,const UInt32 *in) {
    for(unsigned i=0;i<9;++i)out[i]=N51ColorH6::decodeCoefficient(in[i]);
}
void N51H6ColorManager::encodeMatrix(UInt32 *out,const UInt64 *in) {
    for(unsigned i=0;i<9;++i)out[i]=N51ColorH6::encodeCoefficient(in[i]);
}
void N51H6ColorManager::createCurves(bool output) {
    // Original H6 sample positions and 20-bit normalized endpoints.
    static const UInt32 inputPoints[]={0,0,128,0xfffff,129,0xfffff};
    static const UInt32 outputPoints[]={0,0,512,0xfffff,513,0xfffff};
    const unsigned field=output ? Field_output_curves : Field_input_curves;
    const unsigned prepared=output ? 2 : 0;
    if(preparedCurves[prepared] && preparedCurves[prepared+1]) {
        nativeWrite(field,preparedCurves[prepared]);nativeWrite(field+8,preparedCurves[prepared+1]);return;
    }
    if(lastError)return;
    auto create=[&](UInt32 count,UInt32 bits,const UInt32 *points,UInt32 kind) -> N51NativeGamma * {
        auto *curve=new N51NativeGamma(count,0,bits,points,3,pairedCurves(),kind);
        if(!curve) { fail(kIOReturnNoMemory);return nullptr; }
        const void *data=nullptr;
        __builtin_memcpy(&data,reinterpret_cast<const UInt8 *>(curve)+N51ColorABI::Gamma_data,sizeof(data));
        if(!data)fail(kIOReturnNoMemory);
        return curve;
    };
    auto *input=create(curveElements(0),16,inputPoints,output ? 2 : 1);
    preparedCurves[prepared]=input;nativeWrite(field,input);
    if(lastError)return;
    auto *end=create(curveElements(1),10,outputPoints,output ? 2 : 0);
    preparedCurves[prepared+1]=end;nativeWrite(field+8,end);
}
