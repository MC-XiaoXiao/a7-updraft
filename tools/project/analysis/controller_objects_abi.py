"""Selected native A7 backend initializer interfaces, not H7 controller code."""
import struct
from pathlib import Path

from project.analysis.native_abi import adrp_target,branch_target,canonical_call_args,canonical_moves,match_instructions
from project.analysis.pmgr_abi import resolve


def legacy_ioav_factory(image,classes,symbols,regions):
    internal=classes['IOAVHandlerInternalDisplay']
    init=internal['slots'][21]
    def body(pc,pattern):
        if not match_instructions([(pc,image.read(pc,4*len(pattern.split())))],pattern):
            raise ValueError('display ABI: Legacy internal IOAV initializer or factory changed')
    def table(pc):
        return adrp_target(pc,image.word(pc))+(image.word(pc+4)>>10 & 4095)
    def callee(pc):
        return resolve(image,branch_target(pc,image.word(pc)))
    body(init+12,'90000008/9f00001f 91000108/ffc003ff f81f83a0 f81f03a1 f9000fe2 f9000be3')
    if image.word(init+0x24)==0xf85f83a0:
        body(init+0x24,'f85f83a0 f90003e0 52801549 39003fe9 39003fff f9404508 f85f03a1 52800022 '
                       'd63f0100 37000060 14000001 14000009 f94003e9 f9400fe8 f9002128 f9400be8 f9002528 '
                       '52800028 39003fe8 14000001 39403fe8 12000100')
    else:
        body(init+0x24,'f85f83a9')
        body(init+0x38,'f9404508 f85f03a1 aa0903e0 52800022 f90003e9 d63f0100 37000040 14000008 '
                       'f9400fe8 f94003e9 f9002128 f9400be8 f9002528 5280002a 39003fea 39403fe8 12000100')
    if table(init+12)!=symbols['__ZTV11IOAVHandler']:
        raise ValueError('display ABI: Legacy IOAV base initializer changed')
    prefix='d100c3ff a9014ff4 a9027bfd 910083fd '
    client_pattern=(prefix+'39400008/ffc003ff 34000008/ff00001f aa0003f3 '
                    'f9400000/ffc003ff 90000001/9f00001f 91000021/ffc003ff aa1303e2 94000000/fc000000')
    indexed_client=(prefix+'52800008/ffe0001f 38686808 34000008/ff00001f aa0003e2 52800008/ffe0001f '
                    '8b080014 f9400000/ffc003ff 90000001/9f00001f 91000021/ffc003ff 94000000/fc000000 '
                    'aa0003f3 f9000280 b5000000/ff00001f')
    slots=classes['AppleMobileADBE0']['slots']
    clients=[(pc,offset) for pattern,offset in ((client_pattern,44),(indexed_client,52))
             for pc in match_instructions(regions,pattern) if pc in slots]
    if len(clients)!=1:
        raise ValueError('display ABI: internal IOAV factory client absent or ambiguous')
    client,call=clients[0]
    factory=callee(client+call)
    if call==52:
        body(factory+0x30,'d2800a00 94000000/fc000000 f9000be0 94000000/fc000000 f9400be0 f90013e0 f94013e8 '
                          'b5000068 14000001 14000016 f94013e0 f85f83a1 f85f03a2 f85e83a3 f9400008 f9405508 d63f0100')
        body(factory+0x74,'37000160 14000001 90000000/9f00001f 91000000/ffc003ff 910003e9 '
                          '90000008/9f00001f 91000108/ffc003ff f9000128 d2800ac8 f9000528 94000000/fc000000')
        if callee(factory+0x9c)!=symbols['_panic']:
            raise ValueError('display ABI: Legacy IOAV initialization failure path changed')
        constructor=callee(factory+0x3c)
        body(constructor+0x10,'f94007e0 f90003e0 94000000/fc000000')
        base=callee(constructor+0x18)
        body(base+0xc,'90000008/9f00001f 91000108/ffc003ff 91004108 f90007e8 f81f83a0 f85f83a0')
        body(base+0x3c,'f94007e8 f9400be9 f9000128')
        if table(base+0xc)!=symbols['__ZTV26IOAVHandlerInternalDisplay']:
            raise ValueError('display ABI: internal IOAV factory type changed')
        return client,factory
    body(factory+0x34,'d2800a00 94000000/fc000000 f90003e0 94000000/fc000000 f94003e8 f9000be8 '
                      'f9400bea b500004a 1400000f f9400be8 f85f83a1 f85f03a2 f9400fe3 f9400109 f9405529 aa0803e0 d63f0120')
    body(factory+0x78,'37000080 90000000/9f00001f 91000000/ffc003ff 94000000/fc000000')
    if callee(factory+0x84)!=symbols['_panic']:
        raise ValueError('display ABI: Legacy IOAV initialization failure path changed')
    constructor=callee(factory+0x40)
    body(constructor+0x10,'f94007e8 aa0803e0 f90003e8 94000000/fc000000')
    base=callee(constructor+0x1c)
    body(base+0xc,'90000008/9f00001f 91000108/ffc003ff 91004108 f81f83a0 f85f83a9 aa0903e0')
    body(base+0x40,'f9400be8 f94007e9 f9000128')
    if table(base+0xc)!=symbols['__ZTV26IOAVHandlerInternalDisplay']:
        raise ValueError('display ABI: internal IOAV factory type changed')
    return client,factory


def controller_objects_contract(image,classes,symbols):
    legacy=classes['AppleDisplayPipe']['super']=='IOMobileFramebufferLegacy'
    if legacy:
        regions=[(pc,image.read(pc,n)) for pc,n in image.regions('com.apple.driver.AppleH7ADBE0')[0]]
    def parent_call(entry,words,index,parent,slot):
        a,b,load,call=words[index],words[index+1],words[index+2],words[index+3]
        if (a&0x9f00001f!=0x90000008 or b&0xffc003ff!=0x91000108
            or load!=0xf9400108|((slot+2)<<10) or call!=0xd63f0100):
            raise ValueError('display ABI: controller backend parent call changed')
        table=adrp_target(entry+index*4,a)+((b>>10)&4095)
        if table!=symbols[f'__ZTV{len(parent)}{parent}']:
            raise ValueError('display ABI: controller backend parent type changed')
        return classes[parent]['slots'][slot]
    aap=classes['AAPDriverPreH8'];dpb=classes['DPBDriverV1'];dither=classes['DitherDriverH6']
    ioav=classes['IOAVHandlerInternalDisplay'];block=classes['Block']
    if (aap['slots'][25]!=classes['AAPDriver_Impl']['slots'][25]
        or dpb['slots'][48]!=classes['DPBDriver_Impl']['slots'][48]
        or [aap['instance_size'],dpb['instance_size'],dither['instance_size'],ioav['instance_size']]
            !=[72,152,88,80]):
        raise ValueError('display ABI: selected A7 controller backend layout changed')
    a=struct.unpack('<9I',image.read(aap['slots'][25],36))
    if a[:4]!=(0xa9be4ff4,0xa9017bfd,0x910043fd,0xaa0003f3):
        raise ValueError('display ABI: AAP initializer argument forwarding changed')
    if parent_call(aap['slots'][25],a,4,'AAPDriver',25)!=block['slots'][25]:
        raise ValueError('display ABI: AAP no longer initializes the generic Block')
    d=struct.unpack('<15I',canonical_moves(image.read(dpb['slots'][48],60)))
    frame=d[:4]==(0xa9bd57f6,0xa9014ff4,0xa9027bfd,0x910083fd)
    arguments=(d[4:7]==(0xaa0303f5,0xaa0203f4,0xaa0003f3) and d[13]==0xf9004675
        or d[4:7]==(0xaa0303f6,0xaa0203f5,0xaa0003f3) and d[12]==0xaa0003f4 and d[14]==0xf9004676)
    if not (frame and arguments and d[9:12]==(0xf940c108,0x52800023,0xd63f0100)):
        raise ValueError('display ABI: DPB provider/profile/owner initializer changed')
    # DPB sets its concrete-kind argument between the vtable load and call.
    parent_call(dpb['slots'][48],d[:10]+(d[11],),7,'PixelBacklightModulator',46)
    h=struct.unpack('<9I',image.read(dither['slots'][30],36))
    if h[:4]!=(0xa9be4ff4,0xa9017bfd,0x910043fd,0xaa0003f3):
        raise ValueError('display ABI: dither initializer argument forwarding changed')
    parent_call(dither['slots'][30],h,4,'DitherDriver_Impl',30)
    if legacy:
        ioav_client,ioav_create=legacy_ioav_factory(image,classes,symbols,regions)
    else:
        ioav_client,ioav_create=controller_ioav_factory(image,classes,symbols,ioav,parent_call)
    return controller_backend_methods(image,classes,symbols,aap,dpb,dither,ioav,block,ioav_client,ioav_create,legacy)


def controller_ioav_factory(image,classes,symbols,ioav,parent_call):
    v=struct.unpack('<19I',canonical_moves(image.read(ioav['slots'][21],76)))
    if (v[:7]!=(0xa9bd57f6,0xa9014ff4,0xa9027bfd,0x910083fd,0xaa0303f3,0xaa0203f4,0xaa0003f5)
        or v[9:12]!=(0xf9404508,0x52800022,0xd63f0100)
        or v[12:]!=(0x34000060,0xa9044eb4,0x52800020,0xa9427bfd,0xa9414ff4,0xa8c357f6,0xd65f03c0)):
        raise ValueError('display ABI: IOAV provider/callback/context initializer changed')
    parent_call(ioav['slots'][21],v[:10]+(v[11],),7,'IOAVHandler',15)
    ioav_client=classes['AppleMobileADBE0']['slots'][168]
    client=struct.unpack('<12I',image.read(ioav_client,48))
    if (client[6:8]!=(0xaa0003f3,0xf945d000) or client[10]!=0xaa1303e2
        or client[11]&0xfc000000!=0x94000000):
        raise ValueError('display ABI: internal IOAV factory client changed')
    ioav_create=resolve(image,branch_target(ioav_client+44,client[11]))
    factory=struct.unpack('<29I',image.read(ioav_create,116))
    if (factory[5:9]!=(0xaa0203f3,0xaa0103f5,0xaa0003f6,0x52800a00)
        or factory[15]&0x9f00001f!=0x90000008 or factory[16]&0xffc003ff!=0x91000108
        or factory[17]!=0xf9000008
        or factory[21:28]!=(0xf9400288,0xf9405508,0xaa1403e0,0xaa1603e1,
                            0xaa1503e2,0xaa1303e3,0xd63f0100)):
        raise ValueError('display ABI: internal IOAV factory layout or forwarding changed')
    factory_table=adrp_target(ioav_create+60,factory[15])+((factory[16]>>10)&4095)
    if factory_table!=symbols[f'__ZTV{len(ioav["name"])}{ioav["name"]}']+16:
        raise ValueError('display ABI: internal IOAV factory type changed')
    return ioav_client,ioav_create


def controller_backend_methods(image,classes,symbols,aap,dpb,dither,ioav,block,ioav_client,ioav_create,legacy):
    if image.read(block['slots'][15],8)!=struct.pack('<2I',0x3900c001,0xd65f03c0):
        raise ValueError('display ABI: common backend register access setter changed')
    pwm=dpb['slots'][47]
    if image.read(pwm,36)!=struct.pack('<9I',0xa9bf7bfd,0x910003fd,0xf9400008,0xf9405d08,
        0x52800001,0xd63f0100,0x12000000,0xa8c17bfd,0xd65f03c0):
        raise ValueError('display ABI: DPB boot PWM getter changed')
    secondary=symbols['__ZTV11DPBDriverV1']+8*(len(dpb['slots'])+2)
    adjustment,rtti,present,gamma=struct.unpack('<qQQQ',image.read(secondary,32))
    if (adjustment!=-64 or rtti!=0 or canonical_moves(image.read(present,8))!=struct.pack('<2I',0x52800020,0xd65f03c0)
        or image.read(gamma,36)!=struct.pack('<9I',0xa9bf7bfd,0x910003fd,0xf85c0c08,
            0xf9405d08,0x52800001,0xd63f0100,0x53051400,0xa8c17bfd,0xd65f03c0)):
        raise ValueError('display ABI: DPB embedded gamma state changed')
    depth=dither['slots'][28]
    depth_frame=((0xd10143ff,0xa90257f6,0xa9034ff4,0xa9047bfd,0x910103fd) if image.word(depth)==0xd10143ff else
                 (0xd10183ff,0xa9025ff8,0xa90357f6,0xa9044ff4,0xa9057bfd,0x910143fd))
    depth_code=depth_frame+(0xaa0003f3,0xf9400008,0xf9405d08,0x52801081,0xd63f0100,
        0xaa0003f4,0xf9400268,0xf9405d08,0xaa1303e0,0x52801101,0xd63f0100)
    if canonical_call_args(image.read(depth,4*len(depth_code)))!=struct.pack(f'<{len(depth_code)}I',*depth_code):
        raise ValueError('display ABI: H6 dither boot depth register interface changed')
    gamma_setter=struct.unpack('<Q',image.read(secondary+32,8))[0]
    gamma_bit=((0xb9409669,0x7100003f,0x5280040a,0x1a9f114a,0x121a7929,0x2a0a0134) if legacy else
               (0xb9409674,0x331b0034))
    gamma_code=(0xa9be4ff4,0xa9017bfd,0x910043fd,0xaa0003f3,0xf85c0e68)+gamma_bit+(
        0xf9406108,0xaa1303e0,0x52800001,0xaa1403e2,0xd63f0100,0xb9009674,0xf9400268,
        0xf9411908,0xaa1303e0,0x52800021,0x52800022,0x52800003,0xd63f0100,0x52800000,0xa9417bfd,0xa8c24ff4,0xd65f03c0)
    gamma_body=canonical_moves(image.read(gamma_setter,4*len(gamma_code)))
    if gamma_body[32:44]==struct.pack('<3I',0x52800001,0xaa1403e2,0xaa1303e0):
        # The receiver follows the other arguments at both calls.
        gamma_code=(*gamma_code[:8],0x52800001,0xaa1403e2,0xaa1303e0,*gamma_code[11:15],
                    0x52800021,0x52800022,0x52800003,0xaa1303e0,*gamma_code[19:])
    if gamma_body!=struct.pack(f'<{len(gamma_code)}I',*gamma_code):
        raise ValueError('display ABI: DPB gamma update register/commit interface changed')
    bypass=struct.unpack('<2I',canonical_moves(image.read(dither['slots'][29],8)))
    if bypass!=(0x52800040,0xd65f03c0):
        raise ValueError('display ABI: H6 dither bypass depth changed')
    if (image.read(dither['slots'][27],20)!=struct.pack('<5I',0xa9be4ff4,0xa9017bfd,
        0x910043fd,0xaa0003f3,0x7100083f)
        or any(aap['slots'][slot]!=classes['AAPDriver_Impl']['slots'][slot] for slot in (28,29))):
        raise ValueError('display ABI: selected H6 dither/AAP control interface changed')
    slots=classes['AppleMobileADBE0']['slots']
    if legacy:
        def unique_method(offset,pattern):
            hits=[pc for pc in set(slots) if match_instructions([(pc+offset,image.read(pc+offset,4*len(pattern.split())))],pattern)]
            if len(hits)!=1:
                raise ValueError('display ABI: Legacy block query/save/restore absent or ambiguous')
            return hits[0]
        query=unique_method(0,'a9be4ff4 a9017bfd 910043fd aa0003f3 d2800000 51000428/fffffffe 7100391f/ffffffdf')
    else:
        query=slots[364]
    q=struct.unpack('<16I',image.read(query,64))
    if (q[5:7]==(0x51000428,0x7100391f) and q[7] in (0x540003e8,0x54000448) and q[8]&0x9f00001f==0x90000009
        and q[9]&0xffc003ff==0x91000129 and q[10:14]==(0x1000008a,0x3868692b,0x8b0b094a,0xd61f0140)):
        indexed=q[7]==0x54000448
        table_pc,case_base=query+32,query+56
    elif (q[:8]==(0xa9be4ff4,0xa9017bfd,0x910043fd,0xaa0003f3,0xd2800000,
          0x51000429,0x7100393f,0x54000488)
          and q[10]&0x9f00001f==0x9000000a and q[11]&0xffc003ff==0x9100014a
          and q[12:]==(0x1000008b,0x3869694c,0x8b0c096b,0xd61f0160)):
        indexed=False
        table_pc,case_base=query+40,query+64
    else:
        raise ValueError('display ABI: block-driver query dispatch changed')
    table=adrp_target(table_pc,image.word(table_pc))+(image.word(table_pc+4)>>10 & 4095)
    parameter_case=case_base+4*image.read(table+11,1)[0]
    parameter=image.word(parameter_case)
    if indexed:
        branch=image.word(parameter_case+4)
        load=branch_target(parameter_case+4,branch)
        if (parameter&0xffe0001f!=0x52800008 or branch&0xfc000000!=0x14000000
            or struct.unpack('<2I',image.read(load,8))!=(0x8b080268,0xf9400100)):
            raise ValueError('display ABI: indexed parameter-buffer block query changed')
        parameter_field=(parameter>>5)&65535
    else:
        if parameter&0xffc003ff!=0xf9400260:
            raise ValueError('display ABI: parameter-buffer block query changed')
        parameter_field=((parameter>>10)&4095)*8
    if not classes[classes['AppleDisplayPipe']['super']]['instance_size']<=parameter_field<classes['AppleDisplayPipe']['instance_size']-8:
        raise ValueError('display ABI: parameter-buffer query escapes the common parent')
    # DPB V1 has no subtitle regions on A7. Both absent and present backend
    # paths therefore publish the same capacity, as the stock query does.
    if image.read(dpb['slots'][45],8)!=struct.pack('<2I',0x52800000,0xd65f03c0):
        raise ValueError('display ABI: A7 subtitle region capacity changed')
    if legacy:
        query_call=f'{0xf9400108 | slots.index(query)<<10:08x}'
        save_entry=unique_method(0x18,'f9400268 '+query_call+' 12001eb4 aa1303e0 aa1403e1 d63f0100 '
                                 'b4000080 f9400008 f9404908 d63f0100')
        restore_entry=unique_method(0x54,'f9400268 '+query_call+' 12001ed4 aa1303e0 aa1403e1 d63f0100')
    else:
        save_entry=slots[325]
        restore_entry=slots[323]
    save_call=image.word(save_entry+(0x38 if legacy else 48))
    restore_offset=60 if image.word(restore_entry)==0xa9be4ff4 else 72
    restore_call=image.word(restore_entry+restore_offset)
    save_slot=(save_call>>10)&4095
    restore_slot=(restore_call>>10)&4095
    if (save_call&0xffc003ff!=0xf9400108 or restore_call&0xffc003ff!=0xf9400108
        or image.word(restore_entry+restore_offset+(56 if legacy else 52))!=restore_call
        or (save_slot,restore_slot)!=(18,19)):
        raise ValueError('display ABI: controller block save/restore virtual calls changed')
    return {'aap_initialize_entry':hex(aap['slots'][25]),'aap_initialize_slot':25,'aap_block_type':6,
        'dpb_initialize_entry':hex(dpb['slots'][48]),'dpb_initialize_slot':48,'dpb_framebuffer_field':136,
        'dither_initialize_entry':hex(dither['slots'][30]),'dither_initialize_slot':30,'dither_block_type':8,
        'ioav_initialize_entry':hex(ioav['slots'][21]),'ioav_initialize_slot':21,
        'ioav_create_entry':hex(ioav_create),'ioav_factory_client':hex(ioav_client),
        'ioav_class':'IOAVHandlerInternalDisplay','ioav_callback_field':64,'ioav_context_field':72,
        'block_access_entry':hex(block['slots'][15]),'block_access_field':48,
        'dither_depth_entry':hex(depth),'dither_depth_slot':28,
        'dpb_pwm_entry':hex(pwm),'dpb_pwm_slot':47,
        'dpb_gamma_enabled_entry':hex(gamma),'dpb_gamma_interface_field':-adjustment,
        'dpb_set_gamma_entry':hex(gamma_setter),'dpb_gamma_commit_slot':70,
        'dither_set_depth_entry':hex(dither['slots'][27]),'dither_bypass_depth':2,
        'aap_configure_entry':hex(aap['slots'][28]),'aap_enable_entry':hex(aap['slots'][29]),
        'block_query_slot':slots.index(query),'block_query_entry':hex(query),'parameter_buffer_field':parameter_field,
        'max_subtitle_regions':0,'max_subtitle_regions_slot':45,
        'block_save_slot':save_slot,'block_restore_slot':restore_slot,
        'block_save_client':hex(save_entry),'block_restore_client':hex(restore_entry),
        'h7_hardware_or_tail_imported':False}


def emit_controller_objects_header(contract,directory: Path):
    directory.joinpath('NativeControllerObjects.h').write_text('''/* Native initializer interfaces from the selected iOS 13 image. */
#pragma once
#include <IOKit/IOService.h>
class N51NativeDisplayPipe;
extern "C" bool n51_controller_aap_initialize(OSObject *,IOService *,void *,UInt32);
extern "C" bool n51_controller_dpb_initialize(OSObject *,IOService *,void *,N51NativeDisplayPipe *);
extern "C" bool n51_controller_dither_initialize(OSObject *,IOService *,void *,UInt32,UInt32,UInt32);
extern "C" OSObject *n51_controller_ioav_create(IOService *,IOReturn (*)(void *,UInt32),void *);
extern "C" void n51_controller_block_access(OSObject *,bool);
extern "C" UInt32 n51_controller_dither_depth(OSObject *);
extern "C" bool n51_controller_dpb_pwm(OSObject *);
extern "C" bool n51_controller_dpb_gamma_enabled(void *);
extern "C" IOReturn n51_controller_dpb_set_gamma(void *,bool);
extern "C" void n51_controller_dither_set_depth(OSObject *,UInt32);
extern "C" bool n51_controller_aap_configure(OSObject *,UInt32,UInt32,UInt32,UInt32);
extern "C" IOReturn n51_controller_aap_enable(OSObject *,bool);
namespace N51ControllerObjectsABI {
constexpr UInt32 MaxSubtitleRegions='''+str(contract['max_subtitle_regions'])+''';
inline OSObject *parameterBuffer(const void *owner) {
    OSObject *value;__builtin_memcpy(&value,static_cast<const UInt8 *>(owner)+'''+str(contract['parameter_buffer_field'])+''',sizeof(value));return value;
}
constexpr unsigned DPB_gamma_interface_field='''+str(contract['dpb_gamma_interface_field'])+''';
constexpr unsigned Dither_bypass_depth='''+str(contract['dither_bypass_depth'])+''';
inline void saveBlock(OSObject *block) {
    const auto *methods=*reinterpret_cast<const uintptr_t *const *>(block);
    using Method=void (*)(OSObject *);
    reinterpret_cast<Method>(methods['''+str(contract['block_save_slot'])+'''])(block);
}
inline void restoreBlock(OSObject *block) {
    const auto *methods=*reinterpret_cast<const uintptr_t *const *>(block);
    using Method=void (*)(OSObject *);
    reinterpret_cast<Method>(methods['''+str(contract['block_restore_slot'])+'''])(block);
}
}
''')
