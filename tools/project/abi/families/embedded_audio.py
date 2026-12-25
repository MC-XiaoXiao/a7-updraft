"""Target-kernelcache ABI provider for the AppleEmbeddedAudio / AppleCSSPIAudio family."""
from __future__ import annotations

import hashlib
from pathlib import Path
import struct

from project import ROOT
from project.abi.core import (
    ProviderContext,
    ProviderImage,
    branch_target,
    darwin_major,
    match_instructions,
    require_arm64,
    words,
)
from project.abi.rules import RuleSolver


RULES = ROOT / 'abi/families/embedded_audio.json'
PARENT_BASE_SIZES = {
    'AppleCSSPIAudio': 424,
    'AppleCSHTDCodecMikey': 424,
    'AppleCSCodecLineOutMikeyBus': 1256,
}
OLD_PARENT_SLOTS = {
    'AppleCSSPIAudio': 337,
    'AppleCSHTDCodecMikey': 277,
    'AppleCSCodecLineOutMikeyBus': 319,
}


def _slot_map(parent: str, old_count: int, insertions=(), mikey_insertions=()) -> dict[int, int]:
    mapping = {}
    for index in range(old_count):
        if index < 12:
            target = index
        elif parent == 'AppleCSSPIAudio':
            target = index + 1
            for added in insertions:
                target += target >= added
        elif parent == 'AppleCSHTDCodecMikey':
            target = index + (1 if index < 202 else 3 if index < 225 else 4)
            for added in mikey_insertions:
                target += target >= added
        else:
            target = index + 1
        mapping[index] = target
    return mapping


def _control_bases(image: ProviderImage, block_control: int) -> tuple[int, int]:
    lookup, = [branch_target(pc, w) for pc, w in words(image, block_control) if w >> 26 == 0x25]
    block, = [w >> 10 & 4095 for _, w in words(image, lookup) if w & 0xffc003e0 == 0x71000020]
    regions, _ = image.regions('com.apple.driver.AppleEmbeddedAudio')
    init, = match_instructions(
        [(a, image.read(a, n)) for a, n in regions],
        '52800000/ffe0001f 94000000/fc000000 aa0003f4 b4000000/ff00001f '
        '91000000/ffc00000 528e0e80/ffffffe0 72ad2dc0/ffffffe0',
    )
    return block, (image.word(init) >> 5) & 65535


def _codec_insertions(image: ProviderImage, slots: list[int], block: int) -> tuple[int, ...]:
    getter = struct.pack('<4I', 0xf9400100, 0xf9400008, 0xf9403501, 0xd61f0020)
    first, = [
        i for i, entry in enumerate(slots[:-1])
        if image.read(entry + 8, 16) == getter and (image.word(slots[i + 1]) & 0xffc003ff) == 0x39400000
    ]
    control, = [
        i for i, entry in enumerate(slots)
        if any(
            image.word(entry + cmp_off) == (0x7100003f | ((block - 1) << 10))
            and image.word(entry + cmp_off + 8) == (0x7100003f | ((block - 2) << 10))
            for cmp_off in (8, 16)
        )
    ]
    forward = control + 2
    if image.read(slots[forward], 12) != struct.pack('<3I', 0xf9400008, 0xf9400103 | ((forward - 1) << 10), 0xd61f0060):
        raise ValueError('audio ABI: control overload does not forward to the native slot')
    added: list[int] = []
    refresh = struct.pack('<2I', 0xf9409800, 0xb4000040)
    if image.read(slots[first - 1], 8) == refresh:
        added.append(first - 1)
    added.append(first)
    setters = [
        i for i, entry in enumerate(slots)
        if image.read(entry, 8) == struct.pack('<2I', 0x39036401, 0xd65f03c0)
    ]
    added.extend(setters)
    added.extend((control, forward))
    return tuple(added)


def resolve(source: Path, kernel: Path, directory: Path, ctx: ProviderContext | None = None) -> dict:
    ctx = ctx or ProviderContext.load(source, kernel, directory)
    image = ctx.image
    require_arm64(image)
    darwin = darwin_major(image)
    if darwin not in (19, 20, 21):
        raise ValueError('audio ABI requires an iOS 13 through 15 arm64 kernelcache')
    ios15 = darwin == 21

    abi = ctx.abi
    classes = ctx.classes
    exports = ctx.exports

    solver = RuleSolver(image, abi)
    bindings = solver.resolve_file(RULES)

    idx = solver.index('com.apple.driver.AppleEmbeddedAudio')
    pair = []
    for addr in idx.query(vslots=[42], max_size=120, min_calls=1, max_calls=1):
        ws = [w for (w,) in struct.iter_unpack('<I', image.read(addr, idx.functions[addr].size))]
        offs = [
            ((ws[i - 1] >> 10) & 4095) * 8
            for i in range(1, len(ws))
            if ws[i] == 0xa94007e2 and (ws[i - 1] & 0xffc003ff) == 0xf9400100
        ]
        if len(offs) == 1:
            pair.append((offs[0], addr))
    pair.sort()
    if len(pair) != 2 or pair[1][0] - pair[0][0] != 16:
        raise ValueError(f'audio ABI: control/block lookup helpers absent or ambiguous ({len(pair)})')
    bindings['__abi_audio_h06'] = pair[0][1]
    bindings['__abi_audio_block_control'] = pair[1][1]

    engine = classes['AppleEmbeddedAudio']
    block, custom = _control_bases(image, bindings['__abi_audio_block_control'])
    expanded = len(engine['slots']) >= 338
    insertions = () if len(engine['slots']) == 332 else (179, 180, 181)
    if expanded:
        insertions += _codec_insertions(image, engine['slots'], block)

    mikey = classes['AppleCSHTDCodecMikey']
    mikey_insertions = (245, 246) if len(mikey['slots']) == 283 else ()
    mikey_parent_size = mikey['instance_size']
    mikey_size = mikey_parent_size + 8
    spi = classes['AppleCSSPIAudio']
    codec_private = max(440, spi['instance_size'])
    codec_size = codec_private + (616 - 440)

    expected_parents = {
        'AppleCSSPIAudio': (OLD_PARENT_SLOTS['AppleCSSPIAudio'] + 1 + len(insertions), engine['instance_size'] + 16),
        'AppleCSHTDCodecMikey': (281 + len(mikey_insertions), mikey_parent_size),
        'AppleCSCodecLineOutMikeyBus': (320, PARENT_BASE_SIZES['AppleCSCodecLineOutMikeyBus']),
    }
    for parent_name, (exp_slots, exp_size) in expected_parents.items():
        native = classes.get(parent_name)
        if not native or len(native['slots']) != exp_slots or native['instance_size'] != exp_size:
            raise ValueError(f'audio ABI: incompatible native parent layout for {parent_name}')

    slot_maps = {
        'AppleCSSPIAudio': {
            **_slot_map('AppleCSSPIAudio', OLD_PARENT_SLOTS['AppleCSSPIAudio'], insertions=insertions),
            # Child-appended slots (337, 338) shift by the same parent growth delta.
            **{
                337 + k: len(spi['slots']) + k
                for k in range(2)
            },
        },
        'AppleCSHTDCodecMikey': _slot_map(
            'AppleCSHTDCodecMikey', OLD_PARENT_SLOTS['AppleCSHTDCodecMikey'], mikey_insertions=mikey_insertions
        ),
        'AppleCSCodecLineOutMikeyBus': _slot_map(
            'AppleCSCodecLineOutMikeyBus', OLD_PARENT_SLOTS['AppleCSCodecLineOutMikeyBus']
        ),
    }

    meta_addr = exports['__ZTV11OSMetaClass'] + 16
    meta_slots = list(struct.unpack('<14Q', image.read(meta_addr, 14 * 8)))

    constants = {
        'codec_private': codec_private,
        'codec_size': codec_size,
        'spi_nub': engine['instance_size'],
        'mikey_codec': mikey_parent_size,
        'mikey_size': mikey_size,
        'block_base': block,
        'custom_base': custom,
    }

    return {
        'provider': str(source.resolve()),
        'provider_sha256': hashlib.sha256(image.data).hexdigest(),
        'constants': constants,
        'slot_maps': slot_maps,
        'bindings': bindings,
        'provider_classes': classes,
        'provider_exports': exports,
        'meta_vtable_slots': meta_slots,
        'native_symbol_prefix': '_abi_audio_native_',
    }
