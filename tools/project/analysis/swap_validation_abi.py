"""Common validation helpers; the H4-specific rules stay in restored source."""
import struct
from pathlib import Path

from project.analysis.native_abi import canonical_moves, branch_target, match_instructions
from project.analysis.legacy_framebuffer_swap import legacy_completion
from project.analysis.pmgr_abi import resolve
from project.analysis.swap_abi import swap_contract


def swap_validation_contract(image, classes, completion_slot=None):
    pipe=classes['AppleDisplayPipe']
    packed=pipe['super']=='IOMobileFramebufferLegacy'
    if completion_slot is None:
        completion_slot=legacy_completion(image,classes)['entry_slot'] if packed else 249
    slot=completion_slot+1
    parent=pipe['slots'][slot]
    call=parent+(60 if packed else 68);word=image.word(call)
    if word&0xfc000000!=0x94000000:
        raise ValueError('display ABI: common swap active-layer call changed')
    active=resolve(image,branch_target(call,word))
    a=struct.unpack('<25I',canonical_moves(image.read(active,100)))
    if packed:
        pattern=('d10083ff a9017bfd 910043fd b4000001/ff00001f b9400028/ffc003ff 1ac22508 '
                 '36000008/fff8001f 91000029/ffc003ff 93407c48 8b080d29 f9400129/ffc003ff '
                 'b4000009/ff00001f 91000029/ffc003ff 8b081129 b940092a 3400000a/ff00001f '
                 'b9400d29 34000009/ff00001f 91000029/ffc003ff 8b081128 b9400909 34000009/ff00001f '
                 'b9400d08 34000008/ff00001f 52800020')
        fields=swap_contract(image,classes)['fields']
        imm=lambda i:a[i]>>10 & 4095
        if (not match_instructions([(active,image.read(active,100))],pattern) or imm(4)*4!=fields['enabled']
            or imm(7)+imm(10)*8!=fields['surface'] or imm(12)!=fields['source'] or imm(18)!=fields['destination']):
            raise ValueError('display ABI: packed active-layer fields differ from the swap producer')
    elif a!=(0xd10083ff,0xa9017bfd,0x910043fd,0xb4000441,0xb9416828,0x52800029,
        0x1ac22129,0x6a09011f,0x540003a0,0x93407c48,0x8b080c29,0xf9401129,
        0xb4000329,0x8b081029,0xb940412a,0x3400014a,0xb9404529,0x34000109,
        0x8b081028,0xb9408909,0x34000169,0xb9408d08,0x34000128,0x52800020,0x1400000e):
        raise ValueError('display ABI: common swap active-layer fields changed')
    region=classes['AppleH7DisplayPipe']['slots'][len(pipe['slots'])]
    direct_format = image.darwin_version.startswith('Darwin Kernel Version 21.')
    args=('aa1303e0 aa1403e1 aa1503e2 94000000/fc000000 34000000/ff00001f aa1603e0 '
          '94000000/fc000000')
    if direct_format:
        args=('aa1303e0 aa1503e1 aa1603e2 94000000/fc000000 34000000/ff00001f aa1703e0 '
              '94000000/fc000000')
    hits=match_instructions([(region,image.read(region,116))],args)
    if not packed:
        hits+=match_instructions([(region,image.read(region,116))],
            'aa1503e2 aa1303e0 aa1403e1 94000000/fc000000 34000000/ff00001f aa1603e0 94000000/fc000000')
    if len(hits)!=1 or resolve(image,branch_target(hits[0]+12,image.word(hits[0]+12)))!=active:
        raise ValueError('display ABI: RGB surface predicate client changed')
    rgb=resolve(image,branch_target(hits[0]+24,image.word(hits[0]+24)))
    if direct_format:
        validator = direct_surface_validator(image, rgb)
    else:
        validator = legacy_surface_validator(image, rgb)
    return {'slot':slot,'parent_entry':hex(parent),'surface_parameters_slot':slot+1,
        'entries':{'swap_layer_active':hex(active),'surface_is_rgb':hex(rgb),
                   'surface_layer_format':hex(validator)},
        'source_rules':['RGB active-region intersection','H4 UI no-downscale',
                        'Video minimum source 32x16','H4 bandwidth','UI Y-flip/video identity transforms'],
        'h7_active_layer_limit_imported':False,'h7_hardware_or_tail_imported':False}


def legacy_surface_validator(image, rgb):
    # This complete leaf reads only the common IOSurface format word.
    rgb_words=(0xb940a408,0x52800020,0x52884809,0x72aa48e9,0x6b09011f,0x540001cc,
        0x5288e829,0x72a82a49,0x6b09011f,0x540002ec,0x52868689,0x72a68689,
        0x6b09011f,0x5286a629,0x72a6a6a9,0x7a491104,0x5287a629,0x72a7a7a9,
        0x1400001f,0x52870de9,0x72aee629,0x6b09011f,0x5400026c,0x52884829,
        0x72aa48e9,0x6b09011f,0x528c2709,0x72ac4669,0x7a491104,0x52860e09,
        0x72aee629,0x14000012,0x5288e849,0x72a82a49,0x6b09011f,0x528a4829,
        0x72a848e9,0x7a491104,0x5286c6a9,0x72a986a9,0x14000009,0x52870e09,
        0x72aee629,0x6b09011f,0x52860e49,0x72aee669,0x7a491104,0x52860c29,
        0x72aee689,0x7a491104,0x54000041,0xd65f03c0,0x52800000,0xd65f03c0)
    if canonical_moves(image.read(rgb,216))!=struct.pack('<54I',*rgb_words):
        raise ValueError('display ABI: RGB format predicate changed')
    prefix=struct.pack('<9I',0xd10103ff,0xa90157f6,0xa9024ff4,0xa9037bfd,0x9100c3fd,
        0xaa0203f4,0xaa0103f5,0xaa0003f3,0xb940a420)
    candidates=[]
    for start,size in image.regions('com.apple.driver.AppleH7ADBE0')[0]:
        data=canonical_moves(image.read(start,size));offset=data.find(prefix)
        while offset>=0:
            if offset%4==0:
                w=struct.unpack_from('<17I',data,offset)
                if (w[9]&0xfc000000==0x94000000 and w[10:]==(0x37001b40,0xb940a6a8,
                    0x52800020,0x52868669,0x72ae0cc9,0x6b09011f,0x540002ed)):
                    candidates.append(start+offset)
            offset=data.find(prefix,offset+4)
    if len(candidates)!=1:
        raise ValueError('display ABI: common format/layer validator absent or ambiguous')
    return candidates[0]


def direct_surface_validator(image, rgb):
    # Darwin 21 reads the same format word through IOSurface's direct getter.
    predicate = ('a9bf7bfd 910003fd 94000000/fc000000 aa0003e8 52800020 52884809 72aa48e9 '
                 '6b09011f 5400020c 5288e829 72a82a49 6b09011f 5400036c 52868689 72a68689 '
                 '6b09011f 540005c0 5286a629 72a6a6a9 6b09011f 54000540 5287a629 72a7a7a9 '
                 '14000025 52870de9 72aee629 6b09011f 540002ec 52884829 72aa48e9 6b09011f '
                 '540003e0 528c2709 72ac4669 6b09011f 54000360 52860e09 72aee629 14000016 '
                 '5288e849 72a82a49 6b09011f 54000280 528a4829 72a848e9 6b09011f 54000200 '
                 '5286c6a9 72a986a9 1400000b 52870e09 72aee629 6b09011f 54000120 52860e49 '
                 '72aee669 6b09011f 540000a0 52860c29 72aee689 6b09011f 54000061 a8c17bfd '
                 'd65f03c0 52800000 17fffffd')
    if not match_instructions([(rgb, image.read(rgb, 264))], predicate):
        raise ValueError('display ABI: RGB format predicate changed')

    def callee(pc):
        return resolve(image, branch_target(pc, image.word(pc)))

    getter = callee(rgb + 8)
    if image.read(getter, 8) != struct.pack('<2I', 0xb940a400, 0xd65f03c0):
        raise ValueError('display ABI: RGB format getter changed')
    prefix = ('d10103ff a90157f6 a9024ff4 a9037bfd 9100c3fd aa0203f4 aa0103f5 aa0003f3 '
              'aa0103e0 94000000/fc000000 94000000/fc000000 37000000/fff8001f aa1503e0 '
              '94000000/fc000000 aa0003e8 52800020 52868669 72ae0cc9 6b09011f 540002ed')
    regions = [(pc, image.read(pc, size)) for pc, size in image.regions('com.apple.driver.AppleH7ADBE0')[0]]
    matches = [pc for pc in match_instructions(regions, prefix)
               if callee(pc + 36) == getter and callee(pc + 52) == getter]
    if len(matches) != 1:
        raise ValueError('display ABI: common format/layer validator absent or ambiguous')
    return matches[0]


def emit_swap_validation_header(contract,directory: Path):
    directory.joinpath('NativeSwapValidation.h').write_text('''/* Common selected-provider validation, without H7 hardware policy. */
#pragma once
#include <IOKit/IOService.h>
class N51NativeDisplayPipe;
extern "C" bool n51_display_swap_layer_active(N51NativeDisplayPipe *,const void *,UInt32);
extern "C" bool n51_display_surface_is_rgb(OSObject *);
extern "C" bool n51_display_surface_layer_format(N51NativeDisplayPipe *,OSObject *,UInt32);
''')
