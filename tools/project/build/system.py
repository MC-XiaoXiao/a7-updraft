"""Build an offline overlay of the System files listed for an Apple board."""
from __future__ import annotations

import argparse
from contextlib import ExitStack, contextmanager
from copy import copy
from dataclasses import dataclass
import hashlib
import io
from itertools import groupby
import json
import os
from pathlib import Path, PurePosixPath
import shutil
import subprocess
from stat import S_IMODE
import struct
import tarfile
import tempfile

from project import ROOT
from project.build.context import DEFAULT_BOARD, board_profile, firmware_directory, firmware_input, ios_profile, target_workspace
from project.build.releases import resolve_source


@dataclass(frozen=True)
class SystemFile:
    member: tarfile.TarInfo
    contents: bytes | Path | tuple[tarfile.TarFile, tarfile.TarInfo] | None

    @contextmanager
    def open(self):
        if isinstance(self.contents, tuple):
            archive, member = self.contents
            with archive.extractfile(member) as stream:
                yield stream
        elif isinstance(self.contents, Path):
            with self.contents.open('rb') as stream:
                yield stream
        else:
            yield io.BytesIO(self.contents)

    @property
    def data(self) -> bytes:
        with self.open() as stream:
            return stream.read()

    @property
    def sha256(self) -> str:
        with self.open() as stream:
            return hashlib.file_digest(stream, 'sha256').hexdigest()

    def stage(self, root: Path) -> Path:
        target = root / self.member.name
        if any((root / parent).is_symlink() for parent in PurePosixPath(self.member.name).parents):
            raise ValueError(f'System entry is inside a symbolic link: {self.member.name}')
        target.parent.mkdir(parents=True, exist_ok=True)
        if self.member.isdir():
            target.mkdir(exist_ok=True)
        elif self.member.issym():
            target.unlink(missing_ok=True)
            target.symlink_to(self.member.linkname)
        else:
            if target.is_symlink():
                target.unlink()
            with self.open() as source, target.open('wb') as output:
                shutil.copyfileobj(source, output)
            target.chmod(self.member.mode)
        return target

    def add(self, archive: tarfile.TarFile) -> None:
        if self.member.isfile():
            with self.open() as stream:
                archive.addfile(self.member, stream)
        else:
            archive.addfile(self.member)


def archive_file(archive: tarfile.TarFile, member: tarfile.TarInfo) -> SystemFile:
    if not member.isfile():
        raise ValueError(f'Expected a regular System file: {member.name}')
    return SystemFile(member, archive.extractfile(member).read())


def _system_path(path: str) -> str:
    relative = PurePosixPath(path.lstrip('/'))
    if not relative.parts or '..' in relative.parts:
        raise ValueError(f'Invalid System path: {path}')
    return relative.as_posix()


def _file_mode(value: int | str) -> int:
    return value if isinstance(value, int) else int(value, 8)


def directory_file(source: Path, reference: dict) -> SystemFile:
    name = _system_path(reference['path'])
    path = source if source.is_file() else source / _system_path(reference.get('source_path', name))
    info = path.lstat()
    member = tarfile.TarInfo(name)
    member.uid, member.gid = reference.get('uid', 0), reference.get('gid', 0)
    member.mode = _file_mode(reference['mode']) if 'mode' in reference else S_IMODE(info.st_mode)
    if path.is_symlink() and path != source:
        member.type, member.linkname = tarfile.SYMTYPE, os.readlink(path)
    elif path.is_dir():
        member.type = tarfile.DIRTYPE
    else:
        member.size = path.stat().st_size
    return SystemFile(member, path if member.isfile() else None)


def _mapped_archive_file(source: tarfile.TarFile, member: tarfile.TarInfo, reference: dict) -> SystemFile:
    values = {'name': _system_path(reference['path']), 'uid': reference.get('uid', member.uid),
              'gid': reference.get('gid', member.gid), 'mode': _file_mode(reference.get('mode', member.mode))}
    if member.islnk():
        # The hard link target may be outside the selected subtree or sorted later.
        linked = source.getmember(member.linkname)
        values.update(type=tarfile.REGTYPE, size=linked.size, linkname='')
    elif not (member.isfile() or member.issym() or member.isdir()):
        raise ValueError(f'Unsupported System archive entry: {member.name}')
    changes = {key: value for key, value in values.items() if getattr(member, key) != value}
    target = copy(member) if changes else member
    if changes:
        target.pax_headers = member.pax_headers.copy()
        for key, value in changes.items():
            setattr(target, key, value)
            target.pax_headers.pop({'name': 'path', 'linkname': 'linkpath'}.get(key, key), None)
            if key in ('uid', 'gid'):
                owner = 'uname' if key == 'uid' else 'gname'
                setattr(target, owner, '')
                target.pax_headers.pop(owner, None)
    return SystemFile(target, (source, member) if target.isfile() else None)


def _expand(value, fields):
    if isinstance(value, dict):
        return {key: _expand(item, fields) for key, item in value.items()}
    if isinstance(value, list):
        return [_expand(item, fields) for item in value]
    return value.format_map(fields) if isinstance(value, str) else value


def system_configuration(board: str = DEFAULT_BOARD, ios: str | None = None) -> dict:
    profile, release = board_profile(board, ios), ios_profile(ios)
    paths = (ROOT / 'ios/System.json',
             *(ROOT / path for path in release['patch_scopes']['ios'].get('system', [])),
             ROOT / 'platforms' / release['platform'] / 'System.json',
             *(ROOT / path for path in release['patch_scopes']['platform'].get('system', [])),
             ROOT / profile['system_resources'], ROOT / release['platform_config'].replace('.json', '.System.json'))
    config = {'sources': {}, 'groups': {}, 'variables': {}, 'default_groups': []}
    for path in paths:
        if path.is_file():
            layer = json.loads(path.read_text())
            for key in ('sources', 'variables'):
                config[key].update(layer.get(key, {}))
            config['groups'].update({
                name: group for name, group in layer.get('groups', {}).items()
                if ('boards' not in group or profile['board'] in group['boards'])
                and ('families' not in group or profile.get('family') in group['families'])
                and ('builds' not in group or release['build'] in group['builds'])
            })
            config['default_groups'].extend(name for name in layer.get('default_groups', [])
                                            if name in config['groups'])
    config['default_groups'].extend(release.get('system_default_groups', []))
    config['default_groups'] = list(dict.fromkeys(config['default_groups']))
    ios12 = release['donors']['ios12']
    fields = {**release, **profile,
              'build': release['build'] or release['version'],
              'ios12_build': ios12['build'],
              'ios12_phone_archive': ios12['phone_archive'],
              'platform_workspace': target_workspace(Path('build') / release['platform'], ios),
              'firmware_directory': firmware_directory()}
    for role in profile['roles']:
        source = resolve_source(release, role, profile=profile)
        fields.update({f'{role}_{key}': value for key, value in source.items()})
        config['sources'].setdefault(role, dict(type='ipsw', path=str(source['ipsw']),
                                                board=source['board'], build=release['build']))
    variables = _expand(config.pop('variables'), fields)
    return _expand(config, {**variables, **fields})


def configuration_digest(board: str = DEFAULT_BOARD, ios: str | None = None,
                         config: dict | None = None, selected: list[str] | None = None) -> str:
    """Hash the resolved System configuration, local inputs, and edit logic for cache invalidation."""
    resolved = system_configuration(board, ios) if config is None else config
    hasher = hashlib.sha256()
    hasher.update(json.dumps(resolved, sort_keys=True, default=str).encode())
    groups = resolved.get('groups', {})
    helpers = ['system_edits.py', 'jetsam.py']
    if 'virtualaudio' in (selected or resolved.get('default_groups', ())):
        helpers.append('virtualaudio.py')
    if any(groups[name].get('translate_arm64e') for name in selected or resolved.get('default_groups', ())):
        helpers.append('arm64e.py')
    for helper in helpers:
        path = Path(__file__).with_name(helper)
        if path.is_file():
            hasher.update(path.read_bytes())
    sources = resolved.get('sources', {})
    used_sources: set[str] = set()
    manifests: set[Path] = set()
    for gname in resolved.get('default_groups', ()):
        group = groups.get(gname)
        if not group:
            continue
        if 'source' in group:
            used_sources.add(group['source'])
        for entry in group.get('files', ()):
            if 'source' in entry:
                used_sources.add(entry['source'])
        if 'manifest' in group:
            manifests.add((ROOT / group['manifest']).resolve())
        if 'root_manifest' in group:
            manifests.add((ROOT / group['root_manifest']).resolve())
    for mpath in sorted(manifests):
        if mpath.is_file():
            hasher.update(str(mpath).encode() + b'\0')
            hasher.update(mpath.read_bytes())
    for alias in sorted(used_sources):
        spec = sources.get(alias)
        if not spec or spec.get('type') not in ('tar', 'directory'):
            continue
        spath = source_path(spec)
        if spath.is_file():
            hasher.update(str(spath).encode() + b'\0')
            with spath.open('rb') as stream:
                hasher.update(hashlib.file_digest(stream, 'sha256').digest())
        elif spath.is_dir():
            for fpath in sorted(p for p in spath.rglob('*') if p.is_file()):
                hasher.update(str(fpath).encode() + b'\0')
                with fpath.open('rb') as stream:
                    hasher.update(hashlib.file_digest(stream, 'sha256').digest())
    return hasher.hexdigest()


def source_path(spec: dict) -> Path:
    return firmware_input(spec['input']) if 'input' in spec else (ROOT / spec['path']).resolve()


def _source_groups(group: dict):
    """Keep file overrides in declaration order and compute extraction roots per source."""
    default = group['source']
    current = {**group, 'files': []}
    for alias, entries in groupby(group.get('files', ()), key=lambda item: item.get('source', default)):
        if alias != current['source']:
            yield current
            current = {'source': alias}
        current['files'] = list(entries)
    yield current


def _manifest_records(path, key):
    manifest = json.loads((ROOT / path).read_text())
    records = manifest[key]
    return manifest, records if isinstance(records, list) else [records]


def _references(group: dict) -> list[dict]:
    references = [*group.get('files', ()), *({'path': path} for path in group.get('paths', ()))]
    if 'manifest' in group:
        _, records = _manifest_records(group['manifest'], group['manifest_key'])
        references.extend(records)
    return references


def _listed_roots(group: dict) -> set[str]:
    if 'root_manifest' not in group:
        return set()
    manifest = json.loads((ROOT / group['root_manifest']).read_text())
    return {_system_path(path) for path in manifest['roots']}


def group_files(source: Path | tarfile.TarFile, group: dict) -> list[SystemFile]:
    references = []
    members = ({PurePosixPath(member.name.lstrip('/')).as_posix(): member for member in source.getmembers()}
               if isinstance(source, tarfile.TarFile) else None)
    preserve_dirs = group.get('preserve_directories', False)
    directories = ['.'] if group.get('all') else list(group.get('directories', []))
    listed = _listed_roots(group)
    if members is None:
        for name in sorted(listed):
            path = source / name
            if path.is_symlink() or not path.is_dir():
                references.append({'path': name})
            else:
                directories.append(name)
    elif listed:
        missing = listed - members.keys()
        if missing:
            raise ValueError(f'System source is missing {sorted(missing)[0]}')
        for name, member in members.items():
            if member.isdir() and not preserve_dirs:
                continue
            path = PurePosixPath(name)
            if name in listed or any(parent.as_posix() in listed for parent in path.parents):
                references.append({'path': name})
    for directory in directories:
        name = '.' if directory == '.' else _system_path(directory)
        prefix = '' if name == '.' else name + '/'
        if members is None:
            folder = source / name
            subtree = [path.relative_to(source).as_posix() for path in folder.rglob('*')
                       if path.is_symlink() or path.is_file() or preserve_dirs and path.is_dir()]
            if preserve_dirs and folder.is_dir() and name != '.':
                subtree.append(name)
        else:
            subtree = [path for path, member in members.items() if path != '.' and
                       (path.startswith(prefix) or path == name) and
                       (member.isfile() or member.islnk() or member.issym() or preserve_dirs and member.isdir())]
        if not subtree:
            raise ValueError(f'No System files under {directory}')
        references.extend({'path': path} for path in sorted(subtree))

    references.extend(_references(group))
    files = []
    for reference in references:
        if members is None:
            file = directory_file(source, reference)
        else:
            path = _system_path(reference.get('source_path', reference['path']))
            file = _mapped_archive_file(source, members[path], reference)
        files.append(file)
    for reference in group.get('links', []):
        member = tarfile.TarInfo(_system_path(reference['path']))
        member.type, member.mode, member.linkname = tarfile.SYMTYPE, 0o777, reference['target']
        files.append(SystemFile(member, None))
    return files


def _roots(group):
    if group.get('all'):
        return ['.']
    paths = {_system_path(item.get('source_path', item['path'])) for item in _references(group)}
    directories = {_system_path(path) for path in group.get('directories', [])}
    return sorted(path for path in paths | directories | _listed_roots(group) if not any(
        path.startswith(parent + '/') for parent in directories))


def _code_directories(path: Path) -> list[bytes]:
    from project.build.ramdisk import code_directory_hashes

    with path.open('rb') as stream:
        header = stream.read(56)
        if header.startswith(b'dyld_v1'):
            offset, length = struct.unpack_from('<QQ', header, 40)
            stream.seek(offset)
            return code_directory_hashes(stream.read(length))
        if header[:4] in (b'\xfa\xde\x0c\xc0', b'\xca\xfe\xba\xbe', b'\xca\xfe\xba\xbf', b'\xcf\xfa\xed\xfe'):
            stream.seek(0)
            return code_directory_hashes(stream.read())
    return []


def build(board: str, config: dict, output: Path, selected: list[str], overrides: dict[str, Path], *,
          ios: str | None = None, archive_name: str = 'system-overlay.tar') -> dict:
    """Build System files; mixed selections return a separate stock_app_bundle_artifact."""
    from project.build import rootfs, system_edits

    release = ios_profile(ios)
    profile = board_profile(board, ios)
    groups = config['groups']
    sources = config['sources']
    explicit = bool(selected)
    selected = selected or config['default_groups']
    stock_apps = [name for name in selected if groups[name].get('artifact') == 'stock-app-bundle']
    if stock_apps:
        ordinary = [name for name in selected if name not in stock_apps]
        app_output = output / 'stock-apps' if ordinary else output
        app_artifact = build_stock_app_bundles(board, config, app_output, stock_apps, overrides, ios=ios)
        if not ordinary:
            return app_artifact
        result = build(board, config, output, ordinary, overrides, ios=ios, archive_name=archive_name)
        return {**result, 'stock_app_bundle_artifact': app_artifact}
    files = {}
    output.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=output) as temporary, ExitStack() as inputs:
        pending = Path(temporary)
        root = pending / 'system-overlay'
        root.mkdir()
        opened = {}
        provenance = {}

        def open_source(alias, roots, component='OS'):
            spec = sources[alias]
            source = overrides[alias].resolve() if alias in overrides else source_path(spec)
            kind = spec['type']
            if alias in overrides:
                if source.is_dir():
                    kind = 'directory'
                elif source.suffix == '.ipsw' and 'board' in spec:
                    kind = 'ipsw'
                else:
                    kind = 'tar' if tarfile.is_tarfile(source) else 'file'
            key = (alias, component, tuple(roots)) if kind == 'ipsw' else (alias, component)
            if key not in opened:
                if kind == 'ipsw':
                    extracted = pending / f'source-{len(opened)}.tar'
                    if alias == 'target' or alias in overrides or source.is_file():
                        rootfs.extract(source, spec['board'], roots, extracted, component=component)
                    else:
                        auxiliary = resolve_source(release, spec.get('role', alias), profile=profile)
                        with extracted.open('wb') as stream:
                            subprocess.run([*rootfs.source_command(auxiliary, component=component), '-tar', *roots],
                                           stdout=stream, check=True)
                    opened[key] = inputs.enter_context(tarfile.open(extracted))
                else:
                    opened[key] = inputs.enter_context(tarfile.open(source)) if kind == 'tar' else source
                provenance[alias] = {'path': str(source)}
                if alias in overrides:
                    provenance[alias]['override'] = True
                else:
                    provenance[alias].update({item: spec[item] for item in ('board', 'build') if item in spec})
            return opened[key]

        def read(alias, path):
            selection = {'paths': [path]}
            source = open_source(alias, _roots(selection), sources[alias].get('component', 'OS'))
            file, = group_files(source, selection)
            return file

        def current_file(path, alias):
            return files[path][2] if path in files else read(alias, path)

        def stage(group, alias, file):
            path = file.stage(root)
            files[file.member.name] = (group, alias, SystemFile(file.member, path if file.member.isfile() else None))

        applied_groups = []
        for number, name in enumerate(selected):
            group = groups[name]
            if (not explicit and group.get('optional') and 'source' in group
                    and group['source'] not in overrides
                    and not source_path(sources[group['source']]).exists()):
                continue
            applied_groups.append(name)
            if name == 'camera' and release.get('camera_h264h4_encoder'):
                from project.build.camera import ENCODER, ENCODER_SOURCE, build_encoder
                encoder = build_encoder(pending, release)
                donor = release['donors']['ios12']
                provenance['h264h4'] = {'path': str(ENCODER_SOURCE), 'build': donor['build']}
                stage(name, 'h264h4', directory_file(encoder, {'path': ENCODER}))
            if 'source' in group:
                for selection in _source_groups(group):
                    alias = selection['source']
                    component = selection.get('component', sources[alias].get('component', 'OS'))
                    source = open_source(alias, _roots(selection), component)
                    for file in group_files(source, selection):
                        if release['major'] >= 16 and file.member.name in (
                                'usr/libexec/wifiFirmwareLoaderLegacy', 'usr/libexec/oscard'):
                            from project.build.binary_patch import resign_der_entitlements
                            loader = file.stage(pending / 'loader')
                            file = system_edits.with_contents(file, resign_der_entitlements(loader, modern=True))
                        if group.get('translate_arm64e') and file.member.isfile():
                            from project.build import arm64e
                            staged = file.stage(pending / 'arm64e')
                            with staged.open('rb') as stream:
                                head = stream.read(8)
                            if arm64e.is_macho(head):
                                staged.chmod(0o600)
                                report = arm64e.translate_macho_file(staged, resign=True, page_shift=12)
                                if report.action != 'unchanged':
                                    file = system_edits.with_contents(file, staged.read_bytes())
                        stage(name, alias, file)
            for index, change in enumerate(group.get('changes', [])):
                alias = change['source']
                path = _system_path(change['path'])
                original = current_file(path, alias)
                scratch = pending / f'change-{number}-{index}'
                for file in system_edits.apply(change, original, current_file, read, scratch, release['version']):
                    stage(name, alias, file)
                if scratch.exists():
                    shutil.rmtree(scratch)

        overlay = output / root.name
        archive = pending / archive_name
        trust = pending / 'system-overlay.trustcache'
        entries, trusted = [], set()
        code_directories = {}
        with tarfile.open(archive, 'w') as packed:
            for path, (group, alias, file) in sorted(files.items()):
                file.add(packed)
                member = file.member
                data_file = path == 'private/var' or path.startswith('private/var/')
                relative = path[len('private/var'):].lstrip('/') if data_file else path
                entry = {'path': '/' + path, 'staged': str(overlay / path),
                         'group': group, 'source': alias, 'bytes': member.size,
                         'uid': member.uid, 'gid': member.gid, 'mode': oct(member.mode),
                         'volume': 'data' if data_file else 'system', 'volume_path': relative}
                if member.isfile():
                    entry['type'], entry['sha256'] = 'file', file.sha256
                    hashes = _code_directories(file.contents)
                    if hashes:
                        trusted.update(hashes)
                        code_directories[path] = [item[:20].hex() for item in hashes]
                elif member.issym():
                    entry.update(type='symlink', link_target=member.linkname)
                else:
                    entry['type'] = 'directory'
                entries.append(entry)
        for path, (_, _, file) in sorted(files.items(), reverse=True):
            if file.member.isdir():
                (root / path).chmod(file.member.mode)
        with archive.open('rb') as stream:
            digest = hashlib.file_digest(stream, 'sha256').hexdigest()
        result = {'board': board, 'ios': release['version'], 'build': release['build'],
                  'config_sha256': configuration_digest(board, ios, config, selected),
                  'groups': applied_groups, 'sources': provenance,
                  'archive': str(output / archive.name), 'installation_performed': False,
                  'archive_sha256': digest, 'files': entries}
        if trusted:
            raw = b''.join(sorted(trusted))
            trust.write_bytes(struct.pack('<I16sI', 1, hashlib.sha256(raw).digest()[:16], len(trusted)) + raw)
            result.update(trustcache=str(output / trust.name), code_directories=code_directories,
                          trustcache_sha256=hashlib.sha256(trust.read_bytes()).hexdigest())
        report = pending / 'system-files.json'
        report.write_text(json.dumps(result, indent=2) + '\n')
        if overlay.exists():
            overlay.replace(pending / 'previous-overlay')
        root.replace(overlay)
        archive.replace(output / archive.name)
        if trust.is_file():
            trust.replace(output / trust.name)
        else:
            (output / trust.name).unlink(missing_ok=True)
        report.replace(output / report.name)
    return result


def build_stock_app_bundles(board: str, config: dict, output: Path, selected: list[str],
                            overrides: dict[str, Path], *, ios: str | None = None) -> dict:
    """Archive stock App bundle files, preserving source bytes and tar metadata."""
    from project.build import rootfs

    release = ios_profile(ios)
    output.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=output) as temporary, ExitStack() as inputs:
        pending = Path(temporary)
        root = pending / 'stock-app-bundles'
        root.mkdir()
        opened, provenance, files = {}, {}, {}
        selections = [(name, group) for name in selected for group in _source_groups(config['groups'][name])]
        for name, group in selections:
            alias = group['source']
            if alias not in opened:
                spec = config['sources'][alias]
                source = overrides[alias].resolve() if alias in overrides else source_path(spec)
                if source.is_dir():
                    opened[alias] = source
                elif tarfile.is_tarfile(source):
                    opened[alias] = inputs.enter_context(tarfile.open(source))
                else:
                    archive = pending / f'{alias}.tar'
                    roots = sorted({path for _, selection in selections
                                    if selection['source'] == alias for path in _roots(selection)})
                    rootfs.extract(source, spec['board'], roots, archive)
                    opened[alias] = inputs.enter_context(tarfile.open(archive))
                provenance[alias] = {'path': str(source),
                                     **{key: spec[key] for key in ('board', 'build') if key in spec}}
                if alias in overrides:
                    provenance[alias]['override'] = True
            for file in group_files(opened[alias], group):
                staged = file.stage(root)
                files[file.member.name] = (name, alias, SystemFile(file.member, staged if file.member.isfile() else None))
        entries = []
        archive = pending / 'stock-app-bundles.tar'
        with tarfile.open(archive, 'w') as packed:
            for path, (name, alias, file) in sorted(files.items()):
                file.add(packed)
                member = file.member
                entry = {'path': '/' + path, 'group': name, 'source': alias,
                         'bytes': member.size, 'uid': member.uid, 'gid': member.gid,
                         'mode': oct(member.mode)}
                if member.isfile():
                    entry.update(type='file', sha256=file.sha256)
                elif member.issym():
                    entry.update(type='symlink', link_target=member.linkname)
                else:
                    entry['type'] = 'directory'
                entries.append(entry)
        for path, (_, _, file) in sorted(files.items(), reverse=True):
            if file.member.isdir():
                (root / path).chmod(file.member.mode)
        with archive.open('rb') as stream:
            digest = hashlib.file_digest(stream, 'sha256').hexdigest()
        result = {'artifact': 'stock-app-bundle', 'board': board, 'ios': release['version'],
                  'build': release['build'], 'groups': selected, 'sources': provenance,
                  'archive': str(output / archive.name), 'archive_sha256': digest,
                  'bundle_root': str(output / root.name), 'files': entries,
                  'installation_performed': False}
        report = pending / 'stock-app-bundles.json'
        report.write_text(json.dumps(result, indent=2) + '\n')
        overlay = output / root.name
        if overlay.exists():
            overlay.replace(pending / 'previous-bundles')
        root.replace(overlay)
        archive.replace(output / archive.name)
        report.replace(output / report.name)
    return result


def main(argv=None) -> int:
    parser = argparse.ArgumentParser(prog='./project.sh build system', description=__doc__)
    parser.add_argument('--board', default=DEFAULT_BOARD)
    parser.add_argument('--group', action='append', default=[],
                        help='select a System resource group, repeat to include more')
    parser.add_argument('--source', action='append', default=[], metavar='NAME=PATH',
                        help='override a manifest source with a tar archive, directory, IPSW or file')
    parser.add_argument('--output-directory', type=Path)
    parser.add_argument('--plan-only', action='store_true', help='show selected groups and sources without opening inputs')
    args = parser.parse_args(argv)

    try:
        profile = board_profile(args.board)
    except ValueError as error:
        parser.error(str(error))
    if 'system_resources' not in profile:
        parser.error(f'{args.board} has no System resource configuration')
    config = system_configuration(args.board)
    for name in args.group:
        if name not in config['groups']:
            parser.error(f'unknown System resource group {name!r}, choose from {", ".join(config["groups"])}')
    overrides = {}
    for override in args.source:
        alias, separator, path = override.partition('=')
        if not separator or not path or alias not in config['sources']:
            parser.error(f'invalid source {override!r}; use NAME=PATH with {", ".join(config["sources"])}')
        overrides[alias] = Path(path)
    output = args.output_directory or ROOT / profile['workspace'] / 'system'
    if args.plan_only:
        print(json.dumps({'board': profile['board'], 'ios': ios_profile()['version'],
                          'output_directory': str(output.resolve()),
                          'sources': {name: {**spec, 'path': str(overrides.get(name, source_path(spec)).resolve())}
                                      for name, spec in config['sources'].items()},
                          'groups': {name: config['groups'][name] for name in args.group or config['default_groups']}},
                         indent=2))
        return 0
    try:
        result = build(profile['board'], config, output.resolve(), args.group, overrides)
    except (OSError, ValueError, KeyError) as error:
        parser.error(str(error))
    summary = {'archive': result['archive'], 'files': len(result['files'])}
    if 'stock_app_bundle_artifact' in result:
        app_artifact = result['stock_app_bundle_artifact']
        summary['stock_app_bundle_artifact'] = {'archive': app_artifact['archive'],
                                               'files': len(app_artifact['files'])}
    print(json.dumps(summary, indent=2))
    return 0
