"""Verify the native framebuffer parent ABI and its real lifecycle bodies.

Uncalled inherited methods are private vtable entries. This does not make
the parent instantiable. A concrete H4 service needs its hardware overrides.
"""
from __future__ import annotations

import struct
from pathlib import Path

from project.abi.core import (
    ProviderImage, adrp_target, branch_target, canonical_mov, canonical_moves, match_instructions, resolve,
)
from .swap import legacy_completion
from .profile import profile_contract
from .frame_output import frame_output_contract,emit_frame_output_header
from .interrupt import interrupt_support_contract,emit_interrupt_header
from .panel import panel_completion_contract
from .display_startup import emit_startup_header,startup_contract
from .mobile_controller import emit_mobile_header,mobile_controller_contract
from .swap_validation import swap_validation_contract,emit_swap_validation_header


# Public IOService overrides keep their SDK declarations. Private entries
# without a source-side call remain inaccessible inheritance-only slots;
# their addresses point directly to the native implementation, never a shim.
PUBLIC_OVERRIDES = {
    14: ('void free() override;', '4freeEv'),
    21: ('bool init(OSDictionary *) override;', '4initEP12OSDictionary'),
    44: ('IOReturn setProperties(OSObject *) override;', '13setPropertiesEP8OSObject'),
    79: ('void systemWillShutdown(IOOptionBits) override;', '18systemWillShutdownEj'),
    81: ('IOReturn configureReport(IOReportChannelList *,IOReportConfigureAction,void *,void *) override;',
         '15configureReportEP19IOReportChannelListjPvS2_'),
    82: ('IOReturn updateReport(IOReportChannelList *,IOReportUpdateAction,void *,void *) override;',
         '12updateReportEP19IOReportChannelListjPvS2_'),
    85: ('IOService *probe(IOService *,SInt32 *) override;', '5probeEP9IOServicePi'),
    86: ('bool start(IOService *) override;', '5startEP9IOService'),
    87: ('void stop(IOService *) override;', '4stopEP9IOService'),
    111: ('IOWorkLoop *getWorkLoop() const override;', '11getWorkLoopEv'),
    117: ('IOReturn callPlatformFunction(const OSSymbol *,bool,void *,void *,void *,void *) override;',
          '20callPlatformFunctionEPK8OSSymbolbPvS3_S3_S3_'),
    134: ('IOReturn messageClients(UInt32,void *,vm_size_t) override;', '14messageClientsEjPvm'),
    141: ('IOReturn newUserClient(task_t,void *,UInt32,IOUserClient **) override;',
          '13newUserClientEP4taskPvjPP12IOUserClient'),
    155: ('IOReturn setPowerState(unsigned long,IOService *) override;', '13setPowerStateEmP9IOService'),
}

# The names here belong to the adapter, not recovered Apple symbol names.
# Parameters/returns reflect the hardware methods and their native callers.
HARDWARE_METHODS = {
    232: 'IOReturn configureFactory()',
    306: 'void setFrameNotification(bool,bool)',
    308: 'bool hardwareEntry308()',
    309: 'void setVblank(bool)',
    310: 'void resetFilterCache()',
    311: 'void programHardware(bool)',
    312: 'bool vblankEnabled()',
    313: 'void acknowledgeVblank()',
    314: 'void stageDisableLayers()',
    315: 'void setBackground(UInt32)',
    316: 'UInt32 chipRevision()',
    317: 'void programRefreshRate()',
    318: 'bool supportsSurface(OSObject *)',
    319: 'void setInterrupts(bool)',
    320: 'UInt32 readRegister(UInt32)',
    321: 'bool verifyBandwidth(const void *)',
    322: 'bool hasMappings()',
    323: 'void resetPipe()',
    324: 'void updateDownscaleLimit()',
    325: 'void deactivatePlatformFunctions()',
    326: 'void powerDownRegisters()',
    327: 'void powerUpRegisters()',
    328: 'void generateCoefficients(UInt32 *,UInt32,double)',
    329: 'void programHorizontalFilter(UInt32,double)',
    330: 'void programVerticalFilter(UInt32,double)',
    333: 'UInt32 displayCRC()',
    334: 'UInt32 controllerCRC()',
}

CALLED_METHODS = {
    183: ('bool isMainDisplay()', '13isMainDisplayEv'),
    197: ('IOReturn getGammaTable(N51H4::GammaTable *)', '13getGammaTableEPN5N51H410GammaTableE'),
    198: ('IOReturn setGammaTable(const N51H4::GammaTable *)', '13setGammaTableEPKN5N51H410GammaTableE'),
    204: ('IOReturn setBrightnessCorrection(UInt32)', '23setBrightnessCorrectionEj'),
    210: ('void sendFrameInfo(UInt32,UInt32,UInt32)', '13sendFrameInfoEjjj'),
    211: ('void notifyPower(bool,bool)', '11notifyPowerEbb'),
    233: ('IOReturn applyColorState()', '15applyColorStateEv'),
    234: ('IOReturn setColorControl2(SInt32)', '16setColorControl2Ei'),
    235: ('IOReturn setColorControl3(SInt32)', '16setColorControl3Ei'),
    236: ('IOReturn setDisplayBrightness(UInt32)', '20setDisplayBrightnessEj'),
    239: ('IOReturn setColorOptions(const UInt64 *,UInt32)', '15setColorOptionsEPKyj'),
    240: ('IOReturn setColorBypass(UInt32)', '14setColorBypassEj'),
    241: ('UInt64 clockTime()', '9clockTimeEv'),
    242: ('void ticksToNanoseconds(UInt64,UInt64 *)', '18ticksToNanosecondsEyPy'),
    243: ('void nanosecondsToTicks(UInt64,UInt64 *)', '18nanosecondsToTicksEyPy'),
    246: ('bool startHardware(IOService *)', '13startHardwareEP9IOService'),
    247: ('void stopHardware()', '12stopHardwareEv'),
    248: ('void beginSwap()', '9beginSwapEv'),
    249: ('void completeSwap()', '12completeSwapEv'),
    250: ('bool verifySwap(void *)', '10verifySwapEPv'),
    251: ('bool verifySurfaceParameters(const void *)', '23verifySurfaceParametersEPKv'),
    252: ('void updateControllerPower()', '21updateControllerPowerEv'),
    255: ('bool getFrameTiming(UInt64 *,bool)', '14getFrameTimingEPyb'),
    256: ('IOReturn clearColorStateChange()', '21clearColorStateChangeEv'),
    266: ('IOReturn setVideoDither(UInt32)', '14setVideoDitherEj'),
    267: ('IOReturn setPixelBacklightModulation(bool)', '27setPixelBacklightModulationEb'),
    278: ('IOReturn setDisplayProperty(UInt32,UInt32)', '18setDisplayPropertyEjj'),
    280: ('IOReturn setUnderrunColor(UInt32)', '16setUnderrunColorEj'),
    281: ('bool videoComponentsNondefault(const UInt16 *)', '25videoComponentsNondefaultEPKt'),
    284: ('void collectDisplayState(OSDictionary *)', '19collectDisplayStateEP12OSDictionary'),
    259: ('void setPrimaryFrameNotification(bool)', '27setPrimaryFrameNotificationEb'),
    276: ('UInt32 nominalFrameInterval()', '20nominalFrameIntervalEv'),
    277: ('void advanceFrameAccounting(UInt32)', '22advanceFrameAccountingEj'),
    286: ('bool idleConditionActive()', '19idleConditionActiveEv'),
    287: ('IOReturn setRegisterPower(bool)', '16setRegisterPowerEb'),
    296: ('IOReturn signalFrameState(UInt32,void *)', '16signalFrameStateEjPv'),
    302: ('void abortSwaps()', '10abortSwapsEv'),
    303: ('void *initializeProfile()', '17initializeProfileEv'),
    335: ('IOReturn setRuntimeProperty(UInt32,UInt32)', '18setRuntimePropertyEjj'),
    336: ('bool pixelBacklightActive()', '20pixelBacklightActiveEv'),
    337: ('AppleARMFunction *getFunction(UInt32)', '11getFunctionEj'),
    338: ('IOReturn applyPixelBacklight(OSObject *,OSObject *,const void *,UInt32)', '19applyPixelBacklightEP8OSObjectS1_PKvj'),
    339: ('void processVblankTest()', '17processVblankTestEv'),
    349: ('void quiescePending(bool)', '14quiescePendingEb'),
    352: ('void publishRuntimeProperty(UInt32,UInt32)', '22publishRuntimePropertyEjj'),
    353: ('void publishDisplayCapabilities()', '26publishDisplayCapabilitiesEv'),
    358: ('void setTimings(bool)', '10setTimingsEb'),
    362: ('bool deferPowerDown()', '14deferPowerDownEv'),
    363: ('void registerAccess(bool)', '14registerAccessEb'),
    364: ('OSObject *getBlockDriver(UInt32)', '14getBlockDriverEj'),
}


def vblank_wrapper_slot(image, hardware):
    pattern='34000061 52800021 14000000/fc000000 52800021 52800022 14000000/fc000000'
    slots=[i for i,pc in enumerate(hardware['slots']) if match_instructions([(pc,canonical_moves(image.read(pc,24)))],pattern)]
    if len(slots)!=1:
        raise ValueError('display ABI: vblank mask helper dispatch changed')
    return slots[0]


def framebuffer_hardware_methods(image,classes,symbols):
    pipe=classes['AppleDisplayPipe']
    pure=symbols['___cxa_pure_virtual']
    abstract=[i for i,pc in enumerate(pipe['slots']) if pc==pure]
    if pipe['super']!='IOMobileFramebufferLegacy':
        if abstract!=sorted(HARDWARE_METHODS):
            raise ValueError('display ABI: native display-pipe abstract hardware interface changed')
        return HARDWARE_METHODS
    parent=classes[pipe['super']]
    hardware=classes['AppleH7DisplayPipe']
    mobile=classes['AppleMobileADBE0']
    vblank=vblank_wrapper_slot(image,hardware)
    first=len(parent['slots'])
    inherited=[i for i,pc in enumerate(parent['slots']) if pipe['slots'][i]==pure]
    if len(inherited)!=1:
        raise ValueError('display ABI: Legacy framebuffer factory slot changed')
    slots=[*inherited,first,*range(vblank-1,vblank+22),vblank+24,vblank+25]
    if abstract!=slots:
        raise ValueError('display ABI: Legacy abstract hardware group changed')
    # H7 leaves refresh, platform deactivation and controller CRC abstract.
    # AppleMobileADBE0 supplies all three. Read only their vtables here.
    if ([i for i in slots if hardware['slots'][i]==pure]!=[vblank+8,vblank+16,vblank+25]
        or any(mobile['slots'][i]==pure for i in slots)):
        raise ValueError('display ABI: Legacy controller override owners changed')
    # resetFilterCache initializes eight coefficients to ten, either with
    # one paired vector store or two adjacent vector stores.
    reset = hardware['slots'][vblank+1]
    words = struct.unpack('<5I',image.read(reset,20))
    vector, = (w & 31 for w in words if w & 0xffffffe0 == 0x4f000540)
    stores = [w >> 10 & 4095 for w in words if w & 0xffc0001f == 0x3d800000 | vector]
    if not (any(w & 0xffc07c1f == 0xad000000 | vector << 10 | vector for w in words)
            or len(stores)==2 and stores[1]==stores[0]+1):
        raise ValueError('display ABI: filter coefficient reset changed')
    # hasMappings scans three pointers, counting either bytes or elements.
    scan = struct.unpack('<15I',image.read(hardware['slots'][vblank+13],60))
    if not any(w & 0xffc0001f == 0xf100001f and (w >> 10 & 4095) in (3, 24) for w in scan):
        raise ValueError('display ABI: hardware mapping scan changed')
    checks=[
        (hardware,inherited[0],'a9bb6ffc a9015ff8 a90257f6 a9034ff4 a9047bfd 910103fd'),
        (hardware,vblank-1,'52800020 d65f03c0'),
        (hardware,vblank+3,'b9400008/ffc003ff 12000100 d65f03c0'),
        (hardware,vblank+6,'aa0103e2 d2800001 14000001 12001c48'),
        (hardware,vblank+14,f'f9400008 {0xf9400101 | (vblank+18)<<10:08x} d61f0020'),
        (mobile,vblank+25,'f9400000/ffc003ff f9400008 f940e101 d61f0020')]
    for klass,slot,pattern in checks:
        pc=klass['slots'][slot]
        if not match_instructions([(pc,image.read(pc,4*len(pattern.split())))],pattern):
            raise ValueError(f'display ABI: Legacy hardware method at slot {slot} changed')
    if any(image.word(hardware['slots'][i])!=0xd65f03c0 for i in range(vblank+19,vblank+22)):
        raise ValueError('display ABI: Legacy filter hook group changed')
    return dict(zip(slots,HARDWARE_METHODS.values()))


def restore_support_contract(image: ProviderImage,classes: dict) -> dict:
    hardware=classes['AppleH7DisplayPipe'];pipe=classes['AppleDisplayPipe']
    framebuffer=classes[pipe['super']]
    entry=hardware['slots'][vblank_wrapper_slot(image,hardware)+18]
    helpers=[]
    for offset in (72,80):
        word=image.word(entry+offset)
        if word&0xfc000000!=0x94000000:raise ValueError('display ABI: restore support call changed')
        helpers.append(resolve(image,branch_target(entry+offset,word)))
    cache,idle=helpers
    i=struct.unpack('<19I',image.read(idle,76))
    indirect_clear = pipe['super']=='IOMobileFramebufferLegacy' and image.darwin_version.startswith(('Darwin Kernel Version 21.', 'Darwin Kernel Version 22.', 'Darwin Kernel Version 23.'))
    c = struct.unpack('<21I' if indirect_clear else '<19I', image.read(cache, 84 if indirect_clear else 76))
    if indirect_clear:
        # Use a second base register for the byte fields beyond 4095.
        if c[4]&0xffe0001f!=0x52800008 or c[5]!=0x8b080014:
            raise ValueError('display ABI: common memory cache base changed')
        base = c[4]>>5 & 65535
        clear_registers = (0x3900029f, 0x3900029f)
        start = 6
    else:
        base = 0
        clear_registers = (0x3900001f, 0x3900027f)
        start = 4
    if (c[:4]!=(0xa9be4ff4,0xa9017bfd,0x910043fd,0xaa0003f3)
        or c[start]&0xffc003ff!=clear_registers[0]
        or c[start+1]!=0x52800000 or c[start+2]&0xfc000000!=0x94000000
        or c[start+3:start+6]!=(0xaa0003e2,0xf9400268,0xf9406508)
        or c[start+6]&0x9f00001f!=0x90000001 or c[start+7]&0xffc003ff!=0x91000021
        or c[start+8:start+10]!=(0xaa1303e0,0xd63f0100)
        or c[start+10]&0xffc003ff!=clear_registers[1] or c[start+11]&0xffc003ff!=clear_registers[1]
        or c[start+12:]!=(0xa9417bfd,0xa8c24ff4,0xd65f03c0)):
        raise ValueError('display ABI: common memory cache invalidation changed')
    key=adrp_target(cache+4*(start+6),c[start+6])+((c[start+7]>>10)&4095)
    if image.read(key,14)!=b'MemCacheState\0':raise ValueError('display ABI: memory cache property changed')
    idle_count = 6 if image.darwin_version.startswith('Darwin Kernel Version 23.') else 5
    if (i[:6]!=(0xa9bd57f6,0xa9014ff4,0xa9027bfd,0x910083fd,0xaa0003f3,0xd2800014)
        or i[6]&0xffe0001f!=0x52800015 or i[7:10]!=(0xb8356a7f,0x12001e81,0xaa1303e0)
        or i[10]&0xfc000000!=0x94000000
        or i[11:]!=(0x91000694,0x910042b5,0xf100029f | idle_count << 10,0x54ffff21,0xa9427bfd,0xa9414ff4,0xa8c357f6,0xd65f03c0)):
        raise ValueError('display ABI: common idle reset changed')
    fields=[base+((c[index]>>10)&4095) for index in (start,start+10,start+11)]
    counters=(i[6]>>5)&65535
    if any(field<framebuffer['instance_size'] or field>=pipe['instance_size'] for field in fields+[counters,counters+16*(idle_count-1)+4]):
        raise ValueError('display ABI: restore support escapes common parent')
    forward=struct.pack('<4I',0xf9400008,0xf9400103|(len(framebuffer['slots'])<<10),0x52800022,0xd61f0060)
    notifications=[pc for pc in pipe['slots'] if canonical_moves(image.read(pc,16))==forward]
    if len(notifications)!=1:
        raise ValueError('display ABI: primary notification wrapper changed')
    notification=notifications[0]
    return {'memory_cache_entry':hex(cache),'idle_reset_entry':hex(idle),'memory_cache_fields':fields,
        'idle_counter_field':counters,'idle_apply_entry':hex(resolve(image,branch_target(idle+40,i[10]))),
        'boolean_factory_entry':hex(branch_target(cache+4*(start+2),c[start+2])),'primary_notification_entry':hex(notification),
        'h7_hardware_imported':False}


def notification_contract(image: ProviderImage,classes: dict) -> dict:
    if classes['AppleDisplayPipe']['super']=='IOMobileFramebufferLegacy':
        return legacy_notification_contract(image,classes)
    entry=classes['AppleH7DisplayPipe']['slots'][306]
    w=struct.unpack('<31I',canonical_moves(image.read(entry,124)))
    expected=[0xd10083ff,0xa9017bfd,0x910043fd,None,None,None,0x7100005f,None,None,
        0x9a8b118b,0x9a8a110a,0x786b680b,0x36000061,0x5280002c,0x14000003,0x3400020b,
        0x529fffec,0x0b0c016b,0x7900014b,0x79400108,0x6b08013f,0x540002c0,
        0x7100011f,0x52800188,0x1a881501,0xf9400008,0xf944a103,0xd2800002,
        0xa9417bfd,0x910083ff,0xd61f0060]
    if w[0]&0xffc003ff==0x91000008:
        expected=expected[3:15]+[0x340001eb]+expected[16:21]+[0x54000041,0xd65f03c0]+expected[22:28]+[0xd61f0060]
        w=(None,)*3+w
        expected=[None]*3+expected
    if (any(value is not None and word!=value for word,value in zip(w,expected))
        or w[3]&0xffc003ff!=0x91000008 or w[4]&0xffc003ff!=0x79400009
        or w[5]&0xffc003ff!=0x9100000a or w[7]&0xffe0001f!=0x5280000b
        or w[8]&0xffe0001f!=0x5280000c):
        raise ValueError('display ABI: notification counter/update interface changed')
    primary=(w[3]>>10)&4095;secondary=(w[5]>>10)&4095
    if (primary!=((w[4]>>10)&4095)*2 or primary!=((w[8]>>5)&65535)
        or secondary!=((w[7]>>5)&65535) or secondary!=primary+2):
        raise ValueError('display ABI: notification counter clients disagree')
    if primary<classes['IOMobileFramebuffer']['instance_size'] or secondary+2>classes['AppleDisplayPipe']['instance_size']:
        raise ValueError('display ABI: notification counters escape common parent')
    signal=classes['AppleDisplayPipe']['slots'][296]
    s=struct.unpack('<2I',image.read(signal,8))
    if (signal!=classes['IOMobileFramebuffer']['slots'][296] or s[0]!=0xd2800003
        or s[1]&0xfc000000!=0x14000000):
        raise ValueError('display ABI: generic frame signal wrapper changed')
    body=resolve(image,branch_target(signal+4,s[1]));b=struct.unpack('<96I',image.read(body,384))
    if (b[23]&0xffc003ff!=0x39400268 or b[34]!=0xf942c508 or b[55]!=0xf942c908
        or b[51]!=0xb900f6f5 or b[53]!=0xb90042e8 or b[18]&0xfc000000!=0x94000000
        or b[17]!=0x52804f02 or b[88]!=0x52804f01 or b[89]&0xfc000000!=0x94000000):
        raise ValueError('display ABI: frame signal packet encoding changed')
    ready=(b[23]>>10)&4095
    if ready<classes['IOService']['instance_size'] or ready>=classes['IOMobileFramebuffer']['instance_size']:
        raise ValueError('display ABI: frame signal readiness escapes common framebuffer')
    return {'entry':hex(entry),'primary_counter':primary,'secondary_counter':secondary,'counter_bytes':2,
        'signal_slot':296,'signal_entry':hex(signal),'signal_body':hex(body),'ready_field':ready,
        'reserve_entry':hex(classes['IOMobileFramebuffer']['slots'][177]),
        'submit_entry':hex(classes['IOMobileFramebuffer']['slots'][178]),
        'packet_bytes':632,'event_field':244,'sequence_field':64,'enabled_event':12,'disabled_event':13,
        'copy_entry':hex(branch_target(body+72,b[18])),'zero_entry':hex(branch_target(body+356,b[89])),
        'h7_hardware_imported':False}


def legacy_notification_contract(image,classes):
    pipe=classes['AppleDisplayPipe']
    parent=classes[pipe['super']]
    entry=classes['AppleH7DisplayPipe']['slots'][len(parent['slots'])]
    counters=('d10083ff a9017bfd 910043fd 5280000a/ffe0001f 8b0a0008 79400009/ffc003ff '
              '5280000b/ffe0001f 8b0b000c 7100005f 9a8b114b 9a8c110a 786b680b 36000061 '
              '5280002c 14000003 3400020b 529fffec 0b0c016b 7900014b 79400108 6b08013f '
              '540002c0 7100011f 52800188 1a881501 f9400008 f9400103/ffc003ff d2800002 '
              'a9417bfd 910083ff d61f0060')
    if not match_instructions([(entry,image.read(entry,124))],counters):
        raise ValueError('display ABI: Legacy notification counter dispatch changed')
    primary=image.word(entry+12)>>5 & 65535
    secondary=image.word(entry+24)>>5 & 65535
    if (primary!=(image.word(entry+20)>>10 & 4095)*2 or secondary!=primary+2
        or not parent['instance_size']<=primary<secondary+2<=pipe['instance_size']):
        raise ValueError('display ABI: Legacy subscription counters disagree')
    slot=image.word(entry+104)>>10 & 4095
    signal=pipe['slots'][slot]
    wrapper=('d100c3ff a9027bfd 910083fd f81f83a0 b81f43a1 f90007e2 f85f83a0 b85f43a1 '
             'f94007e2 d2800008 aa0803e3 94000000/fc000000 a9427bfd 9100c3ff d65f03c0')
    direct_reload = image.darwin_version.startswith(('Darwin Kernel Version 21.', 'Darwin Kernel Version 22.', 'Darwin Kernel Version 23.'))
    call = signal + 44
    if direct_reload:
        wrapper=('d100c3ff a9027bfd 910083fd f81f83a0 b81f43a1 f90007e2 f85f83a0 b85f43a1 '
                 'f94007e2 d2800003 94000000/fc000000 a9427bfd 9100c3ff d65f03c0')
        call = signal + 40
    if signal!=parent['slots'][slot] or not match_instructions([(signal,image.read(signal,60))],wrapper):
        raise ValueError('display ABI: Legacy signal wrapper changed')
    body=resolve(image,branch_target(call,image.word(call)))
    # The first copy and packet clearing call use the same size. The
    # clear may be bzero or memset, with the length in x1 or x2.
    words = struct.unpack('<192I',image.read(body,768))
    calls = [j for j,w in enumerate(words) if w >> 26 == 0x25]
    copy = calls[0]
    size, = (w >> 5 & 65535 for w in words[:copy] if w & 0xffe0001f == 0xd2800002)
    if image.darwin_version.startswith('Darwin Kernel Version 23.'):
        # The checked bzero stores the packet length twice, compares the
        # reloaded bounds, then passes the second spill as x1.
        zero, = (j for j in calls if words[j-13:j-8] == (
            0xd2800008 | size << 5, 0xf81e03a8, 0xf81d83a8, 0xf85e03a8, 0xf85d83a9)
            and words[j-2:j] == (0xf85e83a0, 0xf85d83a1))
    else:
        zero = next(j for j in calls[1:] if any(w & 0xffffffe0 == 0xd2800000 | size << 5
                                               for w in words[j-3:j]))
    ready_load = next(j for j,w in enumerate(words) if w & 0xffc00000 == 0x39400000)
    ready = words[ready_load] >> 10 & 4095
    if words[ready_load-1] & 0xffe0fc00 == 0x8b000000:
        ready += words[ready_load-2] >> 5 & 65535
    virtual = [j for j,w in enumerate(words) if w & 0xfffffc1f == 0xd63f0000]
    def dispatch(j):
        register = words[j] >> 5 & 31
        return next(w >> 10 & 4095 for w in reversed(words[:j]) if w & 0xffc0001f == 0xf9400000 | register)
    submit_call = next(j for j in virtual if j>zero)
    reserve, submit = dispatch(virtual[0]), dispatch(submit_call)
    event, sequence = [(w >> 10 & 4095)*4 for w in words[zero:submit_call] if w & 0xffc00000 == 0xb9000000]
    if max(event,sequence)+4>size or not classes['IOService']['instance_size']<=ready<parent['instance_size']:
        raise ValueError('display ABI: Legacy notification packet fields disagree')
    return {'entry':hex(entry),'primary_counter':primary,'secondary_counter':secondary,'counter_bytes':2,
            'parent_size':parent['instance_size'],'signal_slot':slot,'signal_entry':hex(signal),'signal_body':hex(body),
            'ready_field':ready,'reserve_entry':hex(parent['slots'][reserve]),'submit_entry':hex(parent['slots'][submit]),
            'packet_bytes':size,'event_field':event,'sequence_field':sequence,'enabled_event':12,'disabled_event':13,
            'copy_entry':hex(branch_target(body+4*copy,words[copy])),
            'zero_entry':hex(branch_target(body+4*zero,words[zero])),'h7_hardware_imported':False}


def emit_notification_header(contract: dict,directory: Path) -> None:
    header='''/* Subscription state in the selected common display parent. */
#pragma once
#include <stdint.h>
namespace N51DisplayABI {
'''
    if 'parent_size' in contract:
        base=contract['parent_size']
        header+=f'constexpr unsigned Notification_primary_counter={base}+{contract["primary_counter"]-base};\n'
        header+='constexpr unsigned Notification_secondary_counter=Notification_primary_counter+sizeof(uint16_t);\n'
    else:
        for key in ('primary_counter','secondary_counter'):
            header+=f'constexpr unsigned Notification_{key}={contract[key]};\n'
    header+='''inline uint16_t frameNotificationCount(const void *owner,bool primary) {
    uint16_t value;__builtin_memcpy(&value,static_cast<const uint8_t *>(owner)
        +(primary ? Notification_primary_counter : Notification_secondary_counter),2);return value;
}
inline void setFrameNotificationCount(void *owner,bool primary,uint16_t value) {
    __builtin_memcpy(static_cast<uint8_t *>(owner)
        +(primary ? Notification_primary_counter : Notification_secondary_counter),&value,2);
}
}
'''
    (directory/'NativeFramebufferNotifications.h').write_text(header)


def register_power_contract(image: ProviderImage,classes: dict) -> dict:
    """The shared gated IOMFB platform notification, not an H7 register path."""
    if classes['AppleDisplayPipe']['super']=='IOMobileFramebufferLegacy':
        return legacy_register_power(image,classes)
    entry=classes['AppleDisplayPipe']['slots'][287]
    if entry!=classes['IOMobileFramebuffer']['slots'][287]:
        raise ValueError('display ABI: register power no longer belongs to IOMobileFramebuffer')
    w=struct.unpack('<7I',image.read(entry,28))
    if (w[:2]!=(0xa9bf7bfd,0x910003fd) or w[2]&0xffc003ff!=0xf9400002
        or w[3]&0xfc000000!=0x94000000 or w[4:]!=(0x52800000,0xa8c17bfd,0xd65f03c0)):
        raise ValueError('display ABI: generic register power wrapper changed')
    provider=((w[2]>>10)&4095)*8;body=resolve(image,branch_target(entry+12,w[3]))
    b=struct.unpack('<28I',image.read(body,112))
    expected=[0xa9bf7bfd,0x910003fd,0xb40002e2,0x34000161,None,0x34000288,None,None,
        0xf9400048,0xf941d508,0xaa0203e0,0x52800022,0x52800023,0x14000008,None,None,
        0xf9400048,0xf941d508,0xaa0203e0,0x52800002,0xd2800003,0xd2800004,0xd2800005,
        0xd2800006,0xd63f0100,0x52800000,0xa8c17bfd,0xd65f03c0]
    saved=b[3]==0xaa0203e8
    if saved:
        b=struct.unpack('<29I',canonical_moves(image.read(body,116)))
        expected=[0xa9bf7bfd,0x910003fd,0xb4000302,0xaa0203e8,0x34000161,None,0x34000289,None,None,
            0xf9400109,0xf941d529,0x52800022,0xaa0803e0,0x52800023,0x14000008,None,None,
            0xf9400109,0xf941d529,0x52800002,0xaa0803e0,0xd2800003,0xd2800004,0xd2800005,
            0xd2800006,0xd63f0120,0x52800000,0xa8c17bfd,0xd65f03c0]
    if (any(value is not None and word!=value for word,value in zip(b,expected))
            or b[4+saved]&0xffc003ff!=0xb9400008+saved):
        raise ValueError('display ABI: generic register power platform forwarding changed')
    symbols=[]
    for index in (6+saved,14+saved):
        if b[index]&0x9f00001f!=0x90000008+saved or b[index+1]&0xffc003ff!=0xf9400101+(saved<<5):
            raise ValueError('display ABI: register power symbol load changed')
        symbols.append(adrp_target(body+index*4,b[index])+((b[index+1]>>10)&4095)*8)
    if symbols[0]!=symbols[1]:
        raise ValueError('display ABI: register power platform symbols disagree')
    guard=((b[4+saved]>>10)&4095)*4
    loop_entry=classes['AppleDisplayPipe']['slots'][111]
    loop_words=struct.unpack('<2I',image.read(loop_entry,8))
    if loop_words[0]&0xffc003ff!=0xf9400000 or loop_words[1]!=0xd65f03c0:
        raise ValueError('display ABI: native framebuffer workloop getter changed')
    loop=((loop_words[0]>>10)&4095)*8
    minimum=classes['IOService']['instance_size'];maximum=classes['IOMobileFramebuffer']['instance_size']
    if any(field<minimum or field+size>maximum for field,size in ((provider,8),(guard,4),(loop,8))):
        raise ValueError('display ABI: register power escapes common framebuffer')
    return {'slot':287,'entry':hex(entry),'body':hex(body),'provider_field':provider,
        'enable_guard_field':guard,'platform_symbol_field':hex(symbols[0]),'platform_slot':117,
        'workloop_field':loop,'workloop_getter':hex(loop_entry),
        'callback_error_is_discarded':True,'requires_native_swap_gate':True,'h7_hardware_imported':False}


def legacy_register_power(image,classes):
    pipe=classes['AppleDisplayPipe']
    parent=classes[pipe['super']]
    direct_reload = image.darwin_version.startswith(('Darwin Kernel Version 21.', 'Darwin Kernel Version 22.', 'Darwin Kernel Version 23.'))
    wrapper=('d10083ff a9017bfd 910043fd f90007e0 52800028 0a080028 39001fe8 f94007e9 39401fe8 '
             'f9400122/ffc003ff aa0903e0 12000101 94000000/fc000000 a9417bfd 910083ff d65f03c0')
    branch_offset = 48
    if direct_reload:
        wrapper=('d10083ff a9017bfd 910043fd f90007e0 52800028 0a080028 39001fe8 f94007e0 39401fe8 '
                 'f9400002/ffc003ff 12000101 94000000/fc000000 a9417bfd 910083ff d65f03c0')
        branch_offset = 44
    candidates=[(i,pc) for i,pc in enumerate(parent['slots']) if pc==pipe['slots'][i]
                and match_instructions([(pc,image.read(pc,64))],wrapper)]
    if len(candidates)!=1:
        raise ValueError('display ABI: Legacy register power wrapper absent or ambiguous')
    slot,entry=candidates[0]
    provider=(image.word(entry+36)>>10 & 4095)*8
    body=resolve(image,branch_target(entry+branch_offset,image.word(entry+branch_offset)))
    words = struct.unpack('<72I',image.read(body,288))
    words = words[:words.index(0xd65f03c0)]
    # The enable path compares zero against the 32-bit guard before the
    # first of two callPlatformFunction invocations. Both load the same key.
    guard, = ((w >> 10 & 4095)*4 for j,w in enumerate(words) if w & 0xffc00000 == 0xb9400000
              and words[j+1] & 0xffffffe0 == 0x52800000
              and words[j+2] & 0xffe0fc00 == 0x6b000000 and words[j+2] >> 16 & 31 == w & 31)
    cells = []
    for j,w in enumerate(words):
        if w & 0x9f000000 != 0x90000000:
            continue
        use = words[j+1]
        scale = 8 if use & 0xffc00000 == 0xf9400000 else 1
        cells.append(adrp_target(body+4*j,w) + (use >> 10 & 4095)*scale)
    platform, = {w >> 10 & 4095 for w in words if w & 0xffc00000 == 0xf9400000
                 and w >> 10 & 4095 and w & 31 == w >> 5 & 31 and w >> 5 & 31 != 31}
    if len(cells)!=2 or cells[0]!=cells[1]:
        raise ValueError('display ABI: Legacy register power platform calls differ')
    loop_entry=pipe['slots'][111]
    getter='d10043ff f90007e0 f94007e8 f9400100/ffc003ff 910043ff d65f03c0'
    if not match_instructions([(loop_entry,image.read(loop_entry,24))],getter):
        raise ValueError('display ABI: Legacy framebuffer workloop getter changed')
    loop=(image.word(loop_entry+12)>>10 & 4095)*8
    if any(field<classes['IOService']['instance_size'] or field+width>parent['instance_size']
           for field,width in ((loop,8),(provider,8),(guard,4))):
        raise ValueError('display ABI: Legacy register power state escapes its parent')
    return {'slot':slot,'entry':hex(entry),'body':hex(body),'provider_field':provider,
            'enable_guard_field':guard,'platform_symbol_field':hex(cells.pop()),'platform_slot':platform,
            'workloop_field':loop,'workloop_getter':hex(loop_entry),'wait_on_disable':True,
            'callback_error_is_discarded':True,'requires_native_swap_gate':True,'h7_hardware_imported':False}


def hardware_io_contract(image: ProviderImage,classes: dict) -> dict:
    """Recover only common-parent state; H7 MMIO/tail fields are excluded."""
    hardware=classes['AppleH7DisplayPipe'];parent=classes['AppleDisplayPipe']
    # Anchor the adjacent hardware entries at the native vblank wrapper. The
    # legacy framebuffer introduces new virtuals before this hardware group.
    vblank=vblank_wrapper_slot(image,hardware)
    framebuffer=classes[parent['super']]
    mask_getter=hardware['slots'][vblank+3]
    w=struct.unpack('<3I',image.read(mask_getter,12))
    if w[0]&0xffc003ff!=0xb9400008 or w[1:]!=(0x12000100,0xd65f03c0):
        raise ValueError('display ABI: common interrupt mask getter changed')
    mask=((w[0]>>10)&4095)*4
    wrapper=hardware['slots'][vblank];v=struct.unpack('<6I',image.read(wrapper,24))
    enable=resolve(image,branch_target(wrapper+8,v[2]));disable=resolve(image,branch_target(wrapper+20,v[5]))
    accesses=((12,0xb9400008),(32,0xb9000008)) if image.word(enable+16)==0x6a28003f else (
              (12,0xb9400009),(40,0xb9000009))
    for address,opcode in ((enable+offset,op) for offset,op in accesses):
        word=image.word(address)
        if word&0xffc003ff!=opcode or ((word>>10)&4095)*4!=mask:
            raise ValueError('display ABI: interrupt mask clients disagree')
    for address,opcode in ((disable+60,0xb9400268),(disable+68,0xb9000268)):
        word=image.word(address)
        if word&0xffc003ff!=opcode or ((word>>10)&4095)*4!=mask:
            raise ValueError('display ABI: interrupt mask clients disagree')
    clear_call=disable+56;word=image.word(clear_call)
    if word&0xfc000000!=0x94000000:
        raise ValueError('display ABI: vblank clear call changed')
    clear=resolve(image,branch_target(clear_call,word))
    clear_words=struct.unpack('<2I',image.read(clear,8))
    if clear_words[0]==0xd10043ff:
        separate='d10043ff f90007e0 f94007e8 f900011f/ffc003ff f900011f/ffc003ff 910043ff d65f03c0'
        clear_field=((image.word(clear+12)>>10)&4095)*8
        if (not match_instructions([(clear,image.read(clear,28))],separate)
            or ((image.word(clear+16)>>10)&4095)*8!=clear_field+8):
            raise ValueError('display ABI: vblank clear body changed')
    elif (clear_words[0]&0xffc07fff==0xa9007c1f and not clear_words[0]&(1<<21)
          and clear_words[1]==0xd65f03c0):
        clear_field=((clear_words[0]>>15)&127)*8
    else:
        raise ValueError('display ABI: vblank clear body changed')
    if clear_field+16>framebuffer['instance_size']:
        raise ValueError('display ABI: vblank clear escapes common framebuffer')
    revision_getter=hardware['slots'][vblank+7];load=image.word(revision_getter+12)
    end='b9000274/ffc003ff aa1403e0 a9417bfd a8c24ff4 d65f03c0'
    stores=match_instructions([(revision_getter,image.read(revision_getter,96))],end)
    if (load&0xffc003ff!=0xb9400014 or len(stores)!=1
        or load&0x003ffc00!=image.word(stores[0])&0x003ffc00):
        raise ValueError('display ABI: common chip revision cache changed')
    revision=((load>>10)&4095)*4
    forward='f9400000/ffc003ff b4000080 f9400008 f9403d02 d61f0040 d65f03c0'
    accesses=[(i,pc) for i,pc in enumerate(parent['slots']) if i>vblank
              and match_instructions([(pc,image.read(pc,24))],forward)]
    if len(accesses)!=1:
        raise ValueError('display ABI: parent register access forwarding changed')
    access_slot,access=accesses[0]
    color=((image.word(access)>>10)&4095)*8
    budget_entry=hardware['slots'][vblank+15];b=struct.unpack('<10I',image.read(budget_entry,40))
    if (b[0]&0xffc003ff!=0xf9400008 or b[2]&0xffc003ff!=0xf9400009
        or b[4]&0xffc003ff!=0xb940000a or b[8]&0xffc003ff!=0xb9000008
        or (b[1],b[3],*b[5:8],b[9])!=(0xb4000108,0xb40000c9,0x9b0a7d08,0xd37ff908,0x9ac90908,0xd65f03c0)):
        raise ValueError('display ABI: video clock budget layout changed')
    video_clock=((b[0]>>10)&4095)*8;pixel_clock=((b[2]>>10)&4095)*8
    frame_width=((b[4]>>10)&4095)*4;video_limit=((b[8]>>10)&4095)*4
    admission=hardware['slots'][vblank+12]
    # The admission test and its diagnostic both read the calculated limit.
    reads = [w for w, in struct.iter_unpack('<I',image.read(admission,288))
             if w & 0xffc00000 == 0xb9400000 and (w >> 10 & 4095)*4 == video_limit]
    if len(reads)!=2 or reads[0] & 0x3e0 != reads[1] & 0x3e0:
        raise ValueError('display ABI: video budget clients disagree')
    minimum=framebuffer['instance_size'];maximum=parent['instance_size']
    if any(field<minimum or field+size>maximum for field,size in
        ((mask,4),(revision,4),(color,8),(video_clock,8),(pixel_clock,8),(video_limit,4))):
        raise ValueError('display ABI: hardware IO state escapes common parent')
    ranges=sorted((field,field+size) for field,size in
        ((mask,4),(revision,4),(color,8),(video_clock,8),(pixel_clock,8),(video_limit,4)))
    if any(a[1]>b[0] for a,b in zip(ranges,ranges[1:])):
        raise ValueError('display ABI: common hardware IO fields overlap')
    if frame_width<classes['IOService']['instance_size'] or frame_width+4>minimum:
        raise ValueError('display ABI: video frame width escapes common framebuffer')
    return {'interrupt_mask_field':mask,'revision_field':revision,'color_field':color,
        'video_clock_field':video_clock,'pixel_clock_field':pixel_clock,
        'video_limit_field':video_limit,'frame_width_field':frame_width,'video_budget_entry':hex(budget_entry),
        'mask_getter':hex(mask_getter),'revision_getter':hex(revision_getter),
        'mask_enable_helper':hex(enable),'mask_disable_helper':hex(disable),
        'vblank_clear_entry':hex(clear),'vblank_clear_field':clear_field,'vblank_clear_bytes':16,
        'register_access_entry':hex(access),'register_access_slot':access_slot,'color_access_slot':15,
        'minimum_bytes':max(mask+4,revision+4,color+8),'h7_mmio_or_tail_imported':False}


def emit_framebuffer_io_header(contract: dict,directory: Path) -> None:
    header='''/* Selected iOS 13 common framebuffer state; no H7 MMIO fields. */
#pragma once
#include <stdint.h>
namespace N51DisplayABI {
'''
    for key in ('interrupt_mask_field','revision_field','vblank_clear_field','video_clock_field',
                'pixel_clock_field','video_limit_field','frame_width_field'):
        header+=f'constexpr unsigned IO_{key}={contract[key]};\n'
    for name,key,kind in (('VideoClock','video_clock','uint64_t'),('PixelClock','pixel_clock','uint64_t'),
                          ('VideoLimit','video_limit','uint32_t'),('FrameWidth','frame_width','uint32_t')):
        header+=f'''inline {kind} framebuffer{name}(const void *owner) {{
    {kind} value;__builtin_memcpy(&value,static_cast<const uint8_t *>(owner)+IO_{key}_field,sizeof(value));return value;
}}
'''
    header+='''inline void setFramebufferVideoLimit(void *owner,uint32_t value) {
    __builtin_memcpy(static_cast<uint8_t *>(owner)+IO_video_limit_field,&value,4);
}
'''
    header+='''inline uint32_t framebufferInterruptMask(const void *owner) {
    uint32_t value;__builtin_memcpy(&value,static_cast<const uint8_t *>(owner)+IO_interrupt_mask_field,4);return value;
}
inline uint32_t framebufferRevision(const void *owner) {
    uint32_t value;__builtin_memcpy(&value,static_cast<const uint8_t *>(owner)+IO_revision_field,4);return value;
}
inline void setFramebufferInterruptMask(void *owner,uint32_t value) {
    __builtin_memcpy(static_cast<uint8_t *>(owner)+IO_interrupt_mask_field,&value,4);
}
inline void clearFramebufferVblankState(void *owner) {
    __builtin_memset(static_cast<uint8_t *>(owner)+IO_vblank_clear_field,0,16);
}
inline void setFramebufferRevision(void *owner,uint32_t value) {
    __builtin_memcpy(static_cast<uint8_t *>(owner)+IO_revision_field,&value,4);
}
}
'''
    (directory/'NativeFramebufferIO.h').write_text(header)


def completion_contract(image: ProviderImage,classes: dict) -> dict:
    """Recover the real successful completion entry and its ownership boundary."""
    if classes['AppleDisplayPipe']['super']=='IOMobileFramebufferLegacy':
        return legacy_completion(image,classes)
    entry=classes['AppleDisplayPipe']['slots'][249]
    w=struct.unpack('<2I',image.read(entry,8))
    if (entry!=classes['IOMobileFramebuffer']['slots'][249] or canonical_mov(w[0])!=0x52800021
        or w[1]&0xfc000000!=0x14000000):
        raise ValueError('display ABI: successful native swap completion wrapper changed')
    body=resolve(image,branch_target(entry+4,w[1]))
    code=image.read(body,2048)
    def unique(pattern: list[tuple[int,int]],label: str) -> tuple[int,list[int]]:
        found=[]
        for offset in range(0,len(code)-4*len(pattern)+1,4):
            words=struct.unpack_from('<'+'I'*len(pattern),code,offset)
            if all(actual&mask==expected for actual,(expected,mask) in zip(words,pattern)):
                found.append((body+offset,words))
        if len(found)!=1:
            raise ValueError(f'display ABI: native completion {label} absent or ambiguous')
        return found[0]
    # Pending swap -> frame identifier -> native CRC/frame-info callback.
    notification,n=unique([(0xf9400268,0xffc003ff),(0xb4000008,0xff00001f),
        (0xb9400101,0xffc003ff),(0xf9400268,0xffffffff),(0xf9400108,0xffc003ff),
        (0xaa1303e0,0xffffffff),(0xd63f0100,0xffffffff)],'pending notification')
    # true selects the actual surface/geometry ownership transfer helper.
    copy_address,c=unique([(0x36000014,0xfff8001f),(0xaa1303e0,0xffffffff),
        (0x94000000,0xfc000000),(0xf9400261,0xffc003ff),(0xb9400028,0xffc003ff),
        (0x36f80008,0xfff8001f),(0xb9400028,0xffc003ff),(0xb9000268,0xffc003ff)],
        'surface transfer')
    # Release the pending native request once, clear it, then wake the gate.
    release,r=unique([(0xf9400008,0xffffffff),(0xf9400108,0xffc003ff),(0xd63f0100,0xffffffff),
        (0xf900027f,0xffc003ff),(0xf9400260,0xffc003ff),(0x91000261,0xffc003ff),
        (0xf9400008,0xffffffff),(0xf9400108,0xffc003ff),(0x52800002,0xffffffff),
        (0xd63f0100,0xffffffff),(0xb900027f,0xffc003ff)],'request release and gate wake')
    pending=((n[0]>>10)&4095)*8
    if pending!=((c[3]>>10)&4095)*8 or pending!=((r[3]>>10)&4095)*8:
        raise ValueError('display ABI: completion pending ownership fields disagree')
    contract={'entry_slot':249,'entry':hex(entry),'body':hex(body),
            'surface_transfer':hex(resolve(image,branch_target(copy_address+8,c[2]))),
            'pending_field':pending,'request_frame_field':((n[2]>>10)&4095)*4,
            'request_changed_field':((c[4]>>10)&4095)*4,
            'request_background_field':((c[6]>>10)&4095)*4,
            'background_field':((c[7]>>10)&4095)*4,
            'frame_info_slot':((n[4]>>10)&4095),'request_release_slot':((r[1]>>10)&4095),
            'command_gate_field':((r[4]>>10)&4095)*8,
            'waiting_queue_field':(r[5]>>10)&4095,'gate_wakeup_slot':((r[7]>>10)&4095),
            'evidence':{'notification':hex(notification),'surface_transfer':hex(copy_address),
                        'request_release':hex(release)}}
    contract['cancellation']=cancellation_contract(image,classes,contract)
    return contract


def cancellation_contract(image: ProviderImage,classes: dict,completion: dict) -> dict:
    """Recover the native TAILQ drain and its unsuccessful completion call."""
    entry=classes['IOMobileFramebuffer']['slots'][302]
    if entry!=classes['AppleDisplayPipe']['slots'][302]:
        raise ValueError('display ABI: native cancellation parent changed')
    code=canonical_moves(image.read(entry,416))
    pattern=[(0x91000274,0xffc003ff),(0xf9400288,0xffffffff),(0xb5000008,0xff00001f),
        (0xf9400269,0xffc003ff),(0xb4000009,0xff00001f),(0xf9000289,0xffffffff),
        (0xaa0903ea,0xffffffff),(0xf8400d48,0xffe00fff),(0xb4000088,0xffffffff),
        (0xf940010b,0xffc003ff),(0xeb0a017f,0xffffffff),(0x54000001,0xff00001f),
        (0xf940012a,0xffc003ff),(0xf940014b,0xffffffff),(0xeb09017f,0xffffffff),
        (0x54000001,0xff00001f),(0xb4000088,0xffffffff),(0xf900010a,0xffc003ff),
        (0xf940012a,0xffc003ff),(0x14000002,0xffffffff),(0xf900026a,0xffc003ff),
        (0xf9000148,0xffffffff),(0xf9400261,0xffc003ff),(0xaa1303e0,0xffffffff),
        (0x52800062,0xffffffff),(0x94000000,0xfc000000),(0xaa1303e0,0xffffffff),
        (0x52800001,0xffffffff),(0x94000000,0xfc000000)]
    matches=[]
    for offset in range(0,len(code)-len(pattern)*4+1,4):
        words=list(struct.unpack_from('<'+'I'*len(pattern),code,offset))
        if words[23:25] == [0x52800062, 0xaa1303e0] and words[26:28] == [0x52800001, 0xaa1303e0]:
            words[23],words[24]=words[24],words[23]
            words[26],words[27]=words[27],words[26]
        if all(word&mask==expected for word,(expected,mask) in zip(words,pattern)):
            matches.append((entry+offset,words))
    if len(matches)!=1:
        raise ValueError('display ABI: native cancellation queue drain absent or ambiguous')
    drain,w=matches[0];imm12=lambda word:(word>>10)&4095
    pending=imm12(w[0]);head=imm12(w[3])*8;tail=imm12(w[20])*8
    next_field=(w[7]>>12)&511
    previous=imm12(w[9])*8
    completion_call=drain+28*4
    if (pending!=completion['pending_field'] or pending!=imm12(w[22])*8
        or head!=completion['waiting_queue_field'] or tail!=head+8
        or next_field>=256 or previous!=next_field+8
        or any(imm12(w[index])*8!=previous for index in (12,17,18))
        or resolve(image,branch_target(completion_call,w[28]))!=int(completion['body'],16)):
        raise ValueError('display ABI: native cancellation queue fields or completion disagree')
    diagnostic=[]
    for offset in range(0,len(code)-12+1,4):
        a,b,c=struct.unpack_from('<3I',code,offset)
        if a&0xffc003ff==0xf9400260 and b&0xff00001f==0xb4000000 and c==0xb9400fe8:
            diagnostic.append(imm12(a)*8)
    if len(diagnostic)!=1 or diagnostic[0]!=tail+8:
        raise ValueError('display ABI: native cancellation diagnostic queue changed')
    return {'entry_slot':302,'entry':hex(entry),'drain':hex(drain),
        'waiting_head_field':head,'waiting_tail_field':tail,
        'request_next_field':next_field,'request_previous_field':previous,
        'diagnostic_queue_field':diagnostic[0],'completion_call':hex(completion_call),
        'completion_success_argument':False,
        'scope':'Selected common framebuffer queue cancellation; no controller hardware tail'}


def shutdown_contract(image: ProviderImage,classes: dict,framebuffer: dict,surface: dict) -> dict:
    """Cross-check native stop ownership against the other recovered clients."""
    pipe=classes['AppleDisplayPipe']['slots'][87]
    parent=classes[classes['AppleDisplayPipe']['super']]
    base=parent['slots'][87]
    word=image.word(pipe+24)
    if word&0xffe0001f!=0x52800008 or image.word(pipe+28)!=0x8b080015:
        raise ValueError('display ABI: pipe stop reporter changed')
    reporter=(word>>5)&65535
    if parent['name']=='IOMobileFramebufferLegacy':
        if image.darwin_version.startswith(('Darwin Kernel Version 21.', 'Darwin Kernel Version 22.', 'Darwin Kernel Version 23.')):
            return legacy_shutdown_21(image,classes,framebuffer,surface,pipe,base,reporter)
        return legacy_framebuffer_shutdown(image,classes,framebuffer,surface,pipe,base,reporter)
    def load(offset,mask):
        word=image.word(base+offset)
        if word&0xffc003ff!=mask:raise ValueError('display ABI: framebuffer stop field changed')
        return ((word>>10)&4095)*8
    boot=load(0x1c,0xf9400008);current=load(0x80,0xf94002e0);descriptors=load(0x98,0xf94002e0)
    loop=load(0x1b4,0xf9400280);gate=load(0x1fc,0xf9400280);provider=load(0x22c,0xf9400280)
    call=image.word(base+0x120)
    descriptor_entry=int(surface['functions']['descriptor'],16)
    descriptor_word=image.word(descriptor_entry)
    if (reporter+8!=classes['AppleDisplayPipe']['instance_size']
        or boot!=framebuffer['boot_framebuffer']['fields']['surface']
        or current!=framebuffer['current_frame']['fields']['surface']
        or loop!=framebuffer['register_power']['workloop_field']
        or gate!=framebuffer['completion']['command_gate_field']
        or provider!=framebuffer['register_power']['provider_field']
        or call&0xffc003ff!=0xf9400108 or ((call>>10)&4095)!=247
        or descriptor_word&0xffc003ff!=0xf9400000):
        raise ValueError('display ABI: native stop disagrees with shared parent/resource fields')
    return {'pipe_stop':hex(pipe),'framebuffer_stop':hex(base),'reporter_field':reporter,
        'boot_surface_field':boot,'current_surface_field':current,'current_descriptor_field':descriptors,
        'workloop_field':loop,'command_gate_field':gate,'retained_provider_field':provider,
        'boot_surface_descriptor_field':((descriptor_word>>10)&4095)*8,
        'hardware_stop_slot':247,'current_released_before_hardware_stop':True,
        'current_cleanup_requires_boot_surface_descriptor':True,
        'source_requires_physical_halt_before_native_stop':True,'private_aliases_added':0}


def legacy_shutdown_21(image, classes, framebuffer, surface, pipe, base, reporter):
    def body(pc):
        stop = pc
        while image.word(stop) != 0xd65f03c0:
            stop += 4
        return [(pc,image.read(pc,stop-pc+4))]
    def one(code, pattern):
        hits = match_instructions(code,pattern)
        if len(hits) != 1:
            raise ValueError(f'display ABI: framebuffer shutdown expected one match for {pattern}, got {len(hits)}')
        return hits[0]
    def target(pc): return resolve(image,branch_target(pc,image.word(pc)))
    def field(pc,scale=1): return (image.word(pc)>>10 & 4095)*scale
    def access(offset,word): return f'{word | offset//8<<10:08x}'

    boot = framebuffer['boot_framebuffer']['fields']['surface']
    current = framebuffer['current_frame']['fields']['surface']
    loop = framebuffer['register_power']['workloop_field']
    gate = framebuffer['completion']['command_gate_field']
    provider = framebuffer['register_power']['provider_field']
    descriptor = int(surface['functions']['descriptor'],16)
    one(body(descriptor),'f9400000/ffc003ff d65f03c0')
    code = body(base)
    check = one(code, 'f9400fe0 94000000/fc000000 36000000/fff8001f')
    ready = target(check+4)
    indexed=image.darwin_version.startswith(('Darwin Kernel Version 22.', 'Darwin Kernel Version 23.'))
    if indexed:
        # The initializer publishes the reserved surface separately from the
        # active boot surface released by stop. Generic init clears both.
        boot=field(one(body(ready),'f9400100/ffc003ff 94000000/fc000000 f1000008 1a9f07e8'),8)
        one(body(classes['IOMobileFramebufferLegacy']['slots'][21]),
            access(boot,0xf900011f)+' '+access(framebuffer['boot_framebuffer']['fields']['surface'],0xf900011f))
    condition = one(body(ready), access(boot,0xf9400100)+' 94000000/fc000000 f1000008 1a9f07e8')
    if target(condition+4) != descriptor:
        raise ValueError('display ABI: boot surface readiness getter changed')
    if indexed:
        releases=match_instructions(code,'d2800009/ffe0001f 8b090108 b85ec3a9 f8697900 f9400008 f9401508 '
                                     'd63f0100 f9400fe8 d2800009/ffe0001f 8b090109')
        def offset(pc): return image.word(pc)>>5 & 65535
        reload_delta=32
    else:
        releases=match_instructions(code,'91000108/ffc003ff b85ec3a9 f8697900 f9400008 f9401508 d63f0100 '
                                     'f9400fe8 91000100/ffc003e0')
        offset=field
        reload_delta=28
    if (len(releases)!=2 or offset(releases[0])!=current
        or any(offset(pc)!=offset(pc+reload_delta) for pc in releases)):
        raise ValueError('display ABI: current surface and descriptor teardown changed')
    clear = one(code,access(boot,0xf900011f))
    stop = one([(clear,image.read(clear,24))],'f9400fe0 f9400008 f9400108/ffc003ff d63f0100')
    slot = field(stop+8)
    for member in (loop,gate,provider):
        one(code,access(member,0xf9400100)+' f9400008 f9401508 d63f0100 f9400fe8 '+access(member,0xf900011f))
    skip_cleanup = (image.word(check+8) >> 5) & 0x3fff
    if skip_cleanup & 0x2000:
        skip_cleanup -= 0x4000
    if (reporter+8 != classes['AppleDisplayPipe']['instance_size'] or releases[-1] >= clear
        or check+8+4*skip_cleanup != stop):
        raise ValueError('display ABI: native shutdown order or hardware stop dispatch changed')
    return dict(pipe_stop=hex(pipe),framebuffer_stop=hex(base),reporter_field=reporter,hardware_stop_slot=slot,
        boot_surface_field=boot,current_surface_field=current,current_descriptor_field=offset(releases[1]),
        workloop_field=loop,command_gate_field=gate,retained_provider_field=provider,
        boot_surface_descriptor_field=field(descriptor,8),boot_surface_ready=hex(ready),
        current_released_before_hardware_stop=True,current_cleanup_requires_boot_surface_descriptor=True,
        source_requires_physical_halt_before_native_stop=True,private_aliases_added=0)


def legacy_framebuffer_shutdown(image,classes,framebuffer,surface,pipe,base,reporter):
    def check(pc,pattern):
        if not match_instructions([(pc,image.read(pc,4*len(pattern.split())))],pattern):
            raise ValueError('display ABI: Legacy framebuffer stop ownership changed')
    def callee(pc):return resolve(image,branch_target(pc,image.word(pc)))
    def field(pc,scale):return (image.word(pc)>>10 & 4095)*scale
    boot=framebuffer['boot_framebuffer']['fields']['surface']
    descriptor=int(surface['functions']['descriptor'],16)
    check(descriptor,'f9400000/ffc003ff d65f03c0')
    descriptor_field=field(descriptor,8)
    # The branch around cleanup lands on the hardware stop dispatch.
    ready=callee(base+0x48)
    check(ready+12,f'{0xf9400109 | boot//8<<10:08x} 5280000a f9000be8 b9000fea b40000e9 f9400be8 '
          f'{0xf9400109 | boot//8<<10:08x} {0xf9400129 | descriptor_field//8<<10:08x} f100013f 1a9f07ea')
    stop=branch_target(base+0x50,image.word(base+0x50))
    check(stop,'f94007e8 f9400109 f9400129/ffc003ff aa0803e0 d63f0120')
    slot=field(stop+8,1)
    cleanup=[(base,image.read(base,stop-base))]
    releases=match_instructions(cleanup,'f940156b aa0903e0 d63f0160 f94007e8 91000109/ffc003ff b85ec3aa')
    current,descriptors=(field(pc+16,1) for pc in releases)
    getters=[pc for pc in range(releases[-1],stop,4) if image.word(pc)>>26==37 and callee(pc)==descriptor]
    loop=framebuffer['register_power']['workloop_field']
    gate=framebuffer['completion']['command_gate_field']
    provider=framebuffer['register_power']['provider_field']
    for offset in (loop,gate,provider):
        release,=match_instructions([(stop,image.read(stop,640))],
                    f'{0xf9400109 | offset//8<<10:08x} f940012a f940154a aa0903e0 d63f0140')
    if (len(getters)!=3
        or current!=framebuffer['current_frame']['fields']['surface'] or reporter+8!=classes['AppleDisplayPipe']['instance_size']):
        raise ValueError('display ABI: Legacy shutdown fields disagree with initialization')
    return {'pipe_stop':hex(pipe),'framebuffer_stop':hex(base),'reporter_field':reporter,'hardware_stop_slot':slot,
            'boot_surface_field':boot,'current_surface_field':current,'current_descriptor_field':descriptors,
            'workloop_field':loop,'command_gate_field':gate,'retained_provider_field':provider,
            'boot_surface_descriptor_field':descriptor_field,'boot_surface_ready':hex(ready),
            'current_released_before_hardware_stop':True,'current_cleanup_requires_boot_surface_descriptor':True,
            'source_requires_physical_halt_before_native_stop':True,'private_aliases_added':0}


def power_contract(image: ProviderImage,classes: dict,completion: dict) -> dict:
    """Recover common framebuffer state from the selected controller's code.

    Controller-local CLCD fields are deliberately excluded: a reconstructed
    H4 controller owns those fields instead of borrowing the native H7 tail.
    """
    slot=completion['entry_slot']+3
    entry=classes['AppleMobileADBE0']['slots'][slot]
    regions,_=image.regions(image.adbe_provider)
    if not any(start<=entry<start+size for start,size in regions):
        raise ValueError('display ABI: native controller power method outside its provider')
    if classes['AppleDisplayPipe']['super']=='IOMobileFramebufferLegacy' and image.darwin_version.startswith(('Darwin Kernel Version 21.', 'Darwin Kernel Version 22.', 'Darwin Kernel Version 23.')):
        return legacy_power_contract_21(image, classes, completion, slot, entry)
    code=canonical_moves(image.read(entry,2048));evidence={}
    def unique(label: str,pattern: list[tuple[int,int]]) -> list[int]:
        matches=[]
        for offset in range(0,len(code)-4*len(pattern)+1,4):
            words=struct.unpack_from('<'+'I'*len(pattern),code,offset)
            if all(actual&mask==expected for actual,(expected,mask) in zip(words,pattern)):
                matches.append((entry+offset,words))
        if len(matches)!=1:
            raise ValueError(f'display ABI: native power {label} absent or ambiguous')
        address,words=matches[0];evidence[label]=hex(address);return words
    ignore=unique('ignore',[(0x39400008,0xffc003ff),(0x34000008,0xff00001f),
                           (0x90000000,0x9f00001f),(0x91000000,0xffc003ff)])
    changing=unique('changing',[(0xaa0003f3,0xffffffff),(0x39400008,0xffc003ff),
                               (0x35000008,0xff00001f)])
    indexed=bool(match_instructions([(entry,code)],'52800019/ffe0001f 38396a78 f9400268 f9450d08 aa1303e0 d63f0100 38396a7f'))
    load=[(0x52800008,0xffe0001f),(0xf8686a68,0xffffffff)] if indexed else [(0xf94002c8,0xffc003ff)]
    external=unique('external',[(0x39000268,0xffc003ff),(0x39400268,0xffc003ff),
                               (0x35000008,0xff00001f)]+load)
    queue_loads=[(0xf9400278 if indexed else 0xf9400279,0xffc003ff),(0xb9400269,0xffc003ff),(0xb9400268,0xffc003ff)]
    queue=unique('queue_mode_hard',queue_loads)
    soft=unique('soft',[(0xb9400269,0xffc003ff),(0x7100013f,0xffffffff),
        (0x1a9f07f4,0xffffffff),(0x7100011f,0xffffffff),(0x1a9f07e8,0xffffffff),
        (0xb9400269,0xffc003ff),(0x7100013f,0xffffffff)])
    pending=unique('pending',[(0xf9400269,0xffc003ff),(0xb4000009,0xff00001f),
        (0x52800034,0xffffffff),(0x14000000,0xfc000000)])
    if indexed:
        current=unique('controller_display',[(0xb9400276,0xffc003ff),(0xb9400277,0xffc003ff),
            (0x52800008,0xffe0001f),(0x38686a68,0xffffffff)])
        restoring=unique('restore_guard',[(0xb9000275,0xffc003ff),(0x52800038,0xffffffff),
            (0x52800021,0xffffffff),(0xaa1303e0,0xffffffff),(0x94000000,0xfc000000)])
    else:
        current=unique('controller_display',[(0xb9400277,0xffc003ff),(0xb9400278,0xffc003ff),
                                        (0x394002c8,0xffc003ff)])
        restoring=unique('restore_guard',[(0x52800008,0xffe0001f),(0x8b080279,0xffffffff),
        (0xb9000275,0xffc003ff),(0x5280003a,0xffffffff),(0xaa1303e0,0xffffffff),
        (0x52800021,0xffffffff),(0x94000000,0xfc000000)])
    guard=unique('restore_call',([(0x52800019,0xffe0001f),(0x38396a78,0xffffffff)] if indexed else
        [(0x3900033a,0xffffffff)])+[(0xf9400268,0xffffffff),(0xf9400108,0xffc003ff),
        (0xaa1303e0,0xffffffff),(0xd63f0100,0xffffffff),(0x38396a7f if indexed else 0x3900033f,0xffffffff)])
    fields={'ignore':(ignore[0]>>10)&4095,'changing':(changing[1]>>10)&4095,
            'external':(external[1]>>10)&4095,'queued':((queue[0]>>10)&4095)*8,
            'mode':((queue[1]>>10)&4095)*4,'hard':((queue[2]>>10)&4095)*4,
            'soft':((soft[0]>>10)&4095)*4,'pending':((pending[0]>>10)&4095)*8,
            'controller':((current[0]>>10)&4095)*4,'display':((current[1]>>10)&4095)*4,
            'restoring':((guard[0] if indexed else restoring[0])>>5)&65535}
    if (fields['changing']!=(external[0]>>10)&4095
        or fields['soft']!=((soft[5]>>10)&4095)*4
        or fields['pending']!=completion['pending_field']
        or fields['queued']!=completion['waiting_queue_field']
        or fields['display']!=((restoring[0 if indexed else 2]>>10)&4095)*4
        or len(set(fields.values()))!=len(fields)
        or any(offset<classes['IOService']['instance_size'] for offset in fields.values())
        or any(offset+8>classes['AppleDisplayPipe']['instance_size'] for offset in fields.values())):
        raise ValueError('display ABI: native common power fields disagree or escape the parent')
    # The hardware-restore guard is set/cleared around virtual restore slot
    # 323. Its address is constructed independently of the controller tail.
    if ((guard[2+indexed]>>10)&4095)!=vblank_wrapper_slot(image,classes['AppleH7DisplayPipe'])+14:
        raise ValueError('display ABI: hardware restore guard targets a different virtual method')
    return {'entry':hex(entry),'entry_slot':slot,'fields':fields,'evidence':evidence,
            'scope':'Common native parent fields only; no native H7/CLCD instance tail is reused'}


def legacy_power_contract_21(image, classes, completion, slot, entry):
    regions = [(entry, image.read(entry, 2048))]
    evidence = {}

    def locate(label, pattern):
        matches = match_instructions(regions, pattern)
        if len(matches) != 1:
            raise ValueError(f'display ABI: native power {label} absent or ambiguous')
        evidence[label] = hex(matches[0])
        return matches[0]

    def field(pc, scale):
        return (image.word(pc) >> 10 & 4095) * scale

    if image.darwin_version.startswith('Darwin Kernel Version 23.'):
        changing = locate('changing', '52800008/ffe0001f 8b080016 394002c8/ffc003ff 34000008/ff00001f '
                          '90000000/9f00001f 91000000/ffc003ff 94000000/fc000000 14000000/fc000000 '
                          '394002c8/ffc003ff 35000008/ff00001f')
        base = image.word(changing) >> 5 & 65535
        ignore_field = base + field(changing + 8, 1)
        changing_field = base + field(changing + 32, 1)
    else:
        ignore = locate('ignore', '52800008/ffe0001f 38686808 34000008/ff00001f 90000000/9f00001f 91000000/ffc003ff')
        changing = locate('changing', 'aa0003f3 52800008/ffe0001f 8b080016 394002c8/ffc003ff 35000008/ff00001f')
        base = image.word(changing + 4) >> 5 & 65535
        ignore_field = image.word(ignore) >> 5 & 65535
        changing_field = base + field(changing + 12, 1)
    external = locate('external', '52800028 390002c8/ffc003ff 394002c8/ffc003ff 35000008/ff00001f f94002e8/ffc003ff')
    queue = locate('queue_mode_hard', 'f940027b/ffc003ff b9400269/ffc003ff b9400268/ffc003ff 7100053f')
    pending = locate('pending', 'f9400269/ffc003ff b4000009/ff00001f 52800034 14000000/fc000000')
    # Both branches test the soft state, then reload it before the
    # controller/display transition. Clang may merge the branch exits.
    soft = locate('soft', 'b9400269/ffc003ff 7100013f 1a9f07f4')
    reload = next(pc for pc in range(soft+4,soft+32,4) if image.word(pc)==image.word(soft))
    current = locate('controller_display', 'b9400278/ffc003ff b940027a/ffc003ff 394002e8/ffc003ff 34000008/ff00001f f100037f')
    restoring = locate('restore_guard', 'b9000275/ffc003ff 5280003b aa1303e0 52800021 94000000/fc000000')
    guard = locate('restore_call', '390002db/ffc003ff f9400268 f9400108/ffc003ff aa1303e0 d63f0100 390002df/ffc003ff')
    fields = {'ignore': ignore_field, 'changing': changing_field,
              'external': base + field(external + 8, 1), 'queued': field(queue, 8),
              'mode': field(queue + 4, 4), 'hard': field(queue + 8, 4), 'soft': field(soft, 4),
              'pending': field(pending, 8), 'controller': field(current, 4), 'display': field(current + 4, 4),
              'restoring': base + field(guard, 1)}
    if (fields['changing'] != base + field(external + 4, 1) or fields['soft'] != field(reload, 4)
        or fields['display'] != field(restoring, 4) or field(guard, 1) != field(guard + 20, 1)
        or field(guard + 8, 1) != vblank_wrapper_slot(image, classes['AppleH7DisplayPipe']) + 14
        or fields['pending'] != completion['pending_field'] or fields['queued'] != completion['waiting_queue_field']
        or len(set(fields.values())) != len(fields)
        or any(not classes['IOService']['instance_size'] <= value <= classes['AppleDisplayPipe']['instance_size'] - 8
               for value in fields.values())):
        raise ValueError('display ABI: native common power fields disagree or escape the parent')
    return {'entry': hex(entry), 'entry_slot': slot, 'fields': fields, 'evidence': evidence,
            'scope': 'Common native parent fields only; no native H7/CLCD instance tail is reused'}


def emit_power_header(contract: dict,directory: Path) -> None:
    header='''/* Generated from the selected iOS 13 controller power method.
 * A non-null framebuffer owner and its native swap gate are required.
 * These common parent fields are live views, not copied state snapshots.
 */
#pragma once
#include <stdint.h>
namespace N51DisplayABI {
template<class T> class PowerField {
    uint8_t *address;
public:
    PowerField(void *owner,unsigned offset):address(static_cast<uint8_t *>(owner)+offset) {}
    operator T() const { T value;__builtin_memcpy(&value,address,sizeof(value));return value; }
    void operator=(T value) { __builtin_memcpy(address,&value,sizeof(value)); }
};
struct NativePowerFields {
'''
    fields=contract['fields']
    for name in fields:
        type='bool' if name in ('ignore','changing','external','restoring') else (
            'const void *' if name in ('queued','pending') else 'uint32_t')
        header+=f'    PowerField<{type}> {name};\n'
    header+='    explicit NativePowerFields(void *owner):\n'
    header+=',\n'.join(f'        {name}(owner,{offset})' for name,offset in fields.items())+' {}\n};\n}\n'
    directory.mkdir(parents=True,exist_ok=True)
    (directory/'NativeFramebufferPower.h').write_text(header)


def framebuffer_virtual_interface(classes,hardware_methods,called_methods):
    """Emit only the provider's typed overrides and its inherited vtable entries."""
    name='N51NativeDisplayPipe'
    pipe,service=classes['AppleDisplayPipe'],classes['IOService']
    bindings={}
    header='''/* Generated ABI facade for the selected AppleDisplayPipe.
 * This class is never registered or instantiated. Its constructor/destructor
 * and inherited functions are the real native provider implementations.
 * Inheritance-only entries are private and must not be called from source.
 * arm64 only: no arm64e/PAC or type-discriminated vtable ABI is assumed.
 */
#pragma once
#include <IOKit/IOService.h>
#include <IOKit/IOCommandGate.h>
class AppleARMFunction;
namespace N51H4 { struct GammaTable; }
class N51NativeDisplayPipe : public IOService {
    OSDeclareAbstractStructors(N51NativeDisplayPipe)
    friend class N51DisplayFrames;
private:
'''
    header+=f'    UInt8 nativeState[{pipe["instance_size"]-service["instance_size"]}];\npublic:\n'
    for slot,(declaration,suffix) in PUBLIC_OVERRIDES.items():
        if pipe['slots'][slot]==service['slots'][slot]:
            raise ValueError(f'display ABI: expected native public override {slot} missing')
        header+='    '+declaration+f' // slot {slot}\n'
        bindings[f'__ZN{"K" if slot==111 else ""}{len(name)}{name}{suffix}']=pipe['slots'][slot]
    for slot in range(len(service['slots']),len(pipe['slots'])):
        if slot in hardware_methods:
            header+='protected:\n    virtual '+hardware_methods[slot]+f' = 0; // slot {slot}\n'
        elif slot in called_methods:
            declaration,suffix=called_methods[slot]
            header+=('public:\n' if suffix=='14registerAccessEb' else 'protected:\n')+'    virtual '+declaration+f'; // slot {slot}\n'
            bindings[f'__ZN{len(name)}{name}{suffix}']=pipe['slots'][slot]
        else:
            method=f'inheritedSlot{slot}'
            header+=f'private:\n    virtual void {method}(); // inheritance only, slot {slot}\n'
            bindings[f'__ZN{len(name)}{name}{len(method)}{method}Ev']=pipe['slots'][slot]
    return header,bindings


def legacy_auxiliary_methods(image,classes,symbols,power):
    pipe=classes['AppleDisplayPipe']['slots']
    mobile=classes['AppleMobileADBE0']['slots']
    direct_reload = image.darwin_version.startswith(('Darwin Kernel Version 21.', 'Darwin Kernel Version 22.', 'Darwin Kernel Version 23.'))
    def words(pc,n):
        return struct.unpack('<'+'I'*n,image.read(pc,4*n))
    def slot(load):
        return (load>>10)&4095
    clocks=[];properties=[]
    for index,pc in enumerate(pipe):
        w=words(pc,4)
        if (w[:2]==(0xaa0103e0,0xaa0203e1) and w[2]&0xfc000000==0x14000000
            and resolve(image,branch_target(pc+8,w[2]))==symbols['_absolutetime_to_nanoseconds']):
            clocks.append(index)
        if (w[0]!=0xf9400008 or w[1]&0xffc003ff!=0xf9400103
            or w[2:]!=(0x12001c21,0xd61f0060)):
            continue
        # The setter masks the selector, then the command gate invokes the
        # controller action with that selector and the original 32-bit value.
        gate=words(pipe[slot(w[1])],13 if direct_reload else 12)
        if direct_reload:
            if (gate[0]&0xffc003ff==0xf9400008 and gate[1]==0xf9400009 and gate[2]&0xffc003ff==0xf9400129
                and gate[3:]==(0x2a0103ea,0x2a0203e3,0xf940010b,0xf9407566,0xaa0803e0,0xaa0903e1,
                               0xaa0a03e2,0xd2800004,0xd2800005,0xd61f00c0)):
                properties.append((index,slot(gate[2])))
        elif (gate[0]==0xaa0103e8 and gate[2]==0xf940000a and gate[3]&0xffc003ff==0xf9400141
            and gate[4:]==(0x2a0203e3,0xf940012a,0xf9407546,0xaa0903e0,
                           0xaa0803e2,0xd2800004,0xd2800005,0xd61f00c0)):
            properties.append((index,slot(gate[3])))
    components=[];capabilities=[]
    for index,pc in enumerate(mobile):
        w=words(pc,15)
        # The default 10-bit components are compared either lane by lane
        # against 1023 or as a vector of eight halfwords.
        if (sum(x & 0xfffffc1f == 0x710ffc1f for x in w) >= 3
                or (0x6f07a781 in w and 0x6e618c00 in w)):
            components.append(index)
        key=9 if image.darwin_version.startswith(('Darwin Kernel Version 22.', 'Darwin Kernel Version 23.')) else 10
        if (w[4]==0x52800020 and w[5]&0xfc000000==0x94000000 and w[key-1]==0xf9406508
            and resolve(image,branch_target(pc+20,w[5]))==symbols['__ZN9OSBoolean11withBooleanEb']
            and w[key]&0x9f00001f==0x90000001 and w[key+1]&0xffc003ff==0x91000021
            and image.read(adrp_target(pc+4*key,w[key])+slot(w[key+1]),19)==b'IOMFBSupportsYFlip\0'):
            capabilities.append(index)
    entry=int(power['entry'],16)
    region=[(entry,image.read(entry,0x500))]
    defer_args='37000015/fff8001f f9400268 f9400108/ffc003ff aa1303e0 d63f0100 37000000/fff8001f'
    quiesce_args=('f9400268/ffc003ff b4000008/ff00001f f9400268 f9400108/ffc003ff '
                  'aa1303e0 aa1403e1 d63f0100 b9000274/ffc003ff')
    quiesce_load,controller_store=3,7
    if direct_reload:
        defer_args='37000019/fff8001f f9400268 f9400108/ffc003ff aa1303e0 d63f0100 37000000/fff8001f'
        quiesce_args=('f9400268/ffc003ff f100011f 1a9f17e8 2a000008/ffe0fc1f 37000008/fff8001f f9400268 '
                      'f9400108/ffc003ff aa1303e0 aa1403e1 d63f0100 b9000274/ffc003ff')
        quiesce_load,controller_store=6,10
    defer=match_instructions(region,defer_args)
    quiesce=match_instructions(region,quiesce_args)
    if any(len(found)!=1 for found in (clocks,properties,components,capabilities,defer,quiesce)):
        raise ValueError('display ABI: Legacy auxiliary framebuffer method absent or ambiguous')
    q=words(quiesce[0],controller_store+1)
    if slot(q[0])*8!=power['fields']['pending'] or slot(q[controller_store])*4!=power['fields']['controller']:
        raise ValueError('display ABI: pending-frame power fields disagree')
    return {'ticks_to_nanoseconds':clocks[0],'set_display_property':properties[0][0],
            'set_runtime_property':properties[0][1],'video_components_nondefault':components[0],
            'publish_capabilities':capabilities[0],'defer_power_down':slot(words(defer[0],3)[2]),
            'quiesce_pending':slot(q[quiesce_load])}


def framebuffer_called_methods(contract,classes):
    if classes['AppleDisplayPipe']['super']!='IOMobileFramebufferLegacy':
        return CALLED_METHODS
    timing=contract['mobile_controller']['frame_timing']
    validation=contract['swap_validation']
    completion=contract['completion']
    irq=contract['interrupt_support']
    mobile=contract['mobile_controller']
    runtime=mobile['runtime']
    api=runtime['color_api_slots']
    gamma=runtime['gamma_table']
    backlight=runtime['pixel_backlight']
    slots=classes['AppleDisplayPipe']['slots']
    mobile_slots=classes['AppleMobileADBE0']['slots']
    primary=int(contract['restore_support']['primary_notification_entry'],16)
    aux=contract['auxiliary_methods']
    selected={
        183:irq['main_display_slot'],197:gamma['public_getter_slot'],198:gamma['public_setter_slot'],
        204:runtime['brightness_correction_slot'],210:irq['frame_info_slot'],211:mobile['power_operations']['notify_power_slot'],
        233:mobile_slots.index(int(runtime['color_state_apply_entry'],16)),
        234:api['control2'],235:api['control3'],236:api['brightness'],239:api['options'],240:api['bypass'],
        241:irq['clock_slot'],242:aux['ticks_to_nanoseconds'],
        243:timing['ticks_slot'],246:contract['startup']['start_hardware_slot'],247:contract['shutdown']['hardware_stop_slot'],
        248:mobile['frame_program_slot'],249:completion['entry_slot'],250:validation['slot'],
        251:validation['surface_parameters_slot'],252:contract['power']['entry_slot'],
        255:timing['slot'],256:mobile_slots.index(int(runtime['color_state_clear_entry'],16)),
        259:slots.index(primary),267:backlight['request_slot'],276:irq['interval_slot'],277:irq['frame_start_slot'],
        266:contract['video_dither']['native_slot'],278:aux['set_display_property'],
        280:contract['underrun_color']['native_slot'],281:aux['video_components_nondefault'],
        284:runtime['state_query']['slot'],286:mobile['idle_condition_slot'],287:contract['register_power']['slot'],303:contract['profile']['entry_slot'],
        296:contract['notifications']['signal_slot'],302:completion['cancellation']['entry_slot'],
        336:backlight['active_slot'],337:runtime['contrast_strength']['query_slot'],338:backlight['apply_slot'],
        335:aux['set_runtime_property'],339:backlight['vblank_slot'],349:aux['quiesce_pending'],
        352:runtime['publisher_slot'],353:aux['publish_capabilities'],358:mobile['timings_switch_slot'],
        362:aux['defer_power_down'],
        363:contract['hardware_io']['register_access_slot'],364:mobile['objects']['block_query_slot']}
    methods={slot:CALLED_METHODS[key] for key,slot in selected.items()}
    methods[selected[246]]=('bool startHardware()', '13startHardwareEv')
    return methods


def emit_framebuffer_facade(contract: dict,classes: dict,symbols: dict,directory: Path) -> dict:
    """Emit a non-instantiable ABI facade and bind the framework implementations."""
    name='N51NativeDisplayPipe'
    pipe,service=classes['AppleDisplayPipe'],classes['IOService']
    hardware_methods={int(slot):decl for slot,decl in contract.get('hardware_methods',HARDWARE_METHODS).items()}
    if sorted(hardware_methods)!=contract['abstract_slots']:
        raise ValueError('display ABI: facade hardware overrides differ from native abstract interface')
    called_methods=framebuffer_called_methods(contract,classes)
    header,bindings=framebuffer_virtual_interface(classes,hardware_methods,called_methods)
    header+='protected:\n    void invalidateMemoryCache();\n    void resetIdleDetectors();\n    SInt32 memoryCacheLayer();\n'
    for method,returns,key in [('canStopVblank','bool','schedule_entry'),
                             ('updateInterruptMemoryCache','void','cache_entry'),
                             ('recoverMissedPacket','void','recover_entry'),
                             ('updateInterruptIdleTimer','void','idle_entry')]:
        header+=f'    {returns} {method}();\n'
        bindings[f'__ZN{len(name)}{name}{len(method)}{method}Ev']=int(contract['interrupt_support'][key],16)
    # Nonvirtual common IOMFB IRQ implementations. Their vtable calls still
    # dispatch to the source controller's clock/interval overrides.
    header+='    void accountVblank(UInt32);\n    void sendVblankCompletion(UInt64,UInt64,UInt64);\n    void finishPanelPower(bool);\n    void initializeVideoLimits();\n    bool publishSizeProperties();\n    bool isDarkBoot();\n    void applyControllerTimings(bool);\n};\n'
    bindings[f'__ZN{len(name)}{name}13accountVblankEj']=int(contract['interrupt_support']['vblank_account_entry'],16)
    bindings[f'__ZN{len(name)}{name}20sendVblankCompletionEyyy']=int(contract['interrupt_support']['vblank_completion_entry'],16)
    bindings[f'__ZN{len(name)}{name}16finishPanelPowerEb']=int(contract['panel_completion']['entry'],16)
    bindings[f'__ZN{len(name)}{name}21initializeVideoLimitsEv']=int(contract['startup']['video_limits_entry'],16)
    bindings[f'__ZN{len(name)}{name}21publishSizePropertiesEv']=int(contract['startup']['size_properties_entry'],16)
    bindings[f'__ZN{len(name)}{name}10isDarkBootEv']=int(contract['mobile_controller']['dark_boot_entry'],16)
    bindings[f'__ZN{len(name)}{name}22applyControllerTimingsEb']=int(contract['mobile_controller']['timings_entry'],16)
    for method,key in [('traceActiveFrame','frame_trace_entry'),('traceCompletedSwap','swap_trace_entry')]:
        ending=header.rfind('};\n')
        header=header[:ending]+f'    void {method}();\n'+header[ending:]
        symbol=f'__ZN{len(name)}{name}{len(method)}{method}Ev'
        if key=='frame_trace_entry' and contract['interrupt_support'].get('frame_trace_preserve_x24'):
            symbol='_n51_h4_native_trace_active_frame'
        bindings[symbol]=int(contract['interrupt_support'][key],16)
    control=contract['mobile_controller']['power_operations']
    for method,args,key in [('setReplayState','UInt32','replay_entry'),
                            ('updateIdleCondition','UInt32,UInt32','update_idle_entry'),
                            ('resetIdleCondition','UInt32','reset_idle_entry'),
                            ('resetControllerIdleAccounting','','reset_accounting_entry')]:
        # Insert nonvirtual calls before the facade's closing brace. Neither
        # these declarations nor their native aliases add vtable entries.
        ending=header.rfind('};\n')
        header=header[:ending]+f'    void {method}({args});\n'+header[ending:]
        suffix='Ev' if not args else 'Ejj' if ',' in args else 'Ej'
        bindings[f'__ZN{len(name)}{name}{len(method)}{method}{suffix}']=int(control[key],16)
    for method,key in [('aap_stop','aap_stop_entry'),('dpb_stop','dpb_stop_entry'),
                       ('ioav_shutdown','ioav_shutdown_entry')]:
        bindings['_n51_controller_'+method]=int(control[key],16)
    objects=contract['mobile_controller']['objects']
    for method in ('aap_initialize','dpb_initialize','dither_initialize','ioav_create','block_access',
                   'dither_depth','dpb_pwm','dpb_gamma_enabled','dpb_set_gamma','dither_set_depth',
                   'aap_configure','aap_enable'):
        if 'source_backends' in objects and method in ('dither_initialize','dither_depth','dpb_pwm',
                                                       'dpb_gamma_enabled','dpb_set_gamma','dither_set_depth'):
            continue
        bindings['_n51_controller_'+method]=int(objects[method+'_entry'],16)
    bindings['_n51_controller_color_set_gamma']=int(contract['mobile_controller']['runtime']['color_set_gamma_entry'],16)
    bindings['_n51_controller_aap_strength']=int(contract['mobile_controller']['runtime']['contrast_strength']['aap_entry'],16)
    for method,entry in contract['mobile_controller']['runtime']['pixel_backlight']['entries'].items():
        bindings['_n51_controller_'+method]=int(entry,16)
    bindings['_n51_controller_color_get_gain']=int(contract['mobile_controller']['runtime']['color_get_gain_entry'],16)
    bindings['_n51_controller_apply_color_state']=int(contract['mobile_controller']['runtime']['color_state_apply_entry'],16)
    bindings['_n51_controller_clear_color_state']=int(contract['mobile_controller']['runtime']['color_state_clear_entry'],16)
    bindings['_n51_controller_color_update_brightness']=int(contract['mobile_controller']['runtime']['color_update_brightness_entry'],16)
    for method,entry in contract['mobile_controller']['frame_timing']['entries'].items():
        bindings['_n51_controller_'+method]=int(entry,16)
    for method,entry in contract['swap_validation']['entries'].items():
        bindings['_n51_display_'+method]=int(entry,16)
    for method in ('color_gain_present','color_set_gain'):
        bindings['_n51_controller_'+method]=int(contract['mobile_controller']['runtime'][method+'_entry'],16)
    for method,entry in contract['mobile_controller']['runtime']['gamma_table']['entries'].items():
        bindings['_n51_controller_'+method]=int(entry,16)
    bindings['_n51_controller_power_interest']=int(contract['mobile_controller']['startup']['interest_callback'],16)
    bindings['_n51_controller_set_provider']=int(contract['mobile_controller']['startup']['initial']['provider_binding_entry'],16)
    bindings[f'__ZN{len(name)}{name}16memoryCacheLayerEv']=int(contract['output']['cache_layer_entry'],16)
    for method,key in [('invalidateMemoryCache','memory_cache_entry'),('resetIdleDetectors','idle_reset_entry')]:
        bindings[f'__ZN{len(name)}{name}{len(method)}{method}Ev']=int(contract['restore_support'][key],16)
    header+=f'static_assert(sizeof(IOService)=={service["instance_size"]},"native IOService ABI");\n'
    header+=f'static_assert(sizeof({name})=={pipe["instance_size"]},"native display-pipe ABI");\n'
    header+='''namespace N51DisplayABI {
// Borrowed native request. The framebuffer owner must hold its swap gate.
inline const void *framebufferPendingSwap(const void *owner) {
    if (!owner) return nullptr;
    const void *request=nullptr;
'''
    header+=f'    __builtin_memcpy(&request,static_cast<const UInt8 *>(owner)+{contract["completion"]["pending_field"]},sizeof(request));\n'
    header+='    return request;\n}\n'
    header+='''// Borrowed gate, valid between the native framebuffer start/stop calls.
inline IOCommandGate *framebufferCommandGate(const void *owner) {
    IOCommandGate *gate;
'''
    header+=f'    __builtin_memcpy(&gate,static_cast<const UInt8 *>(owner)+{contract["completion"]["command_gate_field"]},sizeof(gate));\n'
    header+='    return gate;\n}\n}\n'
    lifecycle=contract['lifecycle']
    bindings[f'__ZN{len(name)}{name}C2EPK11OSMetaClass']=int(lifecycle['pipe_c2'],16)
    bindings[f'__ZN{len(name)}{name}D2Ev']=int(lifecycle['pipe_d2'],16)
    for key in ('gMetaClass','metaClass','superClass'):
        bindings[f'__ZN{len(name)}{name}{len(key)}{key}E']=symbols[f'__ZN16AppleDisplayPipe{len(key)}{key}E']
    bindings[f'__ZNK{len(name)}{name}12getMetaClassEv']=pipe['slots'][7]
    bindings[f'__ZTV{len(name)}{name}']=symbols['__ZTV16AppleDisplayPipe']
    directory.mkdir(parents=True,exist_ok=True)
    (directory/'NativeFramebufferBase.h').write_text(header)
    emit_framebuffer_io_header(contract['hardware_io'],directory)
    emit_notification_header(contract['notifications'],directory)
    emit_power_header(contract['power'],directory)
    emit_frame_output_header(contract['output'],directory)
    emit_interrupt_header(contract['interrupt_support'],directory)
    emit_startup_header(contract['startup'],directory)
    emit_mobile_header(contract['mobile_controller'],directory)
    emit_swap_validation_header(contract['swap_validation'],directory)
    return {'class':name,'native_class':'AppleDisplayPipe','abstract_slots':sorted(hardware_methods),
            'called_slots':sorted(called_methods),'public_overrides':sorted(PUBLIC_OVERRIDES),
            'virtual_count':len(pipe['slots']),'instance_size':pipe['instance_size'],
            'symbols':{key:hex(value) for key,value in bindings.items()},'concrete_service':False}


def display_pipe_lifecycle(image, pipe, symbols, parent):
    legacy = pipe['super'] == 'IOMobileFramebufferLegacy'
    # Legacy adds a cleared pointer after the embedded subobject and uses
    # MOV/ADD for its destructor because the subobject is beyond 4095 bytes.
    setup = ('a9bf7bfd 910003fd 94000000/fc000000 d2800008 90000009/9f00001f '
             '91000129/ffc003ff f9000009 90000009/9f00001f 91000129/ffc003ff f9000009/ffc003ff ')
    if legacy:
        setup += 'f900001f/ffc003ff '
    clear = ('52800009/ffe0001f 8b08000a f900015f/ffc003ff 91002108 eb09011f '
             '54ffff81 a8c17bfd d65f03c0')
    destroy = ('a9be4ff4 a9017bfd 910043fd aa0003f3 90000008/9f00001f '
               '91000108/ffc003ff f9000008 ')
    regions, _ = image.regions(image.adbe_provider)
    hits = match_instructions([(pc, image.read(pc, size)) for pc, size in regions], setup + clear + ' ' + destroy)
    vtable = symbols['__ZTV16AppleDisplayPipe'] + 16

    def reference(pc):
        return adrp_target(pc, image.word(pc)) + (image.word(pc+4) >> 10 & 4095)

    def callee(pc):
        return resolve(image, branch_target(pc, image.word(pc)))

    hits = [pc for pc in hits if reference(pc+16) == vtable and callee(pc+8) == resolve(image, parent[0])]
    if len(hits) != 1:
        raise ValueError('display ABI: native display-pipe constructor absent or ambiguous')
    ctor = hits[0]
    subobject = (image.word(ctor+36) >> 10 & 4095) * 8
    loop = ctor + 4 * len(setup.split())
    zero_bytes = image.word(loop) >> 5 & 65535
    zero_start = (image.word(loop+8) >> 10 & 4095) * 8
    if not zero_bytes or zero_bytes % 8 or zero_start + zero_bytes > pipe['instance_size']:
        raise ValueError('display ABI: native display-pipe constructor clear range invalid')
    dtor = loop + 4 * len(clear.split())
    offset = image.word(dtor+28)
    indirect = subobject > 4095
    argument = (offset >> 5 & 65535) if indirect else (offset >> 10 & 4095)
    call = dtor + (36 if indirect else 32)
    if reference(dtor+16) != vtable or argument != subobject or callee(call+16) != resolve(image, parent[1]):
        raise ValueError('display ABI: native display-pipe destructor changed')
    record = {'iomfb_c2': hex(parent[0]), 'iomfb_d2': hex(parent[1]), 'pipe_c2': hex(ctor),
              'pipe_d2': hex(dtor), 'subobject_offset': subobject, 'subobject_vtable': hex(reference(ctor+28)),
              'subobject_destructor': hex(callee(call)), 'zero_start': zero_start, 'zero_bytes': zero_bytes}
    if legacy:
        record['cleared_pointer_field'] = (image.word(ctor+40) >> 10 & 4095) * 8
    return record


def framebuffer_interrupts(image, classes, restore, symbols, swap):
    from project.abi.graph import BundleIndex
    pipe = classes['AppleDisplayPipe']
    if pipe['super'] != 'IOMobileFramebufferLegacy':
        return interrupt_support_contract(image, classes, restore, symbols, swap)
    parent = classes[pipe['super']]['slots']
    slots = pipe['slots']
    graph = BundleIndex(image, image.adbe_provider,
                        {'classes': classes.values(), 'symbols': symbols})
    functions = graph.functions
    # The interrupt handler publishes MemCacheState and traces both the
    # active frame and the completed request through kernel_debug.
    cache, = graph.query(strings=['MemCacheState'], min_calls=2, max_calls=2)
    handler, = graph.query(candidates=functions[cache].callers, calls=['_kernel_debug'])
    helpers = {pc for pc in functions[handler].calls if pc in functions}
    policy = functions[cache].calls[0]
    frame_start, = [pc for pc in slots if pc in functions and len(functions[pc].calls)==1
                    and functions[pc].calls[0] in functions and policy in functions[functions[pc].calls[0]].calls]
    update, = functions[frame_start].calls
    idle, = [pc for pc in helpers if functions[pc].vslots=={30,39}]
    vblank = vblank_wrapper_slot(image,classes['AppleH7DisplayPipe'])
    recover, = [pc for pc in helpers if vblank in functions[pc].vslots]
    schedule, = [pc for pc in helpers if len(functions[pc].calls)==1
                 and functions[pc].calls[0] in functions and policy in functions[functions[pc].calls[0]].calls]

    def field(pc, scale=1):
        return (image.word(pc) >> 10 & 4095)*scale

    def target(pc):
        return resolve(image,branch_target(pc,image.word(pc)))

    def instructions(pc, size):
        return range(pc,pc+size,4)

    def immediate(pc):
        return image.word(pc) >> 5 & 65535

    traces = graph.query(candidates=helpers, calls=['_kernel_debug'])
    trace, = [pc for pc in traces if any(image.word(t) & 0xfffffc00 == 0xc8dffc00
                                        for t in instructions(pc,functions[pc].size))]
    timestamp, = [t-8 for t in instructions(trace,functions[trace].size)
                  if image.word(t) & 0xfffffc00 == 0xc8dffc00]
    swap_trace, = [pc for pc in traces if functions[pc].calls.count(symbols['_kernel_debug'])==2
                   and field(pc+16,8)==swap['pending_field']]
    cell = adrp_target(swap_trace+24,image.word(swap_trace+24))+field(swap_trace+28,8)
    indirect = image.word(cache+16) & 0xffe00000 == 0x52800000
    base = immediate(cache+16) if indirect else 0
    cache_fields = [base+field(t) for t in instructions(cache,functions[cache].size)
                    if image.word(t) & 0xff800000 == 0x39000000][:5]

    # Follow the interval and three-word completion arguments from H7
    # into the family. Some completion wrappers also handle a gated path.
    begin, size = image.section('com.apple.iokit.IOMobileGraphicsFamily', b'__TEXT_EXEC', b'__text')
    calls = [(pc,target(pc)) for pc in instructions(handler,functions[handler].size)
             if image.word(pc)>>26==0x25]
    delivery = [(pc,t) for pc,t in calls if begin<=t<begin+size
                and image.word(pc-12) & 0xffc07fff in (0xa9400a61,0xa9400a81)]
    complete, = {t for _,t in delivery}
    sequence, = {(image.word(pc-12)>>15 & 127)*8 for pc,_ in delivery}
    ret = next(pc for pc in instructions(complete,160) if image.word(pc)==0xd65f03c0)
    deliver = target(max(t for t in range(complete,ret,4) if image.word(t)>>26==0x25))
    h7 = [(a,image.read(a,n)) for a,n in graph.regions]
    senders = match_instructions(h7,'f9400268 f9400108/ffc003ff aa1303e0 d63f0100 aa0003e1 aa1303e0 94000000/fc000000')
    interval,account = next((field(pc+4),target(pc+24)) for pc in senders if begin<=target(pc+24)<begin+size)
    clock_slot = next(field(pc) for pc in instructions(account,64)
                      if image.word(pc) & 0xffc00000==0xf9400000 and field(pc)>len(classes['IOService']['slots']))
    callbacks = field(schedule+24,8)
    async_entry, = [target(pc) for pc in instructions(deliver,360)
                    if image.word(pc)>>26==0x25 and image.word(pc-8)==0x528000c3]
    info, = [pc for pc in set(parent)&set(slots) if begin<=pc<begin+size
             and any(image.word(t)==0x52800063 and image.word(t+8)>>26==0x25 and target(t+8)==async_entry
                     for t in instructions(pc,300))]
    info_call = next(t for t in instructions(info,320) if image.word(t)>>26==0x25 and target(t)==async_entry)
    crc_call = next(t for t in instructions(info_call,100) if image.word(t)&0xfffffc1f==0xd63f0000)
    crc = next(field(t) for t in range(crc_call-4,info_call,-4)
               if image.word(t)&0xffc0001f==0xf9400000 | (image.word(crc_call)>>5 & 31))
    info_callbacks = next(field(t,8) for t in instructions(info,160)
                          if image.word(t)&0xffc00000==0xf9400000 and field(t,8)>swap['waiting_queue_field']
                          and image.word(t)>>5 & 31 != 31 and image.word(t-4)&0x9f000000 != 0x90000000)
    main, = [pc for pc in set(parent) if begin<=pc<begin+size and image.word(pc)&0xffc003ff==0xd10003ff
             and any(image.word(t)&0xffc00000==0x39400000 for t in instructions(pc,28))
             and 0xd65f03c0 in [image.word(t) for t in instructions(pc,92)]]
    load = next(t for t in instructions(main,28) if image.word(t)&0xffc00000==0x39400000)
    main_field = field(load) or immediate(load-8)
    body = int(swap['body'],16)
    frame, = [t for t in instructions(body,1536) if image.word(t)&0xffc00000==0xb9000000
              and image.word(t)>>5 & 31 != 31 and field(t-4,4)==swap['request_frame_field'] and field(t-8,8)==swap['pending_field']]
    if [cache_fields[j] for j in (3,0,2)]!=restore['memory_cache_fields'] or field(schedule+32,8)!=swap['waiting_queue_field']:
        raise ValueError('display ABI: Legacy IRQ parent state disagrees with its owner')
    return {'schedule_entry':hex(schedule),'schedule_auxiliary_entry':hex(functions[schedule].calls[0]),
            'recover_entry':hex(recover),'cache_entry':hex(cache),'cache_policy_entry':hex(policy),
            'cache_fields':cache_fields,'idle_entry':hex(idle),'idle_timer_field':immediate(idle+12),
            'frame_start_slot':slots.index(frame_start),'frame_start_entry':hex(frame_start),'frame_update_entry':hex(update),
            'vblank_account_entry':hex(account),'vblank_completion_entry':hex(complete),
            'vblank_delivery_entry':hex(deliver),'vblank_async_entry':hex(async_entry),'vblank_sequence_field':sequence,
            'vblank_arguments_field':sequence,'vblank_callbacks_field':callbacks,'frame_trace_entry':hex(trace),
            'vblank_timestamp_field':immediate(timestamp),'swap_trace_entry':hex(swap_trace),
            'trace_debug_flags':hex(struct.unpack('<Q',image.read(cell,8))[0]),'vblank_clock_entry':hex(slots[clock_slot]),
            'clock_domain':'mach_continuous_time','clock_slot':clock_slot,'interval_slot':interval,
            'main_display_slot':parent.index(main),'main_display_field':main_field,'frame_info_slot':parent.index(info),
            'frame_info_entry':hex(info),'frame_info_callbacks_field':info_callbacks,
            'frame_info_crc_ready_slot':crc,'frame_info_async_entry':hex(async_entry),
            'completed_frame_field':field(frame,4),'h7_hardware_imported':False,
            **({'frame_trace_preserve_x24':True} if indirect else {})}


def framebuffer_controller(image, classes, symbols, result):
    from . import mobile_controller as mobile
    power, panel = result['power'], result['panel_completion']
    restore, irq = result['restore_support'], result['interrupt_support']
    hardware = result['hardware_io']
    if classes[classes['AppleDisplayPipe']['super']]['instance_size'] <= 4095:
        return mobile_controller_contract(image, classes, symbols, power, panel, restore, irq, hardware)

    # The controller clears 40 bytes, preserving byte 32. The compiler
    # uses a pair of vector stores or STP depending on object alignment.
    entry = int(power['entry'],16)
    words = struct.unpack('<320I',image.read(entry,1280))
    words = words[:words.index(0xd65f03c0)]
    def target(pc):
        return resolve(image,branch_target(pc,image.word(pc)))
    calls = [target(entry+4*j) for j,w in enumerate(words) if w>>26==0x25]
    reset, = {pc for pc in calls if image.word(pc)&0xffe00000==0x52800000
              and 0x4f00e400 in struct.unpack('<8I',image.read(pc,32))}
    base = image.word(reset)>>5 & 65535
    if image.word(reset+4)&0xffe0fc00==0x8b000000:
        accounting = base
        preserved = base + (image.word(reset+8)>>10 & 4095)
    else:
        accounting = (image.word(reset+16)>>10 & 4095)*16
        preserved = base
    if preserved != accounting+32:
        raise ValueError('display ABI: controller idle accounting clear fields disagree')
    family,size = image.section('com.apple.iokit.IOMobileGraphicsFamily', b'__TEXT_EXEC',b'__text')
    ioav, = {pc for pc in calls if family<=pc<family+size and image.word(pc)&0xffc003ff==0xd10003ff
             and 0xd2801408 in struct.unpack('<32I',image.read(pc,128))}
    regions = [(a,image.read(a,n)) for a,n in image.regions(image.adbe_provider)[0]]
    counter = restore['idle_counter_field']
    idle, = [pc for pc in match_instructions(regions,f'8b215008 {0xb900011f | counter//4<<10:08x} 14000000/fc000000')
             if target(pc+8)==int(restore['idle_apply_entry'],16)]
    methods = [w>>10 & 4095 for j,w in enumerate(words) if w&0xffc003ff==0xf9400108
               and words[j-1]==0xf9400008 and words[j+1]==0xd63f0100]
    dpb,aap = methods[-2:]
    notify = next(words[j-4]>>10 & 4095 for j in reversed(range(len(words))) if words[j]==0xd63f0100)
    control = {'replay_entry':hex(target(int(power['evidence']['queue_mode_hard'],16)-4)),
               'update_idle_entry':irq['frame_update_entry'],'reset_idle_entry':hex(idle),
               'reset_accounting_entry':hex(reset),'idle_accounting_field':accounting,'idle_accounting_bytes':40,
               'idle_accounting_preserved_field':preserved,'ioav_shutdown_entry':hex(ioav),
               'aap_stop_entry':hex(classes[image.aap_class]['slots'][aap]),
               'dpb_stop_entry':hex(classes[image.dpb_class]['slots'][dpb]),
               'abort_swaps_slot':result['completion']['cancellation']['entry_slot'],'notify_power_slot':notify,
               'h7_hardware_or_tail_imported':False}
    startup = mobile.controller_startup_contract(image,classes,symbols)
    startup['timings_started_field'] = panel['timings_started_field']
    return {**mobile.mobile_common_state(image,classes,symbols,power,panel),'power_operations':control,
            'objects':mobile.controller_objects_contract(image,classes,symbols),
            'runtime':mobile.controller_runtime_contract(image,classes,symbols),'startup':startup,
            'frame_timing':mobile.controller_timing_contract(image,classes,hardware),
            'h7_hardware_or_tail_imported':False}


def framebuffer_contract(image: ProviderImage,classes: dict,symbols: dict,
                         iomfb_lifecycle: tuple[int,int]) -> dict:
    service,pipe=classes['IOService'],classes['AppleDisplayPipe']
    framebuffer=classes[pipe['super']]
    lifecycle=display_pipe_lifecycle(image,pipe,symbols,iomfb_lifecycle)
    chain=[service,classes['IOMobileFramebuffer']]
    legacy=framebuffer['name']=='IOMobileFramebufferLegacy'
    if legacy:
        chain.extend((classes['IOMobileFramebufferService'],framebuffer))
    chain.append(pipe)
    if (any(child['super']!=base['name'] or child['instance_size']<base['instance_size']
            or len(child['slots'])<len(base['slots']) for base,child in zip(chain,chain[1:]))
        or len(service['slots'])!=168 or (not legacy and (framebuffer['instance_size']!=3504
            or pipe['instance_size']!=37400 or len(framebuffer['slots'])!=306 or len(pipe['slots'])!=367))):
        raise ValueError('display ABI: native framebuffer inheritance/layout changed')
    hardware_methods=framebuffer_hardware_methods(image,classes,symbols)
    abstract=sorted(hardware_methods)
    vtable=symbols['__ZTV16AppleDisplayPipe']+16
    completion=completion_contract(image,classes)
    restore=restore_support_contract(image,classes)
    power=power_contract(image,classes,completion)
    result = {
        'parent_chain':[c['name'] for c in chain],
        'classes':{c['name']:{'instance_size':c['instance_size'],'virtual_count':len(c['slots'])}
                   for c in chain},
        'abstract_slots':abstract,'vtable':hex(vtable),
        'swap_validation':swap_validation_contract(image,classes,completion['entry_slot']),
        'completion':completion,'power':power,
        'panel_completion':panel_completion_contract(image,classes,completion,power,symbols),
        'hardware_io':hardware_io_contract(image,classes),
        'register_power':register_power_contract(image,classes),
        'notifications':notification_contract(image,classes),
        'restore_support':restore,
        'interrupt_support':framebuffer_interrupts(image,classes,restore,symbols,completion),
        'output':frame_output_contract(image,classes,completion,restore),
        'profile':profile_contract(image,classes,symbols),
        'lifecycle':lifecycle,
        'concrete_framebuffer_service':False,
    }
    if legacy:
        result['hardware_methods']=hardware_methods
        result['auxiliary_methods']=legacy_auxiliary_methods(image,classes,symbols,power)
    result.update(framebuffer_scalar_controls(image,classes,symbols))
    result['startup']=startup_contract(image,classes,result)
    result['mobile_controller']=framebuffer_controller(image,classes,symbols,result)
    return result


def framebuffer_scalar_controls(image,classes,symbols):
    # Native UserClient scalar controls retained from the N51 ABI. H4 needs
    # its own MMIO bodies: H7's dither is a no-op and underrun is unsupported.
    pipe=classes['AppleDisplayPipe']
    if pipe['super']=='IOMobileFramebufferLegacy':
        return legacy_scalar_controls(image,classes,symbols)
    client_regions,_=image.regions('com.apple.iokit.IOMobileGraphicsFamily')
    result={}
    for label,slot in [('video_dither',266),('underrun_color',280)]:
        wrapper=struct.pack('<6I',0xf9401048,0xb9400101,0xf9406c00,
            0xf9400008,0xf9400102|(slot<<10),0xd61f0040)
        wrappers=[]
        for start,length in client_regions:
            code=image.read(start,length)
            wrappers += [start+offset for offset in range(0,len(code)-23,4)
                if code[offset:offset+24]==wrapper]
        if len(wrappers)!=1 or image.read(pipe['slots'][slot],12)!=struct.pack('<3I',
                0x528058e0,0x72bc0000,0xd65f03c0):
            raise ValueError(f'display ABI: UserClient {label} scalar dispatch changed')
        result[label]={'native_slot':slot,'userclient_wrapper':hex(wrappers[0]),
            'argument':'UInt32','source_hardware_override_required':True}
    return result


def legacy_scalar_controls(image,classes,symbols):
    # The public scalar selectors survive the parent class split. Recover
    # their virtual targets from the two corresponding dispatch records.
    method=symbols['__ZN12IOUserClient14externalMethodEjP25IOExternalMethodArgumentsP24IOExternalMethodDispatchP8OSObjectPv']
    index=classes['IOUserClient']['slots'].index(method)
    client=classes['IOMobileFramebufferUserClient']['slots'][index]
    # Clang may hoist the table base above the selector bounds check.
    from project.abi.core import page_operand
    words = struct.unpack('<130I',image.read(client,520))
    refs = {page_operand(w, words[j+1], client+4*j) for j,w in enumerate(words[:-1])
            if w & 0x9f000000 == 0x90000000 and words[j+1] & 0xffc00000 == 0x91000000}
    base, = (ref for ref in refs if struct.unpack('<4I',image.read(ref+24*30+8,16)) == (1,0,0,0))
    direct_reload = image.darwin_version.startswith(('Darwin Kernel Version 21.', 'Darwin Kernel Version 22.', 'Darwin Kernel Version 23.'))
    wrapper=('d100c3ff a9027bfd 910083fd f81f83a0 f9000be1 f90007e2 f85f83a0 f94007e8 '
             'f9401108 f9400108 aa0803e1 94000000/fc000000 a9427bfd 9100c3ff d65f03c0')
    dispatch=('d10083ff a9017bfd 910043fd f90007e0 b90007e1 f94007e8 f9400108/ffc003ff '
              'b94007e1 f9400109 f9400129/ffc003ff aa0803e0 d63f0120 a9417bfd 910083ff d65f03c0')
    if direct_reload:
        dispatch=('d10083ff a9017bfd 910043fd f90007e0 b90007e1 f94007e8 f9400100/ffc003ff '
                  'b94007e1 f9400008 f9400108/ffc003ff d63f0100 a9417bfd 910083ff d65f03c0')
    unsupported='d10043ff f90007e0 b90007e1 528058e0 72bc0000 910043ff d65f03c0'
    result={}
    for selector,key in ((30,'video_dither'),(31,'underrun_color')):
        entry,*counts=struct.unpack('<Q4I',image.read(base+24*selector,24))
        if counts!=[1,0,0,0] or not match_instructions([(entry,image.read(entry,60))],wrapper):
            raise ValueError(f'display ABI: Legacy {key} scalar descriptor changed')
        forward=resolve(image,branch_target(entry+44,image.word(entry+44)))
        if not match_instructions([(forward,image.read(forward,60))],dispatch):
            raise ValueError(f'display ABI: Legacy {key} scalar forwarding changed')
        slot=image.word(forward+36)>>10 & 4095
        default=classes['AppleDisplayPipe']['slots'][slot]
        if not match_instructions([(default,image.read(default,28))],unsupported):
            raise ValueError(f'display ABI: Legacy {key} default changed')
        result[key]={'native_slot':slot,'userclient_wrapper':hex(entry),'argument':'UInt32',
            'client_owner_field':(image.word(forward+24)>>10 & 4095)*8,'selector':selector,
            'source_hardware_override_required':True}
    return result
