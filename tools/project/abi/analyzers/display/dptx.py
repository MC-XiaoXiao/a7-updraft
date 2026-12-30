"""Bind the native DP controller and PHY framework for the A7 hardware classes."""
from __future__ import annotations

import hashlib
import json
from pathlib import Path
import struct

from project.abi.core import (
    ProviderContext, branch_target, constructor, page_operand, resolve, validate_inherited_overrides, words,
)
from project.abi.cxx import arm_function_bindings
from project.abi.graph import BundleIndex


BUNDLE = 'com.apple.driver.AppleANXDPTX'

# Actual IOService overrides, including overrides inherited through
# IOAVController/IODPController. Resolved by IOService export symbol, never pinned slot numbers.
SERVICE_METHOD_SPECS = (
    ('__ZN9IOService4freeEv', 'void free()', '4freeEv'),
    ('__ZN9IOService4initEP12OSDictionary', 'bool init(OSDictionary *)', '4initEP12OSDictionary'),
    ('__ZN15IORegistryEntry13setPropertiesEP8OSObject', 'IOReturn setProperties(OSObject *)', '13setPropertiesEP8OSObject'),
    ('__ZN9IOService5startEPS_', 'bool start(IOService *)', '5startEP9IOService'),
    ('__ZN9IOService4stopEPS_', 'void stop(IOService *)', '4stopEP9IOService'),
    ('__ZN9IOService10handleOpenEPS_jPv', 'bool handleOpen(IOService *, IOOptionBits, void *)', '10handleOpenEP9IOServicejPv'),
    ('__ZN9IOService11handleCloseEPS_j', 'void handleClose(IOService *, IOOptionBits)', '11handleCloseEP9IOServicej'),
    ('__ZNK9IOService12handleIsOpenEPKS_', 'bool handleIsOpen(const IOService *) const', '12handleIsOpenEPK9IOService'),
    ('__ZN9IOService18matchPropertyTableEP12OSDictionaryPi', 'bool matchPropertyTable(OSDictionary *, SInt32 *)', '18matchPropertyTableEP12OSDictionaryPi'),
    ('__ZN9IOService6attachEPS_', 'bool attach(IOService *)', '6attachEP9IOService'),
    ('__ZNK9IOService11getWorkLoopEv', 'IOWorkLoop *getWorkLoop() const', '11getWorkLoopEv'),
    ('__ZN9IOService20callPlatformFunctionEPK8OSSymbolbPvS3_S3_S3_',
     'IOReturn callPlatformFunction(const OSSymbol *, bool, void *, void *, void *, void *)',
     '20callPlatformFunctionEPK8OSSymbolbPvS3_S3_S3_'),
    ('__ZN9IOService13newUserClientEP4taskPvjP12OSDictionaryPP12IOUserClient',
     'IOReturn newUserClient(task_t, void *, UInt32, OSDictionary *, IOUserClient **)',
     '13newUserClientEP4taskPvjP12OSDictionaryPP12IOUserClient'),
    ('__ZN9IOService13setPowerStateEmPS_', 'IOReturn setPowerState(unsigned long, IOService *)', '13setPowerStateEmP9IOService'),
    ('__ZN9IOService31initialPowerStateForDomainStateEm',
     'unsigned long initialPowerStateForDomainState(IOPMPowerFlags)',
     '31initialPowerStateForDomainStateEm'),
    ('__ZN9IOService22powerStateWillChangeToEmmPS_',
     'IOReturn powerStateWillChangeTo(IOPMPowerFlags, unsigned long, IOService *)',
     '22powerStateWillChangeToEmmP9IOService'),
    ('__ZN9IOService15powerChangeDoneEm', 'void powerChangeDone(unsigned long)', '15powerChangeDoneEm'),
)

# Relative to len(IOService['slots']).
PHY_BASE_DELTAS = {
    0: ('bool addRegisterSet(const char *, UInt32, UInt32, UInt32, UInt64, UInt64, OSObject *, DPTXRegisterRead, void *)',
        '14addRegisterSetEPKcjjjyyP8OSObjectPFiS3_PvS4_S4_S4_ES4_'),
    1: ('bool registerRegisterSets()', '20registerRegisterSetsEv'),
    2: ('bool handleStart(IOService *)', '11handleStartEP9IOService'),
    4: ('void enable()', '6enableEv'),
    5: ('void disable()', '7disableEv'),
    6: ('OSDictionary *getRegisterSets()', '15getRegisterSetsEv'),
}

# Relative to len(AppleDPTXPHYBase['slots']).
PHY_DELTAS = {
    0: ('UInt32 getMaximumLaneCount()', '19getMaximumLaneCountEv'),
    1: ('IOReturn getStoredDriveSettings(DPTXDriveLevel *, UInt32)',
        '22getStoredDriveSettingsEP14DPTXDriveLevelj'),
    2: ('IOReturn storeDriveSettings(const DPTXDriveLevel *, UInt32)',
        '18storeDriveSettingsEPK14DPTXDriveLevelj'),
    3: ('UInt32 getMaximumLinkRate()', '18getMaximumLinkRateEv'),
    4: ('void setControllerMode(UInt32)', '17setControllerModeEj'),
    5: ('void nativeSlot180()', '13nativeSlot180Ev'),
    6: ('void initPHY()', '7initPHYEv'),
    7: ('void shutdownPHY()', '11shutdownPHYEv'),
    8: ('void setLaneMap(UInt64)', '10setLaneMapEy'),
    13: ('bool getDriveSettingsUseCalibration()', '30getDriveSettingsUseCalibrationEv'),
    14: ('void setDriveSettingsUseCalibration(UInt32)', '30setDriveSettingsUseCalibrationEj'),
    15: ('IOReturn getDriveSettings(DPTXDriveSettings *)', '16getDriveSettingsEP17DPTXDriveSettings'),
    16: ('IOReturn setDriveSettings(DPTXDriveSettingsUpdate *)', '16setDriveSettingsEP23DPTXDriveSettingsUpdate'),
    17: ('IOReturn setVoltageFineAdjust(UInt32, SInt32)', '20setVoltageFineAdjustEji'),
    18: ('IOReturn setEQFineAdjust(UInt32, SInt32)', '15setEQFineAdjustEji'),
    19: ('IOReturn getLinkRate(UInt8 *)', '11getLinkRateEPh'),
    20: ('IOReturn setLinkRate(UInt8)', '11setLinkRateEh'),
    21: ('IOReturn setLaneCount(UInt32)', '12setLaneCountEj'),
}

CONTROLLER_DECLS = {
    'addRegisterSets': ('bool addRegisterSets(OSDictionary *)', '15addRegisterSetsEP12OSDictionary'),
    'addRegisterSet': ('bool addRegisterSet(const char *, UInt32, UInt32, UInt32, UInt64, UInt64, OSObject *, DPTXRegisterRead, void *)',
                       '14addRegisterSetEPKcjjjyyP8OSObjectPFiS3_PvS4_S4_S4_ES4_'),
    'openAuxiliaryProviders': ('bool openAuxiliaryProviders(IOService *)', '22openAuxiliaryProvidersEP9IOService'),
    'closeAuxiliaryProviders': ('void closeAuxiliaryProviders()', '23closeAuxiliaryProvidersEv'),
    'handleStart': ('bool handleStart(IOService *)', '11handleStartEP9IOService'),
    'handleStop': ('void handleStop(IOService *)', '10handleStopEP9IOService'),
    'getDisplayType': ('UInt32 getDisplayType()', '14getDisplayTypeEv'),
    'readI2C': ('IOReturn readI2C(IOService *, UInt32, UInt32, UInt8 *, UInt32)', '7readI2CEP9IOServicejjPhj'),
    'writeI2C': ('IOReturn writeI2C(IOService *, UInt32, UInt32, const UInt8 *, UInt32)', '8writeI2CEP9IOServicejjPKhj'),
    'supportsASSR': ('bool supportsASSR()', '12supportsASSREv'),
    'readDPCD': ('IOReturn readDPCD(IOService *, UInt32, UInt8 *, UInt32, UInt32)', '8readDPCDEP9IOServicejPhjj'),
    'writeDPCD': ('IOReturn writeDPCD(IOService *, UInt32, const UInt8 *, UInt32, UInt32)', '9writeDPCDEP9IOServicejPKhjj'),
    'updateLinkRateDependentParameters': (
        'IOReturn updateLinkRateDependentParameters(IOService *, IOService *, const void *, const void *)',
        '33updateLinkRateDependentParametersEP9IOServiceS1_PKvS3_'),
    'getRegisterSpan': ('UInt32 getRegisterSpan()', '15getRegisterSpanEv'),
    'getMaximumTrainingPattern': ('UInt32 getMaximumTrainingPattern()', '25getMaximumTrainingPatternEv'),
    'getMaximumPixelClock': ('UInt32 getMaximumPixelClock()', '20getMaximumPixelClockEv'),
    'supportsSlaveVideo': ('bool supportsSlaveVideo()', '18supportsSlaveVideoEv'),
    'setupCalibration': ('void setupCalibration(IOService *)', '16setupCalibrationEP9IOService'),
    'handleInterrupt': ('void handleInterrupt(IOInterruptEventSource *)', '15handleInterruptEP22IOInterruptEventSource'),
    'initializeHardware': ('void initializeHardware()', '18initializeHardwareEv'),
    'quiesceHardware': ('void quiesceHardware()', '15quiesceHardwareEv'),
    'programLaneCount': ('void programLaneCount(IOService *, UInt32)', '16programLaneCountEP9IOServicej'),
    'programTrainingPattern': ('IOReturn programTrainingPattern(IOService *, UInt32, bool)', '22programTrainingPatternEP9IOServicejb'),
    'programQualityPattern': ('IOReturn programQualityPattern(IOService *, UInt32, bool)', '21programQualityPatternEP9IOServicejb'),
    'disableVideoStream': ('void disableVideoStream()', '18disableVideoStreamEv'),
    'enableVideoStream': ('void enableVideoStream()', '17enableVideoStreamEv'),
    'resetVideo': ('IOReturn resetVideo(IOService *, const void *)', '10resetVideoEP9IOServicePKv'),
    'configureVideoTiming': ('IOReturn configureVideoTiming(IOService *, const void *)', '20configureVideoTimingEP9IOServicePKv'),
    'configureVideoClock': ('IOReturn configureVideoClock(IOService *, const void *, UInt32)', '19configureVideoClockEP9IOServicePKvj'),
    'configureVideoColor': ('IOReturn configureVideoColor(IOService *, const void *)', '19configureVideoColorEP9IOServicePKv'),
    'configureVideoBIST': ('IOReturn configureVideoBIST(IOService *, const void *)', '18configureVideoBISTEP9IOServicePKv'),
    'finishVideoStop': ('IOReturn finishVideoStop(IOService *, const void *)', '15finishVideoStopEP9IOServicePKv'),
    'addDebugProperty': ('bool addDebugProperty(const char *, OSObject *, DPTXDebugRead, void *)',
                         '16addDebugPropertyEPKcP8OSObjectPFbS3_PvP11OSSerializeES4_'),
    'setASSREnabledGated': ('IOReturn setASSREnabledGated(IOService *, const UInt8 *)', '19setASSREnabledGatedEP9IOServicePKh'),
    'getASSREnabledGated': ('IOReturn getASSREnabledGated(IOService *, UInt8 *)', '19getASSREnabledGatedEP9IOServicePh'),
    'getSlaveVideoLinkDataFromRegisters': ('IOReturn getSlaveVideoLinkDataFromRegisters(void *)',
                                           '34getSlaveVideoLinkDataFromRegistersEPv'),
    'setLaneCount': ('IOReturn setLaneCount(IOService *, UInt32)', '12setLaneCountEP9IOServicej'),
}

# Relative to len(IODPController['slots']); cross-verified by structural anchors below.
ANX_TAIL_DELTAS = {
    'updateLinkRateDependentParameters': 0,
    'getRegisterSpan': 3,
    'getMaximumTrainingPattern': 5,
    'getMaximumPixelClock': 6,
    'supportsSlaveVideo': 12,
    'setupCalibration': 16,
    'handleInterrupt': 17,
    'initializeHardware': 21,
    'quiesceHardware': 24,
    'programLaneCount': 31,
    'programTrainingPattern': 33,
    'programQualityPattern': 35,
    'disableVideoStream': 38,
    'enableVideoStream': 39,
    'resetVideo': 40,
    'configureVideoTiming': 41,
    'configureVideoClock': 42,
    'configureVideoColor': 43,
    'configureVideoBIST': 44,
    'finishVideoStop': 52,
    'addDebugProperty': 61,
    'setASSREnabledGated': 62,
    'getASSREnabledGated': 63,
    'getSlaveVideoLinkDataFromRegisters': 64,
}


def _is_ldr64(w: int) -> bool: return (w & 0xffc00000) == 0xf9400000
def _is_str64(w: int) -> bool: return (w & 0xffc00000) == 0xf9000000
def _is_ldr32(w: int) -> bool: return (w & 0xffc00000) == 0xb9400000
def _is_str32(w: int) -> bool: return (w & 0xffc00000) == 0xb9000000
def _is_ldrb(w: int) -> bool: return (w & 0xffc00000) == 0x39400000
def _is_strb(w: int) -> bool: return (w & 0xffc00000) == 0x39000000
def _uimm(w: int, scale: int) -> int: return ((w >> 10) & 4095) * scale
def _rn(w: int) -> int: return (w >> 5) & 31
def _rt(w: int) -> int: return w & 31
def _is_bl(w: int) -> bool: return (w >> 26) == 0x25
def _is_blr(w: int) -> bool: return (w & 0xfffffc1f) == 0xd63f0000


def _read_cstr(image, address: int, limit: int = 128) -> str | None:
    try:
        raw = image.read(address, limit)
    except ValueError:
        return None
    nul = raw.find(b'\0')
    if nul < 1:
        return None
    try:
        return raw[:nul].decode('ascii')
    except UnicodeDecodeError:
        return None


def _fn_words(image, fn) -> list[tuple[int, int]]:
    return [(pc, image.word(pc)) for pc in range(fn.start, fn.end, 4)]


def _string_refs(image, fn) -> tuple[list[tuple[int, int]], list[tuple[int, int, str, int]]]:
    ws = _fn_words(image, fn)
    refs = []
    for i in range(len(ws) - 1):
        pc, w = ws[i]
        target = page_operand(w, ws[i + 1][1], pc)
        if target is not None:
            text = _read_cstr(image, target)
            if text is not None:
                refs.append((i, pc, text, target))
    return ws, refs


def _vslot_near(ws: list[tuple[int, int]], index: int, lo: int, hi: int, back: int, fwd: int) -> set[int]:
    found = set()
    for k in range(max(1, index - back), min(len(ws), index + fwd)):
        w, prev = ws[k][1], ws[k - 1][1]
        if (_is_ldr64(w) and _is_ldr64(prev) and _uimm(prev, 8) == 0
                and _rt(prev) == _rn(w) and lo <= _uimm(w, 8) // 8 < hi):
            found.add(_uimm(w, 8) // 8)
    return found


def native_layout(fields: dict[str, int | None]) -> str:
    header = f'#define DPTX_HAS_ROOT_DOMAIN {int(fields["rootDomain"] is not None)}\n'
    header += 'namespace DPTXNativeLayout {\n'
    for name, offset in fields.items():
        if offset is not None:
            header += f'constexpr UInt32 {name} = {offset};\n'
    return header + '}\n'


def service_methods(classes: dict, abi: dict) -> dict[int, tuple[str, str]]:
    slots = classes['IOService']['slots']
    return {slots.index(abi['symbols'][export]): (decl, enc)
            for export, decl, enc in SERVICE_METHOD_SPECS}


def discover_controller_slots(index: BundleIndex, classes: dict, abi: dict) -> dict[str, int]:
    image = index.image
    pure = abi['symbols']['___cxa_pure_virtual']
    svc_len = len(classes['IOService']['slots'])
    av_slots = classes['IOAVController']['slots']
    dp_slots = classes['IODPController']['slots']
    anx_slots = classes['AppleANXDPTXController']['slots']
    av_len, dp_len = len(av_slots), len(dp_slots)

    slots: dict[str, int] = {}
    slots['openAuxiliaryProviders'], = [
        s for s in range(svc_len, av_len)
        if anx_slots[s] in index.functions and 'openAuxiliaryProviders' in index.functions[anx_slots[s]].strings
    ]
    slots['closeAuxiliaryProviders'] = slots['openAuxiliaryProviders'] + 1
    if anx_slots[slots['closeAuxiliaryProviders']] == av_slots[slots['closeAuxiliaryProviders']]:
        raise ValueError('AppleANXDPTXController::closeAuxiliaryProviders override missing')

    slots['handleStart'], = [
        s for s in range(svc_len, av_len)
        if anx_slots[s] in index.functions
        and {'boot-args-prefix', 'PixelClockLimit'} <= index.functions[anx_slots[s]].strings
    ]
    if 'handlePowerRegistration' not in index.functions[anx_slots[slots['handleStart'] + 1]].strings:
        raise ValueError('AppleANXDPTXController::handlePowerRegistration anchor mismatch')
    slots['handleStop'] = slots['handleStart'] + 2
    if image.word(av_slots[slots['handleStop']]) != 0xd65f03c0:
        raise ValueError('IOAVController::handleStop base anchor mismatch')

    slots['readI2C'], = [
        s for s in range(svc_len, av_len)
        if av_slots[s] == pure and anx_slots[s] in index.functions
        and 'readI2C' in index.functions[anx_slots[s]].strings
    ]
    slots['writeI2C'] = slots['readI2C'] + 1
    if av_slots[slots['writeI2C']] != pure or 'end\n' not in index.functions[anx_slots[slots['writeI2C']]].strings:
        raise ValueError('AppleANXDPTXController::writeI2C anchor mismatch')

    slots['readDPCD'], = [
        s for s in range(av_len, dp_len)
        if anx_slots[s] in index.functions and 'readDPCD' in index.functions[anx_slots[s]].strings
    ]
    slots['writeDPCD'] = slots['readDPCD'] + 1
    if 'end\n' not in index.functions[anx_slots[slots['writeDPCD']]].strings:
        raise ValueError('AppleANXDPTXController::writeDPCD anchor mismatch')

    for name, delta in ANX_TAIL_DELTAS.items():
        slots[name] = dp_len + delta
    if (anx_slots[slots['updateLinkRateDependentParameters']] != pure
            or image.read(anx_slots[slots['getRegisterSpan']], 8) != struct.pack('<2I', 0x52812180, 0xd65f03c0)
            or image.read(anx_slots[slots['getMaximumTrainingPattern']], 8) != struct.pack('<2I', 0x52800060, 0xd65f03c0)
            or image.read(anx_slots[slots['getMaximumPixelClock']], 12) != struct.pack('<3I', 0x528e9000, 0x72a35a40, 0xd65f03c0)
            or image.read(anx_slots[slots['supportsSlaveVideo']], 8) != struct.pack('<2I', 0xd2800000, 0xd65f03c0)
            or not any('lane-map entry is improperly formed' in s for s in index.functions[anx_slots[slots['setupCalibration']]].strings)
            or not any('Unexpected Native AUX Reply' in s for s in index.functions[anx_slots[slots['handleInterrupt']]].strings)
            or 'configureVideoBIST' not in index.functions[anx_slots[slots['configureVideoBIST']]].strings
            or 'ASSR %s\n' not in index.functions[anx_slots[slots['setASSREnabledGated']]].strings
            or not any('Invalid BIST_TYPE' in s for s in index.functions[anx_slots[slots['getSlaveVideoLinkDataFromRegisters']]].strings)):
        raise ValueError('AppleANXDPTXController native tail ABI differs')

    hs_fn = index.functions[anx_slots[slots['handleStart']]]
    hs_ws, hs_strs = _string_refs(image, hs_fn)
    dp_tx_i, = [i for i, _, s, _ in hs_strs if s == 'DP_TX']
    slots['addRegisterSet'], = _vslot_near(hs_ws, dp_tx_i, svc_len, av_len, 6, 6)
    slots['addRegisterSets'] = slots['addRegisterSet'] - 1
    if av_slots[slots['addRegisterSets']] == pure:
        raise ValueError('IOAVController::addRegisterSets anchor mismatch')

    assr_i, = [i for i, _, s, _ in hs_strs if s == 'ASSREnabled']
    slots['supportsASSR'], = _vslot_near(hs_ws, assr_i, av_len, dp_len, 16, 0)
    if image.read(anx_slots[slots['supportsASSR']], 8) != struct.pack('<2I', 0x52800020, 0xd65f03c0):
        raise ValueError('AppleANXDPTXController::supportsASSR anchor mismatch')

    vse_i, = [i for i, _, s, _ in hs_strs if s == 'VideoStreamEnabled']
    dbg_slot, = _vslot_near(hs_ws, vse_i, dp_len, len(anx_slots), 6, 6)
    if dbg_slot != slots['addDebugProperty']:
        raise ValueError('AppleANXDPTXController::addDebugProperty slot mismatch')

    irq_fn = index.functions[anx_slots[slots['handleInterrupt']]]
    slots['getDisplayType'], = [
        s for s in irq_fn.vslots if svc_len <= s < av_len
        and _is_ldr32(image.word(anx_slots[s])) and _rn(image.word(anx_slots[s])) == 0
        and _rt(image.word(anx_slots[s])) == 0 and image.word(anx_slots[s] + 4) == 0xd65f03c0
    ]

    cg_slots = classes['IOCommandGate']['slots']
    run_action = cg_slots.index(abi['symbols']['__ZN13IOCommandGate9runActionEPFiP8OSObjectPvS2_S2_S2_ES2_S2_S2_S2_'])
    slots['setLaneCount'], = [
        s for s in range(av_len, len(anx_slots))
        if anx_slots[s] in index.functions and run_action in index.functions[anx_slots[s]].vslots
        and any(ref in index.functions and slots['programLaneCount'] in index.functions[ref].vslots
                for ref in index.functions[anx_slots[s]].refs)
    ]
    return slots


def discover_fields_and_helpers(index: BundleIndex, classes: dict, abi: dict, slots: dict[str, int]):
    image = index.image
    svc_len = len(classes['IOService']['slots'])
    anx_slots = classes['AppleANXDPTXController']['slots']
    av_slots = classes['IOAVController']['slots']
    phy_base = classes['AppleDPTXPHYBase']
    phy_size = phy_base['instance_size']

    fields: dict[str, int | None] = {}
    symbols: dict[str, int] = {
        '_dptx_ioav_handle_start': av_slots[slots['handleStart']],
        '_dptx_ioav_open_aux': av_slots[slots['openAuxiliaryProviders']],
        '_dptx_ioav_close_aux': av_slots[slots['closeAuxiliaryProviders']],
    }

    # PHY and controller register accessors + enabled/registers fields.
    for action in ('read', 'write'):
        entries = index.query(strings=[action + 'Reg', 'reg=0x%08x value=0x%08x\n'])
        for entry in entries:
            fn = index.functions[entry]
            body = [image.word(pc) for pc in range(entry, fn.end, 4)]
            enabled = next(_uimm(op, 1) for op in body if _is_ldrb(op) and _rn(op) == 0)
            owner = 'phy' if enabled < phy_size else 'controller'
            symbols[f'_dptx_{owner}_{action}_register'] = entry
            if action == 'read':
                regs_off, = {_uimm(op, 8) for op, acc in zip(body, body[1:])
                             if _is_ldr64(op) and (acc & 0xffe00c00) == 0xb8600800
                             and _rt(op) == _rn(acc)}
                if owner == 'phy':
                    fields['phyEnabled'] = enabled
                    fields['phyRegisters'] = regs_off
                else:
                    fields['enabled'] = enabled
                    fields['registers'] = regs_off

    for action, literal in (('wait', '_auxTransactionPending=%p\n'),
                            ('signal', 'waking pending _auxTransactionPending\n')):
        symbols[f'_dptx_controller_{action}_aux_available'], = index.query(strings=[literal])
    registration, = index.query(strings=['LPDP_PHY', 'LPDP_PLL'], vtable_class='AppleLPDPTXPHY')
    symbols['_dptx_phy_register_read'], = set(index.functions[registration].refs) & index.functions.keys()

    phy_en = index.functions[phy_base['slots'][svc_len + 4]]
    if 'enable' not in phy_en.strings:
        raise ValueError('AppleDPTXPHYBase::enable anchor mismatch')
    fields['phyGate'] = next(_uimm(w, 8) for _, w in _fn_words(image, phy_en)
                             if _is_ldr64(w) and _rn(w) == 0 and _uimm(w, 8) < phy_size)

    fields['displayType'] = _uimm(image.word(anx_slots[slots['getDisplayType']]), 4)

    dvs_ws = _fn_words(image, index.functions[anx_slots[slots['disableVideoStream']]])
    fields['videoEnabled'], = {_uimm(w, 1) for _, w in dvs_ws if _is_strb(w) and _rt(w) == 31 and _rn(w) != 31}

    plc_ws = _fn_words(image, index.functions[anx_slots[slots['programLaneCount']]])
    fields['laneCount'], = ({_uimm(w, 4) for _, w in plc_ws if _is_ldr32(w) and _rn(w) != 31}
                            & {_uimm(w, 4) for _, w in plc_ws if _is_str32(w) and _rn(w) != 31})
    fields['laneChangePending'], = {_uimm(w, 1) for _, w in plc_ws if _is_strb(w) and _rt(w) == 31 and _rn(w) != 31}
    fields['phy'], = {_uimm(w, 8) for _, w in plc_ws if _is_ldr64(w) and _rt(w) == 0 and _rn(w) != 31}

    ih_ws = _fn_words(image, index.functions[anx_slots[slots['initializeHardware']]])
    ih_z = [_uimm(w, 4) for _, w in ih_ws if _is_str32(w) and _rt(w) == 31 and _rn(w) != 31]
    if len(ih_z) != 2:
        raise ValueError('AppleANXDPTXController::initializeHardware zero-store layout changed')
    fields['auxStatus'], fields['linkInterruptState'] = ih_z

    # handleStart: prefix, provider, accessorOwner, memoryMap, optional ARM functions,
    # traceFlags, event sources/factories, property queue/lock, panel, pixelClockLimit,
    # hdcpMask, optional rootDomain, register-read and debug callbacks.
    hs_fn = index.functions[anx_slots[slots['handleStart']]]
    hs_ws, hs_strs = _string_refs(image, hs_fn)
    this_reg = next(_rt(w) for _, w in hs_ws[:16] if (w & 0xffffffe0) == 0xaa0003e0)
    fields['prefix'] = next(_uimm(w, 8) for _, w in hs_ws[:24] if _is_str64(w) and _rn(w) in (0, this_reg))

    acc_i, = [i for i, (_, w) in enumerate(hs_ws) if _is_str64(w) and _rn(w) == this_reg and _rt(w) == this_reg]
    fields['accessorOwner'] = _uimm(hs_ws[acc_i][1], 8)
    fields['provider'] = next(_uimm(hs_ws[k][1], 8) for k in range(acc_i - 1, max(0, acc_i - 10), -1)
                              if _is_str64(hs_ws[k][1]) and _rn(hs_ws[k][1]) == this_reg and _rt(hs_ws[k][1]) == 0)

    reg_store_i, = [i for i, (_, w) in enumerate(hs_ws)
                    if _is_str64(w) and _rn(w) == this_reg and _rt(w) == 0 and _uimm(w, 8) == fields['registers']]
    fields['memoryMap'] = next(_uimm(hs_ws[k][1], 8) for k in range(reg_store_i - 1, max(0, reg_store_i - 16), -1)
                               if _is_str64(hs_ws[k][1]) and _rn(hs_ws[k][1]) == this_reg and _rt(hs_ws[k][1]) == 0)

    opt_factories = set()
    for literal, fname in (('function-redriver_enable', 'redriver'),
                           ('function-edp_hpd', 'hpdFunction'),
                           ('function-vidclk_frequency', 'videoClock')):
        si, = [i for i, _, s, _ in hs_strs if s == literal]
        bl_i = next(k for k in range(si + 1, si + 8) if _is_bl(hs_ws[k][1]))
        opt_factories.add(resolve(image, branch_target(hs_ws[bl_i][0], hs_ws[bl_i][1])))
        st_w = hs_ws[bl_i + 1][1]
        if not (_is_str64(st_w) and _rn(st_w) == this_reg and _rt(st_w) == 0):
            raise ValueError(f'handleStart store for {fname} differs')
        fields[fname] = _uimm(st_w, 8)
        if fname == 'redriver':
            tf_w = hs_ws[bl_i + 2][1]
            if not (_is_ldrb(tf_w) and _rn(tf_w) == this_reg):
                raise ValueError('handleStart traceFlags check differs')
            fields['traceFlags'] = _uimm(tf_w, 1)
    symbols['_dptx_optional_arm_function'], = opt_factories

    bl_map = [(i, pc, resolve(image, branch_target(pc, w))) for i, (pc, w) in enumerate(hs_ws) if _is_bl(w)]
    irq_bl_i, = [i for i, _, t in bl_map if t == abi['symbols']['__ZN22IOInterruptEventSource20interruptEventSourceEP8OSObjectPFvS1_PS_iEP9IOServicei']]
    arr_bl_i, = [i for i, _, t in bl_map if t == abi['symbols']['__ZN7OSArray12withCapacityEj']]
    lock_bl_i, = [i for i, _, t in bl_map if t == abi['symbols']['_IOLockAlloc']]
    iodt_bl_i, = [i for i, _, t in bl_map if t == abi['symbols']['__Z23IODTFindMatchingEntriesP15IORegistryEntryjPKc']]
    pm_bls = [i for i, _, t in bl_map if t == abi['symbols']['__ZN9IOService15getPMRootDomainEv']]
    if len(pm_bls) > 1:
        raise ValueError('handleStart getPMRootDomain call is ambiguous')

    fields['interrupt'] = _uimm(hs_ws[irq_bl_i + 1][1], 8)
    fields['propertyQueue'] = _uimm(hs_ws[arr_bl_i + 1][1], 8)
    fields['propertyLock'] = _uimm(hs_ws[lock_bl_i + 1][1], 8)
    fields['rootDomain'] = _uimm(hs_ws[pm_bls[0] + 1][1], 8) if pm_bls else None

    def last_fn_ref_before(pos: int) -> int:
        for k in range(pos - 1, max(0, pos - 20), -1):
            ref = page_operand(hs_ws[k][1], hs_ws[k + 1][1], hs_ws[k][0])
            if ref in index.functions:
                return ref
        raise ValueError('handleStart event-source callback missing')

    symbols['_dptx_controller_interrupt'] = last_fn_ref_before(irq_bl_i)
    mid_stores = [(i, tgt, _uimm(hs_ws[i + 1][1], 8)) for i, _, tgt in bl_map
                  if irq_bl_i < i < arr_bl_i and i + 1 < len(hs_ws)
                  and _is_str64(hs_ws[i + 1][1]) and _rn(hs_ws[i + 1][1]) == this_reg and _rt(hs_ws[i + 1][1]) == 0]
    if len(mid_stores) != 4:
        raise ValueError('handleStart async/gate event source sequence changed')
    symbols['_dptx_async_event_source'], = {mid_stores[0][1], mid_stores[1][1], mid_stores[2][1]}
    symbols['_dptx_command_gate'] = mid_stores[3][1]
    for (i, _, off), fkey, skey in zip(mid_stores[:3], ('hpd', 'addition', 'propertyTimer'),
                                       ('hpd_timer', 'device_addition_timer', 'property_queue_timer')):
        fields[fkey] = off
        symbols['_dptx_' + skey] = last_fn_ref_before(i)
    fields['gate'] = mid_stores[3][2]

    fields['panel'], = (
        {_uimm(hs_ws[k][1], 8) for k in range(iodt_bl_i, min(len(hs_ws), iodt_bl_i + 40))
         if _is_ldr64(hs_ws[k][1]) and _rn(hs_ws[k][1]) == this_reg}
        & {_uimm(hs_ws[k][1], 8) for k in range(iodt_bl_i, min(len(hs_ws), iodt_bl_i + 40))
           if _is_str64(hs_ws[k][1]) and _rn(hs_ws[k][1]) == this_reg}
    )

    pcl_i, = [i for i, _, s, _ in hs_strs if s == 'PixelClockLimit']
    fields['pixelClockLimit'], = {_uimm(hs_ws[k][1], 4) for k in range(pcl_i - 6, pcl_i)
                                  if _is_ldr32(hs_ws[k][1]) and _rn(hs_ws[k][1]) == this_reg and _rt(hs_ws[k][1]) == 2}

    hdcp_i, = [i for i, _, s, _ in hs_strs if s == '_cpCapabilties.hdcp.protocolMask=0x%x\n']
    fields['hdcpMask'], = {_uimm(hs_ws[k][1], 4) for k in range(hdcp_i - 8, hdcp_i)
                           if _is_ldr32(hs_ws[k][1]) and _rn(hs_ws[k][1]) == this_reg
                           and _uimm(hs_ws[k][1], 4) > fields['pixelClockLimit']}

    def fn_ref_in_call(str_i: int) -> int:
        prev_blr = next((k for k in range(str_i - 1, max(0, str_i - 20), -1) if _is_blr(hs_ws[k][1])), max(0, str_i - 20))
        next_blr = next(k for k in range(str_i + 1, min(len(hs_ws), str_i + 20)) if _is_blr(hs_ws[k][1]))
        refs = {page_operand(hs_ws[k][1], hs_ws[k + 1][1], hs_ws[k][0])
                for k in range(prev_blr + 1, next_blr)}
        fn_ref, = {r for r in refs if r in index.functions}
        return fn_ref

    dp_tx_i, = [i for i, _, s, _ in hs_strs if s == 'DP_TX']
    symbols['_dptx_controller_register_read'] = fn_ref_in_call(dp_tx_i)
    for property_name, name in (
            ('VideoStreamEnabled', 'video_stream'), ('LaneCount', 'lane_count'),
            ('UseCalibration', 'calibration'), ('AUXTimeoutCount', 'aux_timeout'),
            ('ALPMEnabled', 'alpm'), ('ASSREnabled', 'assr')):
        pi, = [i for i, _, s, _ in hs_strs if s == property_name]
        symbols[f'_dptx_debug_{name}'] = fn_ref_in_call(pi)

    # handleInterrupt: device, pendingDevice, auxTimeouts, hpdDelay, additionDelay,
    # immediateHPD, workLoopGate, and IODPDevice::handleServiceIRQ slot.
    irq_fn = index.functions[anx_slots[slots['handleInterrupt']]]
    irq_ws = _fn_words(image, irq_fn)
    irq_this = next(_rt(w) for _, w in irq_ws[:16] if (w & 0xffffffe0) == 0xaa0003e0)
    dev_w = next(w for _, w in irq_ws[:16] if _is_ldr64(w) and _rn(w) == 0)
    dev_reg = _rt(dev_w)
    fields['device'] = _uimm(dev_w, 8)

    service_irq_slot, = {
        _uimm(irq_ws[i + 1][1], 8) // 8
        for i in range(len(irq_ws) - 4)
        if (_is_ldr64(irq_ws[i][1]) and _rn(irq_ws[i][1]) == dev_reg and _uimm(irq_ws[i][1], 8) == 0
            and _is_ldr64(irq_ws[i + 1][1]) and _rn(irq_ws[i + 1][1]) == _rt(irq_ws[i][1])
            and irq_ws[i + 2][1] == (0xaa0003e0 | (dev_reg << 16))
            and irq_ws[i + 3][1] == 0x52800001
            and _is_blr(irq_ws[i + 4][1]) and _rn(irq_ws[i + 4][1]) == _rt(irq_ws[i + 1][1]))
    }

    fields['pendingDevice'], = {
        _uimm(irq_ws[i][1], 8)
        for i in range(len(irq_ws) - 1)
        if _is_ldr64(irq_ws[i][1]) and _rn(irq_ws[i][1]) == irq_this
        and irq_ws[i + 1][1] in (0xeb00001f | (dev_reg << 16) | (_rt(irq_ws[i][1]) << 5),
                                 0xeb00001f | (_rt(irq_ws[i][1]) << 16) | (dev_reg << 5))
    }

    fields['auxTimeouts'], = {
        _uimm(irq_ws[i][1], 4)
        for i in range(len(irq_ws) - 2)
        if (_is_ldr32(irq_ws[i][1]) and _rn(irq_ws[i][1]) == irq_this
            and irq_ws[i + 1][1] == (0x11000400 | (_rt(irq_ws[i][1]) << 5) | _rt(irq_ws[i][1]))
            and _is_str32(irq_ws[i + 2][1]) and _rn(irq_ws[i + 2][1]) == irq_this
            and _rt(irq_ws[i + 2][1]) == _rt(irq_ws[i][1])
            and _uimm(irq_ws[i][1], 4) == _uimm(irq_ws[i + 2][1], 4))
    }

    wakeup_slot = classes['IOCommandGate']['slots'].index(abi['symbols']['__ZN13IOCommandGate13commandWakeupEPvb'])
    timeout_slot = classes['IOTimerEventSource']['slots'].index(abi['symbols']['__ZN18IOTimerEventSource12setTimeoutMSEj'])
    hpd_delays, add_delays, imm_hpds, wl_gates = set(), set(), set(), set()
    for i, (_, w) in enumerate(irq_ws):
        if _is_ldr64(w) and _uimm(w, 8) == timeout_slot * 8 and i + 1 < len(irq_ws) and _is_blr(irq_ws[i + 1][1]):
            t_off = next(_uimm(irq_ws[k][1], 8) for k in range(i - 1, max(0, i - 10), -1)
                         if _is_ldr64(irq_ws[k][1]) and _rn(irq_ws[k][1]) == irq_this and _rt(irq_ws[k][1]) == 0)
            d_off = next(_uimm(irq_ws[k][1], 4) for k in range(i - 1, max(0, i - 6), -1)
                         if _is_ldr32(irq_ws[k][1]) and _rn(irq_ws[k][1]) == irq_this and _rt(irq_ws[k][1]) == 1)
            if t_off == fields['hpd']:
                hpd_delays.add(d_off)
            elif t_off == fields['addition']:
                add_delays.add(d_off)
                imm_hpds.add(next(_uimm(irq_ws[k][1], 1) for k in range(i - 1, max(0, i - 10), -1)
                                  if _is_ldrb(irq_ws[k][1]) and _rn(irq_ws[k][1]) == irq_this))
        if _is_ldr64(w) and _uimm(w, 8) == wakeup_slot * 8:
            g_off = next(_uimm(irq_ws[k][1], 8) for k in range(i - 1, max(0, i - 6), -1)
                         if _is_ldr64(irq_ws[k][1]) and _rn(irq_ws[k][1]) == irq_this and _rt(irq_ws[k][1]) == 0)
            if g_off != fields['gate'] or image.darwin_version.startswith(('Darwin Kernel Version 22.', 'Darwin Kernel Version 23.')):
                wl_gates.add(g_off)
    fields['hpdDelay'], = hpd_delays
    fields['additionDelay'], = add_delays
    fields['immediateHPD'], = imm_hpds
    fields['workLoopGate'], = wl_gates

    # Video timing helpers from getSlaveVideoLinkDataFromRegisters.
    slave_fn = index.functions[anx_slots[slots['getSlaveVideoLinkDataFromRegisters']]]
    slave_calls = {pc: resolve(image, branch_target(pc, image.word(pc)))
                   for pc in range(slave_fn.start, slave_fn.end, 4) if _is_bl(image.word(pc))}
    aspect, = {target for pc, target in slave_calls.items() if image.word(pc + 4) & 0xfffffc1f == 0xb9007000}
    clock, = {target for pc, target in slave_calls.items() if image.word(pc + 4) & 0xff00001f == 0x35000000
              and target not in index.functions and target not in index.addr_to_symbol}
    symbols['_dptx_video_aspect_ratio'] = aspect
    symbols['_dptx_video_timing_set_pixel_clock'] = clock

    # Bounds-check all recovered fields against their owning class sizes.
    svc_size = classes['IOService']['instance_size']
    anx_size = classes['AppleANXDPTXController']['instance_size']
    for name, off in fields.items():
        if off is None:
            continue
        limit = phy_size if name.startswith('phy') and name != 'phy' else anx_size
        if not (svc_size <= off < limit):
            raise ValueError(f'recovered DPTX field {name}={off} escapes native class bounds [{svc_size}, {limit})')

    return fields, symbols, service_irq_slot


def controller_lifecycle(index: BundleIndex, abi: dict) -> dict:
    image = index.image
    lifecycles = {}
    for name, bundle in (('IOAVController', 'com.apple.iokit.IOAVFamily'),
                         ('IODPController', 'com.apple.iokit.IODisplayPortFamily'),
                         ('AppleANXDPTXController', BUNDLE)):
        graph = index if bundle == BUNDLE else BundleIndex(image, bundle, abi)
        table = abi['symbols'][f'__ZTV{len(name)}{name}'] + 16
        ctor, = [fn for fn in graph.functions.values() if table in fn.refs]
        c2 = ctor.start
        body = words(image, c2)
        d2 = body[-1][0] + 4
        # Secondary address points are formed relative to the primary vptr.
        # Their Itanium offset-to-top words identify the corresponding subobjects.
        secondary = []
        primary = next(row['slots'] for row in abi['classes'] if row['name'] == name)
        for _, op in body:
            if op & 0xffc00000 == 0x91000000 and (op >> 10 & 4095) >= len(primary) * 8:
                address = table + (op >> 10 & 4095)
                offset, rtti = struct.unpack('<qQ', image.read(address - 16, 16))
                if offset < 0 and not rtti:
                    secondary.append((-offset, address))
        lifecycles[name] = {
            'c2': c2, 'd2': d2, 'parent_c2': ctor.calls[0],
            'parent_d2': resolve(image, branch_target(d2, image.word(d2))),
            'secondary_vptrs': {str(offset): hex(address) for offset, address in secondary},
        }
    for name, parent in (('IODPController', 'IOAVController'),
                         ('AppleANXDPTXController', 'IODPController')):
        if lifecycles[name]['parent_c2'] != lifecycles[parent]['c2']:
            raise ValueError(f'{name} constructor no longer calls {parent}')
    return lifecycles


def emit_class(name, parent_name, classes, abi, symbols, lifecycle, methods, svc_methods):
    base, parent = classes[name], classes[parent_name]
    prefix = f'__ZN{len(name)}{name}'
    for suffix, key in (('C2EPK11OSMetaClass', 'c2'), ('D2Ev', 'd2')):
        symbols[prefix + suffix] = lifecycle[key]
    for key in ('gMetaClass', 'metaClass', 'superClass'):
        symbol = prefix + str(len(key)) + key + 'E'
        symbols[symbol] = abi['symbols'][symbol]
    symbols[f'__ZNK{len(name)}{name}12getMetaClassEv'] = base['slots'][7]
    symbols[f'__ZTV{len(name)}{name}'] = abi['symbols'][f'__ZTV{len(name)}{name}']
    header = f'class {name} : public {parent_name} {{\n'
    header += f'    OSDeclareAbstractStructors({name})\nprotected:\n'
    header += f'    alignas(8) UInt8 nativeState[{base["instance_size"] - parent["instance_size"]}];\npublic:\n'
    if name == 'AppleDPTXPHYBase':
        header = header.removesuffix('public:\n') + '''    IOCommandGate *nativeCommandGate() const {
        IOCommandGate *value; __builtin_memcpy(&value, reinterpret_cast<const UInt8 *>(this) + DPTXNativeLayout::phyGate, sizeof(value)); return value;
    }
    bool nativeEnabled() const {
        bool value; __builtin_memcpy(&value, reinterpret_cast<const UInt8 *>(this) + DPTXNativeLayout::phyEnabled, sizeof(value)); return value;
    }
    volatile UInt8 *nativeRegisters() const {
        volatile UInt8 *value; __builtin_memcpy(&value, reinterpret_cast<const UInt8 *>(this) + DPTXNativeLayout::phyRegisters, sizeof(value)); return value;
    }
public:
'''
    changed = {i for i, (a, b) in enumerate(zip(base['slots'], parent['slots']))
               if a != b and i not in (0, 1, 7)}
    declared = changed & svc_methods.keys() if parent_name == 'IOService' else set()
    validate_inherited_overrides(base, parent, declared)
    for slot in sorted(declared):
        declaration, encoding = svc_methods[slot]
        header += f'    {declaration} override; // native slot {slot}\n'
        qualifier = 'K' if declaration.endswith(' const') else ''
        symbols[f'__ZN{qualifier}{len(name)}{name}' + encoding] = base['slots'][slot]
    pure = abi['symbols']['___cxa_pure_virtual']
    for slot in range(len(parent['slots']), len(base['slots'])):
        if slot in methods:
            declaration, encoding = methods[slot]
        else:
            method = f'nativeSlot{slot}'
            declaration, encoding = f'void {method}()', f'{len(method)}{method}Ev'
        address = base['slots'][slot]
        header += f'    virtual {declaration}' + (' = 0' if address == pure else '')
        header += f'; // native slot {slot}\n'
        if address != pure:
            symbols[prefix + encoding] = address
    header += '};\n'
    header += f'static_assert(sizeof({name}) == {base["instance_size"]}, "native {name} prefix");\n'
    return header


def dptx_bindings(source: Path, kernel: Path, directory: Path, ctx: ProviderContext | None = None) -> dict:
    ctx = ctx or ProviderContext.load(source, kernel, directory)
    image = ctx.image
    abi = ctx.abi
    classes = ctx.classes

    # Verify structural class hierarchy without pinning release-specific sizes or slot counts.
    for name, expected_super in (
            ('IOAVController', 'IOService'),
            ('IODPController', 'IOAVController'),
            ('AppleANXDPTXController', 'IODPController'),
            ('AppleDPTXPHYBase', 'IOService'),
            ('AppleDPTXPHY', 'AppleDPTXPHYBase'),
            ('IOAVAsyncEventSource', 'IOTimerEventSource'),
            ('IODPDevice', 'IOAVDevice'),
            ('IOAVDevice', 'IOService')):
        if classes[name]['super'] != expected_super:
            raise ValueError(f'{name} inheritance differs: expected {expected_super}, got {classes[name]["super"]}')

    index = BundleIndex(image, BUNDLE, abi)
    pure = abi['symbols']['___cxa_pure_virtual']
    svc_len = len(classes['IOService']['slots'])
    phy_base_len = len(classes['AppleDPTXPHYBase']['slots'])
    phy_len = len(classes['AppleDPTXPHY']['slots'])
    tmr_len = len(classes['IOTimerEventSource']['slots'])
    async_len = len(classes['IOAVAsyncEventSource']['slots'])

    if (phy_base_len != svc_len + 7
            or classes['AppleDPTXPHYBase']['slots'][svc_len + 1] != pure
            or phy_len < phy_base_len + 22
            or classes['AppleDPTXPHY']['slots'][phy_base_len + 5] != pure
            or image.word(classes['AppleLPDPTXPHY']['slots'][phy_base_len + 5]) != 0xd65f03c0
            or async_len != tmr_len + 3):
        raise ValueError('selected native DP PHY/AsyncEventSource ABI differs')

    slots = discover_controller_slots(index, classes, abi)
    fields, helpers, service_irq_slot = discover_fields_and_helpers(index, classes, abi, slots)
    if not (len(classes['IOAVDevice']['slots']) <= service_irq_slot < len(classes['IODPDevice']['slots'])):
        raise ValueError(f'IODPDevice::handleServiceIRQ slot {service_irq_slot} lies outside IODPDevice')

    irq_vslots = index.functions[classes['AppleANXDPTXController']['slots'][slots['handleInterrupt']]].vslots
    if not ({tmr_len + 1, tmr_len + 2} <= irq_vslots):
        raise ValueError('IOAVAsyncEventSource signal/cancelPending slots not verified in handleInterrupt')

    svc_methods = service_methods(classes, abi)
    phy_base_methods = {svc_len + delta: spec for delta, spec in PHY_BASE_DELTAS.items()}
    phy_methods = {phy_base_len + delta: spec for delta, spec in PHY_DELTAS.items()}
    controller_methods = {slot: CONTROLLER_DECLS[name] for name, slot in slots.items()}

    lifecycle = controller_lifecycle(index, abi)
    symbols, function_class = arm_function_bindings(image, abi, directory)
    header = '''/* Generated from the selected native DP controller and PHY. */
#pragma once
#include <IOKit/IOService.h>
#include <IOKit/IOWorkLoop.h>
#include <IOKit/IOCommandGate.h>
#include <IOKit/IOInterruptEventSource.h>
#include <IOKit/IOTimerEventSource.h>
#include "NativeARMFunction.h"
using DPTXRegisterRead = IOReturn (*)(OSObject *, void *, void *, void *, void *);
using DPTXDebugRead = bool (*)(OSObject *, void *, OSSerialize *);
struct DPTXDriveLevel;
struct DPTXDriveSettings;
struct DPTXDriveSettingsUpdate;
// Native constructors initialize primary/secondary vptrs and embedded state.
// Unnamed virtuals are inherited only; they are never called with a guessed ABI.
'''
    header += native_layout(fields)
    # Call-only declarations for native framework objects. Instances and all
    # lifecycle/override implementations belong to the selected stock providers.
    for name, parent, methods in (
            ('IOAVAsyncEventSource', 'IOTimerEventSource', {
                tmr_len + 1: 'IOReturn signal()', tmr_len + 2: 'void cancelPending()'}),
            ('IODPDevice', 'IOService', {service_irq_slot: 'void handleServiceIRQ(UInt32)'})):
        base, parent_class = classes[name], classes[parent]
        header += f'class {name} : public {parent} {{\n    OSDeclareAbstractStructors({name})\n'
        header += f'    alignas(8) UInt8 nativeState[{base["instance_size"] - parent_class["instance_size"]}];\npublic:\n'
        for slot in range(len(parent_class['slots']), len(base['slots'])):
            declaration = methods.get(slot, f'void nativeSlot{slot}()')
            header += f'    virtual {declaration} = 0; // native slot {slot}\n'
        header += f'}};\nstatic_assert(sizeof({name}) == {base["instance_size"]}, "native {name} prefix");\n'

    for name, parent, methods in (
            ('AppleDPTXPHYBase', 'IOService', phy_base_methods),
            ('AppleDPTXPHY', 'AppleDPTXPHYBase', phy_methods),
            ('AppleANXDPTXController', 'IOService', controller_methods)):
        if name not in lifecycle:
            c2, d2 = constructor(image, image.regions(BUNDLE)[0], abi['symbols'][f'__ZTV{len(name)}{name}'])
            lifecycle[name] = {'c2': c2, 'd2': d2, 'secondary_vptrs': {}}
        header += emit_class(name, parent, classes, abi, symbols, lifecycle[name], methods, svc_methods)

    symbols.update(helpers)
    header += '''extern "C" UInt32 dptx_controller_read_register(AppleANXDPTXController *, UInt32);
extern "C" void dptx_controller_write_register(AppleANXDPTXController *, UInt32, UInt32);
extern "C" UInt32 dptx_phy_read_register(AppleDPTXPHYBase *, UInt32);
extern "C" void dptx_phy_write_register(AppleDPTXPHYBase *, UInt32, UInt32);
extern "C" IOReturn dptx_phy_register_read(OSObject *, void *, void *, void *, void *);
extern "C" bool dptx_ioav_handle_start(AppleANXDPTXController *, IOService *);
extern "C" bool dptx_ioav_open_aux(AppleANXDPTXController *, IOService *);
extern "C" void dptx_ioav_close_aux(AppleANXDPTXController *);
extern "C" void dptx_controller_interrupt(OSObject *, IOInterruptEventSource *, int);
extern "C" void dptx_hpd_timer(OSObject *, IOTimerEventSource *);
extern "C" void dptx_device_addition_timer(OSObject *, IOTimerEventSource *);
extern "C" void dptx_property_queue_timer(OSObject *, IOTimerEventSource *);
extern "C" IOTimerEventSource *dptx_async_event_source(OSObject *, IOTimerEventSource::Action, UInt32);
extern "C" IOCommandGate *dptx_command_gate(OSObject *);
extern "C" IOReturn dptx_controller_register_read(OSObject *, void *, void *, void *, void *);
extern "C" AppleARMFunction *dptx_optional_arm_function(IOService *, const char *);
extern "C" UInt32 dptx_video_aspect_ratio(UInt32, UInt32);
extern "C" IOReturn dptx_video_timing_set_pixel_clock(void *, UInt64);
extern "C" IOReturn dptx_controller_wait_aux_available(AppleANXDPTXController *, IOService *);
extern "C" void dptx_controller_signal_aux_available(AppleANXDPTXController *, IOService *);
'''
    for name in ('video_stream', 'lane_count', 'calibration', 'aux_timeout', 'alpm', 'assr'):
        header += f'extern "C" bool dptx_debug_{name}(OSObject *, void *, OSSerialize *);\n'

    directory.mkdir(parents=True, exist_ok=True)
    (directory / 'NativeDPTX.h').write_text(header)
    (directory / 'dptx-symbols.txt').write_text(''.join(f'{value:x},{key}\n' for key, value in symbols.items()))
    tracked = ('IOService', 'IOAVController', 'IODPController', 'AppleANXDPTXController',
               'AppleDPTXPHYBase', 'AppleDPTXPHY')
    record = {
        'provider_sha256': hashlib.sha256(image.data).hexdigest(),
        'classes': {name: {'super': classes[name]['super'], 'size': classes[name]['instance_size'],
                           'virtual_count': len(classes[name]['slots'])} for name in tracked},
        'lifecycle': {name: {key: hex(value) if isinstance(value, int) else value
                             for key, value in row.items()} for name, row in lifecycle.items()},
        'fields': fields,
        'slots': {**slots, 'IODPDevice::handleServiceIRQ': service_irq_slot},
        'symbols': {key: hex(value) for key, value in symbols.items()},
        'scope': 'Native MMIO/AUX and PHY framework; A7 source owns hardware-specific callbacks',
    }
    record['classes']['AppleARMFunction'] = function_class
    (directory / 'dptx-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return {**record, 'bindings': symbols, 'generated_sources': {}}
