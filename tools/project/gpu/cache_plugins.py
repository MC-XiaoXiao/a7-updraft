"""Retain small standalone DSC plugins for offline packaging with a system-only IPSW.

Regenerate with python -m project.gpu.cache_plugins --ios VERSION --board BOARD.
DyldExtractor supplies per-image LINKEDIT tables, restored imports and selector loads.
"""
import argparse
from functools import cache
import hashlib
import json
from pathlib import Path
import plistlib
import struct
import subprocess
from tempfile import TemporaryDirectory

from project import ROOT
from project.abi.core import adrp_target, branch_target
from project.build.binary_patch import signature_location
from project.build.context import board_profile
from project.build.releases import ios_profile, resolve_source
from project.dyld.edit_image import mapping_page_pointers
from project.dyld.fixups import ExportImage, bindings, rebase_locations, resolve_export
from project.dyld.image import commands, dependencies, export_data, stub_symbols
from project.dyld.recover import _code_references
from project.dyld.toolchain import EXTRACTOR_PYTHON
from project.gpu.cache_branches import CacheBranches
from project.gpu.dyld_abi import Cache
from project.gpu.package_gl import imported_bindings
from project.gpu.package_user import sign_image
from project.gpu.resource_abi import PIPELINE_PROFILE, native_pipeline_reference
from project.gpu.standalone_abi import StandaloneImage
from project.gpu.standalone_macho import Binding, align, standalone
from project.gpu.target_root import CACHE, _extract, target_root

CONNECTION = '/System/Library/PrivateFrameworks/AGXCompilerConnection.framework/AGXCompilerConnection'
MEDIA = ('/System/Library/VideoDecoders/H264H6.videodecoder',
         '/System/Library/VideoDecoders/MP4VH6.videodecoder',
         '/System/Library/VideoProcessors/SIS.videoprocessor')


def resource_dir(release, reference, system):
    return (ROOT / release['platform_dir'] / 'resources/standalone' / release['build']
            / f"{reference['board']}-{system['board']}")


def export_lookup(target):
    """Read just the export trie, including reexports, from a single or split cache."""
    @cache
    def lookup(name):
        if name not in target.images:
            return None
        base = target.images[name]
        header = target.read(base, 32)
        header += target.read(base + 32, struct.unpack_from('<I', header, 20)[0])
        libs = dependencies(header)
        reexports = []
        offset = length = 0
        for pos, kind, size in commands(header):
            if kind == 0x19 and header[pos + 8:pos + 18] == b'__LINKEDIT':
                vm, _, fileoff = struct.unpack_from('<3Q', header, pos + 24)
            elif kind == 0x8000001f:
                start = pos + struct.unpack_from('<I', header, pos + 8)[0]
                reexports.append(header[start:header.index(0, start)].decode())
            elif kind in (0x80000022, 0x80000033):
                offset, length = struct.unpack_from('<II', header, pos + (40 if kind == 0x80000022 else 8))
        return ExportImage(base, target.read(vm + offset - fileoff, length), libs, reexports)
    return lookup


def _selectors(image, data):
    # The class references are bound to the system frameworks by dyld.
    # Only the selector strings in DyldExtractor's copied ObjC graph are live.
    sections = {s['name']: s for s in image.sections}
    if '__objc_selrefs' not in sections:
        return
    info = sections['__objc_imageinfo']['offset']
    flags, = struct.unpack_from('<I', data, info + 4)
    struct.pack_into('<II', data, info, 0, flags & ~8)
    refs = sections['__objc_selrefs']
    extra = next(s for s in image.segments if s['name'] == '__EXTRA_OBJC')
    end = max(data.index(0, image.offset(image.pointer(a))) + 1
              for a in range(refs['address'], refs['address'] + refs['size'], 8))
    extra['filesize'] = extra['vmsize'] = end - extra['fileoff']


def _block_layout(image, data, donor):
    # The empty block layout string was coalesced into libobjc by the cache builder.
    # Both the constant descriptor and the stack copy must use an image-local NUL.
    strings = next(s for s in image.sections if s['name'] == '__cstring')
    local = strings['address'] + data.index(0, strings['offset']) - strings['offset']
    const = next(s for s in image.sections if s['segment'] == '__DATA_CONST' and s['name'] == '__const')
    slot = const['offset'] + const['size'] - 8
    shared, = struct.unpack_from('<Q', data, slot)
    assert donor.read(shared, 1) == b'\0'
    struct.pack_into('<Q', data, slot, local)
    text = next(s for s in image.sections if s['name'] == '__text')
    for ins in image.insns(text['address'], text['size']):
        if ins.mnemonic != 'adrp' or ins.operands[1].imm != shared & ~4095:
            continue
        pos = image.offset(ins.address)
        adrp, add = struct.unpack_from('<II', data, pos)
        assert add & 0xffc003ff == 0x91000108 and add >> 10 & 4095 == shared & 4095
        pages = (local >> 12) - (ins.address >> 12)
        struct.pack_into('<II', data, pos, (adrp & 0x9f00001f) | (pages & 3) << 29 | (pages >> 2 & 0x7ffff) << 5,
                         (add & 0xffc003ff) | (local & 4095) << 10)


def _branch_sites(image, read):
    text = next(s for s in image.sections if s['name'] == '__text')
    code = read(text['address'], text['size'])
    for index, (word,) in enumerate(struct.iter_unpack('<I', code)):
        if word & 0x7c000000 == 0x14000000:
            site = text['address'] + 4 * index
            target = branch_target(site, word)
            if not image.executable(target):
                yield site, word, target


def _branches(image, read):
    return (target for _, _, target in _branch_sites(image, read))


def _slide_slots(image, donor):
    """Read the original DATA_CONST and DATA chains, before dyldex copies ObjC objects."""
    for data in donor._data:
        table, count = struct.unpack_from('<II', data, 0x138)
        for index in range(count):
            vm, size, file, info, length = struct.unpack_from('<5Q', data, table + index * 56)
            if not length:
                continue
            page_size, = struct.unpack_from('<I', data, info + 4)
            for seg in image.segments:
                start = seg['vmaddr']
                if seg['name'] == '__EXTRA_OBJC' or not vm <= start < vm + size:
                    continue
                end = start + seg['filesize']
                for page in range((start - vm) // page_size, (end - 1 - vm) // page_size + 1):
                    for pos, value in mapping_page_pointers(data, page, info, file).items():
                        site = vm + pos - file
                        if start <= site < end:
                            yield site, value


def _split_fixups(image, data, donor, lookup):
    # Only an original two-level undefined symbol resolving to the exact
    # slide target can own a bind. This includes classrefs copied by dyldex.
    exports = {}
    for name, sym in image.symbols().items():
        if sym['type'] != 1:
            continue
        ordinal = sym['descriptor'] >> 8
        assert 1 <= ordinal <= len(image.libraries)
        address = resolve_export(lookup, image.libraries[ordinal - 1]['path'], name).address
        assert address not in exports
        exports[address] = name, ordinal, int(bool(sym['descriptor'] & 0x40))
    rebases, imports = {}, []
    for site, target in _slide_slots(image, donor):
        if target in exports:
            name, ordinal, flags = exports[target]
            imports.append(Binding(site, name, ordinal, flags, 1, 0))
            struct.pack_into('<Q', data, image.offset(site), 0)
        else:
            value = image.pointer(site)
            if value != target:
                refs = next(s for s in image.sections if s['name'] == '__objc_selrefs')
                assert refs['address'] <= site < refs['address'] + refs['size']
                start = image.offset(value)
                selector = data[start:data.index(0, start) + 1]
                assert selector == donor.read(target, len(selector))
            assert any(s['name'] != '__LINKEDIT' and s['vmaddr'] <= value < s['vmaddr'] + s['vmsize']
                       for s in image.segments), (hex(site), hex(value))
            rebases[site] = value
    return imports, rebases, exports


def verify_fixups(image):
    """Decode the packed streams independently of the encoder and check each stub's GOT load."""
    pos = next(p for c, p, _ in image.commands if c == 0x80000022)
    ro, rs, bo, bs, wo, ws, lo, ls = struct.unpack_from('<8I', image.data, pos + 8)
    assert not (wo or ws or lo or ls)
    local = [s for s in image.segments if s['name'] != '__LINKEDIT']
    rebases, imports = {}, {}
    for index, offset in rebase_locations(image.data[ro:ro + rs]):
        site = image.segments[index]['vmaddr'] + offset
        value = image.pointer(site)
        assert site not in rebases and any(s['vmaddr'] <= value < s['vmaddr'] + s['vmsize'] for s in local)
        rebases[site] = value
    for entry in bindings(image.data[bo:bo + bs]):
        site = image.segments[entry.segment]['vmaddr'] + entry.offset
        assert site not in imports and site not in rebases and image.pointer(site) == 0
        assert 1 <= entry.ordinal <= len(image.libraries) and entry.addend == 0
        imports[site] = entry.symbol, entry.ordinal, entry.weak_import
    stubs = stub_symbols(image.data, ordinals=True)
    for address, symbol in stubs.items():
        page, load, branch = struct.unpack('<3I', image.read(address, 12))
        assert page & 0x9f00001f == 0x90000010 and load & 0xffc003ff == 0xf9400210 and branch == 0xd61f0200
        got = adrp_target(address, page) + ((load >> 10) & 4095) * 8
        assert imports[got][:2] == symbol
    for _, pc, target, kind in _code_references(image.data):
        if kind in ('branch', 'test-branch', 'conditional'):
            assert image.executable(target), hex(pc)
        else:
            mask = -4096 if kind == 'adrp' else -1
            assert any(s['vmaddr'] & mask <= target < s['vmaddr'] + s['vmsize'] for s in local), hex(pc)
    return imports, rebases, stubs


def _audit_split(image, donor, imports, rebases, exports):
    bound, slid, stubs = verify_fixups(image)
    assert slid == rebases
    assert bound == {b.address: (b.symbol, b.ordinal, b.flags) for b in imports}
    unbound = []
    for seg in image.segments:
        if not seg['prot'] & 2:
            continue
        for site in range(seg['vmaddr'], seg['vmaddr'] + seg['filesize'] - 7, 8):
            value = image.pointer(site)
            if site not in slid and any(base <= value < base + size for base, size, *_ in donor.maps):
                unbound.append((hex(site), hex(value)))
    assert not unbound, unbound
    # The optimized branch island and the restored indirect stub must name
    # the same donor export. The corresponding ordinal is checked on the SE.
    branches = CacheBranches(donor)
    calls = 0
    for site, word, target in _branch_sites(image, donor.read):
        fixed, = struct.unpack('<I', image.read(site, 4))
        assert fixed >> 26 == word >> 26
        assert stubs[branch_target(site, fixed)] == exports[branches.destination(target, exports)][:2]
        calls += 1
    offset, _ = signature_location(image.data)
    cd = image.data[offset + 20:]
    hashes, _, _, pages, limit = struct.unpack_from('>5I', cd, 16)
    assert limit == offset and pages == (limit + 4095) // 4096 and cd[36:40] == bytes((32, 2, 0, 12))
    assert cd[hashes:] == b''.join(hashlib.sha256(image.data[p:min(p + 4096, limit)]).digest()
                                  for p in range(0, limit, 4096))
    return dict(cache_calls=calls, stubs=len(stubs), unbound_pointers=len(unbound), signature_pages=pages)


def extract_plugin(path, install_name, donor, lookup, output):
    image = StandaloneImage(path)
    libraries = [entry['path'] for entry in image.libraries]
    imports = {(name, libraries[(sym['descriptor'] >> 8) - 1]) for name, sym in image.symbols().items()
               if sym['type'] == 1 and 0 < sym['descriptor'] >> 8 <= len(libraries)}
    classic = any(kind == 0x80000022 for kind, _, _ in image.commands)
    if classic:
        imports.update(imported_bindings(path))
    missing = [name for name, lib in imports if not resolve_export(lookup, lib, name)]
    assert not missing and all(lookup(lib) for lib in libraries), missing
    record = dict(libraries=len(libraries), imports=len(imports), exports=len(image.exports()))
    data = bytearray(image.data)
    _selectors(image, data)
    fixups = {}
    if not classic:
        source = export_lookup(donor)
        assert export_data(data) == source(install_name).trie
        binds, rebases, exports = _split_fixups(image, data, donor, source)
        fixups = dict(extra_bindings=binds, extra_rebases=rebases)
    if install_name == CONNECTION:
        branches = CacheBranches(donor)
        sites = list(_branches(image, donor.read))
        for target in set(sites):
            branches.resolve(target)
        record.update(cache_calls=len(sites), branch_targets=len(branches.resolved))
        _block_layout(image, data, donor)
    # Place the image's own non-addressed LINKEDIT on the next 16 KB page.
    link = next(s for s in image.segments if s['name'] == '__LINKEDIT')
    end = max(s['vmaddr'] + s['vmsize'] for s in image.segments if s is not link)
    link['vmaddr'] = image.base + align(end - image.base)
    packed, layout = standalone(image, data, **fixups)
    result = output / path.name
    result.write_bytes(packed)
    sign_image(result, 'com.apple.' + path.name)
    final = StandaloneImage(result)
    unresolved = list(_branches(final, final.read))
    assert not unresolved and final.exports() == image.exports()
    if classic:
        assert set(imported_bindings(result)) == set(imported_bindings(path))
    else:
        assert set(imported_bindings(result)) == imports
        record.update(_audit_split(final, donor, binds, rebases, exports))
    return dict(record, unresolved_branches=len(unresolved), bindings=layout['eager_bindings'],
                rebases=layout['rebases'], bytes=len(final.data), sha256=hashlib.sha256(final.data).hexdigest())


def pipeline_evidence(donor, build):
    if build == '21H16':
        from project.gpu.iogpu import pipeline_reference
        return pipeline_reference(donor)
    layouts = [rule for rule in json.loads(PIPELINE_PROFILE.read_text())['layouts']
               if rule['target_build'] == build]
    if layouts:
        return native_pipeline_reference(donor, layouts)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--ios', required=True)
    parser.add_argument('--board', required=True)
    args = parser.parse_args()
    release = ios_profile(args.ios)
    profile = board_profile(args.board, args.ios)
    reference = resolve_source(release, 'gpu_reference', profile=profile)
    system = resolve_source(release, 'system', profile=profile)
    ref_profile = dict(profile, roles=dict(profile['roles'], system=reference['key']))
    root = target_root(release, profile=ref_profile)
    if release['major'] == 15:
        _extract(root, reference, [CACHE.with_name(CACHE.name + '.symbols')])
    cache_path = root / CACHE
    donor = Cache(cache_path, rebase=False)
    target = Cache(target_root(release, profile=profile) / CACHE, rebase=False)
    lookup = export_lookup(target)
    output = resource_dir(release, reference, system)
    output.mkdir(parents=True, exist_ok=True)
    files = {}
    with TemporaryDirectory() as temporary:
        for name in (CONNECTION, *MEDIA):
            if name not in donor.images or name in target.images:
                continue
            path = Path(temporary) / Path(name).name
            subprocess.run([EXTRACTOR_PYTHON.with_name('dyldex'), '-v', '0', '-e', name,
                            '-o', path, cache_path], check=True)
            files[name] = extract_plugin(path, name, donor, lookup, output)
    source = dict(build=release['build'], reference=reference['board'], system=system['board'],
                  reference_uuid=donor.data[88:104].hex(), system_uuid=target.data[88:104].hex(), images=files)
    if CONNECTION in files:
        launchd = Path(release['launchd_cache'].lstrip('/'))
        _extract(root, reference, [launchd])
        tree = plistlib.loads((root / launchd).read_bytes())['SystemLibraryTreeState']
        source['SystemLibraryTreeState'] = {CONNECTION: tree[CONNECTION]}
    pipeline = pipeline_evidence(donor, release['build'])
    if pipeline:
        source['pipeline_reference'] = pipeline
    (output / 'Source.json').write_text(json.dumps(source, indent=2) + '\n')


if __name__ == '__main__':
    main()
