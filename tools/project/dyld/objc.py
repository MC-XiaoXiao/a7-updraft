"""Restore native Objective-C registration when migrating cached images.

protocol_t, PROTOCOL_IS_CANONICAL and remapProtocol follow Apple's objc4
runtime/objc-runtime-new.{h,mm} (APSL-2.0). Native method_list_t::duplicate()
expands small entries to ordinary pointer entries before selector uniquing.
Shared-cache small names are direct SELs; standalone extraction uses selrefs.
The old cache's canonical marker does not register a relocated protocol.
https://github.com/apple-oss-distributions/objc4/blob/objc4-818.2/runtime/objc-runtime-new.mm
"""
from dataclasses import dataclass
import struct

from project.dyld.image import commands


@dataclass(frozen=True)
class SmallMethodList:
    source: int
    owners: tuple[int, ...]
    flags: int
    count: int
    entriesize: int
    offset: int


@dataclass(frozen=True)
class SmallMethodPlan:
    size: int
    lists: tuple[SmallMethodList, ...]
    regions: tuple[tuple[int, int, int, int], ...]


@dataclass(frozen=True)
class PlacedMethodLists:
    data: bytes
    pointers: dict[int, int]


def plan_small_method_lists(raw):
    """Collect local class, category and protocol small-list owners.

    The new tables occupy an eight-byte-aligned writable segment tail. Original
    segment ranges stay intact for the image's existing relocation records.
    """
    regions, roots = [], []
    for at, kind, _ in commands(raw):
        if kind != 0x19:
            continue
        regions.append(struct.unpack_from('<4Q', raw, at+24))
        for index in range(struct.unpack_from('<I', raw, at+64)[0]):
            section = at+72+80*index
            name = raw[section:section+16].rstrip(b'\0')
            if name in (b'__objc_classlist', b'__objc_nlclslist', b'__objc_catlist',
                        b'__objc_nlcatlist', b'__objc_catlist2', b'__objc_protolist',
                        b'__objc_protorefs'):
                roots.append((name, *struct.unpack_from('<QQ', raw, section+32)))

    def local(address):
        return any(vm <= address < vm+length for vm, _, _, length in regions)

    def offset(address):
        vm, _, file, _ = next(r for r in regions if r[0] <= address < r[0]+r[3])
        return file+address-vm

    def pointer(address):
        return struct.unpack_from('<Q', raw, offset(address))[0]

    owners, protocols = {}, []

    def method_list(owner):
        methods = pointer(owner)
        if methods and local(methods):
            flags, = struct.unpack_from('<I', raw, offset(methods))
            if flags & 0x80000000:
                owners.setdefault(methods, set()).add(owner)

    def protocol_list(address):
        if address:
            protocols.extend(pointer(address+8+8*i) for i in range(pointer(address)))

    for name, start, size in roots:
        for slot in range(start, start+size, 8):
            root = pointer(slot)
            if not root or not local(root):
                continue
            if name in (b'__objc_classlist', b'__objc_nlclslist'):
                for cls in (root, pointer(root)):
                    if cls and local(cls):
                        ro = pointer(cls+32) & ~7
                        method_list(ro+32)
                        protocol_list(pointer(ro+40))
            elif name in (b'__objc_protolist', b'__objc_protorefs'):
                protocols.append(root)
            else:
                method_list(root+16)
                method_list(root+24)
                protocol_list(pointer(root+32))

    seen = set()
    while protocols:
        protocol = protocols.pop()
        if not protocol or protocol in seen or not local(protocol):
            continue
        seen.add(protocol)
        for field in (24, 32, 40, 48):
            method_list(protocol+field)
        protocol_list(pointer(protocol+16))

    lists, cursor = [], 0
    for source, fields in sorted(owners.items()):
        flags, count = struct.unpack_from('<II', raw, offset(source))
        lists.append(SmallMethodList(source, tuple(sorted(fields)), flags, count,
                                     flags & 0xfffc, cursor))
        cursor += 8+24*count
    return SmallMethodPlan(cursor, tuple(lists), tuple(regions))


def place_small_method_lists(plan, layout, read, address, file):
    """Expand post-relocation small lists into native mutable pointer tables.

    ``read`` accesses placed bytes after split/rebase/bind fixups. ``address``
    and ``file`` locate the reserved tail. Returned pointer keys are final cache
    file offsets, including every owner field that now targets a big table.
    """
    data, pointers = bytearray(plan.size), {}

    def project(original):
        index, (vm, _, _, _) = next((i, region) for i, region in enumerate(plan.regions)
                                    if region[0] <= original < region[0]+region[1])
        placed_vm, placed_file = layout[index]
        return placed_vm+original-vm, placed_file+original-vm

    for methods in plan.lists:
        struct.pack_into('<II', data, methods.offset, 24, methods.count)
        for owner in methods.owners:
            _, location = project(owner)
            pointers[location] = address+methods.offset
        for index in range(methods.count):
            values = []
            for field in range(3):
                source, _ = project(methods.source+8+methods.entriesize*index+4*field)
                relative, = struct.unpack('<i', read(source, 4))
                value = source+relative if relative else 0
                if field == 0 and value and not methods.flags & 0x40000000:
                    value, = struct.unpack('<Q', read(value, 8))
                values.append(value)
            entry = methods.offset+8+24*index
            struct.pack_into('<3Q', data, entry, *values)
            for field, value in enumerate(values):
                if value:
                    pointers[file+entry+8*field] = value
    return PlacedMethodLists(bytes(data), pointers)


def restore_protocol_registration(raw):
    """Clear only donor canonical markers; preserve Swift and other flag bits."""
    data = bytearray(raw)
    regions, roots = [], []
    for at, kind, _ in commands(data):
        if kind != 0x19:
            continue
        regions.append(struct.unpack_from('<4Q', data, at+24))
        for index in range(struct.unpack_from('<I', data, at+64)[0]):
            section = at+72+80*index
            name = data[section:section+16].rstrip(b'\0')
            if name in (b'__objc_classlist', b'__objc_nlclslist', b'__objc_catlist',
                        b'__objc_nlcatlist', b'__objc_catlist2', b'__objc_protolist',
                        b'__objc_protorefs'):
                roots.append((name, *struct.unpack_from('<QQ', data, section+32)))

    def local(address):
        return any(vm <= address < vm+length for vm, _, _, length in regions)

    def offset(address):
        vm, _, file, _ = next(r for r in regions if r[0] <= address < r[0]+r[3])
        return file+address-vm

    def pointer(address):
        return struct.unpack_from('<Q', data, offset(address))[0]

    pending = []

    def adopted(address):
        if address:
            pending.extend(pointer(address+8+8*i) for i in range(pointer(address)))

    for name, start, size in roots:
        for at in range(start, start+size, 8):
            root = pointer(at)
            if not root or not local(root):
                continue
            if name in (b'__objc_protolist', b'__objc_protorefs'):
                pending.append(root)
            elif name in (b'__objc_classlist', b'__objc_nlclslist'):
                for cls in (root, pointer(root)):
                    if cls and local(cls):
                        ro = pointer(cls+32) & ~7
                        adopted(pointer(ro+40))
            else:
                adopted(pointer(root+32))
    seen, edits = set(), []
    while pending:
        protocol = pending.pop()
        if not protocol or protocol in seen or not local(protocol):
            continue
        seen.add(protocol)
        file = offset(protocol)
        flags, = struct.unpack_from('<I', data, file+68)
        if flags & 0x20000000:
            name = offset(pointer(protocol+8))
            value = flags & ~0x20000000
            struct.pack_into('<I', data, file+68, value)
            edits.append(dict(vm=protocol+68, file=file+68,
                              name=data[name:data.index(0, name)].decode(), previous=flags, value=value))
        inherited = pointer(protocol+16)
        if inherited:
            pending.extend(pointer(inherited+8+8*i) for i in range(pointer(inherited)))
    return bytes(data), dict(protocols=len(seen), edits=sorted(edits, key=lambda e: e['file']))
