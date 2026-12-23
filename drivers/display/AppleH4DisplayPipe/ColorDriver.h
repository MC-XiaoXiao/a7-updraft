/* Source A7 color backend with the selected iOS 13 generic state owner. */
#pragma once
#include "ColorH6.h"
#include "NativeColorBase.h"
#include "NativeADBE0Base.h"
class N51A7Profile;
class N51NativeDisplayPipe;

class N51H6ColorManager : public N51NativeColor {
    OSDeclareDefaultStructors(N51H6ColorManager)
    N51NativeADBE0 *owner=nullptr; // Borrowed; the controller destroys color before its timing owner.
    IOReturn lastError=kIOReturnSuccess;
    bool initialized=false,initializing=false;
    N51NativeGamma *preparedCurves[4]={}; // Native parent fields own these; callbacks only republish them.
    struct Bus;
    bool available();
    void uploadGamma();
    void createCurves(bool);
    void fail(IOReturn value) { if(lastError==kIOReturnSuccess)lastError=value; }
protected:
    UInt32 readRegister(UInt32) override;
    void writeRegister(UInt32,UInt32) override;
    void resetHardware() override;
    IOReturn hardwareEntry28() override { return kIOReturnUnsupported; }
    IOReturn applyEncoding() override;
    bool describeGamma(UInt32,UInt32,void *) override;
    bool describeMatrix(UInt32,UInt32,UInt32,UInt8,void *) override;
    void programIdentity(void *,UInt32,bool) override;
    void hardwareEntry42() override {}
    bool readBypassedWithGate(UInt32) override;
    UInt32 hardwareEntry44() override { return 1; }
    UInt32 hardwareEntry45() override { return 1; }
    bool initDriver(void *,void *,void *,void *) override;
    IOReturn setEncoding(UInt32,UInt32) override;
    IOReturn getEncoding(UInt32,UInt8 *) override;
    IOReturn setMatrix(UInt32,const UInt64 *) override;
    IOReturn getMatrix(UInt32,UInt64 *) override;
    UInt32 hardwareEntry54() override { return 1; }
    void setCallback62(void *value) override { nativeWrite(Field_callback62,value); }
    void setCallback63(void *value) override { nativeWrite(Field_callback63,value); }
    UInt32 blockType() override { return 13; }
    const UInt32 *matrixData(UInt32,UInt32) override;
    bool readBypassed(UInt32) override;
    void writeWords(void *,UInt32,UInt32,const UInt32 *) override;
    void writeWord(void *,UInt32 address,UInt32 value) override { writeRegister(address,value); }
    void hardwareEntry69() override {}
    void hardwareEntry70() override {}
    void decodeMatrix(UInt64 *,const UInt32 *) override;
    void encodeMatrix(UInt32 *,const UInt64 *) override;
    UInt32 hardwareEntry73() override { return 0; }
    UInt32 curveElements(UInt32 location) override { return N51ColorH6::curveElements(location); }
    void createInputCurves() override { createCurves(false); }
    void createOutputCurves() override { createCurves(true); }
    bool pairedCurves() override { return true; }
    bool supportsCurve(UInt32 location,UInt32 component) override { return N51ColorH6::supportsCurve(location,component); }
    virtual IOReturn hardwareEntry79() { return kIOReturnUnsupported; }
public:
    // The native gamma interface's presence and enabled getters both
    // dispatch to this common-state getter on the H6 implementation.
    bool gammaCorrectionEnabled() { return hasNativeState(); }
    bool supportsColorManager() { return hardwareEntry45()!=0; }
    // One initialization per object. Provider, framebuffer and timing owner
    // remain owned by the gated controller for the entire color lifetime.
    bool initialize(IOService *provider,N51A7Profile *profile,N51NativeDisplayPipe *framebuffer,N51NativeADBE0 *timing) {
        return initDriver(provider,profile,framebuffer,timing);
    }
    IOReturn hardwareError() const { return lastError; }
};
static_assert(sizeof(N51H6ColorManager)==1168,"source H6 color state follows the complete native base");
