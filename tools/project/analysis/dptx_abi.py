"""Bind the iOS 13/15 DP controller and PHY framework for the A7 hardware classes."""
from __future__ import annotations

import hashlib
import json
from pathlib import Path
import struct

from project.analysis.arm_function_abi import arm_function_bindings
from project.analysis.display_abi import constructor
from project.analysis.native_abi import (
    ProviderImage, adrp_target, branch_target, canonical_moves, inspect_classes, match_instructions,
    validate_inherited_overrides,
)
from project.analysis.pmgr_abi import resolve
from project.build.releases import ios_abi_major


BUNDLE = 'com.apple.driver.AppleANXDPTX'

# These are actual IOService overrides, including overrides inherited through
# IOAVController/IODPController. Leaving one out would silently select IOService.
SERVICE_METHODS = {
    14: ('void free()', '4freeEv'),
    21: ('bool init(OSDictionary *)', '4initEP12OSDictionary'),
    44: ('IOReturn setProperties(OSObject *)', '13setPropertiesEP8OSObject'),
    86: ('bool start(IOService *)', '5startEP9IOService'),
    87: ('void stop(IOService *)', '4stopEP9IOService'),
    91: ('bool handleOpen(IOService *, IOOptionBits, void *)', '10handleOpenEP9IOServicejPv'),
    92: ('void handleClose(IOService *, IOOptionBits)', '11handleCloseEP9IOServicej'),
    93: ('bool handleIsOpen(const IOService *) const', '12handleIsOpenEPK9IOService'),
    101: ('bool matchPropertyTable(OSDictionary *, SInt32 *)', '18matchPropertyTableEP12OSDictionaryPi'),
    108: ('bool attach(IOService *)', '6attachEP9IOService'),
    111: ('IOWorkLoop *getWorkLoop() const', '11getWorkLoopEv'),
    117: ('IOReturn callPlatformFunction(const OSSymbol *, bool, void *, void *, void *, void *)',
          '20callPlatformFunctionEPK8OSSymbolbPvS3_S3_S3_'),
    140: ('IOReturn newUserClient(task_t, void *, UInt32, OSDictionary *, IOUserClient **)',
          '13newUserClientEP4taskPvjP12OSDictionaryPP12IOUserClient'),
    155: ('IOReturn setPowerState(unsigned long, IOService *)', '13setPowerStateEmP9IOService'),
    157: ('unsigned long initialPowerStateForDomainState(IOPMPowerFlags)',
          '31initialPowerStateForDomainStateEm'),
    159: ('IOReturn powerStateWillChangeTo(IOPMPowerFlags, unsigned long, IOService *)',
          '22powerStateWillChangeToEmmP9IOService'),
    167: ('void powerChangeDone(unsigned long)', '15powerChangeDoneEm'),
}

PHY_BASE_METHODS = {
    168: ('bool addRegisterSet(const char *, UInt32, UInt32, UInt32, UInt64, UInt64, OSObject *, DPTXRegisterRead, void *)',
          '14addRegisterSetEPKcjjjyyP8OSObjectPFiS3_PvS4_S4_S4_ES4_'),
    169: ('bool registerRegisterSets()', '20registerRegisterSetsEv'),
    170: ('bool handleStart(IOService *)', '11handleStartEP9IOService'),
    172: ('void enable()', '6enableEv'),
    173: ('void disable()', '7disableEv'),
    174: ('OSDictionary *getRegisterSets()', '15getRegisterSetsEv'),
}

PHY_METHODS = {
    175: ('UInt32 getMaximumLaneCount()', '19getMaximumLaneCountEv'),
    176: ('IOReturn getStoredDriveSettings(DPTXDriveLevel *, UInt32)',
          '22getStoredDriveSettingsEP14DPTXDriveLevelj'),
    177: ('IOReturn storeDriveSettings(const DPTXDriveLevel *, UInt32)',
          '18storeDriveSettingsEPK14DPTXDriveLevelj'),
    178: ('UInt32 getMaximumLinkRate()', '18getMaximumLinkRateEv'),
    179: ('void setControllerMode(UInt32)', '17setControllerModeEj'),
    180: ('void nativeSlot180()', '13nativeSlot180Ev'),
    181: ('void initPHY()', '7initPHYEv'),
    182: ('void shutdownPHY()', '11shutdownPHYEv'),
    183: ('void setLaneMap(UInt64)', '10setLaneMapEy'),
    188: ('bool getDriveSettingsUseCalibration()', '30getDriveSettingsUseCalibrationEv'),
    189: ('void setDriveSettingsUseCalibration(UInt32)', '30setDriveSettingsUseCalibrationEj'),
    190: ('IOReturn getDriveSettings(DPTXDriveSettings *)', '16getDriveSettingsEP17DPTXDriveSettings'),
    191: ('IOReturn setDriveSettings(DPTXDriveSettingsUpdate *)', '16setDriveSettingsEP23DPTXDriveSettingsUpdate'),
    192: ('IOReturn setVoltageFineAdjust(UInt32, SInt32)', '20setVoltageFineAdjustEji'),
    193: ('IOReturn setEQFineAdjust(UInt32, SInt32)', '15setEQFineAdjustEji'),
    194: ('IOReturn getLinkRate(UInt8 *)', '11getLinkRateEPh'),
    195: ('IOReturn setLinkRate(UInt8)', '11setLinkRateEh'),
    196: ('IOReturn setLaneCount(UInt32)', '12setLaneCountEj'),
}

CONTROLLER_METHODS = {
    174: ('bool addRegisterSets(OSDictionary *)', '15addRegisterSetsEP12OSDictionary'),
    175: ('bool addRegisterSet(const char *, UInt32, UInt32, UInt32, UInt64, UInt64, OSObject *, DPTXRegisterRead, void *)',
          '14addRegisterSetEPKcjjjyyP8OSObjectPFiS3_PvS4_S4_S4_ES4_'),
    177: ('bool openAuxiliaryProviders(IOService *)', '22openAuxiliaryProvidersEP9IOService'),
    178: ('void closeAuxiliaryProviders()', '23closeAuxiliaryProvidersEv'),
    179: ('bool handleStart(IOService *)', '11handleStartEP9IOService'),
    181: ('void handleStop(IOService *)', '10handleStopEP9IOService'),
    193: ('UInt32 nativeSlot193()', '13nativeSlot193Ev'),
    227: ('IOReturn readI2C(IOService *, UInt32, UInt32, UInt8 *, UInt32)',
          '7readI2CEP9IOServicejjPhj'),
    228: ('IOReturn writeI2C(IOService *, UInt32, UInt32, const UInt8 *, UInt32)',
          '8writeI2CEP9IOServicejjPKhj'),
    256: ('bool supportsASSR()', '12supportsASSREv'),
    276: ('IOReturn readDPCD(IOService *, UInt32, UInt8 *, UInt32, UInt32)',
          '8readDPCDEP9IOServicejPhjj'),
    277: ('IOReturn writeDPCD(IOService *, UInt32, const UInt8 *, UInt32, UInt32)',
          '9writeDPCDEP9IOServicejPKhjj'),
    312: ('IOReturn updateLinkRateDependentParameters(IOService *, IOService *, const void *, const void *)',
          '33updateLinkRateDependentParametersEP9IOServiceS1_PKvS3_'),
    315: ('UInt32 getRegisterSpan()', '15getRegisterSpanEv'),
    317: ('UInt32 getMaximumTrainingPattern()', '25getMaximumTrainingPatternEv'),
    318: ('UInt32 getMaximumPixelClock()', '20getMaximumPixelClockEv'),
    324: ('bool supportsSlaveVideo()', '18supportsSlaveVideoEv'),
    328: ('void setupCalibration(IOService *)', '16setupCalibrationEP9IOService'),
    329: ('void handleInterrupt(IOInterruptEventSource *)', '15handleInterruptEP22IOInterruptEventSource'),
    333: ('void initializeHardware()', '18initializeHardwareEv'),
    336: ('void quiesceHardware()', '15quiesceHardwareEv'),
    343: ('void programLaneCount(IOService *, UInt32)', '16programLaneCountEP9IOServicej'),
    345: ('IOReturn programTrainingPattern(IOService *, UInt32, bool)',
          '22programTrainingPatternEP9IOServicejb'),
    347: ('IOReturn programQualityPattern(IOService *, UInt32, bool)',
          '21programQualityPatternEP9IOServicejb'),
    350: ('void disableVideoStream()', '18disableVideoStreamEv'),
    351: ('void enableVideoStream()', '17enableVideoStreamEv'),
    352: ('IOReturn resetVideo(IOService *, const void *)', '10resetVideoEP9IOServicePKv'),
    353: ('IOReturn configureVideoTiming(IOService *, const void *)', '20configureVideoTimingEP9IOServicePKv'),
    354: ('IOReturn configureVideoClock(IOService *, const void *, UInt32)', '19configureVideoClockEP9IOServicePKvj'),
    355: ('IOReturn configureVideoColor(IOService *, const void *)', '19configureVideoColorEP9IOServicePKv'),
    356: ('IOReturn configureVideoBIST(IOService *, const void *)', '18configureVideoBISTEP9IOServicePKv'),
    364: ('IOReturn finishVideoStop(IOService *, const void *)', '15finishVideoStopEP9IOServicePKv'),
    373: ('bool addDebugProperty(const char *, OSObject *, DPTXDebugRead, void *)',
          '16addDebugPropertyEPKcP8OSObjectPFbS3_PvP11OSSerializeES4_'),
    374: ('IOReturn setASSREnabledGated(IOService *, const UInt8 *)',
          '19setASSREnabledGatedEP9IOServicePKh'),
    375: ('IOReturn getASSREnabledGated(IOService *, UInt8 *)',
          '19getASSREnabledGatedEP9IOServicePh'),
    376: ('IOReturn getSlaveVideoLinkDataFromRegisters(void *)',
          '34getSlaveVideoLinkDataFromRegistersEPv'),
    383: ('IOReturn setLaneCount(IOService *, UInt32)', '12setLaneCountEP9IOServicej'),
}


# 19H422 and 17H35, respectively. Darwin 19 has no ANX root-domain member.
NATIVE_FIELDS = {
    'traceFlags': (184, 320),
    'workLoopGate': (256, 240),
    'prefix': (312, 336),
    'device': (320, 344),
    'panel': (328, 352),
    'provider': (336, 360),
    'phy': (344, 368),
    'rootDomain': (352, None),
    'hpdFunction': (376, 392),
    'videoClock': (392, 408),
    'redriver': (416, 432),
    'memoryMap': (424, 440),
    'registers': (432, 448),
    'accessorOwner': (448, 464),
    'gate': (456, 472),
    'hpd': (464, 480),
    'addition': (472, 488),
    'interrupt': (480, 496),
    'propertyTimer': (488, 504),
    'propertyLock': (496, 512),
    'propertyQueue': (504, 520),
    'pendingDevice': (512, 528),
    'auxStatus': (520, 536),
    'auxTimeouts': (524, 540),
    'hpdDelay': (576, 592),
    'additionDelay': (580, 596),
    'displayType': (588, 604),
    'pixelClockLimit': (612, 628),
    'videoEnabled': (620, 636),
    'laneCount': (912, 928),
    'linkInterruptState': (944, 960),
    'hdcpMask': (952, 968),
    'enabled': (958, 974),
    'laneChangePending': (959, 975),
    'immediateHPD': (965, 981),
    'phyGate': (144, 144),
    'phyEnabled': (152, 152),
    'phyRegisters': (168, 168),
}


def native_layout(ios):
    header = 'namespace DPTXNativeLayout {\n'
    for name, offsets in NATIVE_FIELDS.items():
        offset = offsets[ios == 13]
        if offset is not None:
            header += f'constexpr UInt32 {name} = {offset};\n'
    return header + '}\n'


# IOAV register/start methods precede the extra Darwin 19 IOAV methods.
# IODP adds another two slots before DPCD. ANX starts at 317.
CONTROLLER_13 = {
    169: CONTROLLER_METHODS[174], 170: CONTROLLER_METHODS[175],
    172: CONTROLLER_METHODS[177], 173: CONTROLLER_METHODS[178],
    174: CONTROLLER_METHODS[179], 176: CONTROLLER_METHODS[181],
    194: ('UInt32 nativeSlot194()', '13nativeSlot194Ev'),
    230: CONTROLLER_METHODS[227], 231: CONTROLLER_METHODS[228],
    259: CONTROLLER_METHODS[256],
    # setLaneCount is an IODP override here (0x69af278 → gated 0x69af2dc).
    285: CONTROLLER_METHODS[383],
    **{slot + 5: method for slot, method in CONTROLLER_METHODS.items() if 276 <= slot < 383},
}


def startup_bindings(image, classes):
    legacy = ios_abi_major(image.darwin_version) == 13
    start = classes['AppleANXDPTXController']['slots'][174 if legacy else 179]
    # The first retained callback immediately follows this complete method.
    # Limit matches to the selected method, whose return precedes that callback.
    region = [(start, image.read(start, 0x1670 if legacy else 6196))]
    symbols = {
        '_dptx_ioav_handle_start': classes['IOAVController']['slots'][174 if legacy else 179],
        '_dptx_ioav_open_aux': classes['IOAVController']['slots'][172 if legacy else 177],
        '_dptx_ioav_close_aux': classes['IOAVController']['slots'][173 if legacy else 178],
    }
    def address(pc):
        return adrp_target(pc, image.word(pc)) + (image.word(pc + 4) >> 10 & 4095)
    irq = ('90000001/9f00001f 91000021/ffc003ff aa1303e0 52800003 '
           '94000000/fc000000 f900f260')
    # Darwin 19 wraps callback pointers in a four-argument identity call.
    callback = ('90000001/9f00001f 91000021/ffc003ff aa1303e0 d2800002 '
                'd2800003 94000000/fc000000 ')
    if legacy:
        irq = callback + 'aa0003e1 f940b662 aa1303e0 52800003 94000000/fc000000 f900fa60'
    region = [(start, canonical_moves(region[0][1]))]
    irqs = [irq]
    if legacy:
        irqs.append(callback + 'aa0003e1 f940b662 52800003 aa1303e0 94000000/fc000000 f900fa60')
    pc, = [pc for pattern in irqs for pc in match_instructions(region, pattern)]
    symbols['_dptx_controller_interrupt'] = address(pc)
    timer_factories = set()
    for name, store in (('hpd', 'f900ea60'), ('device_addition', 'f900ee60'),
                        ('property_queue', 'f900f660')):
        pattern = ('90000001/9f00001f 91000021/ffc003ff aa1303e0 52800022 '
                   '94000000/fc000000 ' + store)
        if legacy:
            store = f'{int(store, 16) + 0x800:08x}'
            pattern = callback + 'aa0003e1 aa1303e0 52800022 94000000/fc000000 ' + store
        timers = [pattern]
        if legacy:
            timers.append(callback + 'aa0003e1 52800022 aa1303e0 94000000/fc000000 ' + store)
        pc, = [pc for timer in timers for pc in match_instructions(region, timer)]
        symbols[f'_dptx_{name}_timer'] = address(pc)
        call = pc + (36 if legacy else 16)
        timer_factories.add(resolve(image, branch_target(call, image.word(call))))
    (symbols['_dptx_async_event_source'],) = timer_factories
    # The native stopVideoLink uses IOAVCommandGate's deadline-sleep slot.
    # Its one-argument factory allocates that subclass and supplies a null action.
    gate = 'aa1303e0 94000000/fc000000 f900e660 b4000000/ff00001f'
    if legacy:
        gate = 'aa1303e0 94000000/fc000000 f900ee60 b4000000/ff00001f'
    (pc,) = match_instructions(region, gate)
    symbols['_dptx_command_gate'] = resolve(image, branch_target(pc + 4, image.word(pc + 4)))
    register_read = ('90000014/9f00001f 91000294/ffc003ff a9007ff4 '
                     '90000001/9f00001f 91000021/ffc003ff aa1303e0')
    if legacy:
        register_read = callback + 'f9400268 f942a908 a9007fe0'
    (symbols['_dptx_controller_register_read'],) = {
        address(pc) for pc in match_instructions(region, register_read)}
    debug = ('90000001/9f00001f 91000021/ffc003ff 90000003/9f00001f '
             '91000063/ffc003ff aa1303e0 aa1303e2 d2800004 d63f0100')
    if legacy:
        debug = (callback + 'aa0003e3 f9400268 f945e908 90000001/9f00001f '
                 '91000021/ffc003ff aa1303e0 aa1303e2 d2800004 d63f0100')
    debug_callbacks = {}
    for pc in match_instructions(region, debug):
        name = image.read(address(pc + 36 if legacy else pc), 64).split(b'\0', 1)[0].decode()
        debug_callbacks[name] = address(pc if legacy else pc + 8)
    for property_name, name in (
            ('VideoStreamEnabled', 'video_stream'), ('LaneCount', 'lane_count'),
            ('UseCalibration', 'calibration'), ('AUXTimeoutCount', 'aux_timeout'),
            ('ALPMEnabled', 'alpm'), ('ASSREnabled', 'assr')):
        symbols[f'_dptx_debug_{name}'] = debug_callbacks[property_name]
    factory = ('90000001/9f00001f 91000021/ffc003ff aa1403e0 94000000/fc000000')
    candidates = [pc for pc in match_instructions(region, factory)
                  if image.read(address(pc), len(b'function-edp_hpd\0')) == b'function-edp_hpd\0']
    (pc,) = candidates
    symbols['_dptx_optional_arm_function'] = resolve(image, branch_target(pc + 12, image.word(pc + 12)))
    return symbols


def register_bindings(image, ios):
    # Keep the provider's enabled-state, logging and MMIO behavior. These are
    # recovered function entries, not interior load/store instruction addresses.
    prologue = 'd101c3ff a9035ff8 a90457f6 a9054ff4 a9067bfd 910183fd '
    patterns = {
        '_dptx_controller_read_register': prologue +
            'aa0103f4 aa0003f5 394ef808 34000008/ff00001f f940daa8 b8744913 3942e6a8',
        '_dptx_controller_write_register': prologue +
            'aa0103f3 aa0003f6 394ef808 34000008/ff00001f aa0203f4 f940dac8 b8334902 3942e6c8',
        '_dptx_phy_read_register': prologue +
            'aa0103f4 aa0003f6 39426008 34000008/ff00001f f94056c8 b8744913 394366c8',
        '_dptx_phy_write_register': prologue +
            'aa0103f3 aa0003f6 39426008 34000008/ff00001f aa0203f4 f94056c8 b8334902 394366c8',
        '_dptx_controller_wait_aux_available':
            'd10243ff a9036ffc a90467fa a9055ff8 a90657f6 a9074ff4 a9087bfd 910203fd '
            'aa0003f4 52805813 72bc0013 b4000001/ff00001f',
        '_dptx_controller_signal_aux_available':
            'd10183ff a9025ff8 a90357f6 a9044ff4 a9057bfd 910143fd aa0103f4 aa0003f3 '
            'b4000001/ff00001f f9410268 eb14011f 54000001/ff00001f',
    }
    if ios == 13:
        patterns = {
            '_dptx_controller_read_register': prologue +
                'aa0103f4 aa0003f5 394f3808 34000008/ff00001f f940e2a8 b8744913 51300288',
            '_dptx_controller_write_register': prologue +
                'aa0103f3 aa0003f5 394f3808 34000008/ff00001f aa0203f4 f940e2a8 b8334902 51300268',
            '_dptx_phy_read_register': prologue +
                'aa0103f4 aa0003f5 39426008 34000008/ff00001f f94056a8 b8744913 394366a8',
            '_dptx_phy_write_register': prologue +
                'aa0103f3 aa0003f5 39426008 34000008/ff00001f aa0203f4 f94056a8 b8334902 394366a8',
            '_dptx_controller_wait_aux_available':
                'd10243ff a9036ffc a90467fa a9055ff8 a90657f6 a9074ff4 a9087bfd 910203fd '
                'aa0003f4 52805813 72bc0013 {page}b4000001/ff00001f aa0103f5 f940ae88 eb01011f',
            '_dptx_controller_signal_aux_available':
                'd10183ff a9025ff8 a90357f6 a9044ff4 a9057bfd 910143fd aa0103f4 aa0003f3 '
                '{page}b4000001/ff00001f f9410a68 eb14011f',
        }
    regions = [(pc, image.read(pc, size)) for pc, size in image.regions(BUNDLE)[0]]
    result = {}
    for name, pattern in patterns.items():
        pages = ('',)
        if '{page}' in pattern:
            page = ('90000019/9f00001f f9400339/ffc003ff ' if 'wait' in name else
                    '90000018/9f00001f f9400318/ffc003ff ')
            pages = ('', page)
        result[name], = [pc for page in pages for pc in match_instructions(regions, pattern.format(page=page))]
    callback = ('aa0403e5 aa0303e4 aa0203e3 aa0103e2 f9404800 f9400008 f9407506 '
                '90000001/9f00001f 91000021/ffc003ff d61f00c0 '
                'a9bc5ff8 a90157f6 a9024ff4 a9037bfd 9100c3fd 39426008')
    if ios == 13:
        callback = ('a9bc5ff8 a90157f6 a9024ff4 a9037bfd 9100c3fd aa0403f3 aa0303f4 '
                    'aa0203f5 aa0103f6 f9404817 90000001/9f00001f 91000021/ffc003ff')
    (entry,) = match_instructions(regions, callback)
    call = entry + (180 if ios == 13 else 108)
    if branch_target(call, image.word(call)) != result['_dptx_phy_read_register']:
        raise ValueError('native PHY register dump no longer uses its register reader')
    result['_dptx_phy_register_read'] = entry
    return result


def video_bindings(image, classes, ios):
    start = classes['AppleANXDPTXController']['slots'][381 if ios == 13 else 376]
    region = [(start, image.read(start, 2988))]
    result = {}
    for name, pattern in (
            ('_dptx_video_aspect_ratio', 'b9403280 b9405281 94000000/fc000000 b9007280'),
            ('_dptx_video_timing_set_pixel_clock', ('aa1603e0' if ios == 13 else '910092c0') + ' aa1703e1 94000000/fc000000')):
        matches = match_instructions(region, pattern)
        if name == '_dptx_video_timing_set_pixel_clock' and ios == 13:
            matches += match_instructions(region, 'aa1603e1 aa1503e0 94000000/fc000000 35000000/ff00001f')
        pc, = matches
        result[name] = resolve(image, branch_target(pc + 8, image.word(pc + 8)))
    return result


def controller_lifecycle(image, abi, ios):
    """Darwin 21 also installs secondary vptrs."""
    common = ('a9bf7bfd 910003fd 94000000/fc000000 '
              '90000008/9f00001f 91000108/ffc003ff f9000008 ')
    patterns = {
        'IOAVController': common +
            '911ee109 91202108 a908a009 a8c17bfd d65f03c0 14000000/fc000000',
        'IODPController': common +
            '91274109 9128810a a908a809 9129a108 f9009408 '
            'a8c17bfd d65f03c0 14000000/fc000000',
        'AppleANXDPTXController': common +
            '9130a109 9131e10a a908a809 91330108 f9009408 '
            '528051e8 72a00028 b9013408 90000008/9f00001f '
            '91000108/ffc003ff f900dc08 a8c17bfd d65f03c0 14000000/fc000000',
    }
    if ios == 13:
        end = 'a8c17bfd d65f03c0 14000000/fc000000'
        patterns = {
            'IOAVController': common + end,
            'IODPController': common + end,
            'AppleANXDPTXController': common + '528051e8 72a00028 b9014808 '
                '90000008/9f00001f 91000108/ffc003ff f900e408 ' + end,
        }
    lifecycles = {}
    for name, pattern in patterns.items():
        bundle = BUNDLE if name == 'AppleANXDPTXController' else (
            'com.apple.iokit.IOAVFamily' if name == 'IOAVController' else 'com.apple.iokit.IODisplayPortFamily')
        regions = [(pc, image.read(pc, size)) for pc, size in image.regions(bundle)[0]]
        table = abi['symbols'][f'__ZTV{len(name)}{name}'] + 16
        hits = [pc for pc in match_instructions(regions, pattern)
                if adrp_target(pc + 12, image.word(pc + 12)) +
                (image.word(pc + 16) >> 10 & 4095) == table]
        (c2,) = hits
        d2 = c2 + 4 * (len(pattern.split()) - 1)
        secondary = [] if ios == 13 else [(136, table + (image.word(c2 + 24) >> 10 & 4095)),
                     (144, table + (image.word(c2 + 28) >> 10 & 4095))]
        if ios == 15 and name != 'IOAVController':
            secondary.append((296, table + (image.word(c2 + 36) >> 10 & 4095)))
        for offset, address in secondary:
            if struct.unpack('<qQ', image.read(address - 16, 16)) != (-offset, 0):
                raise ValueError(f'{name} secondary vptr at {offset} changed')
        lifecycles[name] = {
            'c2': c2, 'd2': d2,
            'parent_c2': resolve(image, branch_target(c2 + 8, image.word(c2 + 8))),
            'parent_d2': resolve(image, branch_target(d2, image.word(d2))),
            'secondary_vptrs': {str(offset): hex(address) for offset, address in secondary},
        }
    for name, parent in (('IODPController', 'IOAVController'),
                         ('AppleANXDPTXController', 'IODPController')):
        if lifecycles[name]['parent_c2'] != lifecycles[parent]['c2']:
            raise ValueError(f'{name} constructor no longer calls {parent}')
    return lifecycles


def emit_class(name, parent_name, classes, abi, symbols, lifecycle, methods):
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
    declared = changed & SERVICE_METHODS.keys() if parent_name == 'IOService' else set()
    validate_inherited_overrides(base, parent, declared)
    for slot in sorted(declared):
        declaration, encoding = SERVICE_METHODS[slot]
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


def dptx_bindings(source: Path, kernel: Path, directory: Path) -> dict:
    image = ProviderImage(source)
    ios = ios_abi_major(image.darwin_version)
    abi = inspect_classes(source, kernel, directory)
    classes = {row['name']: row for row in abi['classes']}
    expected = {'IOService': (136, 168), 'IOAVController': (296, 245),
                'IODPController': (312, 312), 'AppleANXDPTXController': (976, 387),
                'AppleDPTXPHYBase': (224, 175), 'AppleDPTXPHY': (288, 209)}
    if ios == 13:
        expected.update(IOAVController=(328, 248), IODPController=(328, 317),
                        AppleANXDPTXController=(992, 389))
    for name, layout in expected.items():
        if (classes[name]['instance_size'], len(classes[name]['slots'])) != layout:
            raise ValueError(f'{name} selected native DP ABI differs')
    lifecycle = controller_lifecycle(image, abi, ios)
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
    header += native_layout(ios)
    # Call-only declarations for native framework objects. Instances and all
    # lifecycle/override implementations belong to the selected stock providers.
    for name, parent, methods in (
            ('IOAVAsyncEventSource', 'IOTimerEventSource', {
                44: 'IOReturn signal()', 45: 'void cancelPending()'}),
            ('IODPDevice', 'IOService', {243 if ios == 13 else 249: 'void handleServiceIRQ(UInt32)'})):
        base, parent_class = classes[name], classes[parent]
        header += f'class {name} : public {parent} {{\n    OSDeclareAbstractStructors({name})\n'
        header += f'    alignas(8) UInt8 nativeState[{base["instance_size"] - parent_class["instance_size"]}];\npublic:\n'
        for slot in range(len(parent_class['slots']), len(base['slots'])):
            declaration = methods.get(slot, f'void nativeSlot{slot}()')
            header += f'    virtual {declaration} = 0; // native slot {slot}\n'
        header += f'}};\nstatic_assert(sizeof({name}) == {base["instance_size"]}, "native {name} prefix");\n'
    for name, parent, methods in (
            ('AppleDPTXPHYBase', 'IOService', PHY_BASE_METHODS),
            ('AppleDPTXPHY', 'AppleDPTXPHYBase', PHY_METHODS),
            ('AppleANXDPTXController', 'IOService', CONTROLLER_13 if ios == 13 else CONTROLLER_METHODS)):
        if name not in lifecycle:
            c2, d2 = constructor(image, image.regions(BUNDLE)[0], abi['symbols'][f'__ZTV{len(name)}{name}'])
            lifecycle[name] = {'c2': c2, 'd2': d2, 'secondary_vptrs': {}}
        header += emit_class(name, parent, classes, abi, symbols, lifecycle[name], methods)
    symbols.update(register_bindings(image, ios))
    symbols.update(startup_bindings(image, classes))
    symbols.update(video_bindings(image, classes, ios))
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
    (directory / 'NativeDPTX.h').write_text(header)
    (directory / 'dptx-symbols.txt').write_text(''.join(f'{value:x},{key}\n' for key, value in symbols.items()))
    record = {
        'provider_sha256': hashlib.sha256(image.data).hexdigest(),
        'classes': {name: {'super': classes[name]['super'], 'size': classes[name]['instance_size'],
                           'virtual_count': len(classes[name]['slots'])} for name in expected},
        'lifecycle': {name: {key: hex(value) if isinstance(value, int) else value
                             for key, value in row.items()} for name, row in lifecycle.items()},
        'symbols': {key: hex(value) for key, value in symbols.items()},
        'scope': 'Native MMIO/AUX and PHY framework; A7 source owns hardware-specific callbacks',
    }
    record['classes']['AppleARMFunction'] = function_class
    (directory / 'dptx-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record
