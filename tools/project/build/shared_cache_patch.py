"""Apply fixed-size edits to an arm64 dyld cache and rehash its pages."""
from __future__ import annotations

import argparse
from contextlib import contextmanager
import hashlib
import json
import mmap
from pathlib import Path
import shutil
import struct
import tempfile

from project.build.binary_patch import ALGORITHMS, patch_bytes
from project.build.macho_locations import Image
from project.dyld.image import layout
from project.gpu.dyld_abi import Cache
from project.gpu.target_root import CACHE
from project.build.signing import code_directory_hashes, sign_cache


# Source size, final size, signature offset/size, record count, stock cdhash.
_V2_HEADER = struct.Struct('<8sQQQQI20s')
_EDIT = struct.Struct('<QI')


def cache_offset(data, address: int) -> int:
    if data[:16] != b'dyld_v1   arm64\0':
        raise ValueError('Expected an arm64 dyld_v1 cache')
    offset, count = struct.unpack_from('<II', data, 16)
    for index in range(count):
        start, size, file_offset, _, _ = struct.unpack_from('<QQQII', data, offset + 32 * index)
        if start <= address < start + size:
            return file_offset + address - start
    raise ValueError(f'Address is outside cache mappings: {address:#x}')


def rehash(data, signature: bytes) -> bytes:
    """Keep the native directory layout, requirements and all special slots."""
    blobs = []
    for index in range(struct.unpack_from('>I', signature, 8)[0]):
        slot, offset = struct.unpack_from('>II', signature, 12 + 8 * index)
        magic, length = struct.unpack_from('>II', signature, offset)
        blob = bytearray(signature[offset:offset + length])
        if slot == 0x10000:
            continue  # The old CMS cannot describe modified code pages.
        if magic == 0xfade0c02:
            flags, hashes, _, _, pages, limit = struct.unpack_from('>6I', blob, 12)
            size, kind, _, page_shift = blob[36:40]
            page = 1 << page_shift
            if limit != struct.unpack_from('<Q', data, 40)[0] or pages != (limit + page - 1) // page:
                raise ValueError('Unexpected cache CodeDirectory code limit')
            struct.pack_into('>I', blob, 12, flags | 2)
            for number in range(pages):
                digest = hashlib.new(ALGORITHMS[kind], data[number * page:min((number + 1) * page, limit)]).digest()[:size]
                blob[hashes + number * size:hashes + (number + 1) * size] = digest
        blobs.append((slot, blob))
    cursor = 12 + 8 * len(blobs)
    index, payload = bytearray(), bytearray()
    for slot, blob in blobs:
        index.extend(struct.pack('>II', slot, cursor))
        payload.extend(blob)
        cursor += len(blob)
    return struct.pack('>III', 0xfade0cc0, cursor, len(blobs)) + index + payload


class _PatchCache(Cache):
    def location(self, address):
        return next((index, file + address - vm) for vm, size, file, _, _, index in self._maps
                    if vm <= address < vm + size)

    def layout(self, name):
        index, header = self.location(self.images[name])
        return layout(self._data[index], header)

    def view(self, name):
        # Shared LINKEDIT can live in a different member from the Mach-O header.
        if len(self._data) > 1:
            return Image(self.image(name).data)
        return Image(self.data, self.offset(self.images[name]), self.maps)


@contextmanager
def _open_cache(source):
    cache = _PatchCache(source, rebase=False)
    try:
        yield cache
    finally:
        for mapped in cache._data:
            mapped.close()
        for stream in cache._files:
            stream.close()


def _avgestalt(cache, patch):
    """Follow AVFCapture's {model list, features} pairs, leaving slide chains intact."""
    regions = {(s['segment'], s['name']): s for s in cache.layout(patch['image'])[1]}
    names = regions['__TEXT', '__cstring']
    strings = cache.read(names['vm'], names['size'])
    table = regions['__DATA_CONST', '__const']
    raw = cache.read(table['vm'], table['size'])
    pointers = [p & 0xffffffffff for p, in struct.iter_unpack('<Q', raw)]

    def row(model):
        address = names['vm'] + strings.index(model.encode() + b'\0')
        index, = (i for i, value in enumerate(pointers) if value == address)
        return address, pointers[index + 1]

    # AVGestaltGetDeviceFeatures reads scalar fields through +0x128. The
    # trailing string pointer belongs to the original slide chain.
    template = cache.read(row(patch['template'])[1], 0x130)
    for item in patch['rows']:
        name, features = row(item['from'])
        yield name, item['models'].encode().ljust(len(item['from']) + 1, b'\0')
        values = bytearray(template)
        values[1] = item['flash']
        values[2] = 0  # front flash
        values[0x3f] = 0  # pipelined still processing
        values[0x50] = 0  # Iris
        if item['flash']:
            values[0x3b] = 0  # Medusa
            values[0x52] = 1  # video stills
        yield features, bytes(values)


def _resolve_profile_edits(cache, profile: dict, *, reference: Path | None = None):
    edits = []

    def add(index, offset, after):
        edits.append((Path(cache._files[index].name).name, offset, after))

    for patch in profile['patches']:
        if patch.get('type') == 'restore-function':
            from project.build.cache_restore import restore_function
            with _open_cache(reference) as native:
                address, after = restore_function(cache, native, patch)
            add(*cache.location(address), after)
        elif patch.get('type') == 'avgestalt':
            for address, after in _avgestalt(cache, patch):
                add(*cache.location(address), after)
        elif patch.get('type') == 'motion-providers':
            from project.build.motion import edits as motion_edits
            name = patch['image']
            text = next(s for s in cache.layout(name)[1] if s['name'] == '__text')
            for address, after in motion_edits(cache.read, cache.images[name], text,
                                               location=name.endswith('/CoreLocation')):
                add(*cache.location(address), after)
        elif patch.get('type') == 'cellular':
            from project.build.cellular import donor_cache, generate
            with _open_cache(reference or donor_cache(patch['donor'])) as donor:
                for address, after in generate(cache, donor):
                    add(*cache.location(address), after)
        elif patch.get('type') == 'commcenter':
            from project.build.commcenter import MachO, generate
            with tempfile.TemporaryDirectory() as directory:
                resolved = generate(cache, MachO(reference), Path(directory), profile=profile)
            for item in resolved:
                add(*cache.location(int(item['address'], 0)), bytes.fromhex(item['after']))
        elif patch.get('type') == 'arm64-inject':
            from project.build.arm64_cache_patch import resolve_injection
            for address, after in resolve_injection(cache, patch):
                add(*cache.location(address), after)
        elif 'section' in patch:
            section = next(s for s in cache.layout(patch['image'])[1]
                           if f"{s['segment']}/{s['name']}" == patch['section'])
            index, start = cache.location(section['vm'])
            add(index, *patch_bytes(cache._data[index], patch, bounds=(start, start + section['size'])))
        else:
            before = bytes.fromhex(patch['before'])
            if 'image' in patch:
                regions = [(*cache.location(s['vm']), s['length']) for s in cache.layout(patch['image'])[0]
                           if s['length'] and s['name'] != '__LINKEDIT']
            else:
                regions = [(i, 0, len(data)) for i, data in enumerate(cache._data)]
            matches = [(i, start, size) for i, start, size in regions
                       if cache._data[i].find(before, start, start + size) >= 0]
            if len(matches) != 1:
                raise ValueError('Expected one byte match for image')
            index, start, size = matches[0]
            add(index, *patch_bytes(cache._data[index], patch, bounds=(start, start + size)))
    return edits


def _group_edits(source, paths, reference, include_all_members=False):
    grouped = {}
    with _open_cache(source) as cache:
        if include_all_members:
            grouped = {Path(stream.name).name: [] for stream in cache._files}
        for path in paths:
            for name, offset, after in _resolve_profile_edits(cache, json.loads(path.read_text()), reference=reference):
                grouped.setdefault(name, []).append((offset, after))
    return grouped


def build_deltas(source: Path, output_dir: Path, profile_paths: Path | list[Path], *,
                 reference: Path | None = None, page_shift: int | None = None,
                 include_all_members: bool = False) -> dict:
    paths = [profile_paths] if isinstance(profile_paths, Path) else list(profile_paths)
    if page_shift is None:
        page_shift = next((spec['page_shift'] for spec in (json.loads(p.read_text()) for p in paths)
                           if 'page_shift' in spec), None)
        include_all_members |= page_shift is not None
    grouped = _group_edits(source, paths, reference, include_all_members)
    members = []
    for name in sorted(grouped):
        suffix = name.removeprefix(source.name)
        output = output_dir / f'dyld-cache-patch{suffix}.bin'
        meta = _write_delta(source.with_name(name), output, paths, grouped[name], page_shift)
        members.append(dict(name=name, relative_path=CACHE.with_name(name).as_posix(),
                            delta_file=output.name, **meta))
    result = dict(profiles=[str(p) for p in paths], members=members)
    if len(members) == 1 and members[0]['name'] == source.name:
        result.update(meta)
    return result


def build_delta(source: Path, output: Path, profile_paths: Path | list[Path], *,
                reference: Path | None = None) -> dict:
    """Build a single-file delta at the caller's requested output path."""
    paths = [profile_paths] if isinstance(profile_paths, Path) else list(profile_paths)
    (name, edits), = _group_edits(source, paths, reference).items()
    return _write_delta(source.with_name(name), output, paths, edits)


def _write_delta(source, output, paths, edits, page_shift=None):
    """Keep fixed-size A7CP1 records or replace the entire signature with A7CP2."""
    with source.open('rb') as stream, mmap.mmap(stream.fileno(), 0, access=mmap.ACCESS_COPY) as data:
        edits.sort(key=lambda item: item[0])
        for index in range(len(edits) - 1):
            if edits[index][0] + len(edits[index][1]) > edits[index + 1][0]:
                raise ValueError('Overlapping shared-cache edits')

        sig_offset, capacity = struct.unpack_from('<QQ', data, 40)
        if any(offset + len(after) > sig_offset for offset, after in edits):
            raise ValueError('Shared-cache edit lies outside codeLimit')

        magic, _, count = struct.unpack_from('>III', data, sig_offset)
        if magic != 0xfade0cc0:
            raise ValueError('Expected CodeSignature superblob in dyld cache')
        cd_offset = cd_length = None
        packed_size = 12 + 8 * count
        for index in range(count):
            slot, relative = struct.unpack_from('>II', data, sig_offset + 12 + 8 * index)
            blob_magic, blob_length = struct.unpack_from('>II', data, sig_offset + relative)
            packed_size += blob_length
            if slot == 0x10000 and blob_length != 8:
                raise ValueError('Non-empty CMS blob requires full superblob rewrite')
            if blob_magic == 0xfade0c02:
                cd_offset = sig_offset + relative
                cd_length = blob_length
        if cd_offset is None or cd_length is None:
            raise ValueError('Missing CodeDirectory in dyld cache')

        cd = bytearray(data[cd_offset:cd_offset + cd_length])
        flags, hash_offset, _, _, pages, limit = struct.unpack_from('>6I', cd, 12)
        hash_size, kind, _, stock_shift = cd[36:40]
        page = 1 << stock_shift
        if not (flags & 2):
            raise ValueError('Expected ad-hoc CodeDirectory flags in dyld cache')
        if limit != sig_offset or pages != (limit + page - 1) // page:
            raise ValueError('Unexpected cache CodeDirectory code limit')
        algorithm = ALGORITHMS[kind]
        original_cdhash = hashlib.new(algorithm, cd).digest()[:20]

        code_edits = len(edits)
        resize = page_shift is not None and page_shift != stock_shift
        if resize:
            # codeSignatureSize is covered by slot zero. Set it before hashing.
            page = 1 << page_shift
            slots = (limit + page - 1) // page
            sig_size = packed_size - cd_length + hash_offset + slots * hash_size
            edits = [(48, struct.pack('<Q', sig_size)), *edits]

        records: list[tuple[int, bytes, bytes]] = []
        dirty_pages: dict[int, list[tuple[int, bytes]]] = {}
        for offset, after in edits:
            before = bytes(data[offset:offset + len(after)])
            records.append((offset, before, after))
            for number in range(offset // page, (offset + len(after) - 1) // page + 1):
                dirty_pages.setdefault(number, []).append((offset, after))

        if resize:
            for offset, after in edits:
                data[offset:offset + len(after)] = after
            signature = sign_cache(memoryview(data)[:limit], data[sig_offset:sig_offset + capacity], page_shift)
            patched_entry, = code_directory_hashes(signature)
            patched_entry += bytes(2)  # trust cache v2 constraint category and reserved byte
            payload = bytearray(_V2_HEADER.pack(b'A7CP2\0\0\0', len(data), sig_offset + sig_size,
                                                sig_offset, sig_size, len(records), original_cdhash))
        else:
            for number in sorted(dirty_pages):
                page_start = number * page
                page_end = min(page_start + page, limit)
                original_page = bytes(data[page_start:page_end])
                slot_at = hash_offset + number * hash_size
                old_digest = bytes(cd[slot_at:slot_at + hash_size])
                if hashlib.new(algorithm, original_page).digest()[:hash_size] != old_digest:
                    raise ValueError(f'Stock page {number} hash mismatch against CodeDirectory')
                patched_page = bytearray(original_page)
                for offset, after in dirty_pages[number]:
                    lo = max(offset, page_start)
                    hi = min(offset + len(after), page_end)
                    patched_page[lo - page_start:hi - page_start] = after[lo - offset:hi - offset]
                new_digest = hashlib.new(algorithm, patched_page).digest()[:hash_size]
                cd[slot_at:slot_at + hash_size] = new_digest
                records.append((cd_offset + slot_at, old_digest, new_digest))
            patched_entry = hashlib.new(algorithm, cd).digest()[:20] + bytes((kind, 0))
            payload = bytearray(struct.pack('<8sQII', b'A7CP1\0\0\0', len(data), len(records), 0))
        for offset, before, after in records:
            payload.extend(_EDIT.pack(offset, len(after)))
            payload.extend(before)
            payload.extend(after)
        if resize:
            payload.extend(signature)
        cache_size = len(data)

    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_bytes(payload)
    return {
        'profiles': [str(p) for p in paths],
        'output': str(output),
        'cache_size': cache_size,
        'edit_count': len(records),
        'code_edits': code_edits,
        'dirty_pages': sorted(dirty_pages),
        'original_cdhash': original_cdhash.hex(),
        'cdhash': patched_entry[:20].hex(),
        'hash_type': kind,
        'entry_hex': patched_entry.hex(),
        'sha256': hashlib.sha256(payload).hexdigest(),
    }


def apply_delta_file(target_path: Path, delta_path: Path):
    """Verify the source and every edit before writing an A7CP2 member in place."""
    delta = delta_path.read_bytes()
    magic, expected, final, offset, size, count, cdhash = _V2_HEADER.unpack_from(delta)
    if magic != b'A7CP2\0\0\0':
        raise ValueError('Expected an A7CP2 delta')
    with target_path.open('r+b') as target:
        if target.seek(0, 2) != expected:
            raise ValueError('Shared-cache source size mismatch')
        target.seek(offset)
        original, = code_directory_hashes(target.read())
        if original[:20] != cdhash:
            raise ValueError('Shared-cache original cdhash mismatch')
        cursor = _V2_HEADER.size
        edits = []
        for _ in range(count):
            at, length = _EDIT.unpack_from(delta, cursor)
            cursor += _EDIT.size
            target.seek(at)
            if target.read(length) != delta[cursor:cursor + length]:
                raise ValueError(f'Shared-cache before bytes mismatch at {at:#x}')
            cursor += length
            edits.append((at, delta[cursor:cursor + length]))
            cursor += length
        for at, after in edits:
            target.seek(at)
            target.write(after)
        target.seek(offset)
        target.write(delta[cursor:cursor + size])
        target.truncate(final)


def apply_profile(source: Path, output: Path, profile_path: Path, *, reference: Path | None = None) -> dict:
    (name, edits), = _group_edits(source, [profile_path], reference).items()
    source = source.with_name(name)
    output.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(source, output)
    with output.open('r+b') as stream, mmap.mmap(stream.fileno(), 0) as data:
        sig_offset, capacity = struct.unpack_from('<QQ', data, 40)
        for offset, after in edits:
            data[offset:offset + len(after)] = after
        signature = rehash(data, data[sig_offset:sig_offset + capacity])
        if len(signature) > capacity:
            raise ValueError('Cache signature cannot fit its original allocation')
        data[sig_offset:sig_offset + capacity] = signature + bytes(capacity - len(signature))
        digest = hashlib.sha256(data).hexdigest()
        data.flush()
    return dict(profile=str(profile_path), output=str(output), sha256=digest,
                cdhashes=[item[:20].hex() for item in code_directory_hashes(signature)],
                patch_count=len(edits))


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--profile', type=Path, required=True, action='append')
    parser.add_argument('--input', type=Path, required=True)
    parser.add_argument('--output', type=Path, required=True)
    parser.add_argument('--reference', type=Path, help='original cache or donor image required by the selected recipe')
    args = parser.parse_args(argv)
    if len(args.profile) > 1 or 'page_shift' in json.loads(args.profile[0].read_text()):
        result = build_deltas(args.input, args.output, args.profile, reference=args.reference)
        (args.output / 'dyld-cache-patch.json').write_text(json.dumps(result, indent=2) + '\n')
    else:
        result = apply_profile(args.input, args.output, args.profile[0], reference=args.reference)
    print(json.dumps(result, indent=2))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
