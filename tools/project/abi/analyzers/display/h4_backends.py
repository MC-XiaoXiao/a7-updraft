"""H9P generic block parents for the source H6 dither and V1 backlight."""
import struct

from project.abi.core import adrp_target, branch_target, calls, resolve


DITHER = {
    18: 'void saveRegisters()', 19: 'void restoreRegisters()',
    27: 'void setBitReduction(UInt32)', 28: 'UInt32 readDitherOutDepth()',
    29: 'UInt32 bypassDepth()', 30: 'bool initialize(IOService *,void *,UInt32,UInt32,UInt32)',
}
DPB = {
    41: 'UInt32 defaultLPF()', 42: 'UInt32 defaultLPF2()',
    43: 'UInt32 defaultLPFSlope()', 44: 'UInt32 defaultSlope()', 47: 'bool pwmEnabled()',
    49: 'bool filterInterrupt()', 50: 'void handleInterrupt()',
    51: 'void turnOnGated(N51H4::PixelBacklightParams *)',
    52: 'void turnOffGated(bool,N51H4::PixelBacklightParams *)',
    53: 'void loadCurves()', 54: 'void disable(bool)', 55: 'void resetWindow()',
    56: 'void setFrameSize(UInt32,UInt32)', 57: 'void selectLPF(UInt32)',
    58: 'void setLPF(UInt32,UInt32)', 59: 'void configureHistogram()',
    60: 'void configureScale()', 61: 'void setSlopes(UInt32,UInt32)',
    62: 'IOReturn setBacklight(UInt32,UInt32)', 63: 'void overrideBacklight(UInt32)',
    64: 'void configureGain()', 65: 'void configureThreshold()', 66: 'void configureOffset()',
    67: 'void maskInterrupts()', 68: 'void unmaskInterrupts()', 69: 'UInt32 readDim()',
    70: 'void commit(bool,bool,UInt32)', 71: 'void configure(UInt32,UInt32)',
}


def emit_backend_bases(image, classes, symbols, profile, directory):
    bindings = {}
    header = '''/* AppleMobileDispH9P generic parents for the A7 hardware classes. */
#pragma once
#include <IOKit/IOService.h>
#include "ControllerBoot.h"
#include "PixelBacklight.h"
extern "C" void n51_block_copy(void *,const void *,UInt32);
class N51BlockStorage : public OSObject {
protected:
    UInt8 *registers;
    UInt8 blockState[40];
};
static_assert(sizeof(N51BlockStorage)==64,"DPB gamma offset");
class N51DPBGamma {
public:
    virtual bool hasGamma() = 0;
    virtual bool gammaEnabled() = 0;
    virtual IOReturn setGamma(bool) = 0;
    virtual IOReturn getGammaTable(N51H4::GammaTable *) = 0;
    virtual IOReturn setGammaTable(const N51H4::GammaTable *) = 0;
};
'''
    for slot, name, size, count, hardware in (
            ('11', 'DitherDriver_Impl', 72, 32, DITHER), ('12', 'DPBDriver_Impl', 152, 72, DPB)):
        dpb = slot == '12'
        base = classes[name]
        tag = f'{len(name)}{name}'
        table = symbols['__ZTV'+tag] + 16
        # The concrete factory calls its immediate parent's C2 with the metaclass.
        call = int(profile['native_only_factories'][slot]['constructor'], 16) + 28
        ctor = branch_target(call, image.word(call))
        dtor = base['slots'][0] - 4
        page, add, store = struct.unpack('<3I', image.read(ctor+12, 12))
        if (base['instance_size'] != size or len(base['slots']) != count
                or adrp_target(ctor+12, page) + (add >> 10 & 4095) != table or store != 0xf9000008
                or resolve(image, dtor) != resolve(image, classes['Block']['slots'][0]-4)):
            raise ValueError('display ABI: generic block layout or lifecycle changed: '+name)
        bindings['__ZN'+tag+'C2EPK11OSMetaClass'] = ctor
        bindings['__ZN'+tag+'D2Ev'] = dtor
        for index, suffix in ((13, '4initEv'), (14, '4freeEv'), (23, '12readRegisterEj'), (24, '13writeRegisterEjj')):
            bindings['__ZN'+tag+suffix] = base['slots'][index]
        parents = 'N51BlockStorage'
        state = 'void *profile;'
        if dpb:
            if struct.unpack('<qQ', image.read(table+count*8, 16)) != (-64, 0):
                raise ValueError('display ABI: DPB gamma adjustment changed')
            parents += ', public N51DPBGamma'
            state = '''bool started;
    UInt8 private73[7];
    UInt32 state;
    UInt8 private84[64];
    UInt32 control;'''
        header += f'''class {name} : public {parents} {{
    OSDeclareAbstractStructors({name})
protected:
    {state}
    bool init() override;
    void free() override;
'''
        for index in range(15, count):
            if index in hardware:
                declaration = hardware[index] + ' = 0'
            elif index in (23, 24):
                declaration = 'UInt32 readRegister(UInt32)' if index == 23 else 'void writeRegister(UInt32,UInt32)'
            else:
                method = f'inheritedSlot{index}'
                declaration = f'void {method}()'
                bindings[f'__ZN{tag}{len(method)}{method}Ev'] = base['slots'][index]
            header += f'    virtual {declaration}; // {index}\n'
        header += f'}};\nstatic_assert(sizeof({name})=={size},"{name} ABI");\n'

    # V2's callers identify the shared DPBDriver_Impl helpers. No V2 method
    # or H8G register implementation is used by the A7 classes.
    def targets(slot):
        return [t for _, t, _ in calls(image, classes['DPBDriverV2']['slots'][slot])]
    publish, = targets(49)
    consume, = targets(50)
    state, enable, params, log = targets(51)
    disable, stop_state, stop_log = targets(54)
    if targets(52) != [params, state, log] or (stop_state, stop_log) != (state, symbols['_IOLog']):
        raise ValueError('display ABI: shared DPB gated operations changed')
    # Use the DPB allocation site and generic curve constructor with V1's
    # own sample positions, bit widths and packed-channel flag.
    curves = calls(image, classes['DPBDriverV2']['slots'][53])
    view, = {args[0] for _, _, args in curves[::2]}
    curve_init, = {target for _, target, _ in curves[1::2]}
    copy, = (t for _, t, _ in calls(image, classes['DitherDriver_Impl']['slots'][31]))
    bindings.update({
        '_n51_dpb_curve_view': view, '_n51_dpb_curve_init': curve_init,
        '_n51_block_copy': copy, '_n51_dither_init': classes['DitherDriver_Impl']['slots'][30],
        '_n51_dpb_configure': classes['DPBDriver_Impl']['slots'][71],
        '_n51_dpb_publish_irq': publish, '_n51_dpb_consume_irq': consume,
        '_n51_dpb_set_state': state, '_n51_dpb_enable_irq': enable,
        '_n51_dpb_disable_irq': disable, '_n51_dpb_apply_params': params,
    })
    (directory/'NativeH4Backends.h').write_text(header)
    return bindings
