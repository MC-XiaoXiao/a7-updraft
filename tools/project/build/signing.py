"""Shared Mach-O code signing, detached cache signing, and trustcache helpers."""
from __future__ import annotations

import hashlib
from pathlib import Path
import plistlib
import struct
import tarfile

from project.build.binary_patch import der_entitlements, signature_location, verify


def code_directory_hashes(data: bytes) -> list[bytes]:
    if data[:4] == b'\xfa\xde\x0c\xc0':  # Embedded or detached signature superblob.
        hashes = []
        for i in range(struct.unpack_from('>I', data, 8)[0]):
            _, start = struct.unpack_from('>II', data, 12 + i * 8)
            magic, length = struct.unpack_from('>II', data, start)
            if magic == 0xfade0c02:
                directory = data[start:start + length]
                kind = directory[37]
                algorithm = {1: 'sha1', 2: 'sha256', 3: 'sha256', 4: 'sha384'}[kind]
                hashes.append(hashlib.new(algorithm, directory).digest()[:20]
                              + bytes((kind, 0)))
        return hashes
    if data[:4] in (b'\xca\xfe\xba\xbe', b'\xca\xfe\xba\xbf'):
        wide = data[:4] == b'\xca\xfe\xba\xbf'
        hashes = []
        for i in range(struct.unpack_from('>I', data, 4)[0]):
            fields = struct.unpack_from('>IIQQII' if wide else '>IIIII', data,
                                        8 + i * (32 if wide else 20))
            if fields[0] == 0x100000c:
                hashes.extend(code_directory_hashes(data[fields[2]:fields[2] + fields[3]]))
        return hashes
    if data[:4] != b'\xcf\xfa\xed\xfe':
        return []
    hashes = []
    cursor = 32
    for _ in range(struct.unpack_from('<I', data, 16)[0]):
        command, size = struct.unpack_from('<II', data, cursor)
        if command == 0x1d:  # LC_CODE_SIGNATURE
            offset, length = struct.unpack_from('<II', data, cursor + 8)
            signature = data[offset:offset + length]
            for i in range(struct.unpack_from('>I', signature, 8)[0]):
                _, start = struct.unpack_from('>II', signature, 12 + i * 8)
                magic, length = struct.unpack_from('>II', signature, start)
                if magic == 0xfade0c02:
                    directory = signature[start:start + length]
                    kind = directory[37]
                    algorithm = {1: 'sha1', 2: 'sha256', 3: 'sha256', 4: 'sha384'}[kind]
                    hashes.append(hashlib.new(algorithm, directory).digest()[:20]
                                  + bytes((kind, 0)))
        cursor += size
    return hashes


def overlay_trustcache(overlay: Path, *, extra_entries: dict[str, list[bytes]] | None = None,
                       version: int = 1) -> tuple[bytes, dict]:
    entries = set()
    files = {}
    with tarfile.open(overlay) as archive:
        for member in archive:
            if member.isfile():
                hashes = code_directory_hashes(archive.extractfile(member).read())
                if hashes:
                    entries.update(hashes)
                    files[member.name] = [entry[:20].hex() for entry in hashes]
    for name, hashes in (extra_entries or {}).items():
        if hashes:
            entries.update(hashes)
            files[name] = [entry[:20].hex() for entry in hashes]
    if version == 2:
        entries = {entry.ljust(24, b'\0') for entry in entries}
    packed = b''.join(sorted(entries))
    module = struct.pack('<I16sI', version, hashlib.sha256(packed).digest()[:16], len(entries)) + packed
    return module, files


def sign_cache(data: bytes, signature: bytes, page_shift: int | None = None) -> bytes:
    """Rebuild stock detached CodeDirectory page hashes, retaining special slots."""
    magic, _, count = struct.unpack_from('>III', signature)
    if magic != 0xfade0cc0:
        raise ValueError('MRM signature must be a detached superblob')
    blobs = []
    for i in range(count):
        slot, offset = struct.unpack_from('>II', signature, 12 + i * 8)
        kind, length = struct.unpack_from('>II', signature, offset)
        blob = signature[offset:offset + length]
        if kind == 0xfade0c02:
            hash_offset = struct.unpack_from('>I', blob, 16)[0]
            hash_size, algorithm, _, page = blob[36:40]
            digest = {1: 'sha1', 2: 'sha256', 3: 'sha256', 4: 'sha384'}[algorithm]
            header = bytearray(blob[:hash_offset])
            if page_shift is not None:
                page = header[39] = page_shift
            pages = b''.join(hashlib.new(digest, data[p:p + (1 << page)]).digest()[:hash_size]
                             for p in range(0, len(data), 1 << page))
            struct.pack_into('>I', header, 4, len(header) + len(pages))
            struct.pack_into('>I', header, 12, struct.unpack_from('>I', header, 12)[0] | 2)
            struct.pack_into('>II', header, 28, len(pages) // hash_size, len(data))
            blob = bytes(header) + pages
        elif slot == 0x10000:  # CMS is invalid after edits; retain the ad-hoc form.
            blob = struct.pack('>II', 0xfade0b01, 8)
        blobs.append((slot, blob))
    cursor = 12 + 8 * len(blobs)
    index, payload = bytearray(), bytearray()
    for slot, blob in blobs:
        index.extend(struct.pack('>II', slot, cursor))
        payload.extend(blob)
        cursor += len(blob)
    return struct.pack('>III', magic, cursor, len(blobs)) + index + payload


def resign_macho_page_size(data: bytes, page_shift: int = 12) -> bytes:
    """Re-sign a thin Mach-O or dyld cache member, growing its signature if needed."""
    from project.dyld.image import LC_CODE_SIGNATURE, LC_SEGMENT_64, align, commands

    cache = data[:4] == b'dyld'
    offset, capacity = struct.unpack_from('<QQ', data, 40) if cache else signature_location(data)
    original = data[offset:offset + capacity]
    pages = memoryview(data)[:offset]
    signature = sign_cache(pages, original, page_shift)
    if len(signature) > capacity:
        pages = bytearray(pages)
        capacity = align(len(signature), 0x4000 if cache else 16)
        if cache:
            struct.pack_into('<Q', pages, 48, capacity)
        else:
            for pos, command, _ in commands(pages):
                if command == LC_CODE_SIGNATURE:
                    struct.pack_into('<I', pages, pos + 12, capacity)
                if command == LC_SEGMENT_64 and pages[pos + 8:pos + 24].rstrip(b'\0') == b'__LINKEDIT':
                    start, = struct.unpack_from('<Q', pages, pos + 40)
                    size = offset + capacity - start
                    struct.pack_into('<Q', pages, pos + 32, align(size))
                    struct.pack_into('<Q', pages, pos + 48, size)
        # The signature size itself is covered by the first code slot.
        signature = sign_cache(pages, original, page_shift)
    return b''.join((pages, signature.ljust(capacity, b'\0')))


def sign_entitlement(binary: Path, entitlements: dict | None = None, *, der: bool = False, modern: bool = False) -> None:
    """Add entitlements to an lld ad-hoc image; default to the touch SPI."""
    data = bytearray(binary.read_bytes())
    offset, capacity = signature_location(data)
    signature = data[offset:offset + capacity]
    magic, _, count = struct.unpack_from('>III', signature)
    if magic != 0xfade0cc0 or count != 1:
        raise ValueError('expected one lld CodeDirectory')
    slot, relative = struct.unpack_from('>II', signature, 12)
    cd_magic, cd_size = struct.unpack_from('>II', signature, relative)
    cd = bytearray(signature[relative:relative + cd_size])
    hash_offset, _, special, pages, limit = struct.unpack_from('>5I', cd, 16)
    hash_size, kind, _, page = cd[36:40]
    if slot or cd_magic != 0xfade0c02 or special or kind != 2 or hash_size != 32:
        raise ValueError('unsupported CodeDirectory layout')
    if limit != offset or pages != (limit + (1 << page) - 1) >> page:
        raise ValueError('invalid CodeDirectory code limit')
    permissions = entitlements if entitlements is not None else {'com.apple.hid.multitouch.user-access': True}
    entitlement = plistlib.dumps(permissions)
    blob = struct.pack('>II', 0xfade7171, len(entitlement) + 8) + entitlement
    blobs = [(5, blob)]
    if der:
        encoded = der_entitlements(permissions, modern=modern)
        blobs.append((7, struct.pack('>II', 0xfade7172, len(encoded) + 8) + encoded))
    special = blobs[-1][0]
    cd[hash_offset:hash_offset] = bytes(special * hash_size)
    hash_offset += special * hash_size
    struct.pack_into('>I', cd, 4, len(cd))
    struct.pack_into('>I', cd, 16, hash_offset)
    struct.pack_into('>I', cd, 24, special)
    for slot, payload in blobs:
        cd[hash_offset - slot * hash_size:hash_offset - (slot - 1) * hash_size] = hashlib.sha256(payload).digest()
    header_length = 12 + 8 * (1 + len(blobs))
    packed_length = header_length + len(cd) + sum(len(payload) for _, payload in blobs)
    padded_length = (packed_length + 15) & ~15
    position = 32
    for _ in range(struct.unpack_from('<I', data, 16)[0]):
        command, size = struct.unpack_from('<II', data, position)
        if command == 0x1d:
            struct.pack_into('<I', data, position + 12, padded_length)
        if command == 0x19 and data[position + 8:position + 24].rstrip(b'\0') == b'__LINKEDIT':
            file_offset = struct.unpack_from('<Q', data, position + 40)[0]
            file_size = offset + padded_length - file_offset
            struct.pack_into('<Q', data, position + 48, file_size)
            struct.pack_into('<Q', data, position + 32, (file_size + 16383) & ~16383)
        position += size
    for index in range(pages):
        start = index * (1 << page)
        cd[hash_offset + index * hash_size:hash_offset + (index + 1) * hash_size] = \
            hashlib.sha256(data[start:min(start + (1 << page), limit)]).digest()
    cursor = header_length
    index, payloads = bytearray(), bytearray()
    for slot, payload in [(0, cd), *blobs]:
        index.extend(struct.pack('>II', slot, cursor))
        payloads.extend(payload)
        cursor += len(payload)
    packed = struct.pack('>III', 0xfade0cc0, packed_length, 1 + len(blobs)) + index + payloads
    binary.write_bytes(data[:offset] + packed + bytes(padded_length - len(packed)))
    verify(binary)
