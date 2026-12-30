"""Recover the IOMFBSwapIORequest fields read by the three H4 layers."""
from __future__ import annotations

from pathlib import Path
import struct

from project.abi.core import ProviderImage, branch_target


def packed_swap_fields(image, classes):
    slots = classes['IOMobileFramebufferLegacy']['slots']
    base, size = image.section('com.apple.iokit.IOMobileGraphicsFamily', b'__TEXT_EXEC', b'__text')
    entries = sorted({pc for pc in slots if base <= pc < base + size})
    # Source, destination and each clip are 16-byte indexed vector copies.
    producers = []
    for pc, end in zip(entries, entries[1:] + [base + size]):
        words = [w for w, in struct.iter_unpack('<I', image.read(pc, end-pc))]
        copies = [j for j, w in enumerate(words) if w & 0xffe0fc00 == 0x3ca07800
                  and words[j-1] & 0xffe0fc1f == 0x3ce07800 | (w & 31)]
        if len(copies) >= 3 and any(w & 0xfffffc00 == 0x12000800 for w in words[copies[1]:copies[2]]):
            producers.append((pc, words, copies[:3]))
    (start, code, (source, destination, clips)), = producers

    def imm(j):
        return code[j] >> 10 & 4095

    def array_base(store):
        # Follow the store's base register back through the layer index.
        reg = code[store] >> 5 & 31
        return next(j for j in range(store-1, -1, -1) if code[j] & 0xffc0001f == 0x91000000 | reg)

    option, phase = [j for j in range(source, destination)
                     if code[j] & 0xffe0fc00 in (0xb8207800, 0xbc207800)]
    transform, count = [j for j in range(destination, clips) if code[j] & 0xffe0fc00 == 0xb8207800]
    surface, = [j for j in range(destination, transform)
                if code[j] & 0xffe0fc1f == 0xf8207800 or code[j] & 0xfffffc1f == 0xf9000000]
    limit, = [j for j in range(transform, count) if code[j] & 0xffffffe0 == 0x52800080]
    fields = {name: imm(array_base(j)) for name, j in (
        ('source', source), ('window_option', option), ('sample_phase', phase),
        ('destination', destination), ('surface', surface), ('transform', transform),
        ('clip_count', count), ('clips', clips))}

    # The producer reloads the request through the same local pointer for
    # each scalar copy. The first five frame stores include the high color word.
    request = imm(array_base(source)-1)
    scalar = [j for j in range(3, source) if code[j] & 0xffc00000 == 0xb9000000
              and code[j-1] & 0xfffffc1f == 0xf9400000 | request << 10 | (code[j] >> 5 & 31)
              and code[j-2] & 0xffc0001f == 0xb9400000 | (code[j] & 31)]
    enabled, background, _, tag, width, height = scalar[:6]
    for name, j in (('enabled', enabled), ('background', background), ('tag', tag),
                    ('frame_size', width), ('frame_height', height)):
        fields[name] = imm(j) * 4
    video = max(j for j in range(height, source) if code[j] & 0xfffffc00 == 0x3d800000
                and code[j-2] & 0xffc00000 == 0x91000000)
    fields['video_components'] = imm(video-2)
    indexed = code[surface] & 0xffe0fc00 == 0xf8207800
    offsets = {'geometry': source-7, 'enabled': enabled-3, 'frame': background-3,
               'video_components': video-4-(code[video-1] & 0xffc00000 == 0x3dc00000),
               'surface': surface-(7 if indexed else 5), 'transform': transform-8,
               'clip_count': limit, 'clips': clips-11}
    evidence = {name: start + j*4 for name, j in offsets.items()}
    if fields.pop('frame_height') != fields['frame_size'] + 4:
        raise ValueError('display ABI: swap frame dimensions are not contiguous')
    return start, slots, evidence, fields


def legacy_completion(image, classes):
    slots = classes['IOMobileFramebufferLegacy']['slots']
    # The inherited successful entry passes true to the same method that
    # drains the waiting queue on cancellation with false.
    def calls(start, end, target):
        return [pc for pc in range(start, end, 4) if image.word(pc) >> 26 == 0x25
                and branch_target(pc, image.word(pc)) == target]

    pairs = []
    for entry in set(slots):
        if image.word(entry+20) != 0x52800028 or image.word(entry+28) >> 26 != 0x25:
            continue
        body = branch_target(entry+28, image.word(entry+28))
        cancel = max(pc for pc in slots if pc < body)
        for call in calls(cancel, body, body):
            if image.word(call-8) == 0x52800008:
                pairs.append((entry, body, cancel, call))
    (entry, body, cancel, call), = pairs
    code = struct.unpack('<512I', image.read(body, 2048))
    code = code[:code.index(0xd65f03c0)]

    def field(j, scale=8):
        return (code[j] >> 10 & 4095)*scale

    # Notification passes the pending frame in w1. The same object supplies
    # the change mask and background following the surface transfer.
    frame, = [j for j,w in enumerate(code) if w & 0xffc0001f == 0xb9400001
              and code[j+1] & 0xfffffc00 == 0xf9400000]
    pending = field(frame-1)
    direct = code[frame-1] >> 5 & 31 == 0
    transfer, = [j for j,w in enumerate(code) if w >> 26 == 0x25
                 and any(t & 0x7ef80000 == 0x36000000 for t in code[j-3:j])
                 and code[j+2] & 0xffc00000 == 0xf9400000 and field(j+2) == pending
                 and code[j+3] & 0xffc00000 == 0xb9400000]
    background = next(j for j in range(transfer+4,len(code)) if code[j] & 0xffc00000 == 0xb9000000)
    clear, = [j for j,w in enumerate(code) if w & 0xffc00000 == 0xf9000000 and field(j)==pending]
    release = max(j for j in range(clear) if code[j] & 0xffc00000 == 0xf9400000 and field(j)==pending)
    indexed_head = code[clear+2] & 0xffe0001f == 0xd2800009
    head = (code[clear+2] >> 5 & 65535) if indexed_head else field(clear+2,1)
    queue = [w for w, in struct.iter_unpack('<I',image.read(cancel,call-cancel))]
    def accesses(op, offset):
        return [j for j,w in enumerate(queue) if w & 0xfffffc00 == op | (offset//8)<<10]
    store, = accesses(0xf9000000,pending)
    drain = store-2 if direct else accesses(0xf9400000,pending)[1]-1
    previous = classes['IOMFBSwapIORequest']['instance_size']-8
    if (not accesses(0xf9400000,head) or not accesses(0xf9000000,head+8)
            or not accesses(0xf9400000,head+16) or not accesses(0xf9400000,previous-8)
            or not accesses(0xf9000000,previous)):
        raise ValueError('display ABI: Legacy framebuffer cancellation queue disagrees with its consumer')
    def address(index):
        return hex(body+4*index)
    return {'entry_slot':slots.index(entry),'entry':hex(entry),'body':hex(body),
            'surface_transfer':hex(branch_target(body+4*transfer,code[transfer])),
            'pending_field':pending,'request_frame_field':field(frame,4),
            'request_changed_field':field(transfer+3,4),'request_background_field':field(background-1,4),
            'background_field':field(background,4),'frame_info_slot':field(frame+2,1),
            'request_release_slot':field(release+2,1),'command_gate_field':field(clear+1),
            'waiting_queue_field':head,'gate_wakeup_slot':field(clear+4+indexed_head,1),
            'evidence':{'notification':address(frame-1-direct),'surface_transfer':address(transfer-4),
                        'request_release':address(release-direct)},
            'cancellation':{'entry_slot':slots.index(cancel),'entry':hex(cancel),'drain':hex(cancel+4*drain),
                            'waiting_head_field':head,'waiting_tail_field':head+8,'request_next_field':previous-8,
                            'request_previous_field':previous,'diagnostic_queue_field':head+16,
                            'completion_call':hex(call),'completion_success_argument':False,
                            'scope':'Selected common framebuffer queue cancellation; no controller hardware tail'}}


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
    slots = classes['IOMobileFramebuffer']['slots']
    base, size = image.section('com.apple.iokit.IOMobileGraphicsFamily', b'__TEXT_EXEC', b'__text')
    entries = sorted({pc for pc in slots if base <= pc < base + size})
    # In the unpacked layout the layer index is scaled by the rectangle,
    # option, surface and four-clip strides in the same loop.
    producers = []
    for pc, end in zip(entries, entries[1:] + [base + size]):
        words = [w for w, in struct.iter_unpack('<I', image.read(pc, end-pc))]
        for j,w in enumerate(words):
            if w & 0xffe0fc00 != 0x8b001800:
                continue
            index = w >> 16 & 31
            scaled = [(k,op >> 10 & 63) for k,op in enumerate(words[:j])
                      if op & 0xffff0000 == 0x8b000000 | index << 16]
            rectangles = [k for k,shift in scaled if shift==4 and words[k+1]&0xffe00c00==0x3c800000]
            if rectangles and words[j+1]&0xffc00000==0x91000000:
                producers.append((pc,words,rectangles[-1],scaled,j))
    (producer,code,rectangle,scaled,clips), = producers

    def offset(j):
        return (code[j] >> 10 & 4095) << (code[j] >> 30)

    surface, = [k for k,shift in scaled if rectangle<k<clips and shift==3
                and code[k+1]&0xffc0001f==0xf9000000]
    option, transform = [k for k,shift in scaled if rectangle<k<clips and shift==2
                         and code[k+1]&0xffc00000==0xb9000000]
    request = code[rectangle] >> 5 & 31
    stores = [j for j,w in enumerate(code[:rectangle]) if w & 0x3fc003e0 == 0x39000000 | request<<5]
    background, = [j for j in stores if code[j]>>30==3 and code[j+2]>>30==2
                   and j+2 in stores and j+4 in stores and code[j+4]>>30==3]
    enabled = max(j for j in stores if j<background and code[j]>>30==2)
    video = next(j for j in range(background,rectangle) if code[j]&0xffc003e0==0x3d800000 | request<<5)
    fields = {'surface':offset(surface+1),'source':code[rectangle+1]>>12 & 511,
              'window_option':offset(option+1),'sample_phase':offset(option+3),
              'destination':(code[option+5]>>10 & 4095)*16,'transform':offset(transform+1),
              'clip_count':offset(transform+5),'clips':code[clips+1]>>10 & 4095,
              'enabled':offset(enabled),'background':offset(background),'frame_size':offset(background+4),
              'tag':offset(background+2),'video_components':(code[video]>>10 & 4095)*16}
    evidence = {name:producer+4*j for name,j in (
        ('geometry',rectangle-2),('transform_and_clips',transform-4),('clip_array',clips),
        ('surface',surface-1),('enabled',enabled-1),('frame',background-1),('video_components',video-2))}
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
