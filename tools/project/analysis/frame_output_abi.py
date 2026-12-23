"""Recover common iOS 13 output policy; never import H7 register programming."""
from pathlib import Path
import struct

from project.analysis.native_abi import canonical_moves, branch_target,match_instructions
from project.analysis.pmgr_abi import resolve


def frame_output_contract(image,classes,completion,restore):
    regions,_=image.regions('com.apple.driver.AppleH7ADBE0')
    code=[(base,struct.unpack('<'+'I'*(size//4),canonical_moves(image.read(base,size//4*4)))) for base,size in regions]
    parent=classes[classes['AppleDisplayPipe']['super']]
    legacy=parent['name']=='IOMobileFramebufferLegacy'
    # With a parent beyond the byte-load immediate range, the byte fields
    # addressed by these clients use a register offset instead.
    indirect_bytes=legacy and parent['instance_size']>4095
    def unique(pattern,label,changed_fields=(),changed_constants=()):
        found=[]
        for base,words in code:
            for index in range(len(words)-len(pattern)+1):
                if all(expected is None or words[index+i]==expected or (legacy and i in changed_fields
                       and words[index+i]&0xffc003ff==expected&0xffc003ff) or (i in changed_constants
                       and words[index+i]&0xffe0001f==expected&0xffe0001f) for i,expected in enumerate(pattern)):
                    found.append((base+4*index,words[index:index+len(pattern)]))
        if len(found)!=1:raise ValueError('display ABI: '+label+' absent or ambiguous')
        return found[0]

    color_call=[0xaa0203f4,0xaa0103f5,0xaa0003f3,0xf9400008,0xf9458108,0x52800001,
        0xaa1503e2,0xd63f0100,0x52800000]
    expanded_select=[0x7100011f,0x52800228,0x528001a9,0x1a880128]
    expanded_prefix=[0xd100c3ff,0xa9014ff4,0xa9027bfd,0x910083fd]
    inactive_prefix=[0xa9be4ff4,0xa9017bfd,0x910043fd,0xaa0003f3,None,None,0x340000a9]
    if indirect_bytes:
        setter,c=unique(color_call+[0x52800008,0x8b080268,0x39400109,0x6b15013f,0x540001c0,0x39000115],
            'common output color setter',(4,),changed_constants=(9,))
        color=c[9]>>5 & 65535
        expanded_client,e=unique([0x34000100,0x52800008,0x38686a88]+expanded_select,
            'expanded video range consumer',changed_constants=(1,))
        expanded=e[1]>>5 & 65535
        expanded_setter,s=unique(expanded_prefix+[0x52800008,0x8b080014,0x3900029f,0xf9400000,
            0xf9400008,0xf9408d08],'expanded video range property',(7,),changed_constants=(4,))
        expanded_written=s[4]>>5 & 65535
        inactive,b=unique(inactive_prefix+[0x340000a8,0xa9417bfd,0xa8c24ff4,0xd65f03c0,
            0x34000068,0x52800001,0x14000002,None,0xf9400268,0xf944ed08,0xaa1303e0,0xd63f0100,
            0xf9400268,0xf944e901,0xaa1303e0,0xa9417bfd,0xa8c24ff4,0xd61f0020],
            'common inactive frame wrapper',(16,20))
        off_load, prepare_slot, draw_slot=14,16,20
    else:
        setter,c=unique(color_call+[None,0x6b15011f,0x540001c0,None],'common output color setter',(4,))
        if c[9]&0xffc003ff!=0x39400268 or c[12]&0xffc003ff!=0x39000275:
            raise ValueError('display ABI: output color field access changed')
        color=(c[9]>>10)&4095
        if color!=(c[12]>>10)&4095:raise ValueError('display ABI: output color clients disagree')
        expanded_client,e=unique([0x340000e0,None]+expanded_select,'expanded video range consumer')
        if e[1]&0xffc003ff!=0x394002a8:raise ValueError('display ABI: expanded video range load changed')
        expanded=(e[1]>>10)&4095
        expanded_setter,s=unique(expanded_prefix+[0xaa0003f3,None,0xf945d000,0xf9400008,0xf9408d08],
            'expanded video range property',(6,))
        if s[5]&0xffc003ff!=0x3900001f:raise ValueError('display ABI: expanded video range store changed')
        expanded_written=s[5]>>10 & 4095
        early=match_instructions([(pc,image.read(pc,n)) for pc,n in regions],
            'a9be4ff4 a9017bfd 910043fd aa0003f3 b9400009/ffc003ff b9400008/ffc003ff '
            '340000a9 340000e8 a9417bfd a8c24ff4 d65f03c0 340000e8 52800001 14000006 '
            'f9400268 f944ed08 52800001 14000004 b9400261/ffc003ff f9400268 f944ed08 '
            'aa1303e0 d63f0100 f9400268 f944e901 aa1303e0 a9417bfd a8c24ff4 d61f0020')
        if early:
            inactive,=early
            b=struct.unpack('<29I',image.read(inactive,116))
            off_load,prepare_slot,draw_slot=18,15,24
        else:
            inactive,b=unique(inactive_prefix+[0x340000e8,0xa9417bfd,0xa8c24ff4,0xd65f03c0,
            0x34000108,0x52800001,0x14000007,0xf9400268,0xf944ed08,0xaa1303e0,0x52800001,0x14000005,
            None,0xf9400268,0xf944ed08,0xaa1303e0,0xd63f0100,0xf9400268,0xf944e901,0xaa1303e0,
            0xa9417bfd,0xa8c24ff4,0xd61f0020],'common inactive frame wrapper',(15,21,25))
            if b[15]!=b[21]:raise ValueError('display ABI: inactive policy fields changed')
            off_load, prepare_slot, draw_slot=19,15,25
    if expanded_written!=expanded:raise ValueError('display ABI: expanded video range clients disagree')
    if (b[4]&0xffc003ff!=0xb9400009 or b[5]&0xffc003ff!=0xb9400008
        or b[off_load]&0xffc003ff!=0xb9400261 or b[prepare_slot]>>10!=(b[draw_slot]>>10)+1):
        raise ValueError('display ABI: inactive policy fields changed')
    off_color=((b[off_load]>>10)&4095)*4

    guard,g=unique([0xa9be4ff4,0xa9017bfd,0x910043fd,None,0x35000208,0xaa0003f3,
        0xf945a408,0xb50001a8,None,0xb5000168,None,0x35000128,0xf9400268,0xf9454108,
        0xaa1303e0,0xd63f0100,0x37000080],'common replay serialization guard',(6,13))
    if (g[3]&0xffc003ff!=0xb9400008 or g[8]&0xffc003ff!=0xf9400268
        or g[10]&0xffc003ff!=0xb9400268):raise ValueError('display ABI: replay serialization fields changed')
    dual_packet=((g[10]>>10)&4095)*4
    frame_client,f=unique([None,0x11000508,None,0x52800029,0x39000029,0x12003d08,
        0xb9000048,0xd65f03c0],'submitted frame counter')
    if f[0]&0xffc003ff!=0x79400008 or f[2]&0xffc003ff!=0x79000008:
        raise ValueError('display ABI: submitted frame counter access changed')
    submitted=((f[0]>>10)&4095)*2
    cache_reset=int(restore['memory_cache_entry'],16)
    resets=[pc for pc in classes['AppleH7DisplayPipe']['slots'] if image.word(pc+72)>>26==0b100101
            and resolve(image,branch_target(pc+72,image.word(pc+72)))==cache_reset]
    if len(resets)!=1:raise ValueError('display ABI: submitted frame counter reset absent or ambiguous')
    stores=[resets[0]+offset for offset in (20,32)
            if image.word(resets[0]+offset)==(0x7900001f | (submitted//2)<<10)]
    if len(stores)!=1 or submitted!=((f[2]>>10)&4095)*2:
        raise ValueError('display ABI: submitted frame counter clients disagree')

    cache_tail=[0x340000a8,0xaa1403e0,None,0xaa0003f5,0x14000002,0x12800015,
        0xd280001c if legacy else 0xd2800018]
    if indirect_bytes:
        cache_client,p=unique([0xaa0103f3,0xaa0003f4,0x52800008,0x38686808]+cache_tail,
            'cache-layer consumer',changed_constants=(2,))
        cache=p[2]>>5 & 65535
        call=6
    else:
        cache_client,p=unique([0xaa0103f3,0xaa0003f4,None]+cache_tail,'cache-layer consumer')
        if p[2]&0xffc003ff!=0x39400008:raise ValueError('display ABI: cache-layer consumer changed')
        cache=(p[2]>>10)&4095
        call=5
    if p[call]&0xfc000000!=0x94000000:raise ValueError('display ABI: cache-layer consumer changed')
    layer=resolve(image,branch_target(cache_client+4*call,p[call]))
    if indirect_bytes:
        fields,plane_call=four_layer_cache(image,layer)
    else:
        fields,plane_call=packed_cache_layer(image,layer) if legacy else framebuffer_cache_layer(image,layer)
    lower=parent['instance_size'];upper=classes['AppleDisplayPipe']['instance_size']
    if any(not lower<=field or field+size>upper for field,size in ((color,1),(expanded,1),(cache,1),(off_color,4),(dual_packet,4),(submitted,2))):
        raise ValueError('display ABI: output policy escapes common parent')
    spans=[set(range(field,field+size)) for field,size in ((color,1),(expanded,1),(cache,1),(off_color,4),(dual_packet,4),(submitted,2))]
    if any(a&b for i,a in enumerate(spans) for b in spans[i+1:]):
        raise ValueError('display ABI: output policy fields overlap')
    if (cache!=restore['memory_cache_fields'][0] or fields['pending']!=completion['pending_field']
        or fields['current_source']+16*fields.get('layer_count',3)>lower):
        raise ValueError('display ABI: output policy clients disagree')
    return {'color_field':color,'expanded_range_field':expanded,'off_color_field':off_color,'dual_packet_field':dual_packet,
        'inactive_power_fields':{'controller':((b[4]>>10)&4095)*4,'display':((b[5]>>10)&4095)*4},
        'queued_field':((g[8]>>10)&4095)*8,
        'submitted_frame_field':submitted,'submitted_frame_client':hex(frame_client),'submitted_frame_reset':hex(stores[0]),
        'expanded_range_consumer':hex(expanded_client),'expanded_range_setter':hex(expanded_setter),
        'cache_active_field':cache,'color_setter':hex(setter),'inactive_entry':hex(inactive),
        'serialization_guard':hex(guard),'cache_client':hex(cache_client),'cache_layer_entry':hex(layer),
        'cache_layer_fields':fields,'bytes_per_element_entry':hex(plane_call),
        'h7_hardware_imported':False}


def four_layer_cache(image,layer):
    # 19H422 queries plane count through IOSurface and considers four layers.
    pattern=(
        'a9ba6ffc a90167fa a9025ff8 a90357f6 a9044ff4 a9057bfd 910143fd aa0003f4 d2800018 '
        '52800019 12800013 f9400288/ffc003ff b4000108 b9400109/ffc003ff 9ad82529 360000a9 '
        '91000109/ffc003ff 8b180d28 91000108/ffc003ff 14000004 91000289/ffc003ff 8b180d28 '
        '91000108/ffc003ff 8b181129 9100013a/ffc003ff f9400115 b4000355 aa1503e0 94000000/fc000000 '
        '340000e0 aa1503e0 94000000/fc000000 aa0003f6 35000080 5280001b 1400000b 52800036 '
        '52800017 5280001b aa1503e0 aa1703e1 94000000/fc000000 0b1b001b 110006f7 6b1702df '
        '54ffff41 29412748 1b1b7d08 1b097d08 6b19011f 1a938313 1a998119 91000718 f100131f '
        '54fffaa1 aa1303e0 a9457bfd a9444ff4 a94357f6 a9425ff8 a94167fa a8c66ffc d65f03c0')
    if not match_instructions([(layer,image.read(layer,252))],pattern):
        raise ValueError('display ABI: Legacy four-layer cache selection changed')

    def field(index):
        return image.word(layer+4*index)>>10 & 4095

    def call(index):
        pc=layer+4*index
        return resolve(image,branch_target(pc,image.word(pc)))

    count, bytes_per_element = call(28), call(41)
    ranges,_=image.regions('com.apple.iokit.IOSurface')
    count_word=image.word(count)
    if (count!=call(31) or count_word&0xffc003ff!=0xb9400000 or image.word(count+4)!=0xd65f03c0
        or any(not any(base<=pc<base+size for base,size in ranges) for pc in (count,bytes_per_element))):
        raise ValueError('display ABI: Legacy IOSurface plane count interface changed')
    fields={'pending':field(11)*8,'enabled':field(13)*4,'pending_surface':field(16)+field(18),
            'pending_source':field(16)+field(24),'current_surface':field(20)+field(22),
            'current_source':field(20)+field(24),'plane_count':(count_word>>10 & 4095)*4,
            'plane_count_entry':hex(count),'layer_count':4}
    return fields,bytes_per_element


def packed_cache_layer(image,layer):
    pattern=('a9ba6ffc a90167fa a9025ff8 a90357f6 a9044ff4 a9057bfd 910143fd aa0003f4 d2800017 '
        '52800018 12800013 f9400288/ffc003ff b4000108 b9400109/ffc003ff 9ad72529 360000a9 '
        '91000109/ffc003ff 8b170d28 91000108/ffc003ff 14000004 91000289/ffc003ff 8b170d28 '
        '91000108/ffc003ff 8b171129 91000139/ffc003ff f9400115 b4000235 52800016 5280001a '
        'b94002bb/ffc003ff aa1503e0 aa1603e1 94000000/fc000000 0b1a001a 110006d6 6b1b02df '
        '54ffff43 29412728 1b1a7d08 1b097d08 6b18011f 1a9382f3 1a988118 910006f7 f1000eff '
        '54fffbc1 aa1303e0 a9457bfd a9444ff4 a94357f6 a9425ff8 a94167fa a8c66ffc d65f03c0')
    if not match_instructions([(layer,image.read(layer,216))],pattern):
        raise ValueError('display ABI: Legacy cache-layer selection changed')
    def field(i):
        return image.word(layer+4*i)>>10 & 4095
    fields={'pending':field(11)*8,'enabled':field(13)*4,'pending_surface':field(16)+field(18),
            'pending_source':field(16)+field(24),'current_surface':field(20)+field(22),
            'current_source':field(20)+field(24),'plane_count':field(29)*4}
    return fields,resolve(image,branch_target(layer+128,image.word(layer+128)))


def framebuffer_cache_layer(image,layer):
    h=struct.unpack('<58I',canonical_moves(image.read(layer,232)))
    expected=[0xa9ba6ffc,0xa90167fa,0xa9025ff8,0xa90357f6,0xa9044ff4,0xa9057bfd,
        0x910143fd,0xaa0003f4,0xd2800017,0x52800018,0x12800013,0x52800039,None,0xb4000149,
        None,0x9ad7232a,0xea08015f,0x540000c0,0x8b170d28,None,0x8b171129,None,0x14000005,
        None,0x8b170d28,0x8b171129,None,0xf9400115,0xb4000275,0x52800016,0x5280001b,
        None,0x7100011f,0x1a9f151c,None,None,None,0x0b1b001b,0x110006d6,
        0x6b1c02df,0x54ffff43,0x29412748,0x1b1b7d08,0x1b097d08,0x6b18011f,0x1a9382f3,
        0x1a988118,0x910006f7,0xf1000eff,0x54fffb61,0xaa1303e0,0xa9457bfd,0xa9444ff4,
        0xa94357f6,0xa9425ff8,0xa94167fa,0xa8c66ffc,0xd65f03c0]
    masks={12:(0xffc003ff,0xf9400289),14:(0xffc003ff,0xb9400128),
           19:(0xffc003ff,0x91000108),21:(0xffc003ff,0x9100013a),
           23:(0xffc003ff,0x91000289),26:(0xffc003ff,0x9100013a),
           31:(0xffc003ff,0xb94002a8),36:(0xfc000000,0x94000000)}
    if (h[34:36] not in ((0xaa1503e0,0xaa1603e1),(0xaa1603e1,0xaa1503e0))
        or any(value is not None and h[i]!=value for i,value in enumerate(expected))
        or any(h[i]&mask!=value for i,(mask,value) in masks.items())):
        raise ValueError('display ABI: common cache-layer selection changed')
    fields={'pending':((h[12]>>10)&4095)*8,'enabled':((h[14]>>10)&4095)*4,
        'pending_surface':(h[19]>>10)&4095,'pending_source':(h[21]>>10)&4095,
        'current_surface':(h[23]>>10)&4095,'current_source':((h[23]>>10)&4095)+((h[26]>>10)&4095),
        'plane_count':((h[31]>>10)&4095)*4}
    return fields,resolve(image,branch_target(layer+144,h[36]))


def emit_frame_output_header(contract,directory: Path):
    header='''/* Common output policy recovered from the selected iOS 13 provider.
 * The owner holds its swap gate. H7 register programming is never called.
 */
#pragma once
#include <stdint.h>
namespace N51DisplayABI {
'''
    for name,key,kind in (('outputColorMethod','color_field','uint8_t'),('displayOffColor','off_color_field','uint32_t'),
                          ('dualPacketMode','dual_packet_field','uint32_t'),('memoryCacheActive','cache_active_field','uint8_t'),
                          ('expandedVideoRange','expanded_range_field','uint8_t')):
        header+=f'''inline {kind} {name}(const void *owner) {{
    {kind} value;__builtin_memcpy(&value,static_cast<const uint8_t *>(owner)+{contract[key]},sizeof(value));return value;
}}
'''
    header+=f'''inline void setSubmittedFrame(void *owner,uint16_t value) {{
    __builtin_memcpy(static_cast<uint8_t *>(owner)+{contract['submitted_frame_field']},&value,sizeof(value));
}}
'''
    (directory/'NativeFrameOutputABI.h').write_text(header+'}\n')
