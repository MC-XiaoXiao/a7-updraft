"""Resolve the bundled Ethernet/P2P provider against Darwin 22 and 23 kernelcaches."""
import json
import struct

from project import ROOT
from project.abi.core import MachOFile, darwin_major, packed_segments
from project.abi.relink import _extract_and_strip_spec, parse_macho_object
from .core import FAMILY, RULES


def ioctl_provider(data):
    # 19H422 MH_OBJECT. The BSD tables use UNSIGNED relocations against
    # nearby text symbols plus addends, not named handler imports.
    obj = parse_macho_object(data)
    const = obj['sections']['__DATA_CONST', '__const']
    tab = obj['symtab']
    buf = bytearray(data[:tab['stroff']])
    strings = bytearray(data[tab['stroff']:])
    count = tab['nsyms']

    def symbol(name, address=0):
        nonlocal count
        buf.extend(struct.pack('<IBBHQ', len(strings), 0xf if address else 1,
                               int(bool(address)), 0, address))
        strings.extend(('_n51_wifi_' + name).encode() + b'\0')
        count += 1
        return count - 1

    # Name the local Family routines used by the Darwin 22 adapters.
    for name, offset in (
        ('copyin', 0x9a7ac), ('copyout', 0x9bb8c), ('virtual_request', 0x99370),
        ('primary_request', 0x96ccc), ('scan_manager', 0x9cde8),
        ('start_scan', 0x101be4), ('start_multiple', 0x100470),
        ('primary_locked', 0xa68bc), ('skywalk_locked', 0xce888),
    ):
        symbol(name, offset)

    slots = {}
    for table, requests, name in (
        (0xbf00, (27, 207, 254), 'get_channels22'),
        (0xbf00, (2, 12), 'get_attributes22'),
        (0xfee0, (10, 86), 'scan22'),
        (0xfee0, (107,), 'roam22'),
    ):
        index = symbol(name)
        for request in requests:
            slots[table + 8 * (request - 1)] = index
    for pos in range(const['reloff'], const['reloff'] + const['nreloc'] * 8, 8):
        offset, word = struct.unpack_from('<II', buf, pos)
        if offset in slots:
            struct.pack_into('<I', buf, pos + 4, word & 0xff000000 | slots[offset])
            struct.pack_into('<Q', buf, const['offset'] + offset, 0)
    struct.pack_into('<III', buf, tab['cmd_offset'] + 12, count, len(buf), len(strings))
    # relink_binary regroups the new definitions/imports and rewrites LC_DYSYMTAB.
    return buf + strings


def remove_skywalk_slot(data):
    # J96 carries its original tables in __const and the Ethernet-adapted
    # pair in __wifi_vtable. Darwin 23 removed parent method 203. Move the
    # following relocation records and their in-place addends together.
    obj = parse_macho_object(data)
    for section, tables in (
        ('__const', ((0xa5b8, 0xa7f8), (0x122c0, 0x12508))),
        ('__wifi_vtable', ((0x1000, 0x1290), (0x1900, 0x1b98))),
    ):
        sec = obj['sections']['__DATA_CONST', section]
        base = sec['offset']
        for start, end in tables:
            data[base + start:base + end] = data[base + start + 8:base + end + 8]
            data[base + end:base + end + 8] = bytes(8)
        out = sec['reloff']
        for pos in range(out, out + sec['nreloc'] * 8, 8):
            offset, word = struct.unpack_from('<II', data, pos)
            if any(offset == start for start, _ in tables):
                continue
            if any(start < offset <= end for start, end in tables):
                offset -= 8
            struct.pack_into('<II', data, out, offset, word)
            out += 8
        struct.pack_into('<I', data, sec['header_offset'] + 60, sec['nreloc'] - len(tables))


def resolve_legacy(ctx, directory):
    rules = json.loads(RULES.read_text())
    path = ROOT / rules['legacy_provider']
    family = MachOFile(path)
    data = ioctl_provider(family.data)
    _, spec = _extract_and_strip_spec(family.data)
    for name, content in spec['headers'].items():
        (directory / name).write_text(content)

    image = ctx.image
    imports = spec['imports']
    t8010 = darwin_major(image) == 23
    if t8010:
        # j71bap has no IO80211Family GOT. Resolve the J96 imports directly
        # in their owning 21H16 providers, including both filter groups.
        native = ctx.exports
        private = {}
        for bundle, segments in rules['legacy_imports_21H16'].items():
            bases = packed_segments(image, bundle)
            for segment, offsets in segments.items():
                for offset, names in offsets.items():
                    for name in names:
                        private[name] = bases[segment][0] + int(offset, 16)
        remove_skywalk_slot(data)
        mapping = spec['slot_maps']['IO80211SkywalkInterface']
        spec['slot_maps']['IO80211SkywalkInterface'] = {
            key: slot - (slot > 203) for key, slot in mapping.items() if slot != 203
        }
    else:
        # The replaced PCIe family's GOT identifies the shared imports.
        replaced = [range(base, base + size) for base, size, _, _ in packed_segments(image, FAMILY).values()]
        native = {n: a for n, a in ctx.exports.items() if not any(a in region for region in replaced)}
        got = image.read(*image.section(FAMILY, b'__DATA_CONST', b'__got'))
        private = {n: struct.unpack_from('<Q', got, 8 * index)[0] for n, index in imports['got'].items()}
        bundles = {bundle for bundle, _, _ in imports['segments'].values()}
        bases = {bundle: packed_segments(image, bundle) for bundle in bundles}
        for name, (bundle, segment, offset) in imports['segments'].items():
            private[name] = bases[bundle][segment][0] + offset
    (directory / path.name).write_bytes(data)
    private.update({n: native[symbol] for n, symbol in imports['exports'].items()})
    for name, (parent, index) in imports['vtable'].items():
        if t8010 and parent == 'IOSkywalkEthernetInterface':
            if index == 203:
                continue
            index -= index > 203
        private[name] = ctx.classes[parent]['slots'][index]

    # relink_binary uses these object-relative symbols to name inherited
    # methods in Core's vtables. Only native addresses go to the prelinker.
    bindings = {**private, **native}
    exports = {**bindings, **family.symbols}
    # Family uses relocations, Core's APSTA vtable is synthesized by address.
    setter = '__ZN15IORegistryEntry11setPropertyEPKcS1_'
    hook = '_n51_wifi_set_interface_property'
    spec['symbol_renames'][setter] = hook
    exports[hook] = exports[setter]
    classes = ctx.classes.copy()
    for name, parent in spec['parents'].items():
        slots = [exports[symbol] for symbol in parent['slots']]
        classes[name] = {**parent, 'slots': slots, 'vtable_slots': len(slots)}
    spec['constants']['skywalk_parent'] = classes['IOSkywalkEthernetInterface']['instance_size']
    getter = classes['CCLogPipe']['slots'][169]
    outer, inner, ret = (image.word(getter + 4 * i) for i in range(3))
    if (outer & 0xffc003ff) != 0xf9400008 or (inner & 0xffc003e0) != 0xf9400100 or ret != 0xd65f03c0:
        raise ValueError(f'CCLogPipe::getReporter unexpected body at {getter:#x}')
    spec['constants']['capture_common_state'] = (outer >> 10 & 4095) * 8
    spec['constants']['capture_pipe_reporter'] = (inner >> 10 & 4095) * 8
    return {
        'generated_sources': {path.name: path.name},
        'constants': spec['constants'], 'symbol_renames': spec['symbol_renames'],
        'slot_maps': {name: {int(k): v for k, v in slots.items()}
                      for name, slots in spec['slot_maps'].items()},
        'bindings': bindings, 'provider_exports': exports, 'provider_classes': classes,
        'meta_vtable_slots': classes['OSMetaClass']['slots'],
    }
