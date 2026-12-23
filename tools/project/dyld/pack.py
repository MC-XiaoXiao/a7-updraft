"""Append ARM64 dylibs to an iOS 13 cache without moving existing VM addresses.

Format and relocation semantics follow Apple dyld-750.6's cache builder.
The three shared mappings remain contiguous on disk. New RX/RW bytes use the
existing virtual gaps; new RO bytes precede the unmapped local-symbol data.
"""
from dataclasses import dataclass
from functools import lru_cache
import hashlib
import mmap
from pathlib import Path
import shutil
import struct
import tempfile
import uuid

from project.build.debug_shell import sign_cache
from project.dyld.cache import read_cache, string, trie
from project.dyld.closure import append_image_array, from_placement, trie_encode
from project.dyld.fixups import ExportImage, export_terminal, resolve_export, write_slide_pointers
from project.dyld.image import Image
from project.dyld.local_symbols import append_local_symbols, image_symbols
from project.dyld.patch_table import ALWAYS_PATCH_SYMBOLS, PatchTable
from project.build.ramdisk import code_directory_hashes
from project.dyld.slide import slide_range, write_mapping_slides


PAGE = 0x4000


def align(value, alignment=PAGE):
    return (value + alignment - 1) & -alignment


def commands(data, image=0):
    position = image + 32
    for _ in range(struct.unpack_from('<I', data, image + 16)[0]):
        command, size = struct.unpack_from('<II', data, position)
        yield position, command, size
        position += size


@dataclass
class Mapping:
    address: int
    size: int
    file: int
    maxprot: int
    initprot: int


def address_offset(mappings, address):
    for region in mappings:
        if region.address <= address < region.address + region.size:
            return region.file + address - region.address
    raise ValueError(f'address outside cache mappings: {address:#x}')


def exported_image(data, address, mappings):
    dependencies, reexports, exports = [], [], b''
    for position, command, size in commands(data, address_offset(mappings, address)):
        if command in (0xc, 0x80000018, 0x8000001f, 0x80000023, 0x20):
            path = string(data, position + struct.unpack_from('<I', data, position + 8)[0], position + size)
            dependencies.append(path)
            if command == 0x8000001f:
                reexports.append(path)
        elif command in (0x22, 0x80000022, 0x80000033):
            offset, length = struct.unpack_from('<II', data, position + (8 if command == 0x80000033 else 40))
            exports = data[offset:offset + length]
    return ExportImage(address, exports, dependencies, reexports)


def slide_info(source, offset, extra_pages, pointer_count):
    version, page, starts, count, extras, extra_count, mask, value_add = struct.unpack_from('<6I2Q', source, offset)
    if version != 2:
        raise ValueError('native packing requires ARM64 slide info v2')
    new_extras = 40 + 2 * (count + extra_pages)
    result = bytearray(align(new_extras + 2 * (extra_count + pointer_count)))
    struct.pack_into('<6I2Q', result, 0, version, page, 40, count + extra_pages,
                     new_extras, extra_count, mask, value_add)
    result[40:40 + 2 * count] = source[offset + starts:offset + starts + 2 * count]
    result[40 + 2 * count:new_extras] = b'\x00\x40' * extra_pages
    result[new_extras:new_extras + 2 * extra_count] = source[offset + extras:offset + extras + 2 * extra_count]
    return result


def signature_capacity(signature, code_limit):
    count, = struct.unpack_from('>I', signature, 8)
    size = 12 + 8 * count
    for index in range(count):
        slot, offset = struct.unpack_from('>II', signature, 12 + index * 8)
        magic, length = struct.unpack_from('>II', signature, offset)
        if magic == 0xfade0c02:
            hashes, = struct.unpack_from('>I', signature, offset + 16)
            hash_size, _, _, shift = signature[offset + 36:offset + 40]
            length = hashes + ((code_limit + (1 << shift) - 1) >> shift) * hash_size
        elif slot == 0x10000:
            length = 8
        size += length
    return align(size)


def finish_signature(data, original_signature):
    """Name the final cache contents and hash the signed pages with that UUID."""
    limit, capacity = struct.unpack_from('<QQ', data, 40)
    data[88:104] = bytes(16)
    with memoryview(data)[:limit] as pages:
        digest = hashlib.sha256(pages).digest()
        identity = uuid.UUID(bytes=digest[:16], version=5)
        data[88:104] = identity.bytes
        signature = sign_cache(pages, original_signature)
    data[limit:limit + capacity] = signature.ljust(capacity, b'\0')
    return identity, [value[:20].hex() for value in code_directory_hashes(signature)]


def move_file_offsets(data, old_mappings, growth):
    """Only file offsets change for images already in the cache."""
    rx_growth, rw_growth = growth

    def translated(value):
        return value + (rx_growth if value >= old_mappings[1].file else 0) + (
            rw_growth if value >= old_mappings[2].file else 0)

    def field(position, fmt='I'):
        value, = struct.unpack_from('<' + fmt, data, position)
        if value:
            struct.pack_into('<' + fmt, data, position, translated(value))

    for position in (24, 112):
        field(position)
    field(136, 'Q')
    text, count = struct.unpack_from('<QQ', data, 136)
    for index in range(count):
        field(text + 32 * index + 28)
    images, count = struct.unpack_from('<II', data, 24)
    seen = set()
    offsets = {2: (8, 16), 0xb: (32, 40, 48, 56, 64, 72),
               0x22: (8, 16, 24, 32, 40), 0x80000022: (8, 16, 24, 32, 40),
               0x16: (8,), 0x1d: (8,), 0x1e: (8,), 0x26: (8,), 0x29: (8,),
               0x2b: (8,), 0x2e: (8,), 0x80000033: (8,), 0x80000034: (8,)}
    for index in range(count):
        entry = images + index * 32
        address, = struct.unpack_from('<Q', data, entry)
        field(entry + 24)
        if address in seen:
            continue
        seen.add(address)
        for position, command, _ in commands(data, address_offset(old_mappings, address)):
            if command == 0x19:
                field(position + 40, 'Q')
                for section in range(struct.unpack_from('<I', data, position + 64)[0]):
                    field(position + 72 + section * 80 + 48)
                    field(position + 72 + section * 80 + 56)
            for relative in offsets.get(command, ()):
                field(position + relative)


def pack(base: Path, libraries: list[Path], output: Path, *, donor_cache=None, aliases=None) -> dict:
    """Pack editable views back into their image slots and append new dylibs."""
    from project.dyld.edit import edit_manifest, replace_views

    edits = [path for path in libraries if edit_manifest(path).is_file()]
    if not edits:
        return _append(base, libraries, output, donor_cache, aliases)
    if output.resolve() in {path.resolve() for path in [base, *libraries]}:
        raise ValueError('output must differ from the input files')
    additions = [path for path in libraries if path not in edits]
    if not additions and not aliases:
        return replace_views(base, edits, output)
    output.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=output.parent) as work:
        intermediate = Path(work) / 'edited.cache'
        edit_report = replace_views(base, edits, intermediate)
        report = _append(intermediate, additions, output, donor_cache, aliases)
        report['replaced_images'] = edit_report['replaced_images']
        return report


def _add_aliases(base, original, source, mappings, aliases, output):
    """Extend existing image paths without moving any mapped cache contents."""
    ro = mappings[2]
    end = ro.file + ro.size

    def mapped(header):
        address, size = struct.unpack_from('<QQ', source, header)
        at = address_offset(mappings, address)
        return source[at:at + size]

    indexes = trie(mapped(264))
    indexes.update((alias, indexes[path]) for alias, path in aliases.items())
    array = append_image_array(mapped(248), [], mappings[0].address, aliases=aliases)
    paths = trie_encode(indexes)
    path_offset = align(len(array), 8)
    blob = array.ljust(path_offset, b'\0') + paths
    growth = align(len(blob))
    available, = struct.unpack_from('<Q', source, 240)
    if growth > available:
        raise ValueError('new aliases exceed the shared region virtual address space')
    signature_at, size = struct.unpack_from('<QQ', source, 40)
    signature = source[signature_at:signature_at + size]
    capacity = signature_capacity(signature, signature_at + growth)
    mapping_at, = struct.unpack_from('<I', source, 16)
    with tempfile.TemporaryDirectory(dir=output.parent) as directory:
        staged = Path(directory) / 'cache'
        shutil.copyfile(base, staged)
        with staged.open('r+b') as stream:
            stream.truncate(signature_at + growth + capacity)
            with mmap.mmap(stream.fileno(), 0) as data:
                data.move(end + growth, end, signature_at - end)
                data[end:end + growth] = blob.ljust(growth, b'\0')
                struct.pack_into('<Q', data, mapping_at + 72, ro.size + growth)
                write_mapping_slides(data, [*mappings[:2], Mapping(
                    ro.address, ro.size + growth, ro.file, ro.maxprot, ro.initprot)])
                local, = struct.unpack_from('<Q', data, 72)
                if local:
                    struct.pack_into('<Q', data, 72, local + growth)
                struct.pack_into('<Q', data, 240, available - growth)
                struct.pack_into('<QQ', data, 40, signature_at + growth, capacity)
                struct.pack_into('<4Q', data, 248, ro.address + ro.size, len(array),
                                 ro.address + ro.size + path_offset, len(paths))
                identity, cdhashes = finish_signature(data, signature)
                data.flush()
        actual = read_cache(staged)
        if actual.images != original.images | aliases:
            raise ValueError('alias update changed existing image indexes')
        staged.replace(output)
    return dict(output=str(output), uuid=str(identity), added_images=[], added_aliases=aliases,
                images=struct.unpack_from('<I', source, 28)[0], cdhashes=cdhashes,
                growth=dict(rx=0, rw=0, ro=growth, symbols=0))


def _append(base, libraries, output, donor_cache, extra_aliases=None):
    original = read_cache(base)
    if original.kind != 1:
        raise ValueError('base must be a production cache')
    inputs = [base, *libraries, *([donor_cache] if donor_cache else [])]
    if any(output.resolve() == path.resolve() for path in inputs):
        raise ValueError('output must differ from the input files')
    images = [Image(path.read_bytes()) for path in libraries]
    names = [image.path for image in images]
    if len(set(names)) != len(names) or original.images.keys() & set(names):
        raise ValueError('new dylib install names must be unique and absent from the base cache')
    recovered = {}
    materialized = {}
    aliases = dict(extra_aliases or {})
    if donor_cache is not None:
        donor_images = read_cache(donor_cache).images
        aliases.update((path, canonical) for path, canonical in donor_images.items()
                       if canonical in names and path != canonical)
    conflicts = aliases.keys() & (original.images.keys() | set(names))
    if conflicts:
        raise ValueError(f'donor alias already names a different target image: {min(conflicts)}')
    if donor_cache is not None:
        for index, image in enumerate(images):
            if image.split:
                continue
            from project.dyld.recover import recover_split
            recovery = recover_split(image.data, donor_cache, image.path, target_cache=base)
            if recovery.unresolved:
                issue = recovery.unresolved[0]
                raise ValueError(f'{image.path}: {len(recovery.unresolved)} unresolved donor relocations; first: {issue}')
            placed_input = Image(recovery.data) if recovery.data != image.data else image
            placed_input.split = recovery.split_v2
            placed_input.relocation_sections = recovery.relocation_sections
            images[index] = placed_input
            recovered[image.path] = {'relocations': len(recovery.records),
                                     'corrected_fields': len(recovery.corrections),
                                     'dead_references': list(recovery.dead_references),
                                     'retained_inline_words': list(recovery.inline_words)}
        from project.dyld.materialized import materialize_zerofill
        with donor_cache.open('rb') as stream, mmap.mmap(stream.fileno(), 0, access=mmap.ACCESS_READ) as data:
            materialized = materialize_zerofill([image for image in images if image.path in donor_images], data)
    output.parent.mkdir(parents=True, exist_ok=True)
    with base.open('rb') as stream, mmap.mmap(stream.fileno(), 0, access=mmap.ACCESS_READ) as source:
        mapping_at, count, images_at, image_count = struct.unpack_from('<4I', source, 16)
        mappings = [Mapping(*struct.unpack_from('<3Q2I', source, mapping_at + i * 32)) for i in range(count)]
        if [region.initprot for region in mappings] != [5, 3, 1]:
            raise ValueError('native packing requires three RX/RW/RO shared mappings')
        if struct.unpack_from('<Q', source, 120)[0]:
            raise ValueError('dyld2 accelerator metadata is not supported by the dyld3 packer')
        if not images and aliases:
            return _add_aliases(base, original, source, mappings, aliases, output)
        rx, rw, ro = mappings
        end = ro.file + ro.size
        signature_at, signature_size = struct.unpack_from('<QQ', source, 40)
        old_signature = source[signature_at:signature_at + signature_size]

        def mapped(header):
            address, length = struct.unpack_from('<QQ', source, header)
            offset = address_offset(mappings, address)
            return source[offset:offset + length]

        image_indexes = trie(mapped(264))
        new_indexes = {path: image_count + index for index, path in enumerate(names)}
        all_indexes = image_indexes | new_indexes
        all_indexes.update((alias, all_indexes[path]) for alias, path in aliases.items())
        addresses = {path: struct.unpack_from('<Q', source, images_at + index * 32)[0]
                     for path, index in image_indexes.items()}
        cursors = {region.initprot: region.address + region.size for region in mappings}
        layouts = [{} for _ in images]

        # Segment VM addresses keep their page offsets so ADRP/OFF12 pairs and
        # tagged pointers retain their low-bit semantics.
        for image, layout in zip(images, layouts):
            for segment in image.segments:
                if segment.name == '__LINKEDIT':
                    continue
                protection = segment.initprot
                address = align(cursors[protection], 0x1000) + (segment.vmaddr & 0xfff)
                layout[segment.index] = (address, 0)
                cursors[protection] = address + image.output_vmsizes[segment.index]

        # The legacy image and text tables must be in RX; keep all old indexes.
        rx_metadata_address = align(cursors[5], 8)
        rx_metadata = bytearray()

        def emit_rx(contents):
            rx_metadata.extend(bytes(-len(rx_metadata) % 8))
            offset = rx.file + rx_metadata_address - rx.address + len(rx_metadata)
            rx_metadata.extend(contents)
            return offset

        path_offsets = [emit_rx(path.encode() + b'\0') for path in names]
        old_images = source[images_at:images_at + image_count * 32]
        new_images = bytearray(old_images)
        text_at, text_count = struct.unpack_from('<QQ', source, 136)
        new_text = bytearray(source[text_at:text_at + text_count * 32])
        for image, layout, path_offset in zip(images, layouts, path_offsets):
            text = image.segments[0]
            address = layout[text.index][0]
            new_images.extend(struct.pack('<3Q2I', address, 0, 0, path_offset, 0))
            new_text.extend(struct.pack('<16sQII', image.uuid, address, text.vmsize, path_offset))
        new_images_at, new_text_at = emit_rx(new_images), emit_rx(new_text)
        rx_growth = align(rx_metadata_address + len(rx_metadata) - rx.address) - rx.size
        rw_growth = align(cursors[3] - rw.address) - rw.size
        if rx.address + rx.size + rx_growth > rw.address or rw.address + rw.size + rw_growth > ro.address:
            raise ValueError('new dylib segments exceed the existing RX/RW virtual gaps')
        new_mappings = [Mapping(rx.address, rx.size + rx_growth, rx.file, rx.maxprot, rx.initprot),
                        Mapping(rw.address, rw.size + rw_growth, rw.file + rx_growth, rw.maxprot, rw.initprot),
                        Mapping(ro.address, ro.size, ro.file + rx_growth + rw_growth, ro.maxprot, ro.initprot)]
        by_prot = {region.initprot: region for region in new_mappings}
        for image, layout in zip(images, layouts):
            for segment in image.segments:
                if segment.name == '__LINKEDIT':
                    continue
                address = layout[segment.index][0]
                region = by_prot[segment.initprot]
                layout[segment.index] = (address, region.file + address - region.address)
            link = next(segment for segment in image.segments if segment.name == '__LINKEDIT')
            address = align(cursors[1], 0x1000)
            layout[link.index] = (address, new_mappings[2].file + address - ro.address)
            cursors[1] = address + image.placed_sizes(layout)[link.index][0]

        patches = PatchTable.read(source, lambda address: address_offset(mappings, address))
        patches.images.extend([] for _ in images)
        added_by_path = {image.path: (image, layout) for image, layout in zip(images, layouts)}

        @lru_cache(maxsize=None)
        def lookup(path):
            path = aliases.get(path, path)
            if path in added_by_path:
                image, layout = added_by_path[path]
                return image.export_image(layout)
            if path in addresses:
                return exported_image(source, addresses[path], mappings)
            return None

        @lru_cache(maxsize=None)
        def resolve_symbol(path, symbol):
            result = resolve_export(lookup, path, symbol)
            if result is not None and result.flags & 3:
                raise ValueError(f'{path}: unsupported export kind for {symbol}')
            return result

        new_patch_uses = 0
        dispatch_index = all_indexes.get('/usr/lib/system/libdispatch.dylib')

        def resolve(path, symbol, location, addend, weak=False):
            nonlocal new_patch_uses
            export = resolve_symbol(path, symbol)
            if export is None:
                if weak:
                    return None
                raise ValueError(f'{path}: unresolved export {symbol}')
            provider = all_indexes[export.image]
            target = export.address - rx.address
            if (patches.find(provider, target) is not None or export.flags & 4
                    or export.symbol in ALWAYS_PATCH_SYMBOLS or provider == dispatch_index):
                cache_location = rw.address + location - new_mappings[1].file - rx.address
                patches.add_use(provider, target, cache_location, addend, export.symbol)
                new_patch_uses += 1
            return export.address

        def coalesced_provider(path, symbol):
            chosen = resolve_symbol(path, symbol)
            if chosen is None or not chosen.flags & 4:
                return False
            definitions = set()
            for name in set(original.images.values()) | set(names):
                exports = lookup(name)
                terminal = export_terminal(exports.trie, symbol) if exports and exports.trie else None
                if terminal and not terminal[0] & 8:  # exclude reexports
                    definitions.add(resolve_symbol(name, symbol).address)
            return definitions == {chosen.address}

        placed = [image.place(layout, resolve, coalesced_provider) for image, layout in zip(images, layouts)]
        pointers = {site: value for result in placed for site, value in result.pointers.items()}
        additions = [from_placement(image, result, layout)
                     for image, layout, result in zip(images, layouts, placed)]
        for addition in additions:
            addition.aliases = tuple(sorted(alias for alias, path in aliases.items() if path == addition.path))

        metadata_address = align(cursors[1], 8)
        metadata = bytearray()

        def emit(contents, alignment=8):
            metadata.extend(bytes(-(metadata_address + len(metadata)) % alignment))
            address = metadata_address + len(metadata)
            metadata.extend(contents)
            return address

        existing_aliases = {alias: path for alias, path in aliases.items() if path in original.images}
        array = append_image_array(mapped(248), additions, rx.address, aliases=existing_aliases)
        array_address = emit(array)
        paths_trie = trie_encode(all_indexes)
        paths_address = emit(paths_trie)
        patch_address = emit(bytes(64))
        patch_info = patches.pack(emit)
        position = patch_address - metadata_address
        metadata[position:position + 64] = patch_info
        patch_size = metadata_address + len(metadata) - patch_address
        old_slide_at, _ = slide_range(source)
        slide_page, = struct.unpack_from('<I', source, old_slide_at + 4)
        slide = slide_info(source, old_slide_at, rw_growth // slide_page, len(pointers))
        slide_address = emit(slide, PAGE)
        ro_growth = align(metadata_address + len(metadata) - ro.address) - ro.size
        new_mappings[2].size += ro_growth
        max_slide, = struct.unpack_from('<Q', source, 240)
        if ro_growth > max_slide:
            raise ValueError('new dylibs exceed the shared region virtual address space')
        mapped_growth = rx_growth + rw_growth + ro_growth
        local_at, local_size = struct.unpack_from('<QQ', source, 72)
        local_at = local_at or end
        local_symbols = append_local_symbols(source[local_at:local_at + local_size],
                                            [image_symbols(image, result, layout)
                                             for image, layout, result in zip(images, layouts, placed)])
        new_local_size = align(len(local_symbols))
        local_growth = new_local_size - local_size
        growth = mapped_growth + local_growth
        new_signature_at = signature_at + growth
        capacity = signature_capacity(old_signature, new_signature_at)

        with tempfile.TemporaryDirectory(dir=output.parent) as work:
            staged = Path(work) / 'cache'
            with staged.open('w+b') as target:
                target.truncate(new_signature_at + capacity)
                # Unchanged VM content; only its file position moves.
                for start, stop, destination in ((0, rw.file, 0),
                                                 (rw.file, ro.file, new_mappings[1].file),
                                                 (ro.file, end, new_mappings[2].file),
                                                 (end, local_at, end + mapped_growth),
                                                 (local_at + local_size, signature_at,
                                                  local_at + local_size + growth)):
                    target.seek(destination)
                    for position in range(start, stop, 8 << 20):
                        target.write(source[position:min(position + (8 << 20), stop)])
                target.flush()
                with mmap.mmap(target.fileno(), 0) as data:
                    move_file_offsets(data, mappings, (rx_growth, rw_growth))
                    for image, layout, result in zip(images, layouts, placed):
                        for segment in image.segments:
                            contents = result.segments[segment.index]
                            offset = layout[segment.index][1]
                            data[offset:offset + len(contents)] = contents
                    rx_metadata_at = rx.file + rx_metadata_address - rx.address
                    data[rx_metadata_at:rx_metadata_at + len(rx_metadata)] = rx_metadata
                    metadata_at = address_offset(new_mappings, metadata_address)
                    data[metadata_at:metadata_at + len(metadata)] = metadata
                    slide_at = address_offset(new_mappings, slide_address)
                    write_slide_pointers(data, slide_at, len(slide), new_mappings[1].file, pointers)
                    for index, region in enumerate(new_mappings):
                        struct.pack_into('<3Q2I', data, mapping_at + 32 * index, region.address,
                                         region.size, region.file, region.maxprot, region.initprot)
                    struct.pack_into('<II', data, 24, new_images_at, image_count + len(images))
                    struct.pack_into('<QQ', data, 40, new_signature_at, capacity)
                    write_mapping_slides(data, new_mappings, (slide_at, len(slide)))
                    new_local_at = local_at + mapped_growth
                    data[new_local_at:new_local_at + len(local_symbols)] = local_symbols
                    struct.pack_into('<QQ', data, 72, new_local_at, new_local_size)
                    struct.pack_into('<QQ', data, 136, new_text_at, text_count + len(images))
                    struct.pack_into('<QQ', data, 152, patch_address, patch_size)
                    struct.pack_into('<Q', data, 240, max_slide - ro_growth)
                    struct.pack_into('<QQ', data, 248, array_address, len(array))
                    struct.pack_into('<QQ', data, 264, paths_address, len(paths_trie))

                    identity, cdhashes = finish_signature(data, old_signature)
                    data.flush()
            actual = read_cache(staged)
            if (actual.images != original.images | {path: path for path in names} | aliases
                    or actual.launches != original.launches or actual.others != original.others):
                raise ValueError('packed cache changed existing image or closure indexes')
            staged.replace(output)
    report = {'output': str(output), 'uuid': str(identity),
              'added_images': names, 'images': image_count + len(images),
              'slide_pointers': len(pointers), 'new_patch_uses': new_patch_uses,
              'growth': {'rx': rx_growth, 'rw': rw_growth, 'ro': ro_growth, 'symbols': local_growth},
              'cdhashes': cdhashes}
    if aliases:
        report['added_aliases'] = aliases
    if recovered:
        report['donor_cache'] = str(donor_cache)
        report['recovered_images'] = recovered
    if materialized:
        report['materialized_zerofill'] = materialized
    return report
