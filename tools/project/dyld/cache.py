"""Extract, pack and rebuild iOS 13 arm64 production dyld caches."""
import argparse
from collections import defaultdict
from dataclasses import dataclass
import json
import mmap
from pathlib import Path, PurePosixPath
import shutil
import struct
import subprocess
import tempfile


CACHE_PATH = Path('System/Library/Caches/com.apple.dyld/dyld_shared_cache_arm64')
ARM64 = 0x0100000c
MH_EXECUTE = 2
MH_DYLIB = 6
MH_BUNDLE = 8
MH_TWOLEVEL = 0x80
MH_DYLIB_IN_CACHE = 0x80000000
SPLIT_INFO = 0x1e
SPLIT_INFO_V2 = 0x7f
LC_SEGMENT_64 = 0x19
DYLD_INFO = 0x80000022
EXPORT_TRIE = 0x80000033
CLOSURE_IMAGE_ARRAY = 2
CLOSURE_IMAGE = 3
CLOSURE_IMAGE_FLAGS = 7
CLOSURE_PATH = 8
CLOSURE_CACHE_SEGMENTS = 14
CLOSURE_INVALID = 1 << 28
CLOSURE_IN_CACHE = 1 << 42


@dataclass
class Cache:
    kind: int
    uuid: bytes
    images: dict[str, str]
    launches: set[str]
    others: set[str]


def string(data, offset, end):
    terminator = data.find(b'\0', offset, end)
    if terminator < 0:
        raise ValueError('unterminated Mach-O or cache string')
    return data[offset:terminator].decode()


def macho(data, offset=0, split_info=False):
    magic, cpu, subtype, kind, count, command_bytes, flags, _ = struct.unpack_from('<8I', data, offset)
    if magic != 0xfeedfacf or cpu != ARM64 or subtype & 0xffffff not in (0, 1):
        raise ValueError('expected an arm64 Mach-O slice')
    pos = offset + 32
    end = pos + command_bytes
    name = None
    commands = set()
    section_count = 1  # The Mach-O header is split-seg section zero.
    split_payload = b''
    for _ in range(count):
        command, size = struct.unpack_from('<II', data, pos)
        if size < 8 or pos + size > end:
            raise ValueError('invalid Mach-O load command')
        if command == 0xd:
            name = string(data, pos + struct.unpack_from('<I', data, pos + 8)[0], pos + size)
        if split_info and command == LC_SEGMENT_64:
            section_count += struct.unpack_from('<I', data, pos + 64)[0]
        if command == SPLIT_INFO:
            start, length = struct.unpack_from('<II', data, pos + 8)
            if length:
                commands.add(command)
                if split_info:
                    split_payload = data[offset + start:offset + start + length]
                    if len(split_payload) != length:
                        raise ValueError('truncated LC_SEGMENT_SPLIT_INFO')
        else:
            commands.add(command)
        pos += size
    if split_payload and split_payload[0] == SPLIT_INFO_V2:
        for source, _, target, _, _ in split_seg_references(split_payload):
            if source >= section_count or (target != 255 and target >= section_count):
                raise ValueError('split-seg v2 references an absent Mach-O section')
    return kind, flags, name, commands


def read_macho(path, split_info=False):
    with path.open('rb') as stream, mmap.mmap(stream.fileno(), 0, access=mmap.ACCESS_READ) as data:
        magic, count = struct.unpack_from('>II', data)
        if magic in (0xcafebabe, 0xcafebabf):
            wide = magic == 0xcafebabf
            for index in range(count):
                cpu, subtype, offset = struct.unpack_from('>IIQ' if wide else '>III', data,
                                                          8 + index * (32 if wide else 20))
                if cpu == ARM64 and subtype & 0xffffff in (0, 1):
                    return macho(data, offset, split_info)
            raise ValueError('universal Mach-O has no arm64 slice')
        return macho(data, split_info=split_info)


def disk_path(root, path):
    parts = PurePosixPath(path).parts
    if not path.startswith('/') or '..' in parts or len(parts) < 2:
        raise ValueError(f'invalid install path {path!r}')
    return root.joinpath(*parts[1:])


def uleb(data, offset):
    number = 0
    for shift in range(0, 64, 7):
        byte = data[offset]
        offset += 1
        number |= (byte & 127) << shift
        if byte < 128:
            return number, offset
    raise ValueError('invalid cache trie ULEB128')


def split_seg_references(data):
    """Yield (source section, offset, target section, offset, kind) for split-seg v2."""
    if not data or data[0] != SPLIT_INFO_V2:
        raise ValueError('expected split-seg v2')
    cursor = 1

    def number():
        nonlocal cursor
        value, cursor = uleb(data, cursor)
        return value

    try:
        for _ in range(number()):
            source, target = number(), number()
            target_offset = 0
            for _ in range(number()):
                target_offset += number()
                for _ in range(number()):
                    kind = number()
                    if not 1 <= kind <= 13:
                        raise ValueError(f'unknown split-seg v2 relocation kind {kind}')
                    source_offset = 0
                    for _ in range(number()):
                        source_offset += number()
                        yield source, source_offset, target, target_offset, kind
    except IndexError as error:
        raise ValueError('truncated split-seg v2 relocation records') from error
    if any(data[cursor:]):
        raise ValueError('unexpected data after split-seg v2 relocation records')


def trie(data):
    entries = {}
    pending = [(0, '')]
    seen = set()
    while pending:
        offset, path = pending.pop()
        if offset in seen:
            raise ValueError('repeated node in cache trie')
        seen.add(offset)
        size, cursor = uleb(data, offset)
        if size:
            entries[path], _ = uleb(data, cursor)
        cursor += size
        count = data[cursor]
        cursor += 1
        for _ in range(count):
            suffix = string(data, cursor, len(data))
            cursor += len(suffix.encode()) + 1
            child, cursor = uleb(data, cursor)
            pending.append((child, path + suffix))
    return entries


def closure_attributes(data, offset, expected_type):
    tag, = struct.unpack_from('<I', data, offset)
    pos = offset + 4
    end = pos + (tag >> 8)
    if tag & 255 != expected_type or end > len(data):
        raise ValueError('invalid dyld3 closure record')
    while pos < end:
        attribute, = struct.unpack_from('<I', data, pos)
        start = pos + 4
        pos = start + (attribute >> 8)
        if pos > end:
            raise ValueError('invalid dyld3 closure attribute')
        yield attribute & 255, data[start:pos]


def closure_images(data):
    tag, first, count = struct.unpack_from('<3I', data)
    if tag & 255 != CLOSURE_IMAGE_ARRAY or (tag >> 8) + 4 != len(data):
        raise ValueError('invalid dyld3 ImageArray')
    images = {}
    for index in range(count & 0x7fffffff):
        relative, = struct.unpack_from('<I', data, 12 + index * 4)
        paths = []
        cache_offset = None
        flags = 0
        for kind, payload in closure_attributes(data, 4 + relative, CLOSURE_IMAGE):
            if kind == CLOSURE_IMAGE_FLAGS:
                flags, = struct.unpack('<Q', payload)
            elif kind == CLOSURE_PATH:
                paths.append(string(payload, 4, len(payload)))
            elif kind == CLOSURE_CACHE_SEGMENTS:
                cache_offset, = struct.unpack_from('<I', payload)
        number = flags & 0xffff
        if flags & CLOSURE_INVALID:
            continue
        if not paths or number in images or (not count >> 31 and number != first + index):
            raise ValueError('invalid dyld3 image number or path')
        if bool(flags & CLOSURE_IN_CACHE) != (cache_offset is not None):
            raise ValueError('dyld3 image flags do not match its cache segments')
        images[number] = (paths, cache_offset)
    return images


def read_cache(path):
    with path.open('rb') as stream, mmap.mmap(stream.fileno(), 0, access=mmap.ACCESS_READ) as data:
        mappings, mapping_count, image_offset, image_count = struct.unpack_from('<4I', data, 16)
        if data[:16] != b'dyld_v1   arm64\0' or mappings < 312 or not image_count:
            raise ValueError(f'{path}: expected a single-file iOS 13 arm64 dyld cache')
        if struct.unpack_from('<I', data, 216)[0] != 2 or data[220] != 10:
            raise ValueError(f'{path}: expected iOS dyld3 closure format 10')
        regions = [struct.unpack_from('<3Q', data, mappings + 32 * i) for i in range(mapping_count)]
        def offset(address, size):
            for start, length, position in regions:
                if start <= address and address + size <= start + length:
                    return position + address - start
            raise ValueError(f'{path}: address {address:#x} outside cache mappings')

        by_address = {}
        entries = {}
        for i in range(image_count):
            address, _, _, name, _ = struct.unpack_from('<3Q2I', data, image_offset + i * 32)
            if address not in by_address:
                by_address[address] = macho(data, offset(address, 32))[2]
            entries[string(data, name, len(data))] = by_address[address]

        def mapped_data(header_offset):
            address, length = struct.unpack_from('<QQ', data, header_offset)
            start = offset(address, length) if length else 0
            return data[start:start + length]

        launch_index = trie(mapped_data(200)) if struct.unpack_from('<Q', data, 208)[0] else {}
        launches = mapped_data(184)
        for name, position in launch_index.items():
            typed, = struct.unpack_from('<I', launches, position)
            if typed & 255 != 1 or position + 4 + (typed >> 8) > len(launches):
                raise ValueError(f'{path}: invalid launch closure for {name}')
        array = closure_images(mapped_data(248))
        image_index = trie(mapped_data(264))
        for name, index in image_index.items():
            record = array.get(index + 1)
            if record is None or index >= image_count:
                raise ValueError(f'{path}: invalid dylib trie entry for {name}')
            address, = struct.unpack_from('<Q', data, image_offset + index * 32)
            names, cache_offset = record
            if (cache_offset is None or regions[0][0] + cache_offset != address
                    or name not in names or names[0] != by_address[address]
                    or (name in entries and by_address[address] != entries[name])):
                raise ValueError(f'{path}: dylib trie points at the wrong image for {name}')
            entries[name] = by_address[address]
        if entries.keys() != image_index.keys():
            raise ValueError(f'{path}: image table contains paths absent from the dylib trie')
        other_trie = mapped_data(296)
        other_paths = trie(other_trie) if other_trie else {}
        if other_paths:
            other_images = closure_images(mapped_data(280))
            for name, number in other_paths.items():
                record = other_images.get(number)
                if record is None or name not in record[0] or record[1] is not None:
                    raise ValueError(f'{path}: invalid dlopen closure for {name}')
        return Cache(struct.unpack_from('<Q', data, 104)[0], data[88:104], entries,
                     set(launch_index), set(other_paths))


def extract(cache, names, destination, extractor=None):
    from project.dyld.edit_image import edit_view, has_extracted_objc, image_location
    images = read_cache(cache).images
    with cache.open('rb') as stream, mmap.mmap(stream.fileno(), 0, access=mmap.ACCESS_READ) as data:
        for name in names:
            if name not in images:
                raise ValueError(f'{name}: image not present in cache')
            canonical = images[name]
            location = image_location(data, name)
            # dyldex treats this segment name as its own temporary buffer. In
            # transplanted images it already contains real cache-backed data.
            native = not extractor or (Path(extractor).name == 'dyldex' and has_extracted_objc(data, location[2]))
            target = disk_path(destination, name)
            target.parent.mkdir(parents=True, exist_ok=True)
            with tempfile.TemporaryDirectory(dir=target.parent) as work:
                staged = Path(work) / target.name
                if native:
                    staged.write_bytes(edit_view(data, name, location).data)
                else:
                    # dyldex matches substrings in image table order.
                    match = next((path for path in images if canonical.lower() in path.lower()), None)
                    if images.get(match) != canonical:
                        raise ValueError(f'{name}: ambiguous dyldex selection')
                    subprocess.run([extractor, '-e', canonical, '-o', staged, cache], check=True)
                kind, _, install_name, _ = read_macho(staged)
                if kind != MH_DYLIB or install_name != canonical:
                    raise ValueError(f'{name}: extractor returned a different Mach-O image')
                staged.replace(target)


def cacheable(file, path):
    kind, flags, name, commands = read_macho(file, split_info=True)
    if kind != MH_DYLIB or name != path or flags & MH_DYLIB_IN_CACHE:
        raise ValueError('expected an original standalone dylib with this LC_ID_DYLIB')
    if not flags & MH_TWOLEVEL or SPLIT_INFO not in commands or not {DYLD_INFO, EXPORT_TRIE} & commands:
        raise ValueError('requires two-level namespace, nonempty LC_SEGMENT_SPLIT_INFO and dyld info')


def prepare(base, inputs, additions, launches, dlopens):
    cache = read_cache(base)
    if cache.kind != 1:
        raise ValueError('base must be a production cache')
    images = cache.images
    dylibs = {name: disk_path(inputs, name) for name in set(images.values())}
    added = set()
    for file in additions:
        kind, _, name, _ = read_macho(file)
        if kind != MH_DYLIB or name is None:
            raise ValueError(f'{file}: expected MH_DYLIB with LC_ID_DYLIB')
        disk_path(inputs, name)
        if name in images or name in added:
            raise ValueError(f'{name}: already present')
        dylibs[name] = file
        added.add(name)

    errors = defaultdict(list)
    files = {}
    for name, file in sorted(dylibs.items()):
        try:
            cacheable(file, name)
        except (OSError, ValueError, struct.error) as error:
            errors[str(error) if not isinstance(error, OSError) else 'missing standalone inputs'].append(name)
        files[name] = (file, 'MustBeInCache')
    launch_paths = cache.launches | set(launches)
    for name in sorted(launch_paths):
        path = disk_path(inputs, name)
        try:
            if read_macho(path)[0] != MH_EXECUTE:
                raise ValueError('launch closure input must be MH_EXECUTE')
        except (OSError, ValueError, struct.error) as error:
            errors[str(error) if not isinstance(error, OSError) else 'missing launch closure inputs'].append(name)
        files[name] = (path, 'RequiredClosure')
    dlopen_paths = cache.others | set(dlopens)
    for name in sorted(dlopen_paths - files.keys()):
        path = disk_path(inputs, name)
        try:
            if read_macho(path)[0] not in (MH_DYLIB, MH_BUNDLE):
                raise ValueError('dlopen closure input must be MH_DYLIB or MH_BUNDLE')
        except (OSError, ValueError, struct.error) as error:
            errors[str(error) if not isinstance(error, OSError) else 'missing dlopen closure inputs'].append(name)
        files[name] = (path, 'NoFlags')
    if errors:
        lines = [f'{reason} ({len(paths)}): {", ".join(paths[:5])}' for reason, paths in errors.items()]
        raise ValueError('\n'.join(lines))
    aliases = {name: target for name, target in images.items() if name != target}
    return files, aliases, cache, launch_paths, dlopen_paths


def add(base, inputs, additions, closures, dlopens, builder, output):
    files, aliases, original, launches, dlopen_paths = prepare(base, inputs, additions, closures, dlopens)
    output.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=output.parent) as work:
        root = Path(work).resolve()
        artifact = root / 'inputs'
        artifact.mkdir()
        result = root / 'result'
        cache = result / CACHE_PATH
        cache.parent.mkdir(parents=True)
        manifest = {
            'version': '1',
            'buildOptions': {'version': '1', 'updateName': 'iOS13', 'deviceName': 'arm64',
                             'platform': 'iOS', 'disposition': 'Customer', 'archs': ['arm64']},
            'files': [],
            'symlinks': [{'path': name, 'target': target} for name, target in sorted(aliases.items())],
        }
        for index, (name, (file, flags)) in enumerate(files.items()):
            source = f'/input-{index}'
            disk_path(artifact, source).symlink_to(file.resolve())
            manifest['files'].append({'path': name, 'sourcePath': source, 'flags': flags})
        manifest_file = root / 'manifest.json'
        manifest_file.write_text(json.dumps(manifest, indent=2))
        subprocess.run([builder, '-json_manifest', manifest_file, '-dylib_cache', artifact,
                        '-dst_root', result, '-no_development_cache'], check=True)
        actual = read_cache(cache)
        expected = {name for name, (_, flags) in files.items() if flags == 'MustBeInCache'} | aliases.keys()
        if actual.kind != 1 or original.uuid == actual.uuid:
            raise ValueError('builder output must be a production cache with a new UUID')
        missing = expected - actual.images.keys()
        missing_launches = launches - actual.launches
        missing_others = dlopen_paths - actual.others - actual.images.keys()
        if missing or missing_launches or missing_others:
            raise ValueError(f'output is missing cache entries: images={sorted(missing)}, '
                             f'launch closures={sorted(missing_launches)}, dlopen closures={sorted(missing_others)}')
        if any(actual.images[name] != aliases.get(name, name) for name in expected):
            raise ValueError('output changed cache install names or alias targets')
        cache.replace(output)


def main(argv=None):
    parser = argparse.ArgumentParser(prog='./project.sh dyld-cache', description=__doc__)
    commands = parser.add_subparsers(dest='command', required=True)
    extract_args = commands.add_parser('extract', help='extract cache paths to an output directory')
    extract_args.add_argument('cache', type=Path)
    extract_args.add_argument('image', nargs='+', help='absolute install path')
    extract_args.add_argument('--output', type=Path, required=True)
    extract_args.add_argument('--extractor', default=shutil.which('dyldex'),
                              help='external extractor for stock images (built-in reader when dyldex is absent)')
    extract_args.add_argument('--for-pack', action='store_true',
                              help='extract an editable Mach-O with its source-cache mapping for fixed-layout patches')
    pack_args = commands.add_parser('pack', help='pack dylibs into an existing production cache, preserving old VM addresses')
    pack_args.add_argument('cache', type=Path)
    pack_args.add_argument('libraries', type=Path, nargs='+', help='editable cache images or standalone arm64 dylibs')
    pack_args.add_argument('--output', type=Path, required=True)
    pack_args.add_argument('--donor-cache', type=Path, help='source cache for relocating reconstructed donor dylibs')
    port_args = commands.add_parser('port', help='transplant donor cache images and their missing dependencies into a target cache')
    port_args.add_argument('cache', type=Path, help='target cache')
    port_args.add_argument('donor', type=Path, help='donor cache')
    port_args.add_argument('image', nargs='*', help='donor install paths or unique library names (default: all images in --prepared or --from-overlay)')
    port_args.add_argument('--from-overlay', type=Path, help='system-overlay tar whose binaries and bundles select missing donor cache images')
    port_args.add_argument('--prepared', type=Path, help='root of previously reconstructed donor inputs')
    port_args.add_argument('--repack-with', type=Path, help='reconstruction toolchain checkout')
    port_args.add_argument('--output', type=Path, required=True)
    reconstruct_args = commands.add_parser('reconstruct', help='reconstruct explicit iOS 15 split-cache images offline')
    reconstruct_args.add_argument('cache', type=Path, help='complete target split cache')
    reconstruct_args.add_argument('donor', type=Path, help='complete donor split cache')
    reconstruct_args.add_argument('image', nargs='+', help='absolute install paths')
    reconstruct_args.add_argument('--repack-with', type=Path, required=True, help='fixed n56-patcher checkout')
    reconstruct_args.add_argument('--signer', type=Path, required=True, help='Linux ldid with SHA256 support')
    reconstruct_args.add_argument('--output', type=Path, required=True)
    add_args = commands.add_parser('add', help='rebuild a production cache with additional dylibs')
    add_args.add_argument('cache', type=Path)
    add_args.add_argument('libraries', type=Path, nargs='+')
    add_args.add_argument('--inputs', type=Path, required=True, help='root of original, linkable Mach-O inputs')
    add_args.add_argument('--closure', action='append', default=[], metavar='PATH',
                          help='also prebuild the launch closure for this executable')
    add_args.add_argument('--dlopen', action='append', default=[], metavar='PATH',
                          help='also prebuild the dlopen closure for this on-disk image')
    add_args.add_argument('--builder', default='dyld_shared_cache_builder')
    add_args.add_argument('--output', type=Path, required=True)
    args = parser.parse_args(argv)
    try:
        if args.command == 'extract' and args.for_pack:
            from project.dyld.edit import extract_views
            extract_views(args.cache, args.image, args.output)
        elif args.command == 'extract':
            extract(args.cache, args.image, args.output, args.extractor)
        elif args.command == 'pack':
            from project.dyld.pack import pack
            print(json.dumps(pack(args.cache, args.libraries, args.output, donor_cache=args.donor_cache), indent=2))
        elif args.command == 'reconstruct':
            from project.dyld.companion15 import reconstruct
            print(json.dumps(reconstruct(args.cache, args.donor, args.image, args.output,
                                         args.repack_with, args.signer), indent=2))
        elif args.command == 'port':
            from project.dyld.port import port
            print(json.dumps(port(args.cache, args.donor, args.image, args.output, prepared=args.prepared,
                                  reference=args.repack_with, overlay=args.from_overlay), indent=2))
        else:
            if args.cache.resolve() == args.output.resolve():
                raise ValueError('output must differ from the base cache')
            add(args.cache, args.inputs, args.libraries, args.closure, args.dlopen, args.builder, args.output)
    except (OSError, ValueError, IndexError, ImportError, struct.error, subprocess.CalledProcessError) as error:
        parser.exit(1, f'{error}\n')
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
