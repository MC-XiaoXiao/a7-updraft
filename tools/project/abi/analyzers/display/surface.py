"""Recover the IOSurface methods used by the N51 display adapter."""
from __future__ import annotations

from pathlib import Path
import struct

from project.abi.core import ProviderImage, branch_target, match_instructions


def surface_contract(image: ProviderImage, classes: dict) -> dict:
    surface = classes['IOSurface']
    direct = len(surface['slots']) == 16
    if surface['super'] != 'OSObject' or (not direct and surface['instance_size'] != 984):
        raise ValueError('display ABI: unsupported native IOSurface object contract')
    base, size = image.section('com.apple.iokit.IOSurface', b'__TEXT_EXEC', b'__text')
    text = image.read(base, size)

    if image.darwin_version.startswith('Darwin Kernel Version 23.'):
        return surface_contract_23(image, surface, base, text)
    checked = image.darwin_version.startswith('Darwin Kernel Version 22.')

    def getter(words: list[int], label: str) -> int:
        if checked:
            # Darwin 22 also bounds the 80-byte plane records by the allocation
            # count at +0xd0. Match both the indexed field and plane-zero path.
            if label == 'memory descriptor':
                pattern = 'f9401c00 d65f03c0 a9bf7bfd 910003fd f9406408 b940d009 52800a0a 9b0a2129'
            else:
                indexed, scalar = {
                    'plane offset': ('b9400d00', 'b940a000'),
                    'plane row bytes': ('91004108', '91026008'),
                    'plane allocation size': ('91005108', '9102b008'),
                    'plane height': ('91001108', '91025008'),
                    'plane width': ('b6f80109', '91024008'),
                }[label]
                prefix = ('a9bf7bfd 910003fd f9406408 b4000008/ff00001f b940b009 6b01013f '
                          '54000009/ff00001f b940d009 52800a0a 9b0a2129 eb080129')
                matches = [a for a in match_instructions([(base, text)], prefix)
                           if match_instructions([(a + 104, image.read(a + 104, 8))], indexed)
                           and match_instructions([(a + 128, image.read(a + 128, 8))], scalar)]
            if label == 'memory descriptor':
                matches = match_instructions([(base, text)], pattern)
        elif direct:
            if label == 'memory descriptor':
                # The descriptor used by AppleAVEH7 precedes the unchecked
                # allocation-size accessor. Two other leaves read the same field.
                words = [*words, 0xf9406408, 0x52800a09, 0x9ba92028, 0xb9401500, 0xd65f03c0]
            matches = match_instructions([(base, text)], ' '.join(f'{w:08x}' for w in words))
        else:
            pattern = struct.pack('<'+'I'*len(words), *words)
            matches = [address for address in surface['slots'] if image.read(address, len(pattern)) == pattern]
        if len(matches) != 1:
            raise ValueError(f'display ABI: native IOSurface {label} absent or ambiguous')
        return matches[0]

    # Checked plane getter: plane table at +200, count at +176, 80-byte
    # entries. Its fallback is the non-planar scalar for plane zero only.
    prefix = [0xf9406408, 0xb4000108, 0xb940b009, 0x6b01013f,
              0x540000a9, 0x52800a09, 0x9ba92028]
    fallback = [0x14000005, 0x34000061, 0x52800000, 0xd65f03c0]
    entries = {
        'descriptor': getter([0xf9401c00, 0xd65f03c0], 'memory descriptor'),
        'offset': getter([*prefix, 0xb9400d00, 0xd65f03c0, 0x34000061,
                        0x52800000, 0xd65f03c0, 0xb940a000, 0xd65f03c0], 'plane offset'),
        'stride': getter([*prefix, 0x91004108, *fallback, 0x91026008,
                        0xb9400100, 0xd65f03c0], 'plane row bytes'),
        'size': getter([*prefix, 0x91005108, *fallback, 0x9102b008,
                      0xb9400100, 0xd65f03c0], 'plane allocation size'),
        'height': getter([*prefix, 0x91001108, *fallback, 0x91025008,
                        0xb9400100, 0xd65f03c0], 'plane height'),
        'width': getter([0xf9406408, 0xb40000e8, 0xb940b009, 0x6b01013f,
                       0x54000089, 0x52800a09, 0x9ba92028, *fallback,
                       0x91024008, 0xb9400100, 0xd65f03c0], 'plane width'),
    }
    property_entry = copy_property_entry(image, base, text) if direct else borrowed_property_entry(image, surface)
    # Metadata getters agree with the checked plane accessor and the H4 scanout ABI.
    fields = {'format': (0xb940a400, 164), 'stride_flag': (0x39480000, 512) if checked else (0x3947e000, 504),
              'plane_count': (0xb940b000, 176), 'conversion_hint': (0xb940b400, 180)}
    evidence = {}
    for name, (instruction, offset) in fields.items():
        matches = match_instructions([(base, text)], f'{instruction:08x} d65f03c0')
        if not matches:
            raise ValueError(f'display ABI: native IOSurface {name} inline getter absent')
        evidence[name] = {'offset': offset, 'getters': [hex(a) for a in matches]}
    return {'instance_size': surface['instance_size'], 'virtual_count': len(surface['slots']),
            'slots': {} if direct else {k: surface['slots'].index(a) for k, a in entries.items()},
            'fields': evidence,
            'property': {'slot': None if direct else surface['slots'].index(property_entry),
                         'entry': hex(property_entry), 'key_type': 'const OSSymbol *',
                         'borrowed_result': not direct, 'lock_field': 128,
                         'dictionary_field': 240 if checked else 232, 'seed_offset': 32 if checked else 24},
            'functions': {name: hex(address) for name, address in entries.items()}}


def surface_contract_23(image, surface, base, text):
    def unique(pattern):
        entry, = match_instructions([(base, text)], pattern)
        return entry

    # The two counts bound a table of 56-byte records. Each getter also
    # selects the corresponding inline scalar for a non-planar surface.
    prefix = ('a9bf7bfd 910003fd f940c008 b4000008/ff00001f b9409809 6b01013f '
              '54000009/ff00001f b9418809 5280070a 9b0a2129 eb080129')
    planes = match_instructions([(base, text)], prefix)
    entries = {'descriptor': unique('f9401800 d65f03c0 a9bf7bfd 910003fd f940c008 b9418809 5280070a 9b0a2129')}
    for name, indexed, scalar in (
        ('offset', 'b7f80269 91006108 14000005', '9101e008'),
        ('stride', 'b7f80269 91008108 14000005', '9101a008'),
        ('size', 'b7f80269 9100a108 14000005', '91024008'),
        ('height', 'b7f80269 91002108 14000005', '91018008'),
        ('width', 'b6f80109 90000000/9f00001f 91000000/ffc003ff 94000000/fc000000', '91016008'),
    ):
        tail = f'{indexed} 34000061 d2800000 14000003 {scalar} f9400100 a8c17bfd d65f03c0'
        entry, = (pc for pc in planes if match_instructions([(pc+124, image.read(pc+124, 44))], tail))
        entries[name] = entry

    # The symbol-key wrapper holds the lock around the seed and dictionary
    # lookup. The helper retains ordinary results before returning.
    prop = unique('a9bd57f6 a9014ff4 a9027bfd 910083fd aa0203f3 aa0103f4 aa0003f5 f9402800 '
                  '94000000/fc000000 aa1503e0 aa1403e1 aa1303e2 94000000/fc000000 aa0003f3 '
                  'f9402aa0 94000000/fc000000 aa1303e0 a9427bfd a9414ff4 a8c357f6 d65f03c0')
    helper = branch_target(prop+48, image.word(prop+48))
    if (helper != unique('a9be4ff4 a9017bfd 910043fd aa0103f3 aa0003f4 f940bc08 b9402108 b9000048 f940d408')
            or not match_instructions([(helper+128, image.read(helper+128, 16))], 'f9400268 f9401108 aa1303e0 d63f0100')):
        raise ValueError('display ABI: IOSurface copy result ownership differs')
    entries['stride_flag'] = unique('394ec408 53010500 d65f03c0')
    entries['conversion_hint'] = unique('f940bc08 3941a900 d65f03c0')
    fields = {name: {'offset': offset, 'getters': [hex(unique(pattern))]}
              for name, offset, pattern in [('format', 128, 'b9408000 d65f03c0 b9401000 d65f03c0 f9402c00'),
                                            ('plane_count', 152, 'b9409800 d65f03c0 f9404800 d65f03c0 f9404400')]}
    return {'instance_size': surface['instance_size'], 'virtual_count': len(surface['slots']),
            'slots': {}, 'fields': fields, 'functions': {k: hex(v) for k, v in entries.items()},
            'property': {'slot': None, 'entry': hex(prop), 'key_type': 'const OSSymbol *',
                         'borrowed_result': False, 'lock_field': 80, 'dictionary_field': 424, 'seed_offset': 32}}


def copy_property_entry(image, base, text):
    # The symbol lookup saves x2 (seed), takes the recursive lock and copies
    # the dictionary's seed. Ordinary results receive a retain before unlock.
    prefix = ('a9bd57f6 a9014ff4 a9027bfd 910083fd aa0203f5 aa0103f4 aa0003f3 f9404000 '
              '94000000/fc000000 f9406268 b9401908 b90002a8 f9407660/fffffff7')
    if image.darwin_version.startswith('Darwin Kernel Version 22.'):
        prefix = ('a9bd57f6 a9014ff4 a9027bfd 910083fd aa0203f5 aa0103f4 aa0003f3 f9404000 '
                  '94000000/fc000000 f9406268 b9402108 b90002a8 f9407a68')
    matches = match_instructions([(base, text)], prefix)
    if len(matches) != 1:
        raise ValueError('display ABI: IOSurface property copy absent or ambiguous')
    entry = matches[0]
    body = image.read(entry, 196)
    # getObject(key), then either copy the special value or retain the object.
    get_object = struct.pack('<5I', 0xf9400008, 0xf9409508, 0xaa1403e1, 0xd63f0100, 0xaa0003f4)
    retain = struct.pack('<5I', 0xf9400288, 0xf9401108, 0xaa1403e0, 0xd63f0100, 0xf9404260)
    if get_object not in body or retain not in body:
        raise ValueError('display ABI: IOSurface copy result ownership differs')
    return entry


def borrowed_property_entry(image, surface):
    property_pattern=[0xa9bd57f6,0xa9014ff4,0xa9027bfd,0x910083fd,
        0xaa0203f5,0xaa0103f4,0xaa0003f3,0xf9404000,None,
        0xf9406268,0xb9401908,0xb90002a8,0xf9407675,0xb40001f5,
        0xb40000f4,0xf94002a8,0xf9409508,0xaa1503e0,0xaa1403e1,
        0xd63f0100,0xaa0003f5,0xf9404260,None,0xaa1503e0,
        0xa9427bfd,0xa9414ff4,0xa8c357f6,0xd65f03c0,0xaa1303e0,
        None,0xf9407675,0xb5fffe14,0x17fffff5]
    property_candidates=[]
    for index,address in enumerate(surface['slots']):
        words=struct.unpack('<33I',image.read(address,132))
        if all(expected is None or value==expected for expected,value in zip(property_pattern,words)):
            property_candidates.append((index,address,words))
    if len(property_candidates)!=1:
        raise ValueError('display ABI: native IOSurface borrowed property lookup absent or ambiguous')
    property_slot,property_entry,property_words=property_candidates[0]
    if any(property_words[index]&0xfc000000!=0x94000000 for index in (8,22,29)):
        raise ValueError('display ABI: native IOSurface property lock calls changed')
    return property_entry


def emit_surface_header(contract: dict, directory: Path) -> dict[str, int]:
    header = '''/* Generated from the selected IOSurface provider. */
#pragma once
#include <stdint.h>
namespace N51DisplayABI {
'''
    direct = not contract['slots']
    bindings = {}
    if direct:
        for name, entry in {**contract['functions'], 'property': contract['property']['entry']}.items():
            bindings['_n51_display_surface_' + name] = int(entry, 16)
        header += 'extern "C" void *n51_display_surface_descriptor(void *);\n'
        header += 'extern "C" void *n51_display_surface_property(void *, const void *, uint32_t *);\n'
        wide = 'stride_flag' in contract['functions']
        if wide:
            header += 'extern "C" bool n51_display_surface_stride_flag(void *);\n'
            header += 'extern "C" uint8_t n51_display_surface_conversion_hint(void *);\n'
        for name in ('offset', 'stride', 'size', 'width', 'height'):
            result = 'uint64_t' if wide else 'uint32_t'
            header += f'extern "C" {result} n51_display_surface_{name}(void *, uint32_t);\n'
    else:
        header += f'constexpr unsigned Surface_property_slot = {contract["property"]["slot"]};\n'
    header += f'#define N51_SURFACE_PROPERTY_RETAINED {int(not contract["property"]["borrowed_result"])}\n'
    for name, value in contract['slots'].items():
        header += f'constexpr unsigned Surface_{name}_slot = {value};\n'
    for name, evidence in contract['fields'].items():
        header += f'constexpr unsigned Surface_{name}_field = {evidence["offset"]};\n'
    header += '''
template<class Result, class Object, class... Args>
inline Result surfaceCall(Object *surface, unsigned slot, Args... args) {
    const auto *methods = *reinterpret_cast<const uintptr_t *const *>(surface);
    using Method = Result (*)(Object *, Args...);
    return reinterpret_cast<Method>(methods[slot])(surface, args...);
}
template<class Result, class Object>
inline Result surfaceField(Object *surface, unsigned offset) {
    Result value;
    __builtin_memcpy(&value, reinterpret_cast<const uint8_t *>(surface)+offset, sizeof(value));
    return value;
}
template<class Descriptor, class Object>
inline Descriptor *surfaceDescriptor(Object *surface) {
'''
    if direct:
        header += '    return static_cast<Descriptor *>(n51_display_surface_descriptor(surface));\n'
    else:
        header += '    return surfaceCall<Descriptor *>(surface, Surface_descriptor_slot);\n'
    header += '''}
template<class Result, class Object, class Symbol>
inline Result *surfaceProperty(Object *surface,const Symbol *key,uint32_t *seed) {
'''
    if direct:
        header += '    return static_cast<Result *>(n51_display_surface_property(surface, key, seed));\n'
    else:
        header += '    return surfaceCall<Result *>(surface, Surface_property_slot, key, seed);\n'
    header += '}\n'
    for name in ('offset', 'stride', 'size', 'width', 'height'):
        header += f'template<class Object> inline uint32_t surface{name.title()}(Object *surface, uint32_t plane) {{\n'
        if direct:
            header += f'    return n51_display_surface_{name}(surface, plane);\n'
        else:
            header += f'    return surfaceCall<uint32_t>(surface, Surface_{name}_slot, plane);\n'
        header += '}\n'
    header += '''
template<class Object>
inline uint32_t surfaceFormat(Object *surface) {
    return surfaceField<uint32_t>(surface, Surface_format_field);
}
template<class Object>
inline bool surfaceStrideInQuads(Object *surface) {
'''
    if 'stride_flag' in contract['functions']:
        header += '    return n51_display_surface_stride_flag(surface);\n'
    else:
        header += '    return surfaceField<uint8_t>(surface, Surface_stride_flag_field) != 0;\n'
    header += '''}
template<class Object>
inline uint32_t surfacePlaneCount(Object *surface) {
    return surfaceField<uint32_t>(surface, Surface_plane_count_field);
}
template<class Object>
inline uint32_t surfaceConversionHint(Object *surface) {
'''
    if 'conversion_hint' in contract['functions']:
        header += '    return n51_display_surface_conversion_hint(surface);\n'
    else:
        header += '    return surfaceField<uint32_t>(surface, Surface_conversion_hint_field);\n'
    header += '''}
} // namespace N51DisplayABI
'''
    directory.mkdir(parents=True, exist_ok=True)
    (directory/'NativeSurfaceABI.h').write_text(header)
    return bindings
