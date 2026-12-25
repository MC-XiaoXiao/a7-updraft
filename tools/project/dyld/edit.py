"""Extract and return fixed-layout Mach-O edits to their source cache."""
from dataclasses import dataclass
import json
import mmap
from pathlib import Path
import shutil
import struct
import tempfile
import uuid

from project.dyld.cache import disk_path, read_cache, uleb
from project.dyld.edit_image import edit_view
from project.dyld.fixups import trie_entries
from project.dyld.image import commands, export_data
from project.dyld.pack import Mapping, address_offset, align, finish_signature, signature_capacity
from project.dyld.patch_table import ALWAYS_PATCH_SYMBOLS, PatchTable
from project.build.signing import code_directory_hashes


def edit_manifest(path):
    return path.with_name(path.name + '.dyld-edit.json')


def extract_views(cache, names, output):
    catalog = read_cache(cache)
    with cache.open('rb') as stream, mmap.mmap(stream.fileno(), 0, access=mmap.ACCESS_READ) as data:
        for name in names:
            if name not in catalog.images:
                raise ValueError(f'{name}: image not present in cache')
            target = disk_path(output, name)
            if target.resolve() == cache.resolve():
                raise ValueError('extraction destination is the input cache')
            view = edit_view(data, name)
            manifest = {'format': 'dyld-cache-edit-v1', 'cache_uuid': catalog.uuid.hex(),
                        'install_name': view.path, 'image_number': view.image_number}
            target.parent.mkdir(parents=True, exist_ok=True)
            with tempfile.TemporaryDirectory(dir=target.parent) as work:
                binary, info = Path(work) / 'view', Path(work) / 'source.json'
                binary.write_bytes(view.data)
                info.write_text(json.dumps(manifest, indent=2) + '\n')
                binary.replace(target)
                info.replace(edit_manifest(target))


@dataclass
class PointerEdit:
    file: int
    owner: int
    target: int


def _changed_runs(old, new, start, end):
    """Skip identical pages in C; locate individual edits within changed pages."""
    for page in range(start, end, 16384):
        stop = min(end, page + 16384)
        if old[page:stop] == new[page:stop]:
            continue
        offset = page
        while offset < stop:
            if old[offset] == new[offset]:
                offset += 1
                continue
            first = offset
            while offset < stop and old[offset] != new[offset]:
                offset += 1
            yield first, new[first:offset]


def _initializer_edits(source, mappings, view, edited):
    base = next(span.vmaddr for span in view.spans if span.file == 0)
    before, after = [], []
    for pos, kind, _ in commands(view.data):
        if kind == 0x1a:
            value, = struct.unpack_from('<Q', view.data, pos + 8)
            before.append(value - base)
            after.append(value - base)
    for section in view.sections:
        kind = section.flags & 255
        if kind not in (9, 0x16):
            continue
        step, fmt = (8, '<Q') if kind == 9 else (4, '<I')
        for pos in range(section.file, section.file + section.size, step):
            before.append(struct.unpack_from(fmt, view.data, pos)[0] - (base if kind == 9 else 0))
            after.append(struct.unpack_from(fmt, edited, pos)[0] - (base if kind == 9 else 0))
    if before == after:
        return []
    if any(not any(s.name == '__TEXT' and s.vmaddr <= base + offset < s.vmaddr + s.size
                   for s in view.spans) for offset in after):
        raise ValueError(f'{view.path}: initializer must point into the executable segment')
    array = address_offset(mappings, struct.unpack_from('<Q', source, 248)[0])
    first, = struct.unpack_from('<I', source, array + 4)
    relative, = struct.unpack_from('<I', source, array + 12 + (view.image_number - first) * 4)
    image = array + 4 + relative
    end = image + 4 + (struct.unpack_from('<I', source, image)[0] >> 8)
    pos = image + 4
    while pos < end:
        attr, = struct.unpack_from('<I', source, pos)
        size = attr >> 8
        pos += 4
        if attr & 255 == 16:
            fmt = f'<{len(before)}I'
            if struct.pack(fmt, *before) != source[pos:pos + size]:
                raise ValueError(f'{view.path}: source initializer table differs from Mach-O')
            return [(pos, struct.pack(fmt, *after))]
        if attr & 255 == 26:  # dyld reads the initializer pointer section itself.
            return []
        pos += size
    raise ValueError(f'{view.path}: source closure has no initializer record')


def _image_edits(source, mappings, view, modified):
    if len(modified) != len(view.data):
        raise ValueError(f'{view.path}: fixed-layout image size changed')
    for area in view.protected:
        span = slice(area.file, area.file + area.size)
        if modified[span] != view.data[span]:
            raise ValueError(f'{view.path}: cannot write {area.reason} through the fixed-layout view')
    writes = _initializer_edits(source, mappings, view, modified)
    plain = bytearray(modified)
    slide_at, = struct.unpack_from('<Q', source, 56)
    mask, value_add = struct.unpack_from('<2Q', source, slide_at + 24)
    pointers = []
    for local, (cache_file, previous) in view.pointers.items():
        target, = struct.unpack_from('<Q', plain, local)
        if target == previous:
            continue
        value = target - value_add if target else 0
        if value < 0 or value & mask or (target and not value):
            raise ValueError(f'{view.path}: pointer at {local:#x} cannot be encoded in slide v2')
        raw, = struct.unpack_from('<Q', source, cache_file)
        writes.append((cache_file, struct.pack('<Q', (raw & mask) | value)))
        pointers.append(PointerEdit(cache_file, view.image_number - 1, target))
        struct.pack_into('<Q', plain, local, previous)
    for span in view.spans:
        for local, content in _changed_runs(view.data, plain, span.file, span.file + span.size):
            writes.append((span.cache + local - span.file, content))
    return writes, pointers


def _retarget_patches(data, mappings, pointers):
    """Move patchable uses with their edited slots; the old slide chain stays in place."""
    rx, rw, _ = mappings
    locations = {rw.address + edit.file - rw.file - rx.address: edit for edit in pointers}
    patches = PatchTable.read(data, lambda addr: address_offset(mappings, addr))
    addends = {}
    for group in patches.images:
        for export in group:
            kept = []
            for use in export.locations:
                location = use & 0xffffffff
                if location in locations:
                    addend = (use >> 32) & 0xfff
                    addends[location] = addend - 4096 if addend & 0x800 else addend
                else:
                    kept.append(use)
            export.locations = kept

    # Keep local pointer edits local. For an edited cross-image pointer, match
    # its destination to the provider's exports at the actual cache VM address.
    targets = {}
    for location, edit in locations.items():
        if edit.target:
            target = edit.target & 0x00ffffffffffffff
            for addend in {0, addends.get(location, 0)}:
                targets.setdefault(target - addend, []).append((location, addend, edit.owner))
    changed = bool(addends)
    images, count = struct.unpack_from('<II', data, 24)
    installed = set()
    for index in range(count):
        address, _, _, name_at, _ = struct.unpack_from('<3Q2I', data, images + index * 32)
        header = address_offset(mappings, address)
        ranges = []
        for at, kind, _ in commands(data, header):
            if kind == 0x19 and data[at + 8:at + 24].rstrip(b'\0') != b'__LINKEDIT':
                start, size = struct.unpack_from('<QQ', data, at + 24)
                ranges.append((start, start + size))
        if not any(start <= target < end for target in targets for start, end in ranges):
            continue
        dispatch = data[name_at:data.find(b'\0', name_at)] == b'/usr/lib/system/libdispatch.dylib'
        exports = export_data(data, header)
        for symbol, payload in trie_entries(exports) if exports else ():
            flags, at = uleb(payload, 0)
            if flags & (8 | 3):
                continue
            displacement, _ = uleb(payload, at)
            dest = address + displacement
            for location, addend, owner in targets.get(dest, ()):
                if location in installed or (index == owner and location not in addends):
                    continue
                offset = dest - rx.address
                if dispatch or flags & 4 or symbol in ALWAYS_PATCH_SYMBOLS or patches.find(index, offset):
                    patches.add_use(index, offset, location, addend, symbol)
                    changed = True
                    installed.add(location)
    return patches if changed else None


def _patch_blob(patches, address):
    result = bytearray(64)

    def emit(payload):
        result.extend(bytes(-len(result) % 8))
        at = len(result)
        result.extend(payload)
        return address + at

    result[:64] = patches.pack(emit)
    return result


def replace_views(base, inputs, output):
    original = read_cache(base)
    writes, pointers, replaced = [], [], []
    with base.open('rb') as stream, mmap.mmap(stream.fileno(), 0, access=mmap.ACCESS_READ) as source:
        maps, count = struct.unpack_from('<II', source, 16)
        mappings = [Mapping(*struct.unpack_from('<3Q2I', source, maps + i * 32)) for i in range(count)]
        for path in inputs:
            info = json.loads(edit_manifest(path).read_text())
            if info.get('format') != 'dyld-cache-edit-v1' or info.get('cache_uuid') != original.uuid.hex():
                raise ValueError(f'{path}: edit view is from a different cache')
            install = info['install_name']
            if install in replaced:
                raise ValueError(f'{install}: two replacements for one image')
            view = edit_view(source, install)
            if view.image_number != info['image_number']:
                raise ValueError(f'{install}: source image differs from the extraction')
            edits, sites = _image_edits(source, mappings, view, path.read_bytes())
            writes.extend(edits)
            pointers.extend(sites)
            replaced.append(install)
        patches = _retarget_patches(source, mappings, pointers) if pointers else None
        growth = 0
        ro = mappings[-1]
        end = ro.file + ro.size
        if patches:
            patch_address, old_size = struct.unpack_from('<QQ', source, 152)
            blob = _patch_blob(patches, patch_address)
            if len(blob) <= old_size:
                writes.append((address_offset(mappings, patch_address), blob))
            else:
                patch_address = ro.address + ro.size
                blob = _patch_blob(patches, patch_address)
                growth = align(len(blob))
                writes.append((end, blob))
            writes.append((152, struct.pack('<QQ', patch_address, len(blob))))
        sig_at, capacity = struct.unpack_from('<QQ', source, 40)
        signature = source[sig_at:sig_at + capacity]
        output.parent.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(dir=output.parent) as work:
            staged = Path(work) / 'edited.cache'
            shutil.copyfile(base, staged)
            if writes:
                with staged.open('r+b') as stream:
                    if growth:
                        available, = struct.unpack_from('<Q', source, 240)
                        if growth > available:
                            raise ValueError('patch table exceeds the shared region')
                        capacity = signature_capacity(signature, sig_at + growth)
                        stream.truncate(sig_at + growth + capacity)
                    with mmap.mmap(stream.fileno(), 0) as data:
                        if growth:
                            data.move(end + growth, end, sig_at - end)
                            data[end:end + growth] = bytes(growth)
                            struct.pack_into('<Q', data, maps + 72, ro.size + growth)
                            local, = struct.unpack_from('<Q', data, 72)
                            if local:
                                struct.pack_into('<Q', data, 72, local + growth)
                            struct.pack_into('<Q', data, 240, available - growth)
                            struct.pack_into('<QQ', data, 40, sig_at + growth, capacity)
                        for position, content in writes:
                            data[position:position + len(content)] = content
                        identity, cdhashes = finish_signature(data, signature)
            else:
                identity = uuid.UUID(bytes=original.uuid)
                cdhashes = [value[:20].hex() for value in code_directory_hashes(signature)]
            staged.replace(output)
    return {'output': str(output), 'uuid': str(identity), 'replaced_images': replaced,
            'changed_ranges': len(writes), 'edited_slide_pointers': len(pointers), 'cdhashes': cdhashes}
