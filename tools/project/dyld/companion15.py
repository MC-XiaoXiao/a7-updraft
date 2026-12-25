"""Offline split-cache reconstruction through n56-patcher's iOS 15 companion.

Reconstruction and the signing layout contract are from
CelestialSayuki/n56-patcher (GPL-3.0), fixed at REFERENCE_COMMIT. The original
sources and LICENSE are archived into each work directory without edits.
Host signing and slot-proven original import restoration are adapted; no
Context or installer is invoked.
"""
import hashlib
import json
import os
from pathlib import Path
import struct
import subprocess
import sys
import tarfile
import tempfile

from project import ROOT
from project.dyld.toolchain import extractor_python, prepare_tools
from project.build.binary_patch import verify
from project.build.signing import code_directory_hashes

REFERENCE = json.loads((ROOT / 'tools/source-origins.json').read_text())['dyld_sources']['n56-patcher']
REFERENCE_URL = REFERENCE['repository']
REFERENCE_COMMIT = REFERENCE['commit']
REFERENCE_ID = '/'.join(REFERENCE_URL.removesuffix('.git').split('/')[-2:]) + '@' + REFERENCE_COMMIT
TOOLCHAIN_PATH = 'patches/shared/impl/rootfs/companion/lib'


def write_json(path, value):
    path.write_text(json.dumps(value, indent=2, default=str) + '\n')


def reconstruct(target, donor, images, output, reference, signer):
    output = output.resolve()
    output.mkdir(parents=True, exist_ok=True)
    work = Path(tempfile.mkdtemp(prefix='companion15-', dir=output))
    _, extractor = prepare_tools(reference.resolve(), work,
                                 reference_commit=REFERENCE_COMMIT, toolchain_path=TOOLCHAIN_PATH)
    archive = work / 'reference.tar'
    subprocess.run(['git', '-C', str(reference), 'archive', '-o', str(archive), REFERENCE_COMMIT,
                    'LICENSE', 'core', 'patches/ios15/impl/rootfs/companion',
                    'patches/shared/impl/rootfs/companion'], check=True)
    snapshot = work / 'reference'
    snapshot.mkdir()
    with tarfile.open(archive) as source:
        source.extractall(snapshot, filter='data')
    request = work / 'request.json'
    write_json(request, dict(target=str(target.resolve()), donor=str(donor.resolve()), images=images,
                             output=str(output), reference=str(reference.resolve()), signer=str(signer.resolve()),
                             work=str(work), snapshot=str(snapshot), extractor=str(extractor)))
    log = work / 'worker.log'
    with log.open('w') as stream:
        result = subprocess.run([extractor_python(), '-m', 'project.dyld.companion15', '--worker', str(request)],
                                stdout=stream, stderr=subprocess.STDOUT)
    if result.returncode:
        raise ValueError(f'iOS 15 reconstruction failed; see {log}')
    return json.loads((output / 'reconstruction.json').read_text())


def string_table_last(data):
    """Keep ldid's string-table cutoff after every real unsigned LINKEDIT payload."""
    from runtime_libraries import commands, segments
    symtab = next(pos for kind, pos, _ in commands(data) if kind == 2)
    offset, size = struct.unpack_from('<II', data, symtab + 16)
    if offset + size == len(data):
        return data, None
    original_size = len(data)
    strings = bytes(data[offset:offset + size])
    data = bytearray(data)
    data.extend(strings)
    struct.pack_into('<I', data, symtab + 16, original_size)
    link = next(segment for segment in segments(data) if segment['name'] == '__LINKEDIT')
    length = len(data) - link['file']
    struct.pack_into('<Q', data, link['command'] + 48, length)
    struct.pack_into('<Q', data, link['command'] + 32, (length + 16383) & -16384)
    return bytes(data), dict(original_file_bytes=original_size, original_string_offset=offset,
                             new_string_offset=original_size, string_bytes=size,
                             string_sha256=hashlib.sha256(strings).hexdigest())


def linux_sign(path, signer, derive, signing):
    # Adapted from the original derive.sign: retain its old-signature/new-stream
    # constraint and the complete check_layout contract around Linux ldid.
    from runtime_libraries import commands
    data = Path(path).read_bytes()
    sig = next((p for k, p, _ in commands(data) if k == 0x1d), None)
    if sig is not None:
        sigoff, _ = struct.unpack_from('<II', data, sig + 8)
        dyld = next(p for k, p, _ in commands(data) if k == 0x80000022)
        if any(off + size > sigoff for off, size in
               (struct.unpack_from('<II', data, dyld + field) for field in range(8, 48, 8)) if size):
            raise ValueError('helper left an old embedded signature before new dyld payload; return unsigned bytes')
    layout_adjustment = None
    if sig is None:
        data, layout_adjustment = string_table_last(data)
        Path(path).write_bytes(data)
    subprocess.run([str(signer), '-S', '-Hsha256', str(path)], capture_output=True, check=True)
    derive.check_layout(path)
    verify(path)
    data = Path(path).read_bytes()
    entries = code_directory_hashes(data)
    sha256_hashes = [entry[:20].hex() for entry in entries if entry[20] == 2]
    if not sha256_hashes:
        raise ValueError('no SHA256 cdhash on derived dylib')
    offset = next(struct.unpack_from('<I', data, pos + 8)[0] for kind, pos, _ in commands(data) if kind == 0x1d)
    directories = []
    for n in range(struct.unpack_from('>I', data, offset + 8)[0]):
        slot, relative = struct.unpack_from('>II', data, offset + 12 + n * 8)
        blob = data[offset + relative:]
        if struct.unpack_from('>I', blob)[0] == 0xfade0c02:
            directories.append(dict(slot=slot, code_pages=struct.unpack_from('>I', blob, 28)[0],
                                    code_limit=struct.unpack_from('>I', blob, 32)[0], hash_type=blob[37]))
    signing.append(dict(path=str(path), sha256=hashlib.sha256(data).hexdigest(),
                        cdhashes=sha256_hashes, code_directories=directories,
                        layout_checked=True, unsigned_string_table_move=layout_adjustment, command=[str(signer), '-S', '-Hsha256', str(path)]))
    return sha256_hashes[0]


def binding_audit(path, library, source, target, candidates):
    from runtime_libraries import bindings, commands
    from DyldExtractor.dyld.dyld_trie import ReadExports
    from patches.ios15.impl.rootfs.companion.macho import loads
    data = path.read_bytes()
    dependencies = loads(path)[0]
    dyld = next(pos for kind, pos, _ in commands(data) if kind == 0x80000022)
    tables = {}

    def exports(cache, name):
        key = (id(cache), name)
        if key not in tables:
            image = cache.images[name]
            off, size = image.export_range
            link = next(s for s in image.layout if s['name'] == '__LINKEDIT')
            raw = cache.read(link['vm'] + off - link['file'], size) if size else b''
            tables[key] = {bytes(e.name).rstrip(b'\0'): e for e in ReadExports(raw, 0, size)} if size else {}
        return tables[key]

    def resolve(name, symbol, seen=None):
        seen = set() if seen is None else seen
        if (name, symbol) in seen:
            return None
        seen = seen | {(name, symbol)}
        cache = target if name in target.images else source if name in candidates else None
        if cache is None:
            return None
        image = cache.images[name]
        export = exports(cache, name).get(symbol)
        step = dict(library=name, symbol=symbol.decode(), catalog='target' if cache is target else 'donor-candidate')
        if export and not export.flags & 8:
            return [step]
        if export:
            imported = bytes(export.importName).rstrip(b'\0') or symbol
            tail = resolve(image.dependencies[export.other - 1], imported, seen)
            if tail:
                return [dict(step, reexport_ordinal=export.other, reexport_symbol=imported.decode())] + tail
        for ordinal, dep in enumerate(image.loads, 1):
            if dep['kind'] == 0x8000001f:
                tail = resolve(dep['path'], symbol, seen)
                if tail:
                    return [dict(step, reexport_dylib_ordinal=ordinal)] + tail
        return None

    rows = []
    for label, field in (('bind', 16), ('weak-bind', 24), ('lazy-bind', 32)):
        off, size = struct.unpack_from('<II', data, dyld + field)
        for record in bindings(data, off, size):
            ordinal = record['ordinal']
            symbol = record['symbol']
            weak = bool(record['flags'] & 1)
            row = {**record, 'symbol': symbol.decode(), 'stream': label, 'weak_reference': weak}
            if label == 'weak-bind':
                row['status'] = 'process-coalescing-scope'
            elif 1 <= ordinal <= len(dependencies) or ordinal == 0:
                dependency = dependencies[ordinal - 1]['path'] if ordinal else library
                row['library'] = dependency
                row['resolution'] = resolve(dependency, symbol)
                row['status'] = 'resolved' if row['resolution'] else 'weak-unresolved' if weak else 'strong-unresolved'
            else:
                row['status'] = 'special-ordinal-unresolved'
                if ordinal == -2:
                    row['declared_dependency_export_candidates'] = []
                    for dependency_ordinal, dependency in enumerate(dependencies, 1):
                        trace = resolve(dependency['path'], symbol)
                        if trace:
                            row['declared_dependency_export_candidates'].append(dict(
                                dependency_ordinal=dependency_ordinal, dependency=dependency['path'], resolution=trace))
            rows.append(row)
    original_names = set(exports(source, library))
    export_off, export_size = struct.unpack_from('<II', data, dyld + 40)
    final_names = {bytes(e.name).rstrip(b'\0') for e in ReadExports(data, export_off, export_size)} if export_size else set()
    return dict(records=rows, count=len(rows), strong_unresolved=[r for r in rows if r['status'] == 'strong-unresolved'],
                weak_unresolved=[r for r in rows if r['status'] == 'weak-unresolved'],
                non_twolevel_pending=[r for r in rows if r['status'] in ('process-coalescing-scope', 'special-ordinal-unresolved')],
                original_export_count=len(original_names), final_export_count=len(final_names),
                missing_original_exports=sorted(n.decode() for n in original_names - final_names),
                added_export_names=sorted(n.decode() for n in final_names - original_names),
                scope='Final bind streams, dependency ordinals and reexports versus target/donor candidate original export names; no ABI/runtime claim')


def cache_patch_sites(source):
    """Read iOS15 patchInfo v2's original client-slot/export-name associations.

    Format reference: Apple dyld-955, cache-builder/CachePatching.h and
    common/DyldSharedCache.cpp. The table does not encode dependency ordinals.
    """
    main = source.cache._files[source.cache.path]
    address, = main.unpack('<Q', 0x98)
    if not address or struct.unpack('<II', source.read(address, 8)) != (2, 0):
        return {}
    table, count, exports, export_count, clients, client_count, client_exports, client_export_count, locations, location_count, names, name_size = struct.unpack(
        '<12Q', source.read(address + 8, 96))
    images = list(source.images.values())
    tables = list(struct.iter_unpack('<4I', source.read(table, count * 16)))
    exports = list(struct.iter_unpack('<2I', source.read(exports, export_count * 8)))
    clients = list(struct.iter_unpack('<3I', source.read(clients, client_count * 12)))
    client_exports = list(struct.iter_unpack('<3I', source.read(client_exports, client_export_count * 12)))
    locations = list(struct.iter_unpack('<2I', source.read(locations, location_count * 8)))
    names = source.read(names, name_size)
    sites = {}
    for owner_index, (first, count, _, _) in enumerate(tables):
        owner = images[owner_index]
        for client_index in range(first, first + count):
            client, first_export, count_exports = clients[client_index]
            client = images[client]
            for export_index in range(first_export, first_export + count_exports):
                image_export, first_location, count_locations = client_exports[export_index]
                implementation, name = exports[image_export]
                symbol = names[name:names.index(0, name)]
                for location_index in range(first_location, first_location + count_locations):
                    offset, metadata = locations[location_index]
                    sites.setdefault((client.path, client.address + offset), []).append(dict(
                        symbol=symbol, provider=owner.path, implementation=owner.address + implementation,
                        addend=(metadata >> 7) & 31, metadata=metadata, location_index=location_index))
    return sites


def original_slid_pointer(source, address):
    """Decode a pointer only at a real member of its owning file's v2 slide chain."""
    location = source.cache.locate(address)
    file = source.cache._files[location.path]
    table, count = file.unpack('<II', 0x138)
    for index in range(count):
        vm, size, offset, info, length, _, _, _ = file.unpack('<6Q2I', table + index * 56)
        if not (vm <= address < vm + size and length):
            continue
        version, page_size, starts, _, extras, _, mask, add = file.unpack('<6I2Q', info)
        if version != 2:
            return None
        page, slot = divmod(address - vm, page_size)
        start, = file.unpack('<H', info + starts + page * 2)
        chains = []
        if start != 0x4000:
            if start & 0x8000:
                extra_index = start & 0x3fff
                while True:
                    extra, = file.unpack('<H', info + extras + extra_index * 2)
                    chains.append((extra & 0x3fff) * 4)
                    extra_index += 1
                    if extra & 0x8000:
                        break
            else:
                chains.append(start * 4)
        shift = (mask & -mask).bit_length() - 3
        for position in chains:
            while True:
                word, = file.unpack('<Q', offset + page * page_size + position)
                if position == slot:
                    value = word & ~mask
                    return value + add if value else 0
                delta = (word & mask) >> shift
                if not delta:
                    break
                position += delta
    return None


def restore_original_bind_ordinals(prepared, destination, source, target, library, patch_sites):
    """Restore only slot-proven original strong imports after runtime.rebuild.

    A same-named nlist or a unique currently available reexport alone is not
    slot evidence. Preserve flat records without the original patch-table link.
    """
    from runtime_libraries import bindings, commands, encode_bindings, segments
    from DyldExtractor.dyld.dyld_trie import ReadExports
    image = source.images[library]
    link = next(s for s in image.layout if s['name'] == '__LINKEDIT')

    def read_link(offset, size):
        return source.read(link['vm'] + offset - link['file'], size)

    sym = next(p for k, p, _ in commands(image.header) if k == 2)
    symoff, _, stroff, strsize = struct.unpack_from('<4I', image.header, sym + 8)
    dysym = next(p for k, p, _ in commands(image.header) if k == 11)
    first, count = struct.unpack_from('<II', image.header, dysym + 24)
    strings = read_link(stroff, strsize)
    imports = {}
    for string, kind, _, desc, _ in struct.iter_unpack('<IBBHQ', read_link(symoff + first * 16, count * 16)):
        name = strings[string:strings.index(0, string)]
        imports.setdefault(name, []).append((kind, desc))

    def exported(cache, name, symbol, seen=()):
        if name in seen or name not in cache.images:
            return None
        owner = cache.images[name]
        offset, size = owner.export_range
        le = next(s for s in owner.layout if s['name'] == '__LINKEDIT')
        raw = cache.read(le['vm'] + offset - le['file'], size) if size else b''
        export = next((e for e in ReadExports(raw, 0, size)
                       if bytes(e.name).rstrip(b'\0') == symbol), None) if size else None
        if export:
            if export.flags & 8:
                return exported(cache, owner.dependencies[export.other - 1],
                                bytes(export.importName).rstrip(b'\0') or symbol, (*seen, name))
            if not export.flags & 3:
                return owner.address + export.address
            return None
        for dependency in owner.loads:
            if dependency['kind'] == 0x8000001f:
                value = exported(cache, dependency['path'], symbol, (*seen, name))
                if value is not None:
                    return value
        return None

    before = prepared.read_bytes()
    layout = segments(before)
    base = layout[0]['vm']
    data = bytearray(destination.read_bytes())
    dyld = next(p for k, p, _ in commands(data) if k == 0x80000022)
    records = bindings(data, *struct.unpack_from('<II', data, dyld + 16))
    restored = []
    for record in records:
        if record['ordinal'] != -2 or record['type'] != 1 or record['flags']:
            continue
        segment = layout[record['segment']]
        offset = record['offset'] - (segment['vm'] - base) % 16384
        slot = segment['vm'] + offset
        patches = patch_sites.get((library, slot), [])
        if len(patches) != 1:
            continue
        patch = patches[0]
        symbol = patch['symbol']
        original_imports = imports.get(symbol, [])
        if len(original_imports) != 1:
            continue
        kind, desc = original_imports[0]
        ordinal = desc >> 8
        if kind != 1 or desc & 0x40 or not 1 <= ordinal <= len(image.loads) or image.loads[ordinal - 1]['weak']:
            continue
        if patch['metadata'] & 0x107f:
            continue  # authenticated/high-byte pointers are not ordinary arm64 binds
        value, = struct.unpack_from('<Q', before, segment['file'] + offset)
        implementation = patch['implementation']
        if value != implementation + patch['addend'] or original_slid_pointer(source, slot) != value:
            continue
        dependency = image.dependencies[ordinal - 1]
        if exported(source, dependency, symbol) != implementation:
            continue
        target_value = exported(target, dependency, symbol)
        provider = target.images.get(patch['provider'])
        if provider is None or target_value != provider.exports.get(symbol):
            continue
        anchor = provider.exports.get(record['symbol'])
        if anchor is None or anchor + record['addend'] != target_value + patch['addend']:
            continue
        restored.append(dict(segment=record['segment'], offset=record['offset'], original_slot=hex(slot),
                             patch_location_index=patch['location_index'], dependency=dependency,
                             before={**record, 'symbol': record['symbol'].decode()},
                             ordinal=ordinal, symbol=symbol.decode(), addend=patch['addend']))
        record.update(ordinal=ordinal, symbol=symbol, addend=patch['addend'])
    if restored:
        payload = encode_bindings(records)
        data.extend(bytes((-len(data)) % 8))
        struct.pack_into('<II', data, dyld + 16, len(data), len(payload))
        data.extend(payload)
        link = next(s for s in segments(data) if s['name'] == '__LINKEDIT')
        size = len(data) - link['file']
        struct.pack_into('<Q', data, link['command'] + 48, size)
        struct.pack_into('<Q', data, link['command'] + 32, (size + 16383) & -16384)
        destination.write_bytes(data)
    return dict(restored=restored, remaining_flat=sum(r['ordinal'] == -2 for r in records),
                rule='Original patch slot/name/address + unique original strong import ordinal + equal target pointer; no ordinal chosen from provider uniqueness')


def worker(request):
    config = json.loads(request.read_text())
    work, snapshot, extractor, reference, output = (Path(config[k]) for k in ('work', 'snapshot', 'extractor', 'reference', 'output'))
    sys.path.insert(0, str(snapshot))
    from patches.shared.impl.rootfs.companion import toolchain
    # CacheIndex and selector helpers call setup() again. Keep every call on the
    # archived iOS15/common modules and prepared extractor in this fresh process.
    def setup():
        paths = [str(extractor / 'src'), str(snapshot / TOOLCHAIN_PATH), str(reference / 'tools/bin/pydeps')]
        sys.path[:] = paths + [p for p in sys.path if p not in paths]
    toolchain.setup = setup
    toolchain.TOOLCHAIN = snapshot / TOOLCHAIN_PATH
    setup()
    from patches.ios15.impl.rootfs.companion import derive, method_selrefs
    from patches.ios15.impl.rootfs.companion.cache import CacheIndex
    import runtime_libraries
    from project.dyld import selector_patch

    signing = []
    health_edits = {}
    derive.sign = lambda path: linux_sign(path, Path(config['signer']), derive, signing)
    results = {}
    with CacheIndex(Path(config['donor'])) as source, CacheIndex(Path(config['target'])) as target:
        identities = dict(donor=source.cache.inventory(), target=target.cache.inventory())
        patch_sites = cache_patch_sites(source)
        original_rebuild = runtime_libraries.rebuild
        original_repoint = method_selrefs.repoint
        recipe = selector_patch.RECIPE
        health_cache_pair = all(identities[role]['files'][0]['uuid'] == recipe[role + '_cache_uuid']
                                for role in ('donor', 'target'))

        def repoint(data):
            data, record = original_repoint(data)
            # At this point the page/selector rewrites are final. The pinned
            # helper still runs both ObjC verifiers and its final signature.
            if health_cache_pair and library == selector_patch.LIBRARY:
                data, edit = selector_patch.repair(data, library, recipe['build'])
                if edit is not None:
                    health_edits[library] = edit
            return data, record

        def rebuild(prepared, destination, source_cache, target_cache, library):
            entry = original_rebuild(prepared, destination, source_cache, target_cache, library)
            entry['original_bind_ordinals'] = restore_original_bind_ordinals(
                prepared, destination, source_cache, target_cache, library, patch_sites)
            entry['size'] = destination.stat().st_size
            return entry

        runtime_libraries.rebuild = rebuild
        method_selrefs.repoint = repoint
        resolver = derive.Resolver(source)
        for library in config['images']:
            extracted = work / 'extracted' / library.lstrip('/')
            extracted.parent.mkdir(parents=True, exist_ok=True)
            env = dict(os.environ, PYTHONPATH=os.pathsep.join((str(extractor / 'src'), str(reference / 'tools/bin/pydeps'), os.environ.get('PYTHONPATH', ''))))
            extraction = subprocess.run([sys.executable, '-B', str(extractor / 'bin/dyldex'), '-e', library,
                                         '-o', str(extracted), config['donor']], env=env, capture_output=True)
            log = extracted.with_name(extracted.name + '.extract.log')
            log.write_bytes(extraction.stdout + extraction.stderr)
            extraction.check_returncode()
            entry = derive.build_one(library, extracted, output / 'root', work, source, target, resolver)
            if library in health_edits:
                entry['health_selector_repair'] = health_edits[library]
            destination = output / 'root' / library.lstrip('/')
            entry['symbol_audit'] = binding_audit(destination, library, source, target, set(config['images']))
            audit = entry['symbol_audit']
            entry['offline_closed'] = not (entry['branches_skipped'] or entry['foreign_pages_skipped']
                or audit['strong_unresolved'] or audit['weak_unresolved'] or audit['non_twolevel_pending']
                or audit['missing_original_exports'] or audit['added_export_names'])
            entry['validation_domains'] = dict(
                structure='passed-upstream-layout-and-binding-bounds', signature='SHA256-CodeDirectory-generated',
                original_export_names='preserved' if not (audit['missing_original_exports'] or audit['added_export_names']) else 'differ',
                code_references='no-skipped-sites' if not (entry['branches_skipped'] or entry['foreign_pages_skipped']) else 'review-required',
                two_level_symbols=dict(resolved=sum(r['status'] == 'resolved' for r in audit['records']),
                                       strong_unresolved=len(audit['strong_unresolved']), weak_unresolved=len(audit['weak_unresolved'])),
                runtime_lookup_scope=dict(pending=len(audit['non_twolevel_pending']), verified=False),
                ABI_verified=False, runtime_verified=False)
            entry['status'] = 'offline-metadata-closed' if entry['offline_closed'] else 'review-required'
            results[library] = entry
        import runtime_libraries
        import DyldExtractor
        report = dict(reference=REFERENCE_ID, derive_version=derive.VERSION, reference_license=str(snapshot / 'LICENSE'),
                      work=str(work), caches=identities, inputs=config['images'], images=results, signing=signing,
                      signer=dict(path=config['signer'], sha256=hashlib.sha256(Path(config['signer']).read_bytes()).hexdigest()),
                      modules=dict(derive=derive.__file__, runtime_libraries=runtime_libraries.__file__, extractor=DyldExtractor.__file__),
                      donor_is_target=Path(config['donor']).resolve() == Path(config['target']).resolve(),
                      offline_closed=all(e['offline_closed'] for e in results.values()),
                      scope='Explicit images reconstructed from complete cache inputs in an isolated worker; no cache replacement or installation',
                      hardware_verified=False, runtime_verified=False, cache_replacement_performed=False, installation_performed=False)
    write_json(output / 'reconstruction.json', report)


if __name__ == '__main__':
    worker(Path(sys.argv[2]))
