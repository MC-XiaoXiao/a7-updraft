"""Common iOS 13 startup policy used by the reconstructed H4 hardware layer."""
from pathlib import Path
import struct

from project.analysis.native_abi import canonical_moves, adrp_target, branch_target, match_instructions
from project.analysis.pmgr_abi import resolve


def initialization_contract(image, classes):
    entry = classes['AppleH7DisplayPipe']['slots'][21]
    w = struct.unpack('<19I', canonical_moves(image.read(entry, 76)))
    # Indexed H7 stores leave w8 free for the limits. A shared x8 base
    # moves the limits to w9 and shortens the hardware setup by one word.
    indexed = w[0] == 0x52810008
    reg = 8 if indexed else 9
    limits = w[:4] if indexed else w[2:6]
    copy = 13 if indexed else 12
    load, store, page, add, method, branch = w[copy:copy+6]
    if (limits[0] != 0x52810000 | reg or limits[1] & 0xffc003ff != 0xb9000000 | reg
        or limits[2] != 0x5280c000 | reg or limits[3] & 0xffc003ff != 0xb9000000 | reg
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
                'source_width_limit':2048,'source_height_limit':1536,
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
    def check(offset,pattern):
        pc=entry+offset
        if not match_instructions([(pc,image.read(pc,4*len(pattern.split())))],pattern):
            raise ValueError('display ABI: Legacy framebuffer initialization changed')
    def field(offset,scale):
        return (image.word(entry+offset)>>10 & 4095)*scale
    def callee(offset):
        return resolve(image,branch_target(entry+offset,image.word(entry+offset)))
    if image.darwin_version.startswith('Darwin Kernel Version 21.'):
        check(0x38,'b900001f/ffc003ff 52800029 b9000fe9 b9000009/ffc003ff')
        check(0x68,'0a090009 381e33a9 1e2e1000 bd000100/ffc003ff 90000000/9f00001f '
              '91000000/ffc003ff 52800082 94000000/fc000000')
        key=adrp_target(entry+0x78,image.word(entry+0x78))+field(0x7c,1)
        if image.read(key,25)!=b'iomfb_enable_edr_scaling\0':
            raise ValueError('display ABI: Legacy EDR boot argument changed')
        check(0xb8,'d2800009/ffe0001f 12000108 38296808 d2800009/ffe0001f aa0003e8 8b090108 3900011f')
        check(0xd4,'d2800001 94000000/fc000000 f9400be8 f9000100/ffc003ff f9400108/ffc003ff b50001c8')
        check(0x120,'94000000/fc000000 f9400be8 f9000100/ffc003ff f9400108/ffc003ff b50001c8')
        check(0x168,'f9400be8 f9400100/ffc003ff f9400101/ffc003ff f9400008 f9405108 d63f0100 340001c0')
        if (field(0xe0,8)!=field(0xe4,8) or field(0xe0,8)!=field(0x170,8)
            or field(0x128,8)!=field(0x12c,8) or field(0x128,8)!=field(0x16c,8)):
            raise ValueError('display ABI: Legacy gate/workloop registration fields disagree')
        return {'edr_state_field':field(0x44,4),'edr_scale_field':field(0x74,4),
                'edr_enable_field':image.word(entry+0xb8)>>5 & 65535,
                'edr_secondary_field':image.word(entry+0xc4)>>5 & 65535,
                'edr_boot_argument':'iomfb_enable_edr_scaling','edr_native_init_reused':True,
                'command_gate_field':field(0xe0,8),'workloop_field':field(0x128,8),
                'command_gate_factory':hex(callee(0xd8)),'workloop_factory':hex(callee(0x120)),
                'add_event_source_slot':field(0x178,1)}
    check(0x30,'b900013f/ffc003ff 5280002a b900012a/ffc003ff')
    check(0x68,'0a0a000b 381e33ab 52a7f00b f9400be8 b900010b/ffc003ff '
          '90000000/9f00001f 91000000/ffc003ff f9400fe1 52800082 94000000/fc000000 '
          '34000080 b85e43a8 b9000be8 14000003 52800028 b9000be8 b9400be8 7100011f '
          '1a9f07e8 12000108 f9400be9 39000128/ffc003ff 52800008 39000128/ffc003ff')
    key=adrp_target(entry+0x7c,image.word(entry+0x7c))+field(0x80,1)
    if image.read(key,25)!=b'iomfb_enable_edr_scaling\0':
        raise ValueError('display ABI: Legacy EDR boot argument changed')
    check(0xc8,'aa0903e0 d280000a aa0a03e1 94000000/fc000000 f9400be9 f9000120/ffc003ff '
          'f940012a/ffc003ff b500018a')
    check(0x114,'94000000/fc000000 f9400be8 f9000100/ffc003ff f9400109/ffc003ff b5000189')
    check(0x154,'f9400be8 f9400109/ffc003ff f9400101/ffc003ff f940012a f940514a aa0903e0 d63f0140 34000180')
    if (field(0xdc,8)!=field(0xe0,8) or field(0xdc,8)!=field(0x15c,8)
        or field(0x11c,8)!=field(0x120,8) or field(0x11c,8)!=field(0x158,8)):
        raise ValueError('display ABI: Legacy gate/workloop registration fields disagree')
    return {'edr_state_field':field(0x38,4),'edr_scale_field':field(0x78,4),
            'edr_enable_field':field(0xbc,1),'edr_secondary_field':field(0xc4,1),
            'edr_boot_argument':'iomfb_enable_edr_scaling','edr_native_init_reused':True,
            'command_gate_field':field(0xdc,8),'workloop_field':field(0x11c,8),
            'command_gate_factory':hex(callee(0xd4)),'workloop_factory':hex(callee(0x114)),
            'add_event_source_slot':field(0x164,1)}


def frequency_owner_contract(image, classes, framebuffer, entry, properties):
    indirect_main = image.darwin_version.startswith('Darwin Kernel Version 21.')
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
    if (p[5]!=0xb9400000|(io['video_limit_field']//4<<10) or p[9]!=0xf94002c0|pixel or p[13]!=0xf94002c0|video
        or any(p[index]!=0xf9406508 for index in (22,29,36))
        or any(p[index]&0xfc000000!=0x94000000 for index in (7,11,15))
        or len({resolve(image,branch_target(properties+index*4,p[index])) for index in (7,11,15)})!=1):
        raise ValueError('display ABI: native display clock property publisher changed')
    published={}
    for index,name,field,bits in [(23,'MaxVideoSrcDownscalingWidth',io['video_limit_field'],32),
            (30,'VideoClock',io['pixel_clock_field'],64),(37,'PixelClock',io['video_clock_field'],64)]:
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
    regions, _ = image.regions('com.apple.driver.AppleH7ADBE0')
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
    if image.darwin_version.startswith('Darwin Kernel Version 21.'):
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
    # The profile bool is stored through x23. Recover that pointer from the
    # same startHardware body instead of assuming a positive byte displacement.
    pattern=('52800008/ffe0001f 8b080017 390002ff/ffc003ff 390002ff/ffc003ff f900001f/ffc003ff '
             '390002ff/ffc003ff 390002df 390002ff d2800000 94000000/fc000000 34000000/ff00001f '
             f'{0xf9400260 | (profile//8<<10):08x} f9400008 f9400508 d63f0100 390002e0')
    indirect = image.darwin_version.startswith('Darwin Kernel Version 21.')
    if indirect:
        pattern=('52800008/ffe0001f 52800009/ffe0001f 3829681f 52800009/ffe0001f 3829681f 8b080017 '
                 'f900001f/ffc003ff 52800008/ffe0001f 3828681f 52800008/ffe0001f 390002df 3828681f '
                 'd2800000 94000000/fc000000 34000000/ff00001f '
                 f'{0xf9400260 | (profile//8<<10):08x} f9400008 f9400508 d63f0100 390002e0/ffc003ff')
    hits=match_instructions([(pc,image.read(pc,n)) for pc,n in regions],pattern)
    if len(hits)!=1:
        raise ValueError('display ABI: Legacy startup underflow policy absent or ambiguous')
    pc=hits[0]
    start=pc-52
    if (start not in pipe['slots'] or image.word(start)!=0xd101c3ff
        or image.word(start+28)!=0xaa0003f3):
        raise ValueError('display ABI: Legacy underflow owner changed')
    field = image.word(pc)>>5 & 65535
    if indirect:
        field += image.word(pc+76)>>10 & 4095
        if field != image.word(pc+36)>>5 & 65535:
            raise ValueError('display ABI: Legacy underflow clear and publication fields disagree')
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
