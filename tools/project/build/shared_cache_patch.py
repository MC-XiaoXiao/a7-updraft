"""Apply fixed-size edits to an arm64 dyld cache and rehash its pages."""
from __future__ import annotations

import argparse
import hashlib
import json
import mmap
from pathlib import Path
import shutil
import struct
import tempfile

from project.build.binary_patch import ALGORITHMS, patch_bytes, section_bounds
from project.dyld.edit_image import image_location
from project.dyld.recover import layout
from project.build.ramdisk import code_directory_hashes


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


def apply_profile(source: Path, output: Path, profile_path: Path, *, reference: Path | None = None) -> dict:
    profile = json.loads(profile_path.read_text())
    with source.open('rb') as stream, mmap.mmap(stream.fileno(), 0, access=mmap.ACCESS_READ) as data:
        edits = []
        for patch in profile['patches']:
            if patch.get('type') == 'restore-function':
                from project.build.cache_restore import restore_function
                with reference.open('rb') as original, mmap.mmap(original.fileno(), 0, access=mmap.ACCESS_READ) as native:
                    edits.append(restore_function(data, native, patch))
            elif patch.get('type') == 'commcenter':
                from project.build.commcenter import Cache, MachO, generate

                cache = Cache(source, rebase=False)
                try:
                    with tempfile.TemporaryDirectory() as directory:
                        resolved = generate(cache, MachO(reference), Path(directory), profile=profile)
                    edits.extend((item['offset'], bytes.fromhex(item['after'])) for item in resolved)
                finally:
                    for mapped in cache._data:
                        mapped.close()
                    for stream in cache._files:
                        stream.close()
            elif patch.get('type') == 'arm64-inject':
                from project.build.arm64_cache_patch import resolve_injection
                edits.extend(resolve_injection(data, patch))
            elif 'section' in patch:
                _, _, header = image_location(data, patch['image'])
                bounds = section_bounds(layout(data, header)[1], patch['section'])
                edits.append(patch_bytes(data, patch, bounds=bounds))
            else:
                edits.append(patch_bytes(data, patch))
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
    parser.add_argument('--profile', type=Path, required=True)
    parser.add_argument('--input', type=Path, required=True)
    parser.add_argument('--output', type=Path, required=True)
    parser.add_argument('--reference', type=Path, help='original cache or donor image required by the selected recipe')
    args = parser.parse_args(argv)
    print(json.dumps(apply_profile(args.input, args.output, args.profile, reference=args.reference), indent=2))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
