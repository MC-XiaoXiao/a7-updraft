"""Common power registration used by the source mobile-controller startup."""
import struct
from pathlib import Path

from project.analysis.native_abi import canonical_moves, adrp_target,branch_target,match_instructions
from project.analysis.pmgr_abi import resolve


def controller_startup_contract(image,classes,symbols):
    candidates=[]
    prefix=struct.pack('<2I',0xaa1303e1,0xd2800002)
    for start,size in image.regions('com.apple.driver.AppleH7ADBE0')[0]:
        data=image.read(start,size);at=data.find(prefix)
        while at>=0:
            if at>=8 and at%4==0 and at+96<=size:
                a=start+at-8;w=struct.unpack('<26I',canonical_moves(image.read(a,104)))
                if (w[0]&0x9f00001f==0x90000000 and w[1]&0xffc003ff==0xf9400000
                    and w[4]&0xfc000000==0x94000000
                    and resolve(image,branch_target(a+16,w[4]))==symbols['_registerPrioritySleepWakeInterest']
                    and w[5]&0xffc003ff==0xf9000260 and w[7]==0x52800028
                    and w[8]&0xffc003ff==0x39000268
                    and w[9:20]==(0xf9400268,0xf9424108,0xaa1303e0,0xd63f0100,
                        0xf9400288,0xf9424908,0xaa1403e0,0xaa1303e1,0xd63f0100,
                        0xf9400268,0xf9424d08)
                    and w[20]&0x9f00001f==0x90000002 and w[21]&0xffc003ff==0x91000042
                    and w[22:]==(0xaa1303e0,0xaa1303e1,0x52800043,0xd63f0100)):
                    callback_cell=adrp_target(a,w[0])+((w[1]>>10)&4095)*8
                    callback=struct.unpack('<Q',image.read(callback_cell,8))[0]
                    table=adrp_target(a+80,w[20])+((w[21]>>10)&4095)
                    candidates.append((a,w,callback,table))
            at=data.find(prefix,at+4)
    if len(candidates)!=1:raise ValueError('display ABI: controller power registration is absent or ambiguous')
    entry,w,callback,table=candidates[0]
    notifier=((w[5]>>10)&4095)*8;ready=(w[8]>>10)&4095
    parent=classes[classes['AppleDisplayPipe']['super']]
    legacy=parent['name']=='IOMobileFramebufferLegacy'
    typed = image.darwin_version.startswith('Darwin Kernel Version 21.')
    if typed:
        pattern=f'f94007e8 {0x39400108 | ready<<10:08x} 370000c8 14000001'
        reads_ready=bool(match_instructions([(callback+0x5c,image.read(callback+0x5c,16))],pattern))
    elif legacy:
        pattern=f'f94007e8 {0x39400109 | ready<<10:08x} 370000a9'
        reads_ready=bool(match_instructions([(callback+0x58,image.read(callback+0x58,12))],pattern))
    else:
        reads_ready=image.word(callback+12)==0x39400009|(ready<<10)
    if (not 0<notifier<parent['instance_size']-8 or not 0<ready<parent['instance_size'] or not reads_ready):
        raise ValueError('display ABI: controller PM state escapes the common parent or callback')
    states=[[1,0,0,0,0,0,0,0,0,0,0,0],[1,0x8000,2,2,0,0,0,0,0,0,0,0]]
    if image.read(table,192)!=struct.pack('<24Q',*states[0],*states[1]):
        raise ValueError('display ABI: controller two-state power table changed')
    # Only the common notifier removal prefix is reused by source. The
    # original enclosing stop method also owns H7 fields beyond the parent.
    cleanup=struct.pack('<10I',0xf9400260|((notifier//8)<<10),0xb4000120,
        0xf9400008,0xf9403d08,0xd63f0100,0xf9400260|((notifier//8)<<10),
        0xf9400008,0xf9401508,0xd63f0100,0xf900027f|((notifier//8)<<10))
    cleanups=[]
    for start,size in image.regions('com.apple.driver.AppleH7ADBE0')[0]:
        at=image.read(start,size).find(cleanup)
        if at>=0:cleanups.append(start+at)
    if len(cleanups)!=1:raise ValueError('display ABI: controller notifier removal prefix changed')
    # The copied H7 cleanup has an additional release after remove. Verify
    # the actual IOKit notifier contract independently of that client code.
    interest=classes['_IOServiceInterestNotifier'];remove=interest['slots'][15]
    release_dispatch,release_call,tail_dispatch,tail_call=(0x8c,0x94,0xd0,0xec) if typed else (0x5c,0x64,0xa0,0xb8)
    if (image.read(remove+tail_dispatch,12)!=struct.pack('<3I',0xf9400268,0xf9401501,0xaa1303e0)
        or image.word(remove+tail_call)!=0xd61f0020
        or image.word(remove+release_dispatch)!=0xf9401508
        or image.word(remove+release_call)!=0xd63f0100):
        raise ValueError('display ABI: interest notifier no longer consumes caller and chain references')
    lock_offset,lock_reg,load=(0x18,0x90000015,0xf94002b4) if typed else (0x14,0x90000014,0xf9400280)
    lock_page=image.word(remove+lock_offset);lock_load=image.word(remove+lock_offset+4)
    if lock_page&0x9f00001f!=lock_reg or lock_load&0xffc003ff!=load:
        raise ValueError('display ABI: interest notifier notification lock changed')
    lock_cell=adrp_target(remove+lock_offset,lock_page)+((lock_load>>10)&4095)*8
    if typed:
        dispatch=struct.unpack('<3I',image.read(symbols['_registerPrioritySleepWakeInterest']+28,12))
        slot=dispatch[1]>>10 & 4095
        generic=symbols['__ZN9IOService16registerInterestEPK8OSSymbolPFiPvS3_jPS_S3_mES3_S3_']
        if (dispatch[0]!=0xf9400008 or dispatch[1]&0xffc003ff!=0xf9400105 or dispatch[2]!=0xd61f00a0
            or classes['IOService']['slots'][slot]!=generic):
            raise ValueError('display ABI: RootDomain interest registration dispatch changed')
        root=classes['IOPMrootDomain']['slots'][slot]
    else:
        root=symbols.get('__ZN14IOPMrootDomain16registerInterestEPK8OSSymbolPFiPvS3_jP9IOServiceS3_mES3_S3_')
        if root is None:
            generic=symbols['__ZN9IOService16registerInterestEPK8OSSymbolPFiPvS3_jPS_S3_mES3_S3_']
            slot=classes['IOService']['slots'].index(generic)
            root=classes['IOPMrootDomain']['slots'][slot]
    notifier_tables=[]
    for position in range(root,root+0x160,4):
        a,b,c=struct.unpack('<3I',image.read(position,12))
        if typed:
            stores=(a&0x9f00001f==0x90000009 and b&0xffc003ff==0x91000129
                    and c==0xb9000808 and image.word(position+12)==0xf9000009)
        elif legacy:
            stores=(a&0x9f00001f==0x90000009 and b&0xffc003ff==0x91000129 and c==0xb9000a68
                    and image.word(position+12)==0xf9000269)
        else:
            stores=a&0x9f00001f==0x90000008 and b&0xffc003ff==0x91000108 and c==0xf9000008
        if stores:
            vptr=adrp_target(position,a)+((b>>10)&4095)
            if struct.unpack('<Q',image.read(vptr+15*8,8))[0]==remove:notifier_tables.append(vptr)
    if len(notifier_tables)!=1:
        raise ValueError('display ABI: RootDomain interest notifier remove implementation is absent or ambiguous')
    initial=controller_initial_contract(image,classes,symbols)
    return {'registration_evidence':hex(entry),'interest_callback':hex(callback),'initial':initial,
        'notifier_field':notifier,'pm_ready_field':ready,'notifier_remove_evidence':hex(cleanups[0]),
        'power_state_table':hex(table),'power_state_count':2,'power_state_bytes':96,'power_states':states,
        'pm_init_slot':144,'join_pm_tree_slot':146,'register_power_driver_slot':147,
        'interest_notifier_remove_entry':hex(remove),
        'interest_notifier_lock_cell':hex(lock_cell),
        'root_interest_notifier_vptr':hex(notifier_tables[0]),
        'interest_notifier_remove_consumes_caller_reference':True,
        'source_omits_native_client_extra_release':True,
        'h7_hardware_or_tail_imported':False}


def controller_initial_contract(image,classes,symbols):
    parent=classes[classes['AppleDisplayPipe']['super']]
    legacy=parent['name']=='IOMobileFramebufferLegacy'
    typed = image.darwin_version.startswith('Darwin Kernel Version 21.')
    if legacy:
        regions=[(pc,image.read(pc,n)) for pc,n in image.regions('com.apple.driver.AppleH7ADBE0')[0]]
        hits=match_instructions(regions,'d100c3ff a9014ff4 a9027bfd 910083fd aa0103e8 aa0003f3 '
                                '90000009/9f00001f f9400129/ffc003ff f9400121 aa0803e0 94000000/fc000000 f9000260/ffc003ff')
        if len(hits)!=1:
            raise ValueError('display ABI: Legacy ARM display provider binding absent or ambiguous')
        binding=hits[0]
    else:
        start=classes['AppleMobileADBE0']['slots'][246]
        w=struct.unpack('<9I',image.read(start,36))
        frame=(0xd100c3ff,0xa9014ff4,0xa9027bfd,0x910083fd) if w[0]==0xd100c3ff else (
            0xd10103ff,0xa90157f6,0xa9024ff4,0xa9037bfd,0x9100c3fd)
        call=len(frame)+2
        if w[:call]!=frame+(0xaa0103f4,0xaa0003f3) or w[call]&0xfc000000!=0x94000000:
            raise ValueError('display ABI: controller provider entry forwarding changed')
        binding=resolve(image,branch_target(start+4*call,w[call]))
    b=struct.unpack('<14I',image.read(binding,56))
    if (b[:6]!=(0xd100c3ff,0xa9014ff4,0xa9027bfd,0x910083fd,0xaa0103e8,0xaa0003f3)
        or b[6]&0x9f00001f!=0x90000009 or b[7]&0xffc003ff!=0xf9400129
        or b[8:10]!=(0xf9400121,0xaa0803e0) or b[10]&0xfc000000!=0x94000000
        or b[11]&0xffc003ff!=0xf9000260):
        raise ValueError('display ABI: common provider binding changed')
    provider_field=((b[11]>>10)&4095)*8
    meta_cell=adrp_target(binding+24,b[6])+((b[7]>>10)&4095)*8
    meta_pointer=struct.unpack('<Q',image.read(meta_cell,8))[0]
    meta=struct.unpack('<Q',image.read(meta_pointer,8))[0]
    if (meta!=symbols['__ZN16AppleARMIODevice10gMetaClassE']
        or provider_field>=parent['instance_size']):
        raise ValueError('display ABI: provider binding no longer targets the common ARM device field')
    defaults=[];geometry=[]
    indexed=not legacy and call==6
    pattern=struct.pack('<2I',0x4f000420,0x3d800100 if indexed else 0x3d8002c0)
    for region,size in image.regions('com.apple.driver.AppleH7ADBE0')[0]:
        data=image.read(region,size);at=data.find(pattern)
        while at>=0:
            d=struct.unpack('<5I',image.read(region+at,20))
            base_registers=(0x390002df,0x390002d5) if typed else (0x3900027f,0x39000275)
            if indexed:base_registers=(0x3900027f,0x39000274)
            if (d[2]&0xffc003ff==base_registers[0] and d[3]&0xffc003ff==0xb900027f
                and d[4]&0xffc003ff==base_registers[1]):defaults.append((region+at,d))
            at=data.find(pattern,at+4)
        if indexed:
            for pc in match_instructions([(region,data)],'52943888 b8686a68 b9000268/ffc003ff 52943a88 b8686a68 b9000268/ffc003ff'):
                geometry.append((pc,(image.word(pc+4),image.word(pc+8),image.word(pc+16),image.word(pc+20))))
            continue
        src=21 if legacy else 23
        pattern2=struct.pack('<I',0xb9406408 | src<<5);at=data.find(pattern2)
        while at>=0:
            g=struct.unpack('<4I',image.read(region+at,16))
            if (g[1]&0xffc003ff==0xb9000268 and g[2]==0xb9407408 | src<<5
                and g[3]&0xffc003ff==0xb9000268):geometry.append((region+at,g))
            at=data.find(pattern2,at+4)
    if len(defaults)!=1 or len(geometry)!=1:
        raise ValueError('display ABI: controller initial flags or dimensions are absent or ambiguous')
    default,d=defaults[0];dims,g=geometry[0]
    base=0
    if typed:
        base_word=image.word(default-0x84)
        if base_word&0xffc003ff!=0x91000276:
            raise ValueError('display ABI: startup flag base changed')
        base=base_word>>10 & 4095
    fields={'iboot_field':base+((d[2]>>10)&4095),'startup_event_field':((d[3]>>10)&4095)*4,
        'main_display_field':base+((d[4]>>10)&4095),'width_field':((g[1]>>10)&4095)*4,
        'height_field':((g[3]>>10)&4095)*4}
    flag=fields['main_display_field']<<10
    if legacy:
        pattern=f'd10043ff f90007e0 f94007e8 {0x39400109|flag:08x} 12000120 910043ff d65f03c0'
        if typed:
            pattern=('d10083ff f9000fe0 f9400fe8 f90007e8 '
                     f'{0xd2800009 | fields["main_display_field"]<<5:08x} 8b090108 39400108 '
                     '52800009 b90017e9 36000008/fff8001f')
        getters=[pc for pc in set(parent['slots']) if match_instructions([(pc,image.read(pc,4*len(pattern.split())))],pattern)]
    else:
        pc=parent['slots'][183]
        getters=[pc] if image.read(pc,8)==struct.pack('<2I',0x39400000|flag,0xd65f03c0) else []
    if len(getters)!=1:
        raise ValueError('display ABI: startup main-display flag disagrees with the public getter')
    if (any(not 0<field<parent['instance_size'] for field in fields.values())
        or fields['height_field']!=fields['width_field']+4):
        raise ValueError('display ABI: initial controller state escapes the common framebuffer parent')
    return {'provider_binding_entry':hex(binding),'provider_field':provider_field,
        'provider_cast_entry':hex(resolve(image,branch_target(binding+40,b[10]))),
        'provider_log_entry':hex(resolve(image,branch_target(binding+84,image.word(binding+84)))),
        'default_flags_evidence':hex(default),'geometry_evidence':hex(dims),
        'main_display_getter':hex(getters[0]),**fields}


def emit_controller_startup_header(contract,directory: Path):
    initial=contract['initial']
    directory.joinpath('NativeControllerStartup.h').write_text('''/* Common IOMFB power registration state from the selected iOS 13 provider. */
#pragma once
#include <IOKit/IOService.h>
namespace N51DisplayABI {
inline void setControllerPowerInterest(void *owner,IONotifier *value) {
    __builtin_memcpy(static_cast<UInt8 *>(owner)+'''+str(contract['notifier_field'])+''',&value,sizeof(value));
}
inline IONotifier *controllerPowerInterest(const void *owner) {
    IONotifier *value;__builtin_memcpy(&value,static_cast<const UInt8 *>(owner)+'''+str(contract['notifier_field'])+''',sizeof(value));return value;
}
inline void setControllerPMReady(void *owner,bool ready=true) {
    const UInt8 value=ready;__builtin_memcpy(static_cast<UInt8 *>(owner)+'''+str(contract['pm_ready_field'])+''',&value,1);
}
inline void clearControllerScanoutState(void *owner) {
    const UInt8 stopped=0;const UInt32 event=0;
    __builtin_memcpy(static_cast<UInt8 *>(owner)+'''+str(contract['timings_started_field'])+''',&stopped,1);
    __builtin_memcpy(static_cast<UInt8 *>(owner)+'''+str(initial['startup_event_field'])+''',&event,4);
}
inline void setControllerBootDefaults(void *owner) {
    const UInt8 off=0,on=1;const UInt32 event=0;
    __builtin_memcpy(static_cast<UInt8 *>(owner)+'''+str(initial['iboot_field'])+''',&off,1);
    __builtin_memcpy(static_cast<UInt8 *>(owner)+'''+str(initial['main_display_field'])+''',&on,1);
    __builtin_memcpy(static_cast<UInt8 *>(owner)+'''+str(initial['startup_event_field'])+''',&event,4);
}
inline void setControllerInitialGeometry(void *owner,UInt32 width,UInt32 height,bool iboot) {
    const UInt8 active=iboot;
    __builtin_memcpy(static_cast<UInt8 *>(owner)+'''+str(initial['width_field'])+''',&width,4);
    __builtin_memcpy(static_cast<UInt8 *>(owner)+'''+str(initial['height_field'])+''',&height,4);
    __builtin_memcpy(static_cast<UInt8 *>(owner)+'''+str(initial['iboot_field'])+''',&active,1);
    __builtin_memcpy(static_cast<UInt8 *>(owner)+'''+str(contract['timings_started_field'])+''',&active,1);
}
}
class N51NativeDisplayPipe;
extern "C" IOReturn n51_controller_set_provider(N51NativeDisplayPipe *,IOService *);
extern "C" IOReturn n51_controller_power_interest(void *,void *,UInt32,IOService *,void *,vm_size_t);
''')
