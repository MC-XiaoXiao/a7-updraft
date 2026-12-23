"""Recover the IOMFBSwapIORequest fields read by the three H4 layers."""
from __future__ import annotations

from pathlib import Path
import json
import struct

from project import ROOT
from project.analysis.native_abi import ProviderImage, match_instructions


def packed_swap_fields(image, classes):
    build = '19H422' if image.darwin_version.startswith('Darwin Kernel Version 21.') else '18H17'
    groups = json.loads((ROOT / f'drivers/display/abi/{build}/swap-fields.json').read_text())
    base, size = image.section('com.apple.iokit.IOMobileGraphicsFamily', b'__TEXT_EXEC', b'__text')
    text = image.read(base, size)
    # The same method copies the input's source/destination rectangles,
    # clips and retained surface pointers into the kernel swap request.
    geometry = match_instructions([(base, text)], groups['geometry']['instructions'])
    if len(geometry) != 1:
        raise ValueError('display ABI: legacy framebuffer rectangle producer absent or ambiguous')
    slots = classes['IOMobileFramebufferLegacy']['slots']
    start = max(entry for entry in slots if base <= entry <= geometry[0])
    end = min((entry for entry in slots if start < entry < base + size), default=base + size)
    method = [(start, image.read(start, end - start))]
    fields, evidence = {}, {}
    for name, group in groups.items():
        matches = match_instructions(method, group['instructions'])
        if len(matches) != 1:
            raise ValueError(f'display ABI: legacy framebuffer {name} copy absent or ambiguous')
        where = evidence[name] = matches[0]
        for field, operand in group['fields'].items():
            instruction = image.word(where + 4 * operand['instruction'])
            fields[field] = (instruction >> 10 & 4095) * operand['scale']
    if fields.pop('frame_height') != fields['frame_size'] + 4:
        raise ValueError('display ABI: swap frame dimensions are not contiguous')
    return start, slots, evidence, fields


def swap_contract(image: ProviderImage, classes: dict) -> dict:
    request,object=classes['IOMFBSwapIORequest'],classes['OSObject']
    if (request['super']!='OSObject' or request['instance_size']<612
        or any(request['slots'][slot]!=object['slots'][slot] for slot in (4,5))):
        raise ValueError('display ABI: native swap request reference ownership changed')
    if classes.get('AppleDisplayPipe', {}).get('super') == 'IOMobileFramebufferLegacy':
        producer, slots, evidence, fields = packed_swap_fields(image, classes)
    else:
        producer, slots, evidence, fields = framebuffer_swap_fields(image, classes)
    # Surface pointers precede the rectangles on 17H35 and follow the clips
    # on 18H17. Include the last byte decodeSwap can read on either layout.
    widths = {'surface': 3 * 8, 'source': 3 * 16, 'window_option': 3 * 4, 'sample_phase': 3 * 4,
              'destination': 3 * 16, 'transform': 3 * 4, 'clip_count': 3 * 4, 'clips': 3 * 4 * 16,
              'enabled': 4, 'background': 4, 'frame_size': 8, 'tag': 4, 'video_components': 4 * 2}
    minimum = max(fields[key] + width for key, width in widths.items())
    return {'producer':hex(producer),'producer_slot':slots.index(producer),'fields':fields,
            'ownership':{'class':'IOMFBSwapIORequest','super':'OSObject','instance_size':request['instance_size'],
                         'retain_slot':4,'release_slot':5,'retain':hex(request['slots'][4]),'release':hex(request['slots'][5])},
            'minimum_accessed_bytes':minimum,'maximum_clips':4,
            'evidence':{name:hex(address) for name,address in evidence.items()}}


def framebuffer_swap_fields(image, classes):
    regions,_=image.regions('com.apple.iokit.IOMobileGraphicsFamily')
    patterns={
        'geometry':[0x8b1c12aa,0x3dc01540,0x8b1c110b,0x3c838160,
                    0x8b1c0aa9,0xb940812c,0x8b1c090d,0xb90069ac,
                    0xb9408d2c,0xb90075ac,0x3cc98140,0x3d802160],
        'transform_and_clips':[0x8b1c0aa8,0xb940d909,0x1200092a,0xf94017e9,
                               0x8b1c092c,0xb900b18a,0xb941010a,0x7100115f,
                               0x1a99314b,0xb901998b],
        'clip_array':[0x8b1c192c,0x9106918c,0xaa1b03ed,0x3cc105a0,0x3c810580],
        'surface':[0xf94017e8,0x8b1c0d08,0xf9001100],
        'enabled':[0xb940caa9,0xb9016909],
        'frame':[0xf9406aa9,0xf900b909,0xb940f6a9,0xb9017d09,0xf945f669,0xf900c109],
        'video_components':[0xf94017e8,0x3cce42a0,0x3d804100],
    }
    evidence={}
    for name,words in patterns.items():
        pattern=struct.pack('<'+'I'*len(words),*words)
        matches=[]
        for start,size in regions:
            code=image.read(start,size)
            matches += [start+index for index in range(0,len(code)-len(pattern)+1,4)
                        if code[index:index+len(pattern)]==pattern]
        if len(matches)!=1:
            raise ValueError(f'display ABI: native swap producer {name} absent or ambiguous')
        evidence[name]=matches[0]
    # All copies must belong to the same native IOMobileFramebuffer method,
    # rather than unrelated matching stores elsewhere in the collection.
    slots=classes['IOMobileFramebuffer']['slots']
    owners={max((a for a in slots if a<=address),default=0) for address in evidence.values()}
    if len(owners)!=1:
        raise ValueError('display ABI: native swap producer copies have different owners')
    producer=owners.pop()
    if not producer or max(evidence.values())-producer>8192:
        raise ValueError('display ABI: native swap producer exceeds checked method bound')
    geometry,clips,frame=patterns['geometry'],patterns['transform_and_clips'],patterns['frame']
    fields={
        'surface':((patterns['surface'][-1]>>10)&4095)*8,
        'source':(geometry[3]>>12)&511,
        'window_option':((geometry[7]>>10)&4095)*4,
        'sample_phase':((geometry[9]>>10)&4095)*4,
        'destination':((geometry[11]>>10)&4095)*16,
        'transform':((clips[5]>>10)&4095)*4,
        'clip_count':((clips[9]>>10)&4095)*4,
        'clips':(patterns['clip_array'][1]>>10)&4095,
        'enabled':((patterns['enabled'][1]>>10)&4095)*4,
        'background':((frame[1]>>10)&4095)*8,
        'frame_size':((frame[5]>>10)&4095)*8,
        'tag':((frame[3]>>10)&4095)*4,
        'video_components':((patterns['video_components'][2]>>10)&4095)*16,
    }
    return producer, slots, evidence, fields


def emit_swap_header(contract: dict,directory: Path) -> None:
    header='''/* Generated from the selected swap producer's verified copies.
 * This describes an accessed prefix, not a replacement native request class.
 */
#pragma once
namespace N51DisplayABI {
'''
    for name,offset in contract['fields'].items():
        header+=f'constexpr unsigned Swap_{name}_field = {offset};\n'
    header+=f'constexpr unsigned Swap_minimum_bytes = {contract["minimum_accessed_bytes"]};\n'
    header+='} // namespace N51DisplayABI\n'
    directory.mkdir(parents=True,exist_ok=True)
    (directory/'NativeSwapABI.h').write_text(header)
