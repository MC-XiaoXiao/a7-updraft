"""Common panel-completion body in the selected iOS 13 display framework.

The complete body uses common-parent fields and virtual timing/frame hooks.
It contains no H7 register accesses or controller-tail state.
"""
from __future__ import annotations

import struct

from project.abi.core import (
    canonical_call_args, ProviderImage, adrp_target, branch_target, match_instructions, resolve,
)


def panel_completion_contract(image: ProviderImage, classes: dict, completion: dict, power: dict, symbols: dict) -> dict:
    if classes['AppleDisplayPipe']['super']=='IOMobileFramebufferLegacy':
        return direct_gate_completion(image,classes,completion,power,symbols)
    expected = (0xa9bd57f6, 0xa9014ff4, 0xa9027bfd, 0x910083fd, 0xaa0003f3,
        0xf947c800, 0xb4000420, 0xaa0103f4, 0x340000e1, 0x3971d668, 0x34000068,
        0xf9472a68, 0xb4000368, 0x52800035, 0x14000002, 0x52800015, 0xf9400008,
        0xf940ed08, 0xaa1403e1, 0xd63f0100, 0x7100029f, 0x52800168, 0x1a881502,
        0xaa1303e0, 0xd2800001, None, 0x52823428, 0x38286a74, 0x34000175,
        0xf9456a68, 0xb4000128, 0xf9400268, 0xf944dd02, 0xaa1303e0, 0x52800021,
        0xa9427bfd, 0xa9414ff4, 0xa8c357f6, 0xd61f0040, 0xa9427bfd, 0xa9414ff4,
        0xa8c357f6, 0xd65f03c0)
    prefix = struct.pack('<6I', 0xa9bd57f6, 0xa9014ff4, 0xa9027bfd,
                         0x910083fd, 0xaa0003f3, 0xf947c800)
    matches = []
    for start, size in image.regions('com.apple.driver.AppleH7ADBE0')[0]:
        data = image.read(start, size)
        offset = data.find(prefix)
        while offset >= 0:
            if offset % 4 == 0 and offset + 172 <= size:
                words = struct.unpack('<43I', canonical_call_args(data[offset:offset+172]))
                if all(value is None or value == word for value, word in zip(expected, words)):
                    matches.append((start + offset, words))
            offset = data.find(prefix, offset + 4)
    if len(matches) != 1:
        raise ValueError('display ABI: common panel completion absent or ambiguous')
    entry, words = matches[0]
    if words[25] & 0xfc000000 != 0x94000000:
        raise ValueError('display ABI: common panel completion behavior changed')
    timing = ((words[5] >> 10) & 4095) * 8
    external = (words[9] >> 10) & 4095
    settings = ((words[11] >> 10) & 4095) * 8
    started = (words[26] >> 5) & 65535
    pending = ((words[29] >> 10) & 4095) * 8
    record = resolve(image, branch_target(entry + 100, words[25]))
    gate_action = symbols['__ZN13IOCommandGate9runActionEPFiP8OSObjectPvS2_S2_S2_ES2_S2_S2_S2_']
    if (external != power['fields']['external'] or pending != completion['pending_field']
        or ((words[17] >> 10) & 4095) != 59
        or ((words[32] >> 10) & 4095) != 311
        or classes['IOCommandGate']['slots'][29] != gate_action
        or not all(classes['IOMobileFramebuffer']['instance_size'] <= field
                   < classes['AppleDisplayPipe']['instance_size'] for field in (timing, settings, started))
        or not any(start <= record < start + size
                   for start, size in image.regions('com.apple.iokit.IOMobileGraphicsFamily')[0])):
        raise ValueError('display ABI: panel completion escapes the common framework')
    return {'entry': hex(entry), 'timing_field': timing, 'external_field': external,
        'timing_settings_field': settings, 'timings_started_field': started,
        'pending_field': pending, 'command_gate_field': completion['command_gate_field'],
        'gate_run_action_slot': 29,
        'timings_slot': 59, 'program_hardware_slot': 311,
        'record_swap_info_entry': hex(record), 'enabled_record': 11, 'disabled_record': 12,
        'h7_hardware_or_tail_imported': False}


def direct_gate_completion(image,classes,completion,power,symbols):
    # The gate passes the enable value in x2 and the callback in x1. The
    # nearby virtual implementation additionally calls timing slot 28.
    regions=[(pc,image.read(pc,n)) for pc,n in image.regions('com.apple.driver.AppleH7ADBE0')[0]]
    gate_call=('f9400008 f9407506 90000001/9f00001f 91000021/ffc003ff '
               'd2800003 d2800004 d2800005 d61f00c0')
    candidates=[]
    for pc in match_instructions(regions,gate_call):
        entry=adrp_target(pc+8,image.word(pc+8))+(image.word(pc+12)>>10 & 4095)
        w=struct.unpack('<48I',image.read(entry,192))
        if 0xf940ed08 in w and 0xd61f0040 in w:
            candidates.append((pc-8,entry,w[:w.index(0xd65f03c0)]))
    if len(candidates)!=1:
        raise ValueError('display ABI: common direct panel completion absent or ambiguous')
    wrapper,entry,w=candidates[0]
    gate_load,=(a for a in (wrapper,wrapper+4) if image.word(a)&0xffc003ff==0xf9400000)
    timing,=((x>>10 & 4095)*8 for x in w if x&0xffc003ff==0xf9400000)
    settings,pending=((x>>10 & 4095)*8 for x in w if x&0xffc003ff==0xf9400268 and x>>10 & 4095)
    program,=(x>>10 & 4095 for x in w if x&0xffc003ff==0xf9400102)
    first_record,={resolve(image,branch_target(entry+4*j,x)) for j,x in enumerate(w) if x>>26==37}
    # Indexed stores use a materialized offset. Relative stores share the
    # external flag base with the byte load.
    offset,={x>>5 & 65535 for x in w if x&0xffe0001f==0x52800008 and x>>5 & 65535>12}
    if 0x38286a74 in w:
        external,=(x>>10 & 4095 for x in w if x&0xffc003ff==0x39400268)
        started=offset
    else:
        external=offset
        started,={external+(x>>10 & 4095) for x in w if x&0xffc003ff==0x390002b4}
    gate=symbols['__ZN13IOCommandGate9runActionEPFiP8OSObjectPvS2_S2_S2_ES2_S2_S2_S2_']
    pipe=classes['AppleDisplayPipe']
    if (external!=power['fields']['external'] or pending!=completion['pending_field']
        or (image.word(gate_load)>>10 & 4095)*8!=completion['command_gate_field']
        or classes['IOCommandGate']['slots'][29]!=gate or pipe['slots'][program]!=symbols['___cxa_pure_virtual']
        or not all(classes[pipe['super']]['instance_size']<=field<pipe['instance_size'] for field in (timing,settings,started))
        or not any(pc<=first_record<pc+n for pc,n in image.regions('com.apple.iokit.IOMobileGraphicsFamily')[0])):
        raise ValueError('display ABI: direct panel completion disagrees with parent state')
    return {'entry':hex(entry),'gate_wrapper':hex(wrapper),'timing_field':timing,'external_field':external,
            'timing_settings_field':settings,'timings_started_field':started,'pending_field':pending,
            'command_gate_field':completion['command_gate_field'],'gate_run_action_slot':29,'timings_slot':59,
            'program_hardware_slot':program,'record_swap_info_entry':hex(first_record),'enabled_record':11,
            'disabled_record':12,'h7_hardware_or_tail_imported':False}
