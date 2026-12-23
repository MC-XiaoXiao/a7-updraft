"""Move donor cache images through verified reconstruction into a target cache.

Reconstruction uses the pinned n61 (13) or n56 (14) toolchain through
project.dyld.toolchain; upstream code runs in a separate interpreter so its
imports stay local. Weak-coalescing streams and genuine flat-namespace imports
remain unsupported.
"""

from dataclasses import dataclass
import hashlib
import json
import mmap
import os
from pathlib import Path
import shutil
import struct
import subprocess
import sys
import tempfile
import uuid

from project.dyld.cache import read_cache
from project.dyld.pack import pack
from project.dyld.toolchain import (
    EXTRACTOR_COMMIT,
    REFERENCE_ID,
    extractor_python,
    identity,
    overlay_requested_images,
    prepare_runtime_toolchain,
    prepare_tools,
    sha256,
)


WEAK_DYLIB = 0x80000018


@dataclass
class Catalog:
    uuid: str
    aliases: dict[str, str]
    images: dict[str, dict]


def catalog(path):
    cache = read_cache(path)
    images = {}
    with path.open('rb') as stream, mmap.mmap(stream.fileno(), 0, access=mmap.ACCESS_READ) as data:
        at, count, table, number = struct.unpack_from('<4I', data, 16)
        mappings = [struct.unpack_from('<3Q', data, at + 32 * i) for i in range(count)]
        for index in range(number):
            address, = struct.unpack_from('<Q', data, table + 32 * index)
            offset = next(file + address - vm for vm, size, file in mappings if vm <= address < vm + size)
            image = identity(data, offset)
            images[image['install_name']] = dict(**image, donor_header=address, donor_header_file=offset)
    return Catalog(str(uuid.UUID(bytes=cache.uuid)), cache.images, images)


def selection(target, source, names):
    """Resolve original load commands, keeping cache aliases canonical."""
    selected, reused, weak_missing, seen, aliases = [], set(), [], set(), {}

    def visit(path, parent=None, weak=False):
        canonical = source.aliases.get(path)
        existing = target.aliases.get(path) or target.aliases.get(canonical)
        if existing:
            reused.add(existing)
            if path not in target.aliases:
                aliases[path] = existing
            return
        if canonical is None:
            if weak:
                weak_missing.append(dict(image=parent, path=path))
                return
            origin = f'{parent} -> ' if parent else ''
            raise ValueError(f'{origin}{path}: image absent from donor and target caches')
        if canonical in seen:
            return
        seen.add(canonical)
        selected.append(canonical)
        for dependency in source.images[canonical]['dependencies']:
            visit(dependency['path'], canonical, dependency['kind'] == WEAK_DYLIB)

    for path in names:
        if path not in source.aliases:
            matches = {name for name in source.images if Path(name).name == path}
            if len(matches) != 1:
                raise ValueError(f'{path}: expected one donor install path or unique library name, found {len(matches)}')
            path = matches.pop()
        visit(path)
    return selected, sorted(reused), weak_missing, aliases


def _manifest(prepared):
    path = prepared if prepared.is_file() else prepared.with_suffix('.json')
    return path, json.loads(path.read_text())


def prepared_inputs(manifest_path, manifest, paths, source):
    """Select by LC_ID_DYLIB and verify the donor Mach-O identity."""
    origin = manifest['donor_cache']
    if origin['uuid'] != source.uuid:
        raise ValueError('prepared inputs do not match the donor cache')
    candidates, records = {}, {}
    for entry in manifest['images'].values():
        path = entry['install_name']
        if path not in paths:
            continue
        file = Path(entry['output'])
        if not file.is_absolute():
            file = manifest_path.parent / file
        data = file.read_bytes()
        actual = identity(data)
        expected = source.images[path]
        if (actual != {key: expected[key] for key in actual}
                or any(actual[key] != entry[key] for key in actual)):
            raise ValueError(f'{path}: prepared image differs from its donor provenance')
        if path in candidates:
            raise ValueError(f'{path}: more than one prepared image has this install name')
        candidates[path] = file
        records[path] = {**entry, 'sha256': hashlib.sha256(data).hexdigest()}
    missing = [path for path in paths if path not in candidates]
    if missing:
        raise ValueError(f'{missing[0]}: dependency has no verified prepared image')
    return [candidates[path] for path in paths], records


def rebuild_inputs(base, donor, paths, destination, reference):
    """Run the same extraction/rebuild/compact repairs used by staged Health."""
    destination.mkdir(parents=True, exist_ok=True)
    # Select the adapter exposed by the supplied toolchain. Cache slide-info
    # layout does not select an OS release or a reconstruction implementation.
    if (reference / 'patches/ios14/impl/rootfs/companion/derive.py').is_file():
        from project.dyld.companion import rebuild
        return rebuild(base, donor, paths, destination, reference)
    with tempfile.TemporaryDirectory(prefix='dyld-port-rebuild-') as directory:
        work = Path(directory)
        toolchain, extractor = prepare_tools(reference, work)
        # The upstream Health pipeline expects every image to have an ObjC
        # string pool. Pure C libraries can be rebuilt without that segment.
        prepare_runtime_toolchain(toolchain, work)
        request = work / 'request.json'
        result = work / 'result.json'
        request.write_text(json.dumps(dict(base=str(base.resolve()), donor=str(donor.resolve()), paths=paths,
                                          destination=str(destination.resolve()), toolchain=str(toolchain.resolve()),
                                          extractor=str(extractor), work=str(work), result=str(result))))
        project_tools = Path(__file__).resolve().parents[2]
        environment = dict(os.environ, PYTHONPATH=os.pathsep.join(
            [str(project_tools), os.environ.get('PYTHONPATH', '')]))
        subprocess.run([extractor_python(), '-c',
                        'import sys; from project.dyld.port import _rebuild_worker; _rebuild_worker(sys.argv[1])',
                        request], env=environment, check=True)
        return json.loads(result.read_text())


def _rebuild_worker(request):
    """Isolated n61 imports; only reconstructed images leave the work directory."""
    from project.dyld.edit_image import edit_view, has_extracted_objc
    from project.dyld.bind_recovery import recover_twolevel_ordinals
    from project.dyld.toolchain import Donor
    from project.dyld.objc import restore_protocol_registration
    from project.dyld.selectors import restore_selector_aliases
    from project.dyld.toolchain import restore_branches

    request = json.loads(Path(request).read_text())
    extractor, work = Path(request['extractor']), Path(request['work'])
    sys.path[:0] = [str(extractor / 'src'), str(work), request['toolchain']]
    import branch_stubs
    from compact_libraries import compact
    from runtime_libraries import CacheIndex, rebuild, segments, bindings, encode_bindings
    from selector_loads import restore

    source_path, target_path = Path(request['donor']), Path(request['base'])
    source_cache, target_cache = CacheIndex(source_path), CacheIndex(target_path)
    donor = Donor(source_path)
    results = {}
    try:
        for cache, path in ((source_cache, source_path), (target_cache, target_path)):
            for alias, canonical in read_cache(path).images.items():
                cache.images.setdefault(alias, cache.images[canonical])
        resolver = branch_stubs.Resolver(source_cache)
        for index, path in enumerate(request['paths']):
            stage = work / f'image-{index}'
            stage.mkdir()
            extracted, rebuilt, compacted = (stage / name for name in ('extracted', 'rebuilt', 'compacted'))
            original = source_cache.images[path]
            if has_extracted_objc(source_cache.data, original.offset):
                extracted.write_bytes(edit_view(source_cache.data, path).data)
            else:
                subprocess.run([extractor_python(), extractor / 'bin/dyldex', '-e', path, '-o', extracted, source_path],
                               env=dict(os.environ, PYTHONPATH=str(extractor / 'src')),
                               check=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
            details = rebuild(extracted, rebuilt, source_cache, target_cache, path)
            if details['unresolved']:
                raise ValueError(f'{path}: unresolved reconstructed bindings: {details["unresolved"]}')
            rebuilt_data = bytearray(rebuilt.read_bytes())
            ordinals = recover_twolevel_ordinals(rebuilt_data, source_cache, path)
            if ordinals:
                from project.dyld.image import commands
                info = next(at for at, kind, _ in commands(rebuilt_data) if kind in (0x22, 0x80000022))
                for stream, field in (('bind', 16), ('lazy', 32)):
                    corrections = {(entry['segment'], entry['offset'], entry['symbol'], entry['addend']): entry['ordinal']
                                   for entry in ordinals if entry['stream'] == stream}
                    if not corrections:
                        continue
                    start, size = struct.unpack_from('<II', rebuilt_data, info + field)
                    records = bindings(rebuilt_data, start, size)
                    for entry in records:
                        key = entry['segment'], entry['offset'], entry['symbol'].decode(), entry['addend']
                        if key in corrections:
                            entry['ordinal'] = corrections[key]
                    rebuilt_data.extend(bytes(-len(rebuilt_data) % 8))
                    encoded = encode_bindings(records)
                    struct.pack_into('<II', rebuilt_data, info + field, len(rebuilt_data), len(encoded))
                    rebuilt_data.extend(encoded)
                link = next(segment for segment in segments(rebuilt_data) if segment['name'] == '__LINKEDIT')
                size = len(rebuilt_data) - link['file']
                struct.pack_into('<Q', rebuilt_data, link['command'] + 32, (size + 0x3fff) & -0x4000)
                struct.pack_into('<Q', rebuilt_data, link['command'] + 48, size)
                rebuilt.write_bytes(rebuilt_data)
            compact_details = compact(rebuilt, compacted)
            data, selectors, unresolved = restore(compacted.read_bytes(), source_cache, path)
            layout = segments(data)
            extra_count = 0
            if unresolved:
                data, alias_edits, unresolved = restore_selector_aliases(data, source_path, path, unresolved)
                extra_count = len(alias_edits)
                if unresolved:
                    raise ValueError(f'{path}: unresolved selector sites: {unresolved}')
            branches = restore_branches(data, original.address, resolver, branch_stubs)
            original_identity = identity(source_cache.data, original.offset)
            if (layout[-1]['name'] != '__LINKEDIT' or any(s['file'] + s['filesize'] > len(data) for s in layout)
                    or identity(data) != original_identity):
                raise ValueError(f'{path}: reconstructed layout or image identity differs from donor')
            selector_edits = []
            data, protocols = restore_protocol_registration(data)
            output = Path(request['destination']) / path.lstrip('/')
            output.parent.mkdir(parents=True, exist_ok=True)
            output.write_bytes(data)
            results[path] = dict(output=str(output), sha256=hashlib.sha256(data).hexdigest(), size=len(data),
                                 **original_identity, donor_header=original.address, donor_header_file=original.offset,
                                 layout=details, compact=compact_details, selectors=len(selectors) + extra_count,
                                 selector_aliases=extra_count, branches=branches,
                                 selector_edits=selector_edits, protocols=protocols, twolevel_ordinals=ordinals)
    finally:
        donor.close()
        for cache in (source_cache, target_cache):
            cache.data.close()
            cache.stream.close()
    report = dict(reference=REFERENCE_ID, extractor_commit=EXTRACTOR_COMMIT,
                  destination=request['destination'],
                  donor_cache=dict(path=str(source_path), uuid=donor.uuid, sha256=sha256(source_path)), images=results)
    Path(request['result']).write_text(json.dumps(report, indent=2) + '\n')


def port(base: Path, donor: Path, names: list[str], output: Path, *,
         prepared: Path | None = None, reference: Path | None = None,
         overlay: Path | None = None):
    """Add selected donor images and their missing dependencies to ``base``.

    ``prepared`` is a provenance JSON file or its sibling image directory.
    ``overlay`` is an optional system-overlay tar whose Mach-O binaries and
    bundles determine the donor cache images to transplant. Without prepared
    inputs, ``reference`` identifies the pinned n61/n56 checkout used to rebuild.
    """
    if output.resolve() in (base.resolve(), donor.resolve()):
        raise ValueError('output must differ from the target and donor caches')
    manifest_path, manifest = _manifest(prepared) if prepared else (None, None)
    target, source = catalog(base), catalog(donor)
    if overlay is not None:
        discovered = [path for path in overlay_requested_images(overlay)
                      if path in source.aliases and path not in target.aliases]
        names = sorted(set(names) | set(discovered))
    names = names or (list(manifest['images']) if manifest else [])
    if not names:
        raise ValueError('specify donor image paths, --from-overlay, or a prepared-input manifest')
    paths, reused, weak_missing, aliases = selection(target, source, names)
    provenance = dict(donor_cache=dict(path=str(donor), uuid=source.uuid), requested=names,
                      selected=paths, reused=reused, weak_missing=weak_missing)
    output.parent.mkdir(parents=True, exist_ok=True)
    if not paths:
        if aliases:
            result = pack(base, [], output, donor_cache=donor, aliases=aliases)
            result['port'] = provenance
            return result
        with tempfile.TemporaryDirectory(dir=output.parent) as directory:
            staged = Path(directory) / 'cache'
            shutil.copyfile(base, staged)
            staged.replace(output)
        return dict(output=str(output), uuid=target.uuid, added_images=[],
                    images=len(target.images), unchanged=True, port=provenance)
    if prepared is None and reference is None:
        raise ValueError('cache reconstruction requires --prepared or --repack-with')
    with tempfile.TemporaryDirectory(prefix='dyld-port-') as directory:
        if manifest is None:
            manifest = rebuild_inputs(base, donor, paths, Path(directory) / 'images', reference)
            manifest_path = Path(directory) / 'inputs.json'
            manifest_path.write_text(json.dumps(manifest))
        libraries, records = prepared_inputs(manifest_path, manifest, paths, source)
        result = pack(base, libraries, output, donor_cache=donor, aliases=aliases)
        provenance.update(donor_cache=manifest['donor_cache'], reference=manifest['reference'],
                          extractor_commit=manifest['extractor_commit'],
                          images={path: {key: records[path][key]
                                         for key in ('sha256', 'uuid', 'donor_header')} for path in paths})
        for path in paths:
            if records[path].get('twolevel_ordinals'):
                provenance['images'][path]['twolevel_ordinals'] = records[path]['twolevel_ordinals']
        if prepared:
            provenance['prepared_manifest'] = str(manifest_path)
        result['port'] = provenance
        return result
