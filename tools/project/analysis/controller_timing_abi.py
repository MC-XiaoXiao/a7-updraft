"""Recover common arithmetic and idle policy used by the mobile timing query."""
import struct
from pathlib import Path

from project.analysis.native_abi import adrp_target, branch_target, canonical_moves, match_instructions
from project.analysis.pmgr_abi import resolve


def mobile_slot(image,classes,*patterns):
    slots=classes['AppleMobileADBE0']['slots']
    hits=[i for pattern in patterns for i,pc in enumerate(slots)
          if match_instructions([(pc,image.read(pc,4*len(pattern.split())))],pattern)]
    if len(hits)!=1:
        raise ValueError('display ABI: mobile timing virtual method absent or ambiguous')
    return hits[0]


def controller_timing_contract(image, classes, hardware_io):
    slot=mobile_slot(image,classes,'d10143ff a9015ff8 a90257f6 a9034ff4 a9047bfd 910103fd '
                                  'aa0103f3 aa0003f4 34000002/ff00001f 52800008/ffe0001f 8b080296',
                                  'd10103ff a90157f6 a9024ff4 a9037bfd 9100c3fd aa0103f3 aa0003f4 34000782')
    entry = classes['AppleMobileADBE0']['slots'][slot]
    temporary = image.word(entry+144)==0xf90003ff
    indexed = image.word(entry)==0xd10103ff
    count = 77 if indexed else 75 if temporary else 70
    w = struct.unpack(f'<{count}I', canonical_moves(image.read(entry,count*4)))
    expected = [0xd10143ff,0xa9015ff8,0xa90257f6,0xa9034ff4,0xa9047bfd,0x910103fd,
        0xaa0103f3,0xaa0003f4,0x34000662,None,0x8b080296,0x52800037,0xaa1403e0,
        0x52800021,None,0xaa0003f5,0x294026c8,0x0b080128,0x29412ac9,0x0b090108,
        0x0b0a0108,0x29422ac9,0x0b090149,0x29432eca,0x0b0a0129,0x0b0b0129,
        0x1b087d28,0xf90007e8,None,0x910023e0,None,0xf9000260,0x710002bf,
        0x9a9706e8,0x9b087c08,0xf9000a68,0x52994015,0x72a77355,0x9b157c01,
        0x91002262,0xf9400288,0xf943cd08,0xaa1403e0,0xd63f0100,0xf9400a68,
        0x9b157d01,0x91006262,0xf9400288,0xf943cd08,0xaa1403e0,0xd63f0100,
        0xa9027e7f,0x52800020,0xa9447bfd,0xa9434ff4,0xa94257f6,0xa9415ff8,
        0x910143ff,0xd65f03c0,None,None,None,0xaa1403e0,0xaa1303e1,0xa9447bfd,
        0xa9434ff4,0xa94257f6,0xa9415ff8,0x910143ff,0xd61f0060]
    if temporary:
        # Both conversions write to the same stack word; each result is then
        # copied to the caller's six-word timing result.
        expected[8]=0x34000702
        expected[36:52]=[0xf90003ff,0x52994015,0x72a77355,0x9b157c01,0xf9400288,None,
            0x910003e2,0xaa1403e0,0xd63f0100,0xf94003e8,0xf9000668,0xf9400a68,0x9b157d01,
            0xf9400288,None,0x910003e2,0xaa1403e0,0xd63f0100,0xf94003e8,0xa9027e7f,0xf9000e68]
    if indexed:
        # Eight indexed LDRs from consecutive timing words replace four LDPs.
        base=w[13]>>5 & 65535
        def timing_word(index,reg):
            return (0x52800000 | (base+4*index)<<5 | reg, 0xb8606a80 | reg<<16 | reg)
        restore=[0xa9437bfd,0xa9424ff4,0xa94157f6,0x910103ff]
        expected=[0xd10103ff,0xa90157f6,0xa9024ff4,0xa9037bfd,0x9100c3fd,0xaa0103f3,0xaa0003f4,
            0x34000782,0x52800036,0x52800021,0xaa1403e0,None,0xaa0003f5,
            *timing_word(0,8),*timing_word(1,9),*timing_word(2,10),0x0b080128,0x0b0a0108,
            *timing_word(3,9),0x0b090108,*timing_word(4,9),*timing_word(5,10),0x0b090149,
            *timing_word(6,10),0x0b0a0129,*timing_word(7,10),0x0b0a0129,
            *expected[26:33],0x9a9606c8,*expected[34:53],*restore,0xd65f03c0,
            None,None,None,0xaa1403e0,0xaa1303e1,*restore,0xd61f0060]
    timing, idle_call, clock, divide_call = (13,11,37,39) if indexed else (9,14,28,30)
    fallback=67 if indexed else 64 if temporary else 59
    conversion=w[50 if indexed else 41]
    second=w[57 if indexed else 50 if temporary else 48]
    if (any(value is not None and word != value for word,value in zip(w,expected))
        or conversion&0xffc003ff!=0xf9400108 or second!=conversion
        or w[timing]&0xffe0001f != 0x52800008
        or any(w[i]&0xfc000000 != 0x94000000 for i in (idle_call,divide_call))
        or w[clock]&0xffc003ff != 0xf9400281
        or ((w[clock]>>10)&4095)*8 != hardware_io['pixel_clock_field']
        or w[fallback]&0x9f00001f != 0x90000008 or w[fallback+1]&0xffc003ff != 0x91000108
        or w[fallback+2]&0xffc003ff != 0xf9400103):
        raise ValueError('display ABI: mobile frame-timing query changed')
    pipe=classes['AppleDisplayPipe']
    parent = pipe['slots'][slot]
    table = adrp_target(entry+fallback*4,w[fallback])+((w[fallback+1]>>10)&4095)
    if (parent != classes[pipe['super']]['slots'][slot]
        or struct.unpack('<Q',image.read(table+((w[fallback+2]>>10)&4095)*8,8))[0] != parent):
        raise ValueError('display ABI: frame-timing fallback changed')
    idle = resolve(image,branch_target(entry+4*idle_call,w[idle_call]))
    i = struct.unpack('<27I',canonical_moves(image.read(idle,108)))
    if image.darwin_version.startswith('Darwin Kernel Version 21.'):
        predicate=('a9be4ff4 a9017bfd 910043fd 8b215008 52800009/ffe0001f 38696908 340000a8 aa0103f3 '
                   'aa0003f4 94000000/fc000000 360000a0 52800000 a9417bfd a8c24ff4 d65f03c0 7100127f '
                   '540000a0 7100167f 540000e0 52800020 17fffff8')
        if not match_instructions([(idle,image.read(idle,84))],predicate):
            raise ValueError('display ABI: common idle-detector predicate changed')
        enabled=i[4]>>5 & 65535
    else:
        if (i[:5] != (0xa9bd57f6,0xa9014ff4,0xa9027bfd,0x910083fd,0x8b215008)
            or i[5]&0xffc003ff != 0x39400115
            or i[6:9] != (0x340000b5,0xaa0103f3,0xaa0003f4)
            or i[9]&0xfc000000 != 0x94000000
            or i[10:22] != (0x360000c0,0x52800000,0xa9427bfd,0xa9414ff4,
                0xa8c357f6,0xd65f03c0,0x7100127f,0x540000a0,0x7100167f,
                0x54000100,0x52800020,0x17fffff7)):
            raise ValueError('display ABI: common idle-detector predicate changed')
        enabled = i[5]>>10 & 4095
    if enabled+16 >= classes['AppleDisplayPipe']['instance_size']:
        raise ValueError('display ABI: frame-timing idle state escapes common parent')
    divide = resolve(image,branch_target(entry+4*divide_call,w[divide_call]))
    d = struct.unpack('<6I',image.read(divide,24))
    if (d[:2] != (0xf9400000,0x34000041) or d[2]&0xfc000000 != 0x14000000
        or d[3:] != (0x9360fc28,0x9ac80c00,0xd65f03c0)):
        raise ValueError('display ABI: common fixed-point division changed')
    refresh=refresh_contract(image,classes,idle)
    return {'slot':slot,'entry':hex(entry),'parent_entry':hex(parent),'output_bytes':48,
        **({'temporary_ticks':True,'ticks_slot':conversion>>10 & 4095} if temporary else {}),
        'timing_words':8,'native_timing_evidence_field':(w[timing]>>5)&65535,
        'source_timing_storage':'N51ControllerHardware::timing',
        'pixel_clock_field':hardware_io['pixel_clock_field'],'idle_detector_index':1,
        'idle_enabled_field':enabled+16,
        'idle_blocked_entry':hex(resolve(image,branch_target(idle+36,i[9]))),
        'refresh':refresh,
        'entries':{'idle_detector_enabled':hex(idle),'fixed_divide':hex(divide),
                   'idle_detector_active':refresh['active_entry'],
                   'refresh_mode':refresh['mode_entry'],'refresh_ratio':refresh['ratio_entry'],
                   'ioav_frequency':refresh['ioav_entry']},
        'h7_hardware_or_tail_imported':False}


def refresh_contract(image,classes,idle):
    slot=mobile_slot(image,classes,'d10143ff a90257f6 a9034ff4 a9047bfd 910103fd aa0003f3 '
                                   '3201f3e8 b9001fe8 f9400008/ffc003ff b4000008/ff00001f',
                                   'd10103ff a9024ff4 a9037bfd 9100c3fd aa0003f3 3201f3e8 b81ec3a8 '
                                   'f9400008/ffc003ff b4000008/ff00001f')
    entry=classes['AppleMobileADBE0']['slots'][slot]
    if image.word(entry+40)&0xffe0001f==0x52800008:
        return legacy_refresh_contract(image,classes,idle,slot,entry)
    w=struct.unpack('<84I',image.read(entry,336))
    targets={}
    indexed=w[0]==0xd10103ff
    calls=(13,18,33,37,76) if indexed else (14,19,34,38,72)
    override,tag,request,dispatch=(9,25,29,64) if indexed else (10,26,30,63)
    for name,index in zip(('idle','active','mode','ratio','ioav'),calls):
        if w[index]&0xfc000000!=0x94000000:
            raise ValueError('display ABI: mobile refresh helper call changed')
        targets[name]=resolve(image,branch_target(entry+4*index,w[index]))
    if (targets['idle']!=idle
        or w[override]&0xffc003ff!=0x39400268 or w[tag]&0xffc003ff!=0xb9400028
        or w[request]&0xffc003ff!=0xb9000028 or w[dispatch]!=0xf9409d08):
        raise ValueError('display ABI: mobile refresh request/backend dispatch changed')
    active=struct.unpack('<14I',image.read(targets['active'],56))
    if (active[5]&0xfc000000!=0x94000000
        or resolve(image,branch_target(targets['active']+20,active[5]))!=idle
        or active[7:11]!=(0x8b335288,0xb94dc508,0x7100011f,0x1a9f17e0)):
        raise ValueError('display ABI: active idle detector predicate changed')
    mode=struct.unpack('<12I',canonical_moves(image.read(targets['mode'],48)))
    ratio=struct.unpack('<6I',image.read(targets['ratio'],24))
    if (mode[1]&0xffc003ff!=0xb9400028 or mode[8]&0xffc003ff!=0xb9400000
        or mode[2:8]!=(0x7100051f,0x540000e0,0x7100091f,0x54000061,0x52800020,0xd65f03c0)
        or mode[9:]!=(0xd65f03c0,0x52800000,0xd65f03c0)
        or ratio[1]&0xffc003ff!=0xb9400028 or ratio[3]&0xffc003ff!=0xb9400008
        or ratio[4:]!=(0xaa0803e0,0xd65f03c0)):
        raise ValueError('display ABI: common refresh mode/ratio selection changed')
    fields={'idle_override':(w[override]>>10)&4095,
            'request_tag':((w[tag]>>10)&4095)*4,
            'request_mode':((w[request]>>10)&4095)*4,
            'request_ratio':((ratio[1]>>10)&4095)*4,
            'current_mode':((mode[8]>>10)&4095)*4,
            'current_ratio':((ratio[3]>>10)&4095)*4}
    if (fields['request_mode']!=((mode[1]>>10)&4095)*4
        or any(fields[key]>=classes['AppleDisplayPipe']['instance_size']-4
               for key in ('idle_override','current_mode','current_ratio'))):
        raise ValueError('display ABI: refresh state escapes the common parent')
    ioav=struct.unpack('<20I',canonical_moves(image.read(targets['ioav'],80)))
    if (ioav[:7]!=(0xa9be4ff4,0xa9017bfd,0x910043fd,0xaa0103f3,0xf9401414,0x52801301,0x52800022)
        or ioav[12:19]!=(0xf9407506,0xaa1403e0,0xd2800003,0xd2800004,0xd2800005,
                         0xa9417bfd,0xa8c24ff4)):
        raise ValueError('display ABI: native IOAV frequency command gate changed')
    return {'slot':slot,'entry':hex(entry),'fields':fields,'timing_slot':39,
            **{name+'_entry':hex(address) for name,address in targets.items()},
            'scope':'Common request/idle policy and IOAV command; source H6 receives timing values'}


def legacy_refresh_contract(image,classes,idle,slot,entry):
    w=struct.unpack('<89I',image.read(entry,356))
    targets={}
    for name,index in (('idle',16),('active',21),('mode',38),('ratio',42),('ioav',78)):
        if w[index]>>26!=0b100101:
            raise ValueError('display ABI: mobile refresh helper call changed')
        targets[name]=resolve(image,branch_target(entry+4*index,w[index]))
    def field(word,opcode):
        if word&0xffc003ff!=opcode:
            raise ValueError('display ABI: refresh field operand changed')
        return ((word>>10)&4095)*4
    # The same request and owner fields are read both in the helpers and by
    # the mobile caller before it updates the timing backend.
    mode,ratio,active=(targets[key] for key in ('mode','ratio','active'))
    if image.darwin_version.startswith('Darwin Kernel Version 21.'):
        request_load,ratio_reload,mode_current,ratio_current,source_reg=(36,52,116,68,0xb9400108)
    else:
        request_load,ratio_reload,mode_current,ratio_current,source_reg=(32,44,104,60,0xb9400109)
    fields={'idle_override':w[10]>>5 & 65535,
            'request_tag':field(w[28],0xb9400028),
            'request_mode':field(w[32],0xb9000028),
            'request_ratio':field(image.word(ratio+request_load),source_reg),
            'current_mode':field(w[43],0xb9400268),
            'current_ratio':field(w[46],0xb9400268)}
    if (targets['idle']!=idle or resolve(image,branch_target(active+20,image.word(active+20)))!=idle
        or w[11:13]!=(0x8b080268,0x39400108) or w[29]!=0x71000d1f or w[31]!=0x52800048
        or w[68:72]!=(0xf9400008,0xf9409d08,0x910073e5,0xd63f0100)
        or field(image.word(mode+request_load),source_reg)!=fields['request_mode']
        or field(image.word(mode+mode_current),source_reg)!=fields['current_mode']
        or field(image.word(ratio+ratio_reload),source_reg)!=fields['request_ratio']
        or field(image.word(ratio+ratio_current),source_reg)!=fields['current_ratio']):
        raise ValueError('display ABI: mobile refresh request/backend dispatch changed')
    return {'slot':slot,'entry':hex(entry),'fields':fields,'timing_slot':39,
            **{name+'_entry':hex(address) for name,address in targets.items()},
            'scope':'Common request/idle policy and IOAV command; source H6 receives timing values'}


def emit_controller_timing_header(contract, directory: Path):
    directory.joinpath('NativeControllerTiming.h').write_text('''/* Selected common policy/arithmetic; timing data is source-owned. */
#pragma once
#include <IOKit/IOService.h>
class N51NativeDisplayPipe;
'''+('#define N51_DISPLAY_TEMPORARY_TICKS 1\n' if contract.get('temporary_ticks') else '#define N51_DISPLAY_TEMPORARY_TICKS 0\n')+'''
extern "C" bool n51_controller_idle_detector_enabled(N51NativeDisplayPipe *,UInt32);
extern "C" UInt64 n51_controller_fixed_divide(const UInt64 *,UInt64);
extern "C" bool n51_controller_idle_detector_active(N51NativeDisplayPipe *,UInt32);
extern "C" UInt32 n51_controller_refresh_mode(N51NativeDisplayPipe *,const void *);
extern "C" UInt32 n51_controller_refresh_ratio(N51NativeDisplayPipe *,const void *);
namespace N51ControllerTimingABI {
template<class T> T field(const void *owner,unsigned offset) {
    T value;__builtin_memcpy(&value,static_cast<const UInt8 *>(owner)+offset,sizeof(value));return value;
}
'''+''.join('constexpr unsigned '+key+'='+str(value)+';\n'
           for key,value in contract['refresh']['fields'].items())+'''
inline bool idleOverride(const void *owner) { return field<UInt8>(owner,idle_override)!=0; }
inline UInt32 requestTag(const void *request) { return field<UInt32>(request,request_tag); }
inline UInt32 currentMode(const void *owner) { return field<UInt32>(owner,current_mode); }
inline UInt32 currentRatio(const void *owner) { return field<UInt32>(owner,current_ratio); }
inline void setRequestMode(void *request,UInt32 mode) {
    __builtin_memcpy(static_cast<UInt8 *>(request)+request_mode,&mode,sizeof(mode));
}
}
''')
