"""Common parent state needed by the source N51 mobile controller."""
import struct
from pathlib import Path

from project.analysis.native_abi import adrp_target,branch_target,canonical_call_args,canonical_moves,match_instructions
from project.analysis.pmgr_abi import resolve
from project.analysis.controller_objects_abi import controller_objects_contract,emit_controller_objects_header
from project.analysis.controller_runtime_abi import controller_runtime_contract,emit_controller_runtime_header
from project.analysis.controller_startup_abi import controller_startup_contract,emit_controller_startup_header
from project.analysis.controller_timing_abi import controller_timing_contract,emit_controller_timing_header


def mobile_common_state(image,classes,symbols,power,panel):
    slots=classes['AppleMobileADBE0']['slots']
    legacy=classes['AppleDisplayPipe']['super']=='IOMobileFramebufferLegacy'
    indirect_guard = image.darwin_version.startswith('Darwin Kernel Version 21.')
    if legacy:
        regions=[(pc,image.read(pc,n)) for pc,n in image.regions('com.apple.driver.AppleH7ADBE0')[0]]
        def method(pattern):
            hits=[pc for pc in match_instructions(regions,pattern) if pc in slots]
            if len(hits)!=1:
                raise ValueError('display ABI: mobile controller method absent or ambiguous')
            return hits[0]
        if indirect_guard:
            controller = 0xb9400008 | (power['fields']['controller']//4 << 10)
            entry=method('d10103ff a90157f6 a9024ff4 a9037bfd 9100c3fd aa0003f3 52800008/ffe0001f '
                         f'8b080014 {controller:08x} 35000068 39400288/ffc003ff 34000008/ff00001f')
        else:
            entry=method('d100c3ff a9014ff4 a9027bfd 910083fd aa0003f3 b9400008/ffc003ff '
                         '35000008/ff00001f 39400268/ffc003ff 34000008/ff00001f')
    else:
        entry=slots[248]
    if indirect_guard:
        base = image.word(entry + 24) >> 5 & 65535
        force = base + (image.word(entry + 40) >> 10 & 4095)
        idle=method(f'{0x52800008 | force<<5:08x} 38686808 7100011f 1a9f07e0 d65f03c0')
    else:
        w=struct.unpack('<9I',image.read(entry,36))
        if (w[:5]!=(0xd100c3ff,0xa9014ff4,0xa9027bfd,0x910083fd,0xaa0003f3)
            or w[5]&0xffc003ff!=0xb9400008 or ((w[5]>>10)&4095)*4!=power['fields']['controller']
            or w[6]&0xff00001f!=0x35000008 or w[7]&0xffc003ff!=0x39400268
            or w[8]&0xff00001f!=0x34000008):
            raise ValueError('display ABI: mobile frame-submission guard changed')
        force=(w[7]>>10)&4095
        idle=method(f'{0x39400008 | force<<10:08x} 7100011f 1a9f07e0 d65f03c0') if legacy else slots[286]
        idle_words=struct.unpack('<4I',image.read(idle,16))
        if (idle_words[0]&0xffc003ff!=0x39400008 or (idle_words[0]>>10)&4095!=force
            or idle_words[1:]!=(0x7100011f,0x1a9f07e0,0xd65f03c0)):
            raise ValueError('display ABI: mobile idle-condition predicate changed')
    if legacy:
        if indirect_guard:
            timings=method('a9bd57f6 a9014ff4 a9027bfd 910083fd aa0003f3 f9400000/ffc003ff b4000000/ff00001f '
                           'aa0103f4 52800008/ffe0001f 8b080275 34000001/ff00001f 394002a8 34000068')
        else:
            timings=method('a9be4ff4 a9017bfd 910043fd aa0003f3 f9400000/ffc003ff b4000000/ff00001f '
                           'aa0103f4 34000001/ff00001f 39400268/ffc003ff 34000068')
        legacy_controller_timings(image,timings,panel)
    else:
        timings=slots[358]
        controller_timings(image,timings,power,panel)
    dark,dark_field=controller_dark_boot(image,classes,symbols,legacy)
    if not classes[classes['AppleDisplayPipe']['super']]['instance_size']<=force<classes['AppleDisplayPipe']['instance_size']:
        raise ValueError('display ABI: mobile frame guard outside common parent')
    result={'force_program_field':force,'idle_condition_entry':hex(idle),
            'timings_entry':hex(timings),'output_mode_slot':28,'timings_slot':panel['timings_slot'],
            'dark_boot_field':dark_field,'dark_boot_entry':hex(dark),'sysctl_entry':hex(symbols['_kernel_sysctlbyname'])}
    if legacy:
        result.update(frame_program_slot=slots.index(entry),idle_condition_slot=slots.index(idle),timings_switch_slot=slots.index(timings))
    return result


def legacy_controller_timings(image,entry,panel):
    def load(reg,field,scale):
        return f'{reg | (field//scale)<<10:08x}'
    def slot(index):
        return f'{0xf9400108 | index<<10:08x}'
    timing=panel['timing_field']
    started=panel['timings_started_field']
    switch=slot(panel['timings_slot'])
    packet=f'{0x52800008 | started<<5:08x} 38286a74'
    pattern=(f'a9be4ff4 a9017bfd 910043fd aa0003f3 {load(0xf9400000,timing,8)} b4000520 aa0103f4 340003a1 '
             f'{load(0x39400268,panel["external_field"],1)} 34000068 {load(0xf9400268,panel["timing_settings_field"],8)} b4000468 '
             f'f9400008 {slot(28)} 52800021 d63f0100 {load(0xf9400260,timing,8)} f9400008 {switch} 52800021 d63f0100 '
             f'aa1303e0 d2800001 52800162 94000000/fc000000 {packet} {load(0xf9400268,panel["pending_field"],8)} b4000248 '
             f'f9400268 {0xf9400102 | panel["program_hardware_slot"]<<10:08x} aa1303e0 52800021 a9417bfd a8c24ff4 d61f0040 '
             f'f9400008 {switch} 52800001 d63f0100 aa1303e0 d2800001 52800182 94000000/fc000000 {packet} a9417bfd a8c24ff4 d65f03c0')
    record_calls = (0x60,0xac)
    if image.darwin_version.startswith('Darwin Kernel Version 21.'):
        base = panel['external_field']
        packet=load(0x390002b4,started-base,1)
        pattern=(f'a9bd57f6 a9014ff4 a9027bfd 910083fd aa0003f3 {load(0xf9400000,timing,8)} b4000540 '
                 f'aa0103f4 {0x52800008 | base<<5:08x} 8b080275 340003a1 394002a8 34000068 '
                 f'{load(0xf9400268,panel["timing_settings_field"],8)} b4000448 f9400008 {slot(28)} 52800021 d63f0100 '
                 f'{load(0xf9400260,timing,8)} f9400008 {switch} 52800021 d63f0100 aa1303e0 d2800001 52800162 '
                 f'94000000/fc000000 {packet} {load(0xf9400268,panel["pending_field"],8)} b4000248 f9400268 '
                 f'{0xf9400102 | panel["program_hardware_slot"]<<10:08x} aa1303e0 52800021 a9427bfd a9414ff4 '
                 f'a8c357f6 d61f0040 f9400008 {switch} 52800001 d63f0100 aa1303e0 d2800001 52800182 '
                 f'94000000/fc000000 {packet} a9427bfd a9414ff4 a8c357f6 d65f03c0')
        record_calls = (0x6c,0xb8)
    if not match_instructions([(entry,image.read(entry,4*len(pattern.split())))],pattern):
        raise ValueError('display ABI: Legacy mobile timing switch changed')
    for offset in record_calls:
        if resolve(image,branch_target(entry+offset,image.word(entry+offset)))!=int(panel['record_swap_info_entry'],16):
            raise ValueError('display ABI: Legacy mobile timing records disagree with panel completion')


def controller_timings(image,timings,power,panel):
    t=struct.unpack('<42I',canonical_call_args(image.read(timings,168)))
    expected=(0xa9be4ff4,0xa9017bfd,0x910043fd,0xaa0003f3,0xf947c800,0xb4000440,
        0xaa0103f4,0x34000141,0x3971d668,0x34000068,0xf9472a68,0xb4000388,
        0xf9400008,0xf9407108,0x52800021,0xd63f0100,0xf947ca60,0xf9400008,
        0xf940ed08,0xaa1403e1,0xd63f0100,0x7100029f,0x52800168,0x1a881502,
        0xaa1303e0,0xd2800001,None,0x52823428,0x38286a74,0x34000154,
        0xf9456a68,0xb4000108,0xf9400268,0xf944dd02,0xaa1303e0,0x52800021,
        0xa9417bfd,0xa8c24ff4,0xd61f0040,0xa9417bfd,0xa8c24ff4,0xd65f03c0)
    if (any(wanted is not None and wanted!=word for wanted,word in zip(expected,t))
        or t[26]&0xfc000000!=0x94000000
        or resolve(image,branch_target(timings+104,t[26]))!=int(panel['record_swap_info_entry'],16)
        or ((t[4]>>10)&4095)*8!=panel['timing_field']
        or ((t[10]>>10)&4095)*8!=panel['timing_settings_field']
        or (t[8]>>10)&4095!=power['fields']['external']
        or (t[27]>>5)&65535!=panel['timings_started_field']):
        raise ValueError('display ABI: mobile common timing switch changed')
def controller_dark_boot(image,classes,symbols,legacy):
    pattern=struct.pack('<6I',0xd10083ff,0xa9017bfd,0x910043fd,0xb81fc3bf,0x52800088,0xf90003e8)
    candidates=[]
    for start,size in image.regions('com.apple.driver.AppleH7ADBE0')[0]:
        data=canonical_moves(image.read(start,size));offset=data.find(pattern)
        while offset>=0:
            if offset%4==0 and offset+108<=size:
                d=struct.unpack_from('<27I',data,offset)
                if ((d[6]&0xffe0001f==0x52800008 if legacy else d[6]==0x52823288)
                    and d[7:11]==(0x38686808,0x34000068,0x52800020,0x1400000e)
                    and d[11]&0x9f00001f==0x90000000 and d[12]&0xffc003ff==0x91000000
                    and d[13:17]==(0xd10013a1,0x910003e2,0xd2800003,0xd2800004)
                    and d[17]&0xfc000000==0x94000000
                    and d[18:]==(0x7100001f,0x1a9f17e8,0xb85fc3a9,0x7100013f,0x1a9f07e9,
                                 0x0a090100,0xa9417bfd,0x910083ff,0xd65f03c0)):
                    candidates.append((start+offset,d))
            offset=data.find(pattern,offset+4)
    if len(candidates)!=1:raise ValueError('display ABI: common dark-boot helper absent or ambiguous')
    dark,d=candidates[0]
    key=adrp_target(dark+44,d[11])+((d[12]>>10)&4095)
    dark_field=(d[6]>>5)&65535
    if (image.read(key,14)!=b'kern.darkboot\0'
        or resolve(image,branch_target(dark+68,d[17]))!=symbols['_kernel_sysctlbyname']
        or not classes[classes['AppleDisplayPipe']['super']]['instance_size']<=dark_field<classes['AppleDisplayPipe']['instance_size']):
        raise ValueError('display ABI: mobile common fields or dark-boot API changed')
    return dark,dark_field


def mobile_controller_contract(image,classes,symbols,power,panel,restore,interrupt,hardware_io):
    state=mobile_common_state(image,classes,symbols,power,panel)
    control=controller_power_contract(image,classes,symbols,power,restore,interrupt)
    startup=controller_startup_contract(image,classes,symbols)
    startup['timings_started_field']=panel['timings_started_field']
    return {**state,'power_operations':control,
            'objects':controller_objects_contract(image,classes,symbols),
            'runtime':controller_runtime_contract(image,classes,symbols),
            'startup':startup,
            'frame_timing':controller_timing_contract(image,classes,hardware_io),
            'h7_hardware_or_tail_imported':False}


def controller_power_contract(image,classes,symbols,power,restore,interrupt):
    entry=int(power['entry'],16)
    parent=classes[classes['AppleDisplayPipe']['super']]
    legacy=parent['name']=='IOMobileFramebufferLegacy'
    direct_reload = image.darwin_version.startswith('Darwin Kernel Version 21.')
    def target(offset):
        word=image.word(entry+offset)
        if word&0xfc000000!=0x94000000:
            raise ValueError('display ABI: controller power common call changed')
        return resolve(image,branch_target(entry+offset,word))
    replay_call = int(power['evidence']['queue_mode_hard'], 16) - entry - 4
    indexed = image.word(int(power['evidence']['external'], 16) + 16) == 0xf8686a68
    replay=target(replay_call)
    # The selected mobile caller requests replay state zero before looking
    # at hard/soft power; this is the common AppleDisplayPipe state machine.
    if struct.unpack('<2I',canonical_call_args(image.read(entry+replay_call-8,8)))!=(0xaa1303e0,0x52800001):
        raise ValueError('display ABI: controller replay arguments changed')
    shutdown_offset = 24 if direct_reload else 16 if indexed else 0
    reset=target(884 + shutdown_offset)
    if direct_reload:
        pattern=('52800008/ffe0001f 38686809 f900001f/ffc003ff 4f00e400 3d800000/ffc003ff '
                 '3d800000/ffc003ff 38286809 d65f03c0')
        accounting=(image.word(reset+16)>>10 & 4095)*16
        preserved=image.word(reset)>>5 & 65535
        if ((image.word(reset+8)>>10 & 4095)*8!=accounting+32
            or (image.word(reset+20)>>10 & 4095)*16!=accounting+16 or preserved!=accounting+32):
            raise ValueError('display ABI: controller idle accounting clear fields disagree')
        zero=None
    elif legacy:
        pattern=('a9bd57f6 a9014ff4 a9027bfd 910083fd aa0003f3 52800008/ffe0001f 8b080000 '
                 '52800014/ffe0001f 38746a75 52800501 94000000/fc000000 38346a75 a9427bfd a9414ff4 a8c357f6 d65f03c0')
        accounting=(image.word(reset+20)>>5)&65535
        preserved=(image.word(reset+28)>>5)&65535
        zero=reset+40
    else:
        pattern=('a9be4ff4 a9017bfd 910043fd aa0003f3 913e8000 397f0274 52800501 '
                 '94000000/fc000000 393f0274 a9417bfd a8c24ff4 d65f03c0')
        accounting,preserved,zero=4000,4032,reset+28
    if (not match_instructions([(reset,image.read(reset,len(pattern.split())*4))],pattern)
        or not accounting<=preserved<accounting+40
        or (zero is not None and resolve(image,branch_target(zero,image.word(zero)))!=symbols['_bzero'])):
        raise ValueError('display ABI: controller idle accounting reset changed')
    counter=restore['idle_counter_field']
    prefix=struct.pack('<2I',0x8b215008,0xb900011f|((counter//4)<<10))
    counters=[]
    for start,size in image.regions('com.apple.driver.AppleH7ADBE0')[0]:
        data=image.read(start,size);offset=data.find(prefix)
        while offset>=0:
            if offset%4==0 and offset+12<=size:
                branch=image.word(start+offset+8)
                if (branch&0xfc000000==0x14000000
                    and resolve(image,branch_target(start+offset+8,branch))==int(restore['idle_apply_entry'],16)):
                    counters.append(start+offset)
            offset=data.find(prefix,offset+4)
    if len(counters)!=1 or (not legacy and counter!=3520):
        raise ValueError('display ABI: controller single idle counter reset absent or ambiguous')
    ioav=target(732 + shutdown_offset)
    if legacy:
        # The compiler resolves the virtual member pointer inline for a populated slot.
        # For an empty slot it calls the same member-pointer resolver as the other IOAV actions.
        pattern=('d10143ff a9047bfd 910103fd f81f83a0 f85f83a8 f9401509 f940010a f940514a '
                 'f90013e8 f9000fe9 f9000bea b400008a f9400be8 f90007e8 1400000a d2801408 '
                 'f81e83a8 d2800028 f81f03a8 f85e83a1 f85f03a2 f94013e0 94000000/fc000000 f90007e0 '
                 'f94007e8 f9400fe9 f940012a f940754a aa0903e0 aa0803e1 d2800008 aa0803e2 '
                 'aa0803e3 aa0803e4 aa0803e5 d63f0140 a9447bfd 910143ff d65f03c0')
        callback_offsets = (0x2b0,0x460)
        if direct_reload:
            pattern=('d10143ff a9047bfd 910103fd f81f83a0 f85f83a8 f9000be8 f9401509 f9000fe9 '
                     'f9400108 f9405108 f90013e8 b40000a8 14000001 f94013e0 f90007e0 1400000b '
                     'f9400be0 d2801408 f81e83a8 d2800028 f81f03a8 f85e83a1 f85f03a2 94000000/fc000000 '
                     'f90007e0 14000001 f9400fe0 f94007e1 f9400008 f9407508 d2800005 aa0503e2 aa0503e3 '
                     'aa0503e4 d63f0100 a9447bfd 910143ff d65f03c0')
            callback_offsets = (0x2c8,0x47c)
        abort,notify=(image.word(entry+i+4)>>10 & 4095 for i in callback_offsets)
        for offset,tail in zip(callback_offsets, ('aa1303e0 d63f0100','aa1303e0 aa1403e1 aa1503e2 d63f0100')):
            call='f9400268 f9400108/ffc003ff '+tail
            if not match_instructions([(entry+offset,image.read(entry+offset,4*len(call.split())))],call):
                raise ValueError('display ABI: Legacy controller power callbacks changed')
    else:
        pattern=('a9be4ff4 a9017bfd 910043fd f9401413 52801401 52800022 d2800003 94000000/fc000000 '
                 'aa0003e1 f9400268 f9407506 aa1303e0 d2800002 d2800003 d2800004 d2800005 a9417bfd a8c24ff4 d61f00c0')
        abort,notify=302,211
    if not match_instructions([(ioav,canonical_moves(image.read(ioav,len(pattern.split())*4)))],pattern):
        raise ValueError('display ABI: common IOAV shutdown gate changed')
    aap=classes['AAPDriverPreH8'];dpb=classes['DPBDriverV1']
    if (aap['super']!='AAPDriver_Impl' or aap['slots'][27]!=classes['AAPDriver_Impl']['slots'][27]
        or dpb['super']!='DPBDriver_Impl' or dpb['slots'][28]!=classes['DPBDriver_Impl']['slots'][28]
        or any(i>=len(parent['slots']) or classes['AppleDisplayPipe']['slots'][i]!=parent['slots'][i] for i in (abort,notify))):
        raise ValueError('display ABI: A7 controller common shutdown interfaces changed')
    return {'replay_entry':hex(replay),'update_idle_entry':interrupt['frame_update_entry'],
            'reset_idle_entry':hex(counters[0]),'reset_accounting_entry':hex(reset),
            'aap_stop_entry':hex(aap['slots'][27]),'dpb_stop_entry':hex(dpb['slots'][28]),
            'ioav_shutdown_entry':hex(ioav),'abort_swaps_slot':abort,'notify_power_slot':notify,
            'idle_accounting_field':accounting,'idle_accounting_bytes':40,'idle_accounting_preserved_field':preserved,
            'h7_hardware_or_tail_imported':False}


def emit_mobile_header(contract,directory: Path):
    emit_controller_timing_header(contract['frame_timing'],directory)
    emit_controller_objects_header(contract['objects'],directory)
    emit_controller_runtime_header(contract['runtime'],directory)
    emit_controller_startup_header(contract['startup'],directory)
    directory.joinpath('NativeMobileController.h').write_text('''/* Selected common mobile-controller state; no H7 tail fields. */
#pragma once
#include <stdint.h>
namespace N51DisplayABI {
inline bool forceFrameProgram(const void *owner) {
    uint8_t value;__builtin_memcpy(&value,static_cast<const uint8_t *>(owner)+'''
        +str(contract['force_program_field'])+''',1);return value!=0;
}
}
''')
    directory.joinpath('NativeControllerPower.h').write_text('''/* Selected generic A7 backends and IOMFB power interfaces. */
#pragma once
#include <IOKit/IOService.h>
extern "C" IOReturn n51_controller_aap_stop(OSObject *);
extern "C" IOReturn n51_controller_dpb_stop(OSObject *);
extern "C" IOReturn n51_controller_ioav_shutdown(OSObject *);
''')
