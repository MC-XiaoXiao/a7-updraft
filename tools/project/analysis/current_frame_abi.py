"""Recover the selected IOMFB parent's current surface/geometry copies.

Current state belongs to IOMobileFramebuffer, not the controller's H7 tail.
The source H4 uses it when restoring scanout without a pending request.
"""
from __future__ import annotations

from pathlib import Path
import struct

from project.analysis.native_abi import canonical_moves, ProviderImage, match_instructions


def legacy_current_frame(image,classes,completion,swap):
    entry=int(completion['surface_transfer'],16)
    regions=[(entry,image.read(entry,0x4d8))]
    fields={'background':completion['background_field']}
    evidence={}
    def one(name,pattern):
        hits=match_instructions(regions,pattern)
        if len(hits)!=1:
            raise ValueError(f'display ABI: Legacy current frame {name} absent or ambiguous')
        evidence[name]=hex(hits[0])
        return hits[0]

    # Each load addresses the selected request. Identify its destination
    # from the paired store inside the three-layer transfer loop.
    pending=f"{0xf9400109 | (completion['pending_field']//8 << 10):08x}"
    def request(name):
        return f"{0x91000129 | (swap['fields'][name] << 10):08x}"
    def pair(name,pattern,index):
        pc=one(name,pattern.format(pending=pending,source=request(name)))
        fields[name]=image.word(pc+4*index)>>10 & 4095

    one('three_layer_loop','b85f43a8 71000d1f 5400000a/ff00001f f94007e8 '+pending)
    one('layer_mask',pending+f" {0xb940012a | (swap['fields']['enabled']//4 << 10):08x} "
        'b85f43ab 5280002c 1acb218b 0a0b014a 3400000a/ff00001f')
    pair('surface','{pending} {source} b89f43aa f86a7929 9100010a/ffc003ff b89f43ab 8b0b0d4a f9000149',4)
    for name,index,store in (('source','b89f43ad','3cad7960'),('destination','b89f43ac','3cac7960')):
        pair(name,'{pending} {source} b89f43aa 9100010b/ffc003ff '+index+' 3cea7920 '+store,3)
    for name,load,store in (('transform','b86a792c','b82a792c'),('window_option','b86a792c','b82a792c'),
                            ('sample_phase','bc6a7921','bc2a7921'),('clip_count','b86a792d','b82a792d')):
        pair(name,'{pending} {source} b89f43aa '+load+' 91000109/ffc003ff b89f43aa '+store,4)
    pair('video_components','b85f43ac 7100099f 540000e1 f94007e8 {pending} {source} '
         '9100010a/ffc003ff 3dc00120 3d800140',6)
    pair('clips','91000109/ffc003ff b89f43aa 8b0a1920 {pending} {source} b89f43aa 8b0a1921 '
         'd2800802 92800003 94000000/fc000000',0)
    release=one('release_previous','f94007e8 91000101/ffc003ff b85f43a2 aa0803e0 94000000/fc000000')
    block=image.word(release+4)>>10 & 4095
    if fields['source']-block!=swap['fields']['source']-classes['OSObject']['instance_size']:
        raise ValueError('display ABI: Legacy current payload disagrees with the request prefix')

    frame=int(swap['evidence']['frame'],16)+0x30
    shape='f94077e9 b940012c/ffc003ff f940190a b900014c/ffc003ff b940012c/ffc003ff f940190a b900014c/ffc003ff'
    if not match_instructions([(frame,image.read(frame,28))],shape):
        raise ValueError('display ABI: Legacy current frame dimensions producer changed')
    def scalar(pc):
        return (image.word(pc)>>10 & 4095)*4
    fields['frame_size']=scalar(frame+4)
    if (scalar(frame+16)!=fields['frame_size']+4 or scalar(frame+12)!=swap['fields']['frame_size']
        or scalar(frame+24)!=swap['fields']['frame_size']+4):
        raise ValueError('display ABI: Legacy current frame dimensions disagree')
    evidence['frame_size']=hex(frame+4)
    return legacy_current_frame_record(classes, entry, fields, block, evidence)


def legacy_current_frame_21(image, classes, completion, swap):
    entry = int(completion['surface_transfer'], 16)
    regions = [(entry, image.read(entry, 0x4d8))]
    fields = {'background': completion['background_field']}
    evidence = {}

    def one(name, pattern):
        hits = match_instructions(regions, pattern)
        if len(hits) != 1:
            raise ValueError(f'display ABI: Legacy current frame {name} absent or ambiguous')
        evidence[name] = hex(hits[0])
        return hits[0]

    def offset(pc):
        return image.word(pc) >> 10 & 4095

    def pending(reg):
        return f"{0xf9400100 | (completion['pending_field']//8 << 10) | reg:08x}"

    def request(name, opcode=0x91000129):
        return f"{opcode | (swap['fields'][name] << 10):08x}"

    one('four_layer_loop', 'b85f43a8 71001108 5400000a/ff00001f 14000001 f9400fe8 ' + pending(8))
    enabled = 0xb9400108 | (swap['fields']['enabled']//4 << 10)
    one('layer_mask', pending(8) + f' {enabled:08x} b85f43aa 52800029 1aca2129 0a090108 34000008/ff00001f')
    release = one('release_previous', 'f9400fe0 91000001/ffc003ff b85f43a2 94000000/fc000000')
    block = offset(release + 4)

    def pair(name, pattern, index, *, request_opcode=0x91000129, pending_reg=9, mov=False):
        where = one(name, pattern.format(pending=pending(pending_reg), source=request(name, request_opcode)))
        operand = where + 4 * index
        fields[name] = image.word(operand) >> 5 & 65535 if mov else offset(operand)

    pair('surface', '{pending} {source} b89f43aa f86a7929 9100010a/ffc003ff b89f43ab f82b7949', 4)
    for name in ('source', 'destination'):
        pair(name, '{pending} {source} b89f43ac 91000109/ffc003ff b89f43aa 3cec7960 3caa7920', 3,
             request_opcode=0x9100012b)
    for name in ('transform', 'window_option', 'clip_count'):
        pair(name, '{pending} {source} b89f43aa b86a7929 9100010a/ffc003ff b89f43ab b82b7949', 4)
    pair('sample_phase', '{pending} {source} b89f43aa bc6a7920 d2800009/ffe0001f 8b090108 b89f43a9 bc297900', 4,
         mov=True)
    pair('video_components', 'b85f43a8 71000908 54000001/ff00001f 14000001 f9400fe8 {pending} {source} '
         '91000108/ffc003ff 3dc00120 3d800100', 7)
    pair('clips', '91000109/ffc003ff b89f43aa 8b0a1920 {pending} {source} b89f43a9 8b091901 '
         'd2800802 92800003 94000000/fc000000', 0, request_opcode=0x91000108, pending_reg=8)
    if fields['source'] - block != swap['fields']['source'] - classes['OSObject']['instance_size']:
        raise ValueError('display ABI: Legacy current payload disagrees with the request prefix')

    frame = int(swap['evidence']['frame'], 16) + 0x30
    shape = ('b9400008/ffc003ff f940192a b9000148/ffc003ff b9400008/ffc003ff f940192a '
             'b9000148/ffc003ff f9403528')
    if not match_instructions([(frame, image.read(frame, 28))], shape):
        raise ValueError('display ABI: Legacy current frame dimensions producer changed')
    fields['frame_size'] = offset(frame) * 4
    if (offset(frame + 12) * 4 != fields['frame_size'] + 4
        or offset(frame + 8) * 4 != swap['fields']['frame_size']
        or offset(frame + 20) * 4 != swap['fields']['frame_size'] + 4):
        raise ValueError('display ABI: Legacy current frame dimensions disagree')
    evidence['frame_size'] = hex(frame)
    return legacy_current_frame_record(classes, entry, fields, block, evidence)


def legacy_current_frame_record(classes, entry, fields, block, evidence):
    widths={'surface':24,'source':48,'destination':48,'transform':12,'window_option':12,
            'sample_phase':12,'clip_count':12,'clips':192,'video_components':16,'background':4,'frame_size':8}
    end=max(offset+widths[name] for name,offset in fields.items())
    if end>classes['IOMobileFramebufferLegacy']['instance_size']:
        raise ValueError('display ABI: Legacy current state escapes its framebuffer')
    return {'transfer':hex(entry),'fields':fields,'minimum_accessed_bytes':end,'payload_base':block,
            'evidence':evidence,'scope':'Borrowed Legacy framebuffer state under the native swap gate'}


def current_frame_contract(image: ProviderImage,classes: dict,completion: dict,swap: dict) -> dict:
    if classes['AppleDisplayPipe']['super']=='IOMobileFramebufferLegacy':
        if image.darwin_version.startswith('Darwin Kernel Version 21.'):
            return legacy_current_frame_21(image,classes,completion,swap)
        return legacy_current_frame(image,classes,completion,swap)
    entry=int(completion['surface_transfer'],16)
    code=canonical_moves(image.read(entry,544));evidence={}
    def unique(label: str,pattern: list[tuple[int,int]]) -> list[int]:
        matches=[]
        for offset in range(0,len(code)-4*len(pattern)+1,4):
            words=struct.unpack_from('<'+'I'*len(pattern),code,offset)
            if all(word&mask==value for word,(value,mask) in zip(words,pattern)):
                matches.append((entry+offset,words))
        if len(matches)!=1:
            raise ValueError(f'display ABI: current frame {label} absent or ambiguous')
        address,words=matches[0];evidence[label]=hex(address);return words
    imm12=lambda word:(word>>10)&4095
    initial=unique('cursors',[(0x91000015,0xffc003ff),(0x91000008,0xffc003ff),
        (0xf90007e8,0xffffffff),(0x91000019,0xffc003ff),(0x9100001a,0xffc003ff),
        (0x5280001b,0xffe0001f),(0x5280001c,0xffe0001f),(0x52800038,0xffffffff)])
    surfaces=unique('surface',[(0xf9400268,0xffc003ff),(0x8b140d08,0xffffffff),
        (0xf9400109,0xffc003ff),(0xb4000009,0xff00001f)])
    surface_store=unique('surface_store',[(0xf940014a,0xffc003ff),(0xf900012a,0xffc003ff),
        (0xf940026a,0xffc003ff),(0x8b1b014a,0xffffffff),(0xd100014a,0xffc003ff),
        (0x3dc00140,0xffffffff),(0x3cbb6a60,0xffffffff)])
    style=unique('style',[(0xb940016c,0xffc003ff),(0xb900010c,0xffc003ff),
        (0xb940016c,0xffc003ff),(0xb900010c,0xffc003ff),
        (0xb940016b,0xffc003ff),(0xb900010b,0xffc003ff)])
    video=unique('video',[(0xf1000a9f,0xffffffff),(0x54000081,0xffffffff),
        (0x3dc00140,0xffc003ff),(0xf94007eb,0xffffffff),(0x3d800160,0xffffffff)])
    destination=unique('destination',[(0x8b1b026b,0xffffffff),(0x9100016b,0xffc003ff),
        (0x8b1b014a,0xffffffff),(0xd100014a,0xffc003ff),
        (0x3dc00140,0xffffffff),(0x3d800160,0xffffffff)])
    clips=unique('clips',[(0xb940014a,0xffc003ff),(0xb900010a,0xffc003ff),
        (0x8b1c026a,0xffffffff),(0x8b1c0129,0xffffffff),(0xd1000129,0xffc003fd)])
    loads=int(evidence['clips'],16)+20
    delta=imm12(clips[4])
    if clips[4]&31==11:
        sequence=(0x3dc00160,0xd100012b|(delta-16)<<10,0x3dc00161,0xd100012b|(delta-32)<<10,
                  0x3dc00162,0xd1000129|(delta-48)<<10,0x3dc00123)
    else:
        sequence=(0xad400520,0xad410d22)
    sequence+=(0xad010d42,0xad000540)
    if image.read(loads,4*len(sequence))!=struct.pack(f'<{len(sequence)}I',*sequence):
        raise ValueError('display ABI: current frame clip copy changed')
    unique('three_layer_loop',[(0x91000694,0xffffffff),(0x9100437b,0xffffffff),
        (0x9101039c,0xffffffff),(0xf1000e9f,0xffffffff),(0x54000001,0xff00001f)])
    source=(initial[5]>>5)&65535
    clip_array=(initial[6]>>5)&65535
    fields={'surface':imm12(initial[0]),'source':source,
        'destination':source+imm12(destination[1]),
        'transform':imm12(style[1])*4,'window_option':imm12(style[3])*4,
        'sample_phase':imm12(style[5])*4,'clip_count':imm12(clips[1])*4,
        'clips':clip_array,'video_components':imm12(initial[1]),
        'background':completion['background_field']}
    copied={'surface':imm12(surfaces[2])*8,'source':source-imm12(surface_store[4]),
        'destination':source-imm12(destination[3]),'transform':imm12(style[0])*4,
        'window_option':imm12(style[2])*4,'sample_phase':imm12(style[4])*4,
        'clip_count':imm12(clips[0])*4,'clips':clip_array-imm12(clips[4]),
        'video_components':imm12(video[2])*16}
    # Independently recovered producer offsets must be exactly what this
    # completion helper consumes. A changed copy cannot silently select an
    # unrelated same-width field inside the common parent.
    if (any(offset!=swap['fields'][name] for name,offset in copied.items())
        or fields['surface']!=imm12(surface_store[1])*8
        or imm12(surfaces[0])*8!=completion['pending_field']
        or imm12(surface_store[2])*8!=completion['pending_field']):
        raise ValueError('display ABI: current frame copies disagree with native swap producer')
    frame=int(swap['evidence']['frame'],16)
    load=image.word(frame+16)
    if load&0xffc003ff!=0xf9400269:
        raise ValueError('display ABI: current frame dimensions producer changed')
    fields['frame_size']=imm12(load)*8;evidence['frame_size']=hex(frame+16)
    widths={'surface':24,'source':48,'destination':48,'transform':12,'window_option':12,
        'sample_phase':12,'clip_count':12,'clips':192,'video_components':16,
        'background':4,'frame_size':8}
    ranges=sorted((offset,offset+widths[name],name) for name,offset in fields.items())
    if (any(begin<classes['IOService']['instance_size'] or end>classes['IOMobileFramebuffer']['instance_size']
            for begin,end,_ in ranges)
        or any(a[1]>b[0] for a,b in zip(ranges,ranges[1:]))):
        raise ValueError('display ABI: current frame fields overlap or escape common framebuffer')
    return {'transfer':hex(entry),'fields':fields,'minimum_accessed_bytes':max(end for _,end,_ in ranges),
        'evidence':evidence,'scope':'Borrowed common-parent current state under the native swap gate'}


def emit_current_frame_header(contract: dict,directory: Path) -> None:
    header='''/* Generated from the selected current-state ownership copies.
 * Borrowed surfaces remain owned by the native framebuffer under its gate.
 */
#pragma once
namespace N51DisplayABI {
'''
    base=contract.get('payload_base')
    if base is not None:
        header+=f'constexpr unsigned Current_payload_base = {base};\n'
    for name,offset in contract['fields'].items():
        value=f'Current_payload_base + {offset-base}' if base is not None and name in (
            'source','destination','clips','video_components') else str(offset)
        header+=f'constexpr unsigned Current_{name}_field = {value};\n'
    header+=f'constexpr unsigned Current_minimum_bytes = {contract["minimum_accessed_bytes"]};\n'
    header+='}\n'
    directory.mkdir(parents=True,exist_ok=True)
    (directory/'NativeCurrentFrameABI.h').write_text(header)
