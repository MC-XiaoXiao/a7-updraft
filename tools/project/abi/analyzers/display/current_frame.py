"""Recover the selected IOMFB parent's current surface/geometry copies.

Current state belongs to IOMobileFramebuffer, not the controller's H7 tail.
The source H4 uses it when restoring scanout without a pending request.
"""
from __future__ import annotations

from pathlib import Path
import struct

from project.abi.core import canonical_moves, ProviderImage, match_instructions


def legacy_current_frame(image,classes,completion,swap):
    entry=int(completion['surface_transfer'],16)
    words=struct.unpack('<160I',image.read(entry,640))
    fields={'background':completion['background_field']}
    evidence={}
    def mark(name,j):
        evidence[name]=hex(entry+4*j)
    def offset(x):
        return x>>10 & 4095
    mask=next(j for j,x in enumerate(words) if x&0xffc00000==0xf9400000
              and offset(x)*8==completion['pending_field'] and offset(words[j+1])*4==swap['fields']['enabled'])
    loop=next(j for j in range(mask) if words[j]&0xffc00000==0x71000000)
    mark({3:'three_layer_loop',4:'four_layer_loop'}[offset(words[loop])],loop-1)
    mark('layer_mask',mask)
    wide = image.darwin_version.startswith('Darwin Kernel Version 23.')
    if wide:
        # Current state now starts beyond ADD's 12-bit immediate. The release
        # call materializes the payload address in x9 before adding this.
        release = next(j for j,x in enumerate(words) if x&0xffe0001f==0xd2800009
                       and words[j+1:j+3]==(0xaa0003e8,0x8b090101))
        block = words[release]>>5 & 65535
    else:
        release=next(j for j,x in enumerate(words) if x&0xffc0001f==0x91000001)
        block=offset(words[release])
    mark('release_previous',release-1)

    # Each copy starts with a pending request load and an ADD of its
    # field offset. The clips memcpy computes its destination first.
    for name in ('surface','source','destination','transform','window_option','sample_phase',
                 'clip_count','video_components','clips'):
        j=max(j for j,x in enumerate(words) if x&0xffc00000==0x91000000
              and offset(x)==swap['fields'][name] and offset(words[j-1])*8==completion['pending_field'])
        if name=='clips':
            dest=j-6 if wide else j-4
            mark(name,dest)
        else:
            dest=next(k for k in range(j+1,len(words)) if words[k]&0xffc00000 in (0x91000000,0xd2800000))
            mark(name,max(k for k in range(j) if words[k]&0xffc00000==(0xb9400000 if wide else 0xb8400000)) if name=='video_components' else j-1)
        x=words[dest]
        fields[name]=x>>5 & 65535 if x>>23==0x1a5 else offset(x)
    if fields['source']-block!=swap['fields']['source']-classes['OSObject']['instance_size']:
        raise ValueError('display ABI: Legacy current payload disagrees with the request prefix')

    frame=int(swap['evidence']['frame'],16)
    store=next(pc for pc in range(frame,frame+96,4) if image.word(pc)>>22==0x2e4
               and offset(image.word(pc))*4==swap['fields']['frame_size'])
    fields['frame_size']=offset(image.word(store-8))*4
    if (offset(image.word(store+4))*4!=fields['frame_size']+4
        or offset(image.word(store+12))*4!=swap['fields']['frame_size']+4):
        raise ValueError('display ABI: Legacy current frame dimensions disagree')
    evidence['frame_size']=hex(store-8)
    return legacy_current_frame_record(classes,entry,fields,block,evidence)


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
