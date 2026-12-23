"""Apply symbol-based graphics edits to a single-file arm64 dyld cache."""
import argparse
import json
import mmap
from pathlib import Path
import shutil
import struct
import tempfile

from project import ROOT
from project.analysis.native_abi import adrp_target
from project.build.context import PATCH_DIR
from project.dyld.edit_image import image_location
from project.dyld.image import commands
from project.dyld.recover import _function_starts, _stub_symbols, layout


DEFAULT_PROFILE = PATCH_DIR / 'graphics.json'
GRAPHICS_IMAGES = {
    '/System/Library/Frameworks/CoreImage.framework/CoreImage',
    '/System/Library/PrivateFrameworks/MobileIcons.framework/MobileIcons',
    '/System/Library/Frameworks/QuartzCore.framework/QuartzCore',
    '/System/Library/PrivateFrameworks/OnBoardingKit.framework/OnBoardingKit',
}


def _symbol_tables(data, header):
    for at, kind, _ in commands(data, header):
        if kind == 2:  # LC_SYMTAB
            yield struct.unpack_from('<4I', data, at + 8)[:3]
    local, size = struct.unpack_from('<QQ', data, 72)
    if size:
        nlists, _, strings, _, entries, count = struct.unpack_from('<6I', data, local)
        for index in range(count):
            image, start, length = struct.unpack_from('<3I', data, local + entries + 12 * index)
            if image == header:
                yield local + nlists + 16 * start, length, local + strings


def _symbol(data, header, name, text):
    name = name.encode() + b'\0'
    addresses = set()
    for nlists, count, strings in _symbol_tables(data, header):
        for index in range(count):
            offset, kind, _, _, address = struct.unpack_from('<IBBHQ', data, nlists + 16 * index)
            if kind & 0xee == 0x0e and text['vm'] <= address < text['vm'] + text['size']:
                if data[strings + offset:strings + offset + len(name)] == name:
                    addresses.add(address)
    if len(addresses) != 1:
        raise ValueError(f'{name[:-1].decode()} has {len(addresses)} matches in the selected image')
    return addresses.pop()


def _image(data, path):
    if path not in GRAPHICS_IMAGES:
        raise ValueError(f'Unsupported graphics image: {path}')
    try:
        mappings, _, header = image_location(data, path)
    except KeyError as error:
        raise ValueError(f'Image is absent from the selected cache: {path}') from error
    _, sections = layout(data, header)
    text = next(section for section in sections if (section['segment'], section['name']) == ('__TEXT', '__text'))
    return mappings, header, text


def _check_reference(data, mappings, function, offset, rule, symbol, expected):
    adrp_at, add_at = 4 * rule['adrp'], 4 * rule['add']
    page, = struct.unpack_from('<I', data, offset + adrp_at)
    add, = struct.unpack_from('<I', data, offset + add_at)
    address = adrp_target(function + adrp_at, page) + (add >> 10 & 0xfff)
    for start, size, file, _, _ in mappings:
        delta = address - start
        if 0 <= delta <= size - len(expected) and data[file + delta:file + delta + len(expected)] == expected:
            return
    raise ValueError(f'{symbol} referenced data differs from the graphics profile')


def _branch(word, address, target):
    displacement = target - address
    if word & 0x7c000000 != 0x14000000:
        raise ValueError(f'Expected an ARM64 B or BL at {address:#x}')
    if displacement % 4 or not -(1 << 27) <= displacement < (1 << 27):
        raise ValueError(f'Graphics branch target is out of ARM64 range: {target:#x}')
    return (word & 0xfc000000) | (displacement // 4 & 0x3ffffff)


def _epilogue(data, header, text, symbol, function, offset, body_end, expected):
    starts = list(_function_starts(data, header))
    function_end = next((start for start in starts if start > function), text['vm'] + text['size'])
    stop = offset + function_end - function
    if function not in starts or body_end > stop:
        raise ValueError(f'{symbol} extent differs from the graphics profile')
    matches = [pos for pos in range(body_end, stop - len(expected) + 1, 4)
               if data[pos:pos + len(expected)] == expected]
    if len(matches) != 1:
        raise ValueError(f'{symbol} has {len(matches)} matching return sequences')
    return function + matches[0] - offset


def resolve_patch(data, rule, directory):
    mappings, header, text = _image(data, rule['image'])
    symbol = rule['symbol']
    function = _symbol(data, header, symbol, text)
    offset = text['file'] + function - text['vm']
    match, replace = rule['match'], rule['replace']
    template = {}
    if 'byte_template' in rule:
        source = rule['byte_template']
        template = json.loads((directory / source['file']).read_text())['patches'][source['patch']]
    prefix = bytes.fromhex(match.get('prefix', ''))
    before = bytes.fromhex(match.get('bytes', template.get('before', '')))
    after = bytearray.fromhex(replace.get('bytes', template.get('after', '')))
    delta = replace['offset']
    extent = len(prefix) + len(before)
    if (not before or not after or any(size % 4 for size in (len(prefix), len(before), len(after), delta))
            or not 0 <= delta <= extent - len(after) or function + extent > text['vm'] + text['size']):
        raise ValueError(f'{symbol} has an invalid matched or replacement span')
    if data[offset:offset + len(prefix)] != prefix:
        raise ValueError(f'{symbol} prefix differs from the graphics profile')
    body_at = offset + len(prefix)
    masks = {index: int(mask, 16) for mask, indices in match.get('relocation_masks', {}).items()
             for index in indices}
    for index, (expected,) in enumerate(struct.iter_unpack('<I', before)):
        actual, = struct.unpack_from('<I', data, body_at + 4 * index)
        mask = masks.get(index, 0xffffffff)
        if actual & mask != expected & mask:
            raise ValueError(f'{symbol} body differs at {function + len(prefix) + 4 * index:#x}')
    if 'selector' in match:
        selector = match['selector']
        _check_reference(data, mappings, function, offset, selector, symbol, selector['value'].encode() + b'\0')
    if 'reference' in match:
        reference = match['reference']
        _check_reference(data, mappings, function, offset, reference, symbol, bytes.fromhex(reference['bytes']))

    for index, original in replace.get('copy_words', {}).items():
        start = offset + 4 * original
        at = 4 * int(index)
        after[at:at + 4] = data[start:start + 4]

    branches = replace.get('branches', {})
    stubs = _stub_symbols(data, header) if branches else {}
    for index, name in branches.items():
        branch_at = 4 * int(index)
        if not 0 <= branch_at < len(after):
            raise ValueError(f'{symbol} branch is outside the replacement')
        if name == 'epilogue':
            target = _epilogue(data, header, text, symbol, function, offset, offset + extent,
                               bytes.fromhex(replace['epilogue']))
        else:
            matches = [target for target, imported in stubs.items() if imported == name]
            if len(matches) != 1:
                raise ValueError(f'{symbol} import {name} has {len(matches)} matching stubs')
            target = matches[0]
        original, = struct.unpack_from('<I', after, branch_at)
        struct.pack_into('<I', after, branch_at, _branch(original, function + delta + branch_at, target))
    return offset + delta, function + delta, bytes(after)


def apply(source: Path, output: Path, patches: list[str], profile_path: Path = DEFAULT_PROFILE) -> dict:
    if source.resolve() == output.resolve():
        raise ValueError('Select a separate output for the edited cache')
    profile = json.loads(profile_path.read_text())['patches']
    for name in patches:
        if name not in profile:
            raise ValueError(f'Unknown graphics patch {name!r}. Available patches: {", ".join(profile)}')
    with source.open('rb') as stream, mmap.mmap(stream.fileno(), 0, access=mmap.ACCESS_READ) as data:
        if (data[:16] != b'dyld_v1   arm64\0'
                or struct.unpack_from('<I', data, 216) != (2,) or data[220] != 10):
            raise ValueError('Expected a supported single-file arm64 dyld cache')
        edits = {name: resolve_patch(data, profile[name], profile_path.parent) for name in patches}
        spans = sorted((offset, offset + len(replacement)) for offset, _, replacement in edits.values())
        if any(end > start for (_, end), (start, _) in zip(spans, spans[1:])):
            raise ValueError('Selected graphics patches overlap')
        output.parent.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(dir=output.parent) as directory:
            staged = Path(directory) / output.name
            with staged.open('w+b') as target:
                shutil.copyfileobj(stream, target)
                for offset, _, replacement in edits.values():
                    target.seek(offset)
                    target.write(replacement)
            staged.replace(output)
    return {'output': str(output), 'profile': str(profile_path), 'patches': {
        name: {'address': hex(address), 'offset': offset, 'size': len(replacement)}
        for name, (offset, address, replacement) in edits.items()}}


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--input', type=Path, required=True)
    parser.add_argument('--output', type=Path, required=True)
    parser.add_argument('--profile', type=Path, default=DEFAULT_PROFILE, help='JSON graphics patch profile')
    parser.add_argument('patches', nargs='+', metavar='PATCH', help='Names of patches in the profile')
    args = parser.parse_args(argv)
    try:
        result = apply(args.input, args.output, args.patches, args.profile)
    except ValueError as error:
        parser.error(str(error))
    print(json.dumps(result, indent=2))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
