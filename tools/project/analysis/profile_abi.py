"""Recover the SoC profile interface and reusable factories from one provider."""
from __future__ import annotations

import struct
from pathlib import Path

from project.analysis.native_abi import canonical_moves, ProviderImage,adrp_target,branch_target,match_instructions
from project.analysis.pmgr_abi import resolve


def profile_contract(image: ProviderImage,classes: dict,symbols: dict) -> dict:
    pipe=classes['AppleDisplayPipe']
    signature=('a9be4ff4 a9017bfd 910043fd aa0003f3 94000000/fc000000 f9000260/ffc003ff '
               'a9417bfd a8c24ff4 d65f03c0 f9400000/ffc003ff d65f03c0')
    matches=match_instructions([(pc,image.read(pc,44)) for pc in pipe['slots']],signature)
    if len(matches)!=1:
        raise ValueError('display ABI: native profile initializer changed')
    entry=matches[0]
    w=struct.unpack('<9I',image.read(entry,36))
    if (w[:4]!=(0xa9be4ff4,0xa9017bfd,0x910043fd,0xaa0003f3)
        or w[4]&0xfc000000!=0x94000000 or w[5]&0xffc003ff!=0xf9000260
        or w[6:]!=(0xa9417bfd,0xa8c24ff4,0xd65f03c0)):
        raise ValueError('display ABI: native profile initializer changed')
    field=((w[5]>>10)&4095)*8
    getter=struct.unpack('<2I',image.read(entry+36,8))
    if getter!=(0xf9400000|((field//8)<<10),0xd65f03c0) or field+8>pipe['instance_size']:
        raise ValueError('display ABI: native profile storage/getter changed')
    factory=resolve(image,branch_target(entry+16,w[4]))
    f=struct.unpack('<3I',image.read(factory,12))
    if f[0]&0x9f00001f!=0x90000000 or f[1]&0xffc003ff!=0x91000000 or f[2]!=0xd65f03c0:
        raise ValueError('display ABI: native singleton profile factory changed')
    object=adrp_target(factory,f[0])+((f[1]>>10)&4095)
    vtable=struct.unpack('<Q',image.read(object,8))[0]
    if image.read(vtable-16,16)!=bytes(16) or image.read(vtable+31*8,8)!=bytes(8):
        raise ValueError('display ABI: native SoC profile vtable extent/header changed')
    slots=struct.unpack('<31Q',image.read(vtable,31*8))
    regions=image.regions('com.apple.driver.AppleH7ADBE0')[0]
    if not all(any(begin<=a<begin+size for begin,size in regions) for a in slots):
        raise ValueError('display ABI: native profile functions escape their provider')
    reset=struct.unpack('<3I',image.read(slots[0],12))
    if reset[0]&0xffe0001f!=0x52800008 or reset[1:]!=(0xb828681f,0xd65f03c0):
        raise ValueError('display ABI: native profile override counter changed')
    counter=(reset[0]>>5)&65535
    if counter<8 or counter%8:raise ValueError('display ABI: invalid profile state extent')
    size=(counter+4+7)&~7
    # All other native fields are zero at static initialization. The profile
    # owns a private override region ending at the recovered count field.
    if image.read(object+8,size-8)!=bytes(size-8):
        raise ValueError('display ABI: native profile initial private state changed')
    flags=[]
    for slot in range(1,7):
        code=struct.unpack('<2I',canonical_moves(image.read(slots[slot],8)))
        if code[1]!=0xd65f03c0 or code[0] not in (0x52800000,0x52800020):
            raise ValueError('display ABI: native profile feature interface changed')
        flags.append((code[0]>>5)&1)
    for slot in (10,*range(14,21),23,24):
        if image.read(slots[slot],8)!=struct.pack('<2I',0xd2800000,0xd65f03c0):
            raise ValueError('display ABI: native optional profile factory changed')
    for slot in range(25,31):
        if image.read(slots[slot],8)!=struct.pack('<2I',0x52800000,0xd65f03c0):
            raise ValueError('display ABI: native optional profile feature changed')
    if image.word(slots[21])!=0x71002c3f or canonical_moves(image.read(slots[22],24))!=struct.pack('<6I',
            0x7100043f,0x52800048,0x5a9f0108,0x71002c3f,0x1a9f1500,0xd65f03c0):
        raise ValueError('display ABI: native profile block/clock routing interface changed')
    factories={}
    typed = image.darwin_version.startswith('Darwin Kernel Version 21.')
    for slot,name,length in ((7,'AAPDriverPreH8',72),(11,'DitherDriverH6',88),(12,'DPBDriverV1',152)):
        a=slots[slot];code=struct.unpack('<6I',image.read(a,24))
        c=classes[name]
        if (c['instance_size']!=length or code[:2]!=(0xa9bf7bfd,0x910003fd)
            or code[2]!=0x52800000|(length<<5) or code[3]&0xfc000000!=0x94000000
            or code[4]!=0xa8c17bfd or code[5]&0xfc000000!=0x14000000):
            raise ValueError('display ABI: reusable profile factory allocation changed: '+name)
        allocator = resolve(image, branch_target(a + 12, code[3]))
        if typed:
            factory_pattern = 'aa0003e1 90000000/9f00001f 91000000/ffc003ff 14000000/fc000000'
            if (not match_instructions([(allocator, image.read(allocator, 16))], factory_pattern)
                or resolve(image, branch_target(allocator + 12, image.word(allocator + 12)))
                    != symbols['_OSObject_typed_operator_new']):
                raise ValueError('display ABI: reusable profile typed factory changed: '+name)
            type_view = adrp_target(allocator + 4, image.word(allocator + 4)) + (image.word(allocator + 8) >> 10 & 4095)
            if image.word(type_view + 44) != length:
                raise ValueError('display ABI: reusable profile typed allocation size changed: '+name)
        elif allocator != symbols['__ZN8OSObjectnwEm']:
            raise ValueError('display ABI: reusable profile factory allocation changed: '+name)
        ctor=resolve(image,branch_target(a+20,code[5]));cw=struct.unpack('<11I',image.read(ctor,44))
        if (cw[:4]!=(0xa9be4ff4,0xa9017bfd,0x910043fd,0xaa0003f3)
            or cw[4]&0x9f00001f!=0x90000014 or cw[5]&0xffc003ff!=0x91000294
            or cw[6]!=0xaa1403e1 or cw[7]&0xfc000000!=0x94000000
            or cw[8]&0x9f00001f!=0x90000008 or cw[9]&0xffc003ff!=0x91000108 or cw[10]!=0xf9000008
            or adrp_target(ctor+16,cw[4])+((cw[5]>>10)&4095)!=symbols[f'__ZN{len(name)}{name}10gMetaClassE']
            or adrp_target(ctor+32,cw[8])+((cw[9]>>10)&4095)!=symbols[f'__ZTV{len(name)}{name}']+16):
            raise ValueError('display ABI: reusable profile factory type changed: '+name)
        factories[str(slot)]={'class':name,'entry':hex(a),'constructor':hex(ctor),'instance_size':length}
    # Plain 16-byte FIFO wrapper, with a borrowed underlying controller.
    a=slots[9];code=struct.unpack('<17I',canonical_moves(image.read(a,68)))
    if typed:
        table = 8
        type_view = adrp_target(a + 20, code[5]) + (code[6] >> 10 & 4095)
        allocation_ok = (code[5]&0x9f00001f==0x90000000 and code[6]&0xffc003ff==0x91000000
                         and code[7]>>26==0x25 and image.word(type_view+44)==16
                         and resolve(image,branch_target(a+28,code[7]))==symbols['_IOMallocTypeImpl'])
    else:
        table = 7
        allocation_ok = (code[5]==0x52800200 and code[6]>>26==0x25
                         and resolve(image,branch_target(a+24,code[6]))==symbols['__Znwm'])
    if (code[0]&0xff00001f!=0xb4000001 or code[1:5]!=(0xa9be4ff4,0xa9017bfd,0x910043fd,0xaa0103f3)
        or not allocation_ok or code[table]&0x9f00001f!=0x90000008 or code[table+1]&0xffc003ff!=0x91000108
        or code[table+2:table+9]!=(0x91004108,0xa9004c08,0xa9417bfd,0xa8c24ff4,0xd65f03c0,0xd2800000,0xd65f03c0)):
        raise ValueError('display ABI: reusable profile FIFO wrapper changed')
    wrapper_vtable=adrp_target(a+4*table,code[table])+((code[table+1]>>10)&4095)+16
    factories['9']={'class':'Plain borrowed FIFO wrapper','entry':hex(a),'instance_size':16,'vtable':hex(wrapper_vtable)}
    return {'entry_slot':pipe['slots'].index(entry),'native_getter':hex(entry+36),'profile_field':field,'native_factory':hex(factory),
            'native_object':hex(object),'native_vtable':hex(vtable),'virtual_count':31,
            'instance_size':size,'override_counter':counter,'native_feature_flags':flags,
            'reused_factories':factories,'source_factories':[8,13],
            'added_native_null_factory_slot':20,'source_routing_slots':[21,22]}


def emit_profile_header(contract: dict,directory: Path) -> dict:
    header='''/* Generated from the selected iOS 13 SoC profile protocol. */
#pragma once
#include <stddef.h>
#include <stdint.h>
class OSObject;
extern "C" OSObject *n51_profile_aap(void *);
extern "C" void *n51_profile_fifo(void *,void *);
extern "C" OSObject *n51_profile_dither(void *);
extern "C" OSObject *n51_profile_dpb(void *);
namespace N51ProfileABI {
'''
    for key in ('virtual_count','instance_size','override_counter','profile_field'):
        header+=f'constexpr unsigned {key}={contract[key]};\n'
    header+='''inline bool install(void *owner,void *profile) {
    if(!owner)return false;
    __builtin_memcpy(static_cast<uint8_t *>(owner)+profile_field,&profile,sizeof(profile));return true;
}
inline void *current(const void *owner) {
    if(!owner)return nullptr;
    void *profile;__builtin_memcpy(&profile,static_cast<const uint8_t *>(owner)+profile_field,sizeof(profile));return profile;
}
}
'''
    directory.mkdir(parents=True,exist_ok=True)
    (directory/'NativeProfileABI.h').write_text(header)
    bindings={}
    for slot,label in ((7,'aap'),(9,'fifo'),(11,'dither'),(12,'dpb')):
        bindings['_n51_profile_'+label]=contract['reused_factories'][str(slot)]['entry']
    return {'symbols':bindings,**contract}
