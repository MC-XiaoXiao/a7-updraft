"""Bind the recovered N51 codec to the selected embedded audio family."""
from __future__ import annotations

import hashlib
import json
from pathlib import Path
import struct

from project import ROOT
from project.analysis.display_abi import constructor
from project.analysis.native_abi import ProviderImage, branch_target, canonical_moves, inspect_classes, match_instructions
from project.analysis.pmgr_abi import words

DRIVER = ROOT / 'drivers/audio/AppleCS42L67Audio'
CLASSES = {
    'AppleCS42L67Audio': ('AppleCSSPIAudio', 337, 341, 616,
                         ('_n51_audio_data_fffffff00756ee70', '_n51_audio_data_fffffff00756ee80')),
    'AppleCS42L67Mikey': ('AppleCSHTDCodecMikey', 277, 281, 432,
                         ('_n51_audio_data_fffffff00756f9f8', '_n51_audio_data_fffffff00756fa08')),
    'AppleCS42L67MikeyBus': ('AppleCSCodecLineOutMikeyBus', 319, 320, 1264,
                            ('_n51_audio_data_fffffff007570338', '_n51_audio_data_fffffff007570348')),
}
PARENT_SIZES = {'AppleCSSPIAudio': 424, 'AppleCSHTDCodecMikey': 424,
                'AppleCSCodecLineOutMikeyBus': 1256}


def slot(parent: str, index: int, insertions=(), mikey_insertions=()) -> int:
    if index < 12:
        return index
    if parent == 'AppleCSSPIAudio':
        index += 1
        for added in insertions:
            index += index >= added
        return index
    if parent == 'AppleCSHTDCodecMikey':
        index += 1 if index < 202 else 3 if index < 225 else 4
        for added in mikey_insertions:
            index += index >= added
        return index
    return index + 1


def control_bases(image, block_control):
    # The block getter delegates ID translation to the engine. The scalar
    # initializer allocates its native array before adding the 'inpt' selector.
    lookup, = [branch_target(pc, w) for pc, w in words(image, block_control) if w >> 26 == 0x25]
    block, = [w >> 10 & 4095 for _, w in words(image, lookup) if w & 0xffc003e0 == 0x71000020]
    regions, _ = image.regions('com.apple.driver.AppleEmbeddedAudio')
    init, = match_instructions([(a, image.read(a, n)) for a, n in regions],
        '52800000/ffe0001f 94000000/fc000000 aa0003f4 b4000000/ff00001f '
        '91000000/ffc00000 528e0e80/ffffffe0 72ad2dc0/ffffffe0')
    return block, image.word(init) >> 5 & 65535


def codec_insertions(image, slots, block, ios15=False):
    # Locate the added entries in AppleEmbeddedAudio by their bodies.
    # The first precedes the boolean getter. The control handler is followed
    # by a pure slot and an overload that forwards to that slot.
    getter = struct.pack('<4I', 0xf9400100, 0xf9400008, 0xf9403501, 0xd61f0020)
    first, = [i for i, entry in enumerate(slots[:-1]) if image.read(entry + 8, 16) == getter
              and image.word(slots[i + 1]) & 0xffc003ff == 0x39400000]
    compare = 16 if ios15 else 8
    control, = [i for i, entry in enumerate(slots)
                if image.word(entry + compare) == (0x7100003f | (block - 1) << 10)
                and image.word(entry + compare + 8) == (0x7100003f | (block - 2) << 10)]
    forward = control + 2
    if image.read(slots[forward], 12) != struct.pack('<3I', 0xf9400008,
            0xf9400103 | (forward - 1) << 10, 0xd61f0060):
        raise ValueError('audio ABI: control overload does not forward to the native slot')
    if ios15:
        refresh = struct.pack('<2I', 0xf9409800, 0xb4000040)
        if image.read(slots[first - 1], 8) != refresh:
            raise ValueError('audio ABI: native audio refresh method not found')
        setter, = [i for i, entry in enumerate(slots)
                   if image.read(entry, 8) == struct.pack('<2I', 0x39036401, 0xd65f03c0)]
        return first - 1, first, setter, control, forward
    return first, control, forward


def private_imports(image: ProviderImage, exports: dict, imports: dict) -> dict[str, int]:
    ranges, code, structors, result = {}, {}, {}, {}
    for address, record in imports.items():
        if 'provider' not in record:
            continue
        bundle = record['provider']
        if bundle not in ranges:
            if bundle not in image.kexts:
                raise ValueError(f'audio ABI: provider {bundle} missing for {address}')
            ranges[bundle], _ = image.regions(bundle)
        if 'structor' in record:
            name = record['structor']['class']
            if name not in structors:
                vtable = exports[f'__ZTV{len(name)}{name}']
                structors[name] = constructor(image, ranges[bundle], vtable)
            result[address] = structors[name][record['structor']['index']]
            continue
        if bundle not in code:
            code[bundle] = [(start, canonical_moves(image.read(start, size))) for start, size in ranges[bundle]]
        candidates = match_instructions(code[bundle], record['fingerprint'])
        if 'alternate_fingerprint' in record:
            candidates += match_instructions(code[bundle], record['alternate_fingerprint'])
        if 'tail' in record:
            tail = record['tail']
            expected = bytes.fromhex(tail['bytes'])
            matched = []
            for candidate in candidates:
                instruction = candidate + 4 * tail['instruction']
                target = branch_target(instruction, image.word(instruction))
                if any(start <= target <= start + size - len(expected) for start, size in ranges[bundle]):
                    if canonical_moves(image.read(target, len(expected))) == expected:
                        matched.append(candidate)
            candidates = matched
        if len(candidates) != 1:
            raise ValueError(f'audio ABI: {address} in {bundle} has {len(candidates)} matches '
                             f'for {record["evidence"]}')
        result[address] = candidates[0]
    return result


def audio_bindings(source: Path, kernel: Path, directory: Path) -> dict:
    image = ProviderImage(source)
    ios15 = image.darwin_version.startswith('Darwin Kernel Version 21.')
    if (not image.darwin_version.startswith(('Darwin Kernel Version 19.', 'Darwin Kernel Version 20.',
                                            'Darwin Kernel Version 21.'))
            or struct.unpack_from('<II', image.data, 4) != (0x0100000c, 0)):
        raise ValueError('audio ABI requires an iOS 13 through 15 arm64 kernelcache')
    abi = inspect_classes(source, kernel, directory)
    classes = {c['name']: c for c in abi['classes']}
    exports = abi['symbols']
    named = {address: name for name, address in exports.items()}
    bindings = {}
    definitions = []
    engine = classes['AppleEmbeddedAudio']
    imports = json.loads((DRIVER / 'Imports.json').read_text())
    expanded = len(engine['slots']) in (338, 340)
    variant_builds = ('18H17', '19H422') if ios15 else ('18H17',) if expanded else ()
    for build in variant_builds:
        variants = json.loads((DRIVER.parent / 'abi' / build / 'codec-imports.json').read_text())
        for key, variant in variants.items():
            imports[key].update(variant)
    private = private_imports(image, exports, imports)
    block_lookup, = (private[key] for key, record in imports.items() if record.get('role') == 'block-control')
    block, custom = control_bases(image, block_lookup)
    # Dispatch precedes the donor slots. The native property at +384 adds
    # a getter, setter and default method before the two pure SPI hooks.
    insertions = () if len(engine['slots']) == 332 else (179, 180, 181)
    if expanded:
        insertions += codec_insertions(image, engine['slots'], block, ios15)
    # The 19H422 receiver acquired two default methods before its register dispatch.
    # Its HTD subclass grew by eight bytes, moving the N51 codec pointer with it.
    mikey_insertions = (245, 246) if ios15 else ()
    mikey_parent_size = PARENT_SIZES['AppleCSHTDCodecMikey'] + (8 if ios15 else 0)
    mikey_size = mikey_parent_size + 8
    spi = classes['AppleCSSPIAudio']
    # Keep the recovered private tail at +440 until the native parent reaches it.
    codec_private = max(440, spi['instance_size'])
    codec_size = codec_private + (616 - 440)

    def symbol(address: int) -> str:
        # Kernel addresses use their exported names so the shared linker can
        # resolve them against the locally built XNU, rather than a stock VA.
        if address in named:
            return named[address]
        name = f'_n51_audio_native_{address:x}'
        bindings[name] = address
        return name

    # The recovered tables keep the original class-specific entries, then
    # obtain every inherited entry (including Dispatch) from the native parent.
    overrides = json.loads((DRIVER / 'VTables.json').read_text())
    for name, (parent, old_count, new_count, size, labels) in CLASSES.items():
        native = classes.get(parent)
        parent_size = PARENT_SIZES[parent]
        if parent == 'AppleCSSPIAudio':
            parent_size = engine['instance_size'] + 16
            new_count = old_count + 1 + len(insertions)
        elif parent == 'AppleCSHTDCodecMikey':
            parent_size = mikey_parent_size
            new_count += len(mikey_insertions)
        if not native or len(native['slots']) != new_count or native['instance_size'] != parent_size:
            raise ValueError(f'audio ABI: incompatible native parent layout for {parent}')
        entries = [symbol(a) for a in native['slots']]
        child = overrides[name]
        for index, address in child['overrides'].items():
            index = int(index)
            target = (slot(parent, index, insertions, mikey_insertions) if index < old_count
                      else new_count + index - old_count)
            while len(entries) <= target:
                entries.append('0')
            entries[target] = f'_n51_audio_code_{int(address, 0):x}'
        table, address_point = labels
        definitions += ['.section __DATA_CONST,__const', '.p2align 3',
                        f'.globl __ZTV{len(name)}{name}', f'__ZTV{len(name)}{name}:',
                        f'{table}:', '.quad 0, 0', f'{address_point}:']
        definitions += ['.quad ' + entry for entry in entries]
        # MetaClass also gained Dispatch before alloc in iOS 13.
        meta = exports['__ZTV11OSMetaClass'] + 16
        inherited = struct.unpack('<14Q', image.read(meta, 14 * 8))
        metatable = [symbol(a) for a in inherited]
        for index, address in child['meta_overrides'].items():
            index = int(index)
            metatable[index if index < 12 else index + 1] = f'_n51_audio_code_{int(address, 0):x}'
        maddr = int(child['meta_vtable'], 0)
        definitions += ['.p2align 3', f'_n51_audio_data_{maddr:x}:', '.quad 0, 0',
                        f'_n51_audio_data_{maddr + 16:x}:']
        definitions += ['.quad ' + entry for entry in metatable]

    macros = [f'#define N51_AUDIO_CODEC_PRIVATE(offset) ({codec_private} + (offset))',
              f'#define N51_AUDIO_CODEC_SIZE {codec_size}',
              f'#define N51_AUDIO_SPI_NUB {engine["instance_size"]}',
              f'#define N51_AUDIO_MIKEY_CODEC {mikey_parent_size}',
              f'#define N51_AUDIO_MIKEY_SIZE {mikey_size}',
              f'#define N51_AUDIO_MIKEY_SLOT_275 {slot("AppleCSHTDCodecMikey", 275, mikey_insertions=mikey_insertions) * 8}',
              f'#define N51_AUDIO_BLOCK_BASE {block}', f'#define N51_AUDIO_CUSTOM_BASE {custom}']
    codec_count = overrides['AppleCS42L67Audio']['virtual_count']
    macros += [f'#define N51_AUDIO_CODEC_SLOT_{i} {slot("AppleCSSPIAudio", i, insertions) * 8}'
               for i in range(codec_count)]
    for address, record in imports.items():
        if record.get('implementation') == 'recovered':
            macros.append(f'#define _n51_audio_import_{int(address, 0):x} _n51_audio_code_{int(address, 0):x}')
            continue
        if 'symbol' in record:
            name = record['symbol']
            if name == '__ZN15OSMetaClassBase9_ptmf2ptfEPKS_MS_FvvEm' and name not in exports:
                name = name[:-1]
            if name == '__mh_execute_header':
                target = int(next(s['vmaddr'] for s in image.segments if s['name'] == '__TEXT'), 16)
            else:
                target = exports[name]
            bindings[name] = target
        else:
            name = symbol(private[address])
        macros.append(f'#define _n51_audio_import_{int(address, 0):x} {name}')
    # Literal reads through an original parent table are mapped by entry,
    # rather than retaining an old byte offset into the new table.
    for name, (parent, old_count, _, _, _) in CLASSES.items():
        original = int(overrides[name]['parent_vtable'], 0)
        native = exports[f'__ZTV{len(parent)}{parent}']
        for index in range(old_count):
            target = native + 16 + 8 * slot(parent, index, insertions, mikey_insertions)
            alias = f'_n51_audio_parent_entry_{original + 16 + index * 8:x}'
            bindings[alias] = target
            macros.append(f'#define _n51_audio_data_{original + 16 + index * 8:x} {alias}')
        macros.append(f'#define _n51_audio_data_{original:x} __ZTV{len(parent)}{parent}')
    directory.mkdir(parents=True, exist_ok=True)
    (directory / 'NativeAudioSymbols.h').write_text('\n'.join(macros) + '\n')
    (directory / 'NativeAudioVTables.inc').write_text('\n'.join(definitions) + '\n')
    (directory / 'audio-symbols.txt').write_text(''.join(f'{a:x},{n}\n' for n, a in bindings.items()))
    record = {
        'provider': str(source.resolve()),
        'provider_sha256': hashlib.sha256(image.data).hexdigest(),
        'private_imports': {address: hex(target) for address, target in private.items()},
        'classes': {n: {'parent': p, 'size': {'AppleCSSPIAudio': codec_size,
                                            'AppleCSHTDCodecMikey': mikey_size}.get(p, size),
                        'parent_size': classes[p]['instance_size'], 'parent_virtual_count': len(classes[p]['slots']),
                        'virtual_count': overrides[n]['virtual_count'] + len(classes[p]['slots']) - old}
                    for n, (p, old, _, size, _) in CLASSES.items()},
        'codec_layout': {'private': codec_private, 'spi_nub': engine['instance_size'],
                         'added_slots': insertions, 'block_base': block, 'custom_scalar_base': custom},
        'mikey_added_slots': mikey_insertions,
        'hardware_verified': False,
    }
    (directory / 'audio-bindings.json').write_text(json.dumps(record, indent=2) + '\n')
    return record
