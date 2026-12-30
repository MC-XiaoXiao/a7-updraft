"""Common iOS 13 startup policy used by the reconstructed H4 hardware layer."""
from pathlib import Path
import struct

from project.abi.core import canonical_moves, adrp_target, branch_target, match_instructions, resolve


def initialization_contract(image, classes):
    entry = classes['AppleH7DisplayPipe']['slots'][21]
    w = struct.unpack('<19I', canonical_moves(image.read(entry, 76)))
    # Indexed H7 stores leave w8 free for the limits. A shared x8 base
    # moves the limits to w9 and shortens the hardware setup by one word.
    indexed = w[0] == 0x52810008
    reg = 8 if indexed else 9
    limits = w[:4] if indexed else w[2:6]
    copy = 13 if indexed else 12
    h9p = image.adbe_provider == 'com.apple.driver.AppleMobileDispH9P'
    if h9p:
        # H9P uses one 4096 immediate for both limits. The video budget
        # consumer below identifies the first store as source width.
        limits = w[2], w[3], w[2], w[4]
        copy = 10
    load, store, page, add, method, branch = w[copy:copy+6]
    if (limits[0] != (0x52820000 if h9p else 0x52810000) | reg or limits[1] & 0xffc003ff != 0xb9000000 | reg
        or limits[2] != (0x52820000 if h9p or image.aap_class=='AAPDriverH8' else 0x5280c000) | reg or limits[3] & 0xffc003ff != 0xb9000000 | reg
        or load & 0xffc003ff != 0xb9400008 or store & 0xffc003ff != 0xb9000008
        or page & 0x9f00001f != 0x90000008 or add & 0xffc003ff != 0x91000108
        or method & 0xffc003ff != 0xf9400102 or branch != 0xd61f0040):
        raise ValueError('display ABI: common framebuffer initialization changed')
    parent = classes['AppleDisplayPipe']['slots'][21]
    table = adrp_target(entry + 4 * (copy + 2), page) + ((add >> 10) & 4095)
    target = struct.unpack('<Q', image.read(table + ((method >> 10) & 4095) * 8, 8))[0]
    fields = {name: ((word >> 10) & 4095) * 4 for name, word in
        (('source_width_limit', limits[1]), ('source_height_limit', limits[3]),
         ('frame_info_write', load), ('frame_info_read', store))}
    framebuffer=classes[classes['AppleDisplayPipe']['super']]
    if (target != parent or parent != framebuffer['slots'][21]
        or len(set(fields.values())) != 4
        or any(not framebuffer['instance_size'] <= field <=
            classes['AppleDisplayPipe']['instance_size'] - 4 for field in fields.values())):
        raise ValueError('display ABI: initialization escapes common parent or disagrees with clients')
    if framebuffer['name']=='IOMobileFramebufferLegacy':
        return {'hardware_init_entry':hex(entry),'native_init_entry':hex(parent),'fields':fields,
                'source_width_limit':(limits[0]>>5)&65535,'source_height_limit':(limits[2]>>5)&65535,
                **legacy_framebuffer_init(image,parent),'h7_hardware_or_tail_imported':False}
    # Retain the selected generic init body, including its software EDR state.
    b = struct.unpack('<33I', canonical_moves(image.read(parent, 132)))
    if (b[6] != 0x52800028 or b[7] & 0xffc003ff != 0xb9000008
        or b[13] != 0x52a7f008 or b[14] & 0xffc003ff != 0xb9000268
        or b[15] & 0x9f00001f != 0x90000000 or b[16] & 0xffc003ff != 0x91000000
        or b[25] != 0x2a090108 or b[26] & 0xffc003ff != 0x39000268
        or b[27] & 0xffc003ff != 0x3900027f or b[32] != 0xd65f03c0):
        raise ValueError('display ABI: generic framebuffer EDR initialization changed')
    boot_argument = adrp_target(parent + 60, b[15]) + ((b[16] >> 10) & 4095)
    if image.read(boot_argument, 25) != b'iomfb_enable_edr_scaling\0':
        raise ValueError('display ABI: generic EDR boot argument changed')
    return {'hardware_init_entry': hex(entry), 'native_init_entry': hex(parent),
        'fields': fields, 'source_width_limit': 2048, 'source_height_limit': 1536,
        'edr_enable_field': (b[26] >> 10) & 4095,
        'edr_secondary_field': (b[27] >> 10) & 4095,
        'edr_scale_field': ((b[14] >> 10) & 4095) * 4,
        'edr_state_field': ((b[7] >> 10) & 4095) * 4,
        'edr_boot_argument': 'iomfb_enable_edr_scaling',
        'edr_native_init_reused': True, 'h7_hardware_or_tail_imported': False}


def legacy_framebuffer_init(image,entry):
    words=struct.unpack('<104I',image.read(entry,416))
    def field(j):
        return words[j]>>10 & 4095
    key,=(j for j,x in enumerate(words) if x&0x9f00001f==0x90000000
          and image.read(adrp_target(entry+4*j,x)+field(j+1),25)==b'iomfb_enable_edr_scaling\0')
    state,=(j for j,x in enumerate(words[:key-1]) if x&0xffc00000==0xb9000000
            and x&31!=31 and x>>5 & 31!=31)
    # The boot argument controls two bytes, either immediate or indexed.
    calls=[j for j in range(key,len(words)) if words[j]>>26==37]
    flags=[field(j) for j in range(calls[0],calls[1]) if words[j]>>22==0xe4 and field(j)]
    flags.extend(x>>5 & 65535 for x in words[calls[0]:calls[1]] if x&0xff800000==0xd2800000 and x>>5 & 65535)
    gate,loop=(j for j,x in enumerate(words) if x&0xffc0001f==0xf9000000 and x>>5 & 31!=31)
    register=next(j for j in range(loop+2,len(words)) if words[j]>>22==0x3e5 and field(j)==field(loop))
    if field(register+1)!=field(gate):
        raise ValueError('display ABI: Legacy gate/workloop registration fields disagree')
    def factory(j):
        pc=entry+4*(j-2)
        return hex(resolve(image,branch_target(pc,words[j-2])))
    return {'edr_state_field':field(state)*4,'edr_scale_field':field(key-1)*4,
            'edr_enable_field':flags[0],'edr_secondary_field':flags[1],
            'edr_boot_argument':'iomfb_enable_edr_scaling','edr_native_init_reused':True,
            'command_gate_field':field(gate)*8,'workloop_field':field(loop)*8,
            'command_gate_factory':factory(gate),'workloop_factory':factory(loop),
            'add_event_source_slot':field(register+3)}


def frequency_owner_contract(image, classes, framebuffer, entry, properties):
    indirect_main = image.darwin_version.startswith(('Darwin Kernel Version 21.', 'Darwin Kernel Version 22.', 'Darwin Kernel Version 23.'))
    shift = int(indirect_main)
    # CBNZ x21 skips the inline zero-clock fallback. Other builds place it after the comparison.
    inline_fallback = image.word(entry + 4 * (63 + shift)) == 0xb5000235
    words=123+shift if inline_fallback else 119
    w=struct.unpack(f'<{words}I',canonical_moves(image.read(entry,4*words)))
    io=framebuffer['hardware_io']
    pixel=io['pixel_clock_field']//8<<10
    video=io['video_clock_field']//8<<10
    provider=w[9+shift]&0x3ffc00
    main=framebuffer['interrupt_support']['main_display_field']
    expected={6:0xf900001f|pixel,7:0x39400008|(main<<10),9:0xf9400260|provider,10:0xf9400008,
        11:0xf942a908,12:0x52800021,13:0xd63f0100,
        36:0xf9000260|pixel,37:0xf900027f|video,38:0xf9400260|provider,40:0xf9408d08,
        43:0xaa1403e1,44:0xd63f0100,53:0xf9405108,55:0x7100201f,
        58:0xf9406d08,61:0xf9400015,62:0xf9000275|video}
    if inline_fallback:
        expected.update({63:0xb5000235,70:w[9+shift],72:w[11+shift],73:0x52800001,74:0xd63f0100,75:0xaa0003f5,
            76:0xf9000260|video,78:0xf9400275|video,79:0xb4fffe35,80:0xf9400268|pixel,
            81:0xeb0802bf,82:0x54000222,83:w[9+shift],85:w[11+shift],86:0x52800001,87:0xd63f0100,
            88:0xf9000260|video,89:0xf9400268|pixel,98:0xf9400275|video,99:0xf9400268|pixel,
            100:0xeb0802bf,101:0x54000222,109:0xf900027f|pixel,110:0xf900027f|video,122:0xd65f03c0})
    else:
        expected.update({68:0xf9472668,69:0xeb0802bf,71:0xf945d260,73:0xf942a908,
        74:0x52800001,75:0xd63f0100,76:0xf9073260,
        90:0xf945d260,92:0xf942a908,93:0x52800001,94:0xd63f0100,
        96:0xf9073260,97:0xf9472668,98:0xeb0802bf,
        105:0xf907267f,106:0xf907327f,118:0xd65f03c0})
    if indirect_main:
        expected = {index + (index >= 8): word for index, word in expected.items()}
        expected.update({7:0x52800008|(main<<5),8:0x38686808})
    if (any(w[index]!=word for index,word in expected.items())
        or ((w[36+shift]>>10)&4095)*8!=io['pixel_clock_field']
        or ((w[37+shift]>>10)&4095)*8!=io['video_clock_field']
        or len(classes['AppleARMIODevice']['slots'])<=170):
        raise ValueError('display ABI: native display frequency ownership changed')
    key=adrp_target(entry+(41+shift)*4,w[41+shift])+((w[42+shift]>>10)&4095)
    if image.read(key,18)!=b'minimum-frequency\0':
        raise ValueError('display ABI: native display minimum-frequency property changed')
    p=struct.unpack('<64I',image.read(properties,256))
    publish_shift = 2 if image.adbe_provider == 'com.apple.driver.AppleMobileDispH9P' else 0
    if (p[5]!=0xb9400000|(io['video_limit_field']//4<<10) or p[9]!=0xf94002c0|pixel or p[13]!=0xf94002c0|video
        or any(p[index+publish_shift]!=0xf9406508 for index in (22,29,36))
        or any(p[index]&0xfc000000!=0x94000000 for index in (7,11,15))
        or len({resolve(image,branch_target(properties+index*4,p[index])) for index in (7,11,15)})!=1):
        raise ValueError('display ABI: native display clock property publisher changed')
    published={}
    for index,name,field,bits in [(23,'MaxVideoSrcDownscalingWidth',io['video_limit_field'],32),
            (30,'VideoClock',io['pixel_clock_field'],64),(37,'PixelClock',io['video_clock_field'],64)]:
        index += publish_shift
        address=adrp_target(properties+index*4,p[index])+((p[index+1]>>10)&4095)
        if image.read(address,len(name)+1)!=name.encode()+b'\0':
            raise ValueError('display ABI: native display clock property name changed')
        published[name]={'field':field,'bits':bits}
    return {'entry':hex(entry),'provider_field':(provider >> 10) * 8,
        'main_display_field':main,'clock_getter_slot':(w[11+shift]>>10)&4095,
        'main_clock_selector':1,'fallback_clock_selector':0,
        'minimum_frequency_property':'minimum-frequency','minimum_frequency_bytes':8,
        'published_properties':published,'h7_multiplier_applied_by_owner':False}


def startup_contract(image, classes, framebuffer):
    regions, _ = image.regions(image.adbe_provider)
    pipe=classes['AppleDisplayPipe']
    legacy=pipe['super']=='IOMobileFramebufferLegacy'
    def locate(pattern, label, changed_fields=()):
        prefix = struct.pack('<5I', *pattern[:5])
        found = []
        for start, size in regions:
            data = canonical_moves(image.read(start, size))
            offset = data.find(prefix)
            while offset >= 0:
                if offset % 4 == 0 and offset + 4 * len(pattern) <= size:
                    words = struct.unpack_from('<' + 'I' * len(pattern), data, offset)
                    if all(value is None or value==word or (legacy and i in changed_fields
                           and value&0xffc003ff==word&0xffc003ff) for i,(value,word) in enumerate(zip(pattern,words))):
                        found.append((start + offset, words))
                offset = data.find(prefix, offset + 4)
        if len(found) != 1:
            raise ValueError('display ABI: startup ' + label + ' absent or ambiguous')
        return found[0]
    video_pattern=[0xd100c3ff, 0xa9014ff4, 0xa9027bfd, 0x910083fd, 0xaa0003f3,
        0x3971b808, 0x35000068, 0xf9472a68, 0xb40001e8, 0xaa1303e0, None,
        0xb94e5a68, 0xb90e4668, 0xb90e6a7f, 0xf9400268, 0xf9451108, 0xaa1303e0,
        0xd63f0100, 0xaa1303e0, 0xa9427bfd, 0xa9414ff4, 0x9100c3ff, None,
        None, None, 0xf90003e8, None, None, None,
        0xa9427bfd, 0xa9414ff4, 0x9100c3ff, 0xd65f03c0]
    shift = 0
    variable_fields = (5,7,11,12,13,15)
    if image.darwin_version.startswith(('Darwin Kernel Version 21.', 'Darwin Kernel Version 22.', 'Darwin Kernel Version 23.')):
        main=framebuffer['interrupt_support']['main_display_field']
        video_pattern[5:6] = (0x52800008 | main<<5, 0x38686808)
        shift = 1
        variable_fields = (8,12,13,14,16)
    video, v = locate(video_pattern,'video limits',variable_fields)
    size, s = locate([0xd100c3ff, 0xa9014ff4, 0xa9027bfd, 0x910083fd, 0xaa0003f3,
        None, 0x34000180, 0xaa1303e0, None, 0x34000120, 0xaa1303e0, None,
        0x340000c0, 0xaa1303e0, None, 0x36000060, 0x52800020, 0x14000008,
        None, None, 0xf90003e8, None, None, None, 0x52800000,
        0xa9427bfd, 0xa9414ff4, 0x9100c3ff, 0xd65f03c0], 'size properties')
    downscale=v[15+shift]>>10 & 4095
    if (v[10+shift] & 0xfc000000 != 0x94000000 or v[22+shift] & 0xfc000000 != 0x14000000
        or any(s[i] & 0xfc000000 != 0x94000000 for i in (5, 8, 11, 14))
        or ((v[12+shift] >> 10) & 4095) * 4 != framebuffer['hardware_io']['video_limit_field']
        or classes['AppleH7DisplayPipe']['slots'][downscale]!=int(framebuffer['hardware_io']['video_budget_entry'],16)):
        raise ValueError('display ABI: common startup dispatch changed')
    # Derive the generic parent's underflow policy byte from its initialization,
    # including the profile virtual call which can enable it on debug kernels.
    if legacy:
        underflow,start_slot=legacy_underflow_field(image,pipe,regions,framebuffer['profile']['profile_field'])
    else:
        underflow=framebuffer_underflow_field(image,pipe['slots'][246])
    frequency=resolve(image,branch_target(video+4*(10+shift),v[10+shift]))
    properties=resolve(image,branch_target(video+4*(22+shift),v[22+shift]))
    initial=initialization_contract(image,classes)
    result={'initialization': initial,
        'video_limits_entry': hex(video), 'size_properties_entry': hex(size),
        'frequency_update_entry': hex(frequency), 'video_properties_entry': hex(properties),
        'frequency_owner': frequency_owner_contract(image,classes,framebuffer,frequency,properties),
        'cache_eligible_field': framebuffer['interrupt_support']['cache_fields'][1],
        'off_color_field': framebuffer['output']['off_color_field'],
        'panic_on_underflow_field': underflow,'downscale_limit_slot': downscale,
        'h7_hardware_or_tail_imported': False}
    if legacy:
        result['start_hardware_slot']=start_slot
        main = v[5]>>5 & 65535 if shift else v[5]>>10 & 4095
        if (main!=framebuffer['interrupt_support']['main_display_field']
            or (v[7+shift]>>10 & 4095)*8!=framebuffer['panel_completion']['timing_settings_field']
            or (v[11+shift]>>10 & 4095)*4!=initial['fields']['source_width_limit']
            or initial['command_gate_field']!=framebuffer['completion']['command_gate_field']
            or initial['workloop_field']!=framebuffer['register_power']['workloop_field']):
            raise ValueError('display ABI: Legacy startup state disagrees with its users')
    return result


def legacy_underflow_field(image,pipe,regions,profile):
    # The profile bool is stored through x23 or x24. Recover that pointer from the
    # same startHardware body instead of assuming a positive byte displacement.
    reg = 24 if image.adbe_provider == 'com.apple.driver.AppleMobileDispH9P' else 23
    pattern=(f'{0xf9400260 | (profile//8<<10):08x} f9400008 f9400508 d63f0100 {0x39000000 | reg<<5:08x}/ffc003ff')
    pc,=match_instructions([(pc,image.read(pc,n)) for pc,n in regions],pattern)
    start=max(a for a in pipe['slots'] if a<pc)
    words=struct.unpack(f'<{(pc-start)//4}I',image.read(start,pc-start))
    j,=(j for j,x in enumerate(words) if x==0x8b080000 | reg or x&0xffc003ff==0x91400000 | reg)
    if words[j]==0x8b080000 | reg:
        base=next(x>>5 & 65535 for x in reversed(words[:j]) if x&0xffe0001f==0x52800008)
    else:
        base=(words[j]>>10 & 4095)<<12
    field=base+(image.word(pc+16)>>10 & 4095)
    return field,pipe['slots'].index(start)


def framebuffer_underflow_field(image,base):
    found = []
    for offset in range(0, 512, 4):
        w = struct.unpack('<9I', image.read(base + offset, 36))
        if (w[0] & 0xffc003ff == 0x3900027f and w[1] == 0xd2800000
            and w[2] & 0xfc000000 == 0x94000000 and w[3] & 0xff00001f == 0x34000000
            and w[4] == 0xf948c660 and w[5:8] == (0xf9400008, 0xf9400508, 0xd63f0100)
            and w[8] & 0xffc003ff == 0x39000260
            and (w[0] >> 10) & 4095 == (w[8] >> 10) & 4095):
            found.append((w[0] >> 10) & 4095)
    if len(found) != 1:
        raise ValueError('display ABI: startup underflow policy absent or ambiguous')
    return found[0]


def emit_startup_header(contract, directory: Path):
    fields = contract['initialization']['fields']
    initialization = '''inline void initializeFramebufferDefaults(void *owner,uint32_t width,uint32_t height) {
    auto *bytes=static_cast<uint8_t *>(owner);
'''
    initialization += f'''    __builtin_memcpy(bytes+{fields['source_width_limit']},&width,4);
    __builtin_memcpy(bytes+{fields['source_height_limit']},&height,4);
    uint32_t index;__builtin_memcpy(&index,bytes+{fields['frame_info_write']},4);
    __builtin_memcpy(bytes+{fields['frame_info_read']},&index,4);
}}
'''
    directory.joinpath('NativeDisplayStartup.h').write_text('''/* Selected common init/startup state; startup helpers require the gate. */
#pragma once
#include <stdint.h>
namespace N51DisplayABI {
'''+initialization+'''
inline void setStartupCacheEligible(void *owner,bool value) {
    __builtin_memcpy(static_cast<uint8_t *>(owner)+'''+str(contract['cache_eligible_field'])+''',&value,1);
}
inline void setStartupOffColor(void *owner,uint32_t value) {
    __builtin_memcpy(static_cast<uint8_t *>(owner)+'''+str(contract['off_color_field'])+''',&value,4);
}
inline bool startupPanicOnUnderflow(const void *owner) {
    bool value;__builtin_memcpy(&value,static_cast<const uint8_t *>(owner)+'''
        +str(contract['panic_on_underflow_field'])+''',1);return value;
}
}
''')
