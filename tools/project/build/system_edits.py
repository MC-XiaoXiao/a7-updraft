"""Apply the plist and native code operations selected by a System resource group."""
from copy import copy, deepcopy
from functools import reduce
import json
from operator import getitem
from pathlib import Path
import plistlib

from project import ROOT
from project.build.system import SystemFile, _system_path


def with_contents(file: SystemFile, contents: bytes | Path) -> SystemFile:
    member = copy(file.member)
    member.pax_headers = {key: value for key, value in member.pax_headers.items() if key != 'size'}
    member.size = len(contents) if isinstance(contents, bytes) else contents.stat().st_size
    return SystemFile(member, contents)


def _edit_plist(change, original, current_file, read, ios):
    path = original.member.name
    data = original.data
    baseline = plistlib.loads(data)
    document = deepcopy(baseline)
    donors = {}

    def donor(source, path):
        key = source, path
        if key not in donors:
            donors[key] = plistlib.loads(read(source, path).data)
        return donors[key]

    for edit in change.get('edits', []):
        keys = edit['keys']
        if edit.get('create_parents'):
            target = document
            for key in keys[:-1]:
                target = target.setdefault(key, {})
        else:
            target = reduce(getitem, keys[:-1], document)
        field = keys[-1]
        if edit.get('remove'):
            target.pop(field, None)
            continue
        if 'from' in edit:
            source = edit['from']
            value = reduce(getitem, source.get('keys', keys), donor(source['source'], source['path']))
        else:
            value = edit['value']
        if not edit.get('keep_existing') or field not in target:
            target[field] = value
    for edit in change.get('add_from_manifest', []):
        selection = json.loads((ROOT / edit['manifest']).read_text())[edit['key']]
        incoming = donor(edit['source'], edit.get('path', path))
        for section, names in selection.items():
            target = document.setdefault(section, {})
            for name in names:
                target.setdefault(name, incoming[section][name])
    for edit in change.get('xpc', []):
        original_tree = donor(edit['source'], edit.get('path', path))['SystemLibraryTreeState']
        tree = document['SystemLibraryTreeState']
        if 'manifest' in edit:
            selection = json.loads((ROOT / edit['manifest']).read_text())[edit['key']]
        else:
            selection = dict.fromkeys(edit['entries'])
        for name, selected in selection.items():
            incoming = deepcopy(original_tree[name])
            requested = incoming.get('_serviceBundles', [])
            if selected is not None:
                requested = [item for item in requested if item['_executablePath'] in selected]
                incoming['_serviceBundles'] = requested
            if name not in tree:
                tree[name] = incoming
                continue
            if not requested:
                continue
            services = tree[name].setdefault('_serviceBundles', [])
            existing = {item['_executablePath'] for item in services}
            services.extend(item for item in requested
                            if item['_executablePath'] not in existing)
    changed = document != baseline
    if changed:
        data = plistlib.dumps(document, fmt=plistlib.FMT_BINARY, sort_keys=False)
    result = [with_contents(original, data)]
    if change.get('sign'):
        from project.build.debug_shell import sign_cache

        signature = current_file(path + '.sig', change['source'])
        page_shift = 12 if int(ios.split('.')[0]) >= 16 else None
        patched = sign_cache(data, signature.data, page_shift) if changed else signature.data
        result.append(with_contents(signature, patched))
    for path in change.get('emit_jobs', []):
        member = read(change['source'], path).member
        job = plistlib.dumps(document['LaunchDaemons']['/' + member.name], fmt=plistlib.FMT_BINARY, sort_keys=False)
        result.append(with_contents(SystemFile(member, None), job))
    return result


def _edit_jetsam(change, original, read):
    from project.build import jetsam

    baseline = plistlib.loads(original.data)
    ref_spec = change['reference']
    reference = plistlib.loads(read(ref_spec['source'], _system_path(ref_spec['path'])).data)
    document = jetsam.merge(baseline, reference)
    data = (plistlib.dumps(document, fmt=plistlib.FMT_BINARY, sort_keys=False)
            if document != baseline else original.data)
    return [with_contents(original, data)]


def _materialize(file: SystemFile, directory: Path) -> Path:
    return file.contents if isinstance(file.contents, Path) else file.stage(directory)


def apply(change, original, current_file, read, workspace, ios):
    kind = change['type']
    if kind == 'plist':
        return _edit_plist(change, original, current_file, read, ios)
    if kind == 'jetsam':
        return _edit_jetsam(change, original, read)

    source = _materialize(original, workspace / 'input')
    target = workspace / 'output' / original.member.name
    target.parent.mkdir(parents=True, exist_ok=True)
    if kind == 'virtualaudio':
        from project.build.binary_patch import sign
        from project.build.virtualaudio import patch

        data = patch(source.read_bytes(), change['board'])
        if data is None:
            return []
        target.write_bytes(data)
        sign(target, page_shift=12)
        return [with_contents(original, target)]
    if kind == 'entitlements':
        from project.build.binary_patch import sign

        target.write_bytes(source.read_bytes())
        sign(target, lambda values: values.update(change['set']), page_shift=12)
        return [with_contents(original, target)]
    profile = ROOT / change['profile']
    if kind == 'watch-gallery':
        from project.build.watch_gallery import patch_cache

        patch_cache(source, target, profile_path=profile)
    elif kind == 'pride-weave':
        from project.build.system import directory_file
        from project.build.watch_gallery import build_pride_weave

        cache = change['cache']
        image = _materialize(current_file(_system_path(cache['path']), cache['source']), workspace / 'input')
        result = build_pride_weave(source, target.parent, image, ios=ios, profile_path=profile)
        helper = directory_file(Path(result['helper']['path']), {'path': change['helper']})
        return [with_contents(original, Path(result['output'])), helper]
    elif kind == 'binary':
        from project.build.binary_patch import apply_profile

        apply_profile(source, target, profile)
    elif kind == 'shared-cache':
        from project.build.shared_cache_patch import apply_profile

        reference = None
        if 'reference' in change:
            item = change['reference']
            reference = _materialize(read(item['source'], _system_path(item['path'])), workspace / 'reference')
        apply_profile(source, target, profile, reference=reference)
    elif kind == 'graphics':
        import mmap
        import struct

        from project.build.graphics_patch import apply as patch_graphics
        from project.build.shared_cache_patch import rehash

        patch_graphics(source, target, change['patches'], profile_path=profile)
        with target.open('r+b') as stream, mmap.mmap(stream.fileno(), 0) as data:
            offset, length = struct.unpack_from('<QQ', data, 40)
            signature = rehash(data, data[offset:offset + length])
            data[offset:offset + length] = signature.ljust(length, b'\0')
    else:
        raise ValueError(f'Unknown System edit type: {kind}')
    return [with_contents(original, target)]
