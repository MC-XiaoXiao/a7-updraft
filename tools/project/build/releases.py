"""Resolve an iOS target series (13/14/15), its XNU source tree and firmware."""
from functools import lru_cache
import json
import os
from pathlib import Path
import plistlib
import re
from zipfile import BadZipFile, ZipFile

from project import ROOT

VERSIONS = json.loads((ROOT / 'ios/Versions.json').read_text())
SERIES_FILES = dict(VERSIONS['series'])
SERIES = {major: json.loads((ROOT / 'ios' / path).read_text())
          for major, path in SERIES_FILES.items()}
RELEASES = dict(VERSIONS.get('releases', {}))
DEFAULT_RELEASES = dict(VERSIONS.get('default_releases', {}))
VERSIONS['series'] = SERIES
VERSIONS['releases'] = RELEASES
VERSIONS['default_releases'] = DEFAULT_RELEASES
# Keep known release entries populated for callers that enumerate historical versions.
VERSIONS['versions'] = {
    version: {**SERIES[version.split('.')[0]], **meta}
    for version, meta in RELEASES.items()
}


def ios_abi_major(darwin_version):
    """Select the iOS major ABI from the provider kernel's Darwin major."""
    for major, release in SERIES.items():
        darwin_major = release.get('darwin_major') or int(release['darwin'].split('.')[0])
        if (darwin_version or '').startswith(f'Darwin Kernel Version {darwin_major}.'):
            return int(major)
    return None


def build_ios_major(build: str | None) -> int | None:
    """Infer the iOS major version from an Apple build identifier (e.g. 17H35 -> 13)."""
    if not build:
        return None
    for version, meta in RELEASES.items():
        if meta.get('build') == build:
            return int(version.split('.')[0])
    match = re.match(r'^(\d+)[A-Za-z]', build)
    if not match:
        return None
    train = int(match.group(1))
    for major, release in SERIES.items():
        darwin_major = release.get('darwin_major') or int(release['darwin'].split('.')[0])
        if train == darwin_major - 2:
            return int(major)
    return None


def parse_ios_target(spec: str) -> tuple[str, str | None]:
    """Parse an iOS major series ('13', '15.x') or concrete version ('15.7.9')."""
    text = spec.strip()
    if text in SERIES:
        return text, None
    match = re.fullmatch(r'(\d+)\.[xX]', text)
    if match and match.group(1) in SERIES:
        return match.group(1), None
    if re.fullmatch(r'\d+(?:\.\d+)+', text):
        major = text.split('.', 1)[0]
        if major in SERIES:
            return major, text
    raise ValueError(f"unknown iOS target {spec!r} (supported series: {', '.join(SERIES)})")


def _merge(base, overrides):
    result = dict(base)
    for key, value in overrides.items():
        result[key] = _merge(result[key], value) if isinstance(value, dict) and key in result else value
    return result


def firmware_directory():
    return Path(os.environ.get('A7_FIRMWARE_DIR', ROOT / 'firmware')).expanduser()


def firmware_input(key):
    return (firmware_directory() / key).resolve()


@lru_cache(maxsize=64)
def _read_ipsw_manifest(path, mtime_ns, size):
    try:
        with ZipFile(path) as archive:
            return plistlib.loads(archive.read('BuildManifest.plist'))
    except (OSError, KeyError, BadZipFile, plistlib.InvalidFileException):
        return None


def ipsw_manifest(path):
    if path.is_file():
        stat = path.stat()
        return _read_ipsw_manifest(path, stat.st_mtime_ns, stat.st_size)


def has_device_class(manifest, board):
    return any(item['Info']['DeviceClass'].lower() == board.lower()
               for item in manifest['BuildIdentities'])


def validate_ipsw_manifest(manifest: dict, release: dict, ipsw_name: str) -> None:
    actual_build = manifest.get('ProductBuildVersion')
    actual_version = manifest.get('ProductVersion')
    if release.get('build_pinned') and release.get('build'):
        if actual_build != release['build']:
            raise ValueError(f"{ipsw_name}: expected {release['build']}, got {actual_build}")
        return
    actual_major = (int(actual_version.split('.')[0]) if actual_version and actual_version[0].isdigit()
                    else build_ios_major(actual_build))
    if actual_major is not None and actual_major != release['major']:
        raise ValueError(f"{ipsw_name}: expected iOS {release['major']}.x, got {actual_version or actual_build}")
    if release.get('version_pinned') and actual_version and actual_version != release['version']:
        raise ValueError(f"{ipsw_name}: expected iOS {release['version']}, got {actual_version}")


def resolve_source(release, role, *, profile=None, board=None):
    """Resolve a role, registered source key or inline Rootfs donor against this release."""
    if board is not None:
        from project.build.context import board_profile
        profile = board_profile(board, release['version'])
    roles = (profile or {}).get('roles', release['roles'])
    if isinstance(role, dict) and 'role' in role:
        role = role['role']
    if isinstance(role, dict):
        key = role['board']
        source = {**release['firmware_sources'].get(key, {}), **role}
        role = 'donor'
    else:
        key = roles.get(role, role)
        source = release['firmware_sources'][key]
    directory = firmware_directory()
    template = source.get('archive', '*.ipsw')
    name = template.format(version=release['version'], build=release['build'] or '*')
    expected = directory / name
    overrides = (os.getenv(f'A7_{role.upper()}_IPSW'), os.getenv(f'A7_{key.upper()}_IPSW'), os.getenv('A7_IPSW'))
    candidates = [Path(p).expanduser() for p in overrides if p] + [expected]

    def matches(path):
        manifest = ipsw_manifest(path)
        if not manifest or not has_device_class(manifest, source['board']):
            return False
        try:
            validate_ipsw_manifest(manifest, release, path.name)
        except ValueError:
            return False
        return manifest['ProductVersion'] == release['version'] and (
            not release['build'] or manifest['ProductBuildVersion'] == release['build'])

    path = next((p for p in candidates if matches(p)), None)
    if path is None:
        files = sorted(directory.glob('*.ipsw'), key=lambda p: (not p.match(name), p.name))
        path = next((p for p in files if matches(p)), None)
    return dict(source, role=role, key=key, archive=template, version=release['version'],
                build=release['build'], ipsw=(path or expected).resolve(), present=path is not None)


def ios_profile(version=None):
    spec = version or os.environ.get('A7_IOS_TARGET') or VERSIONS['default']
    series_key, explicit_version = parse_ios_target(str(spec))
    major = int(series_key)
    common = SERIES[series_key]
    platform_name = VERSIONS['platform']
    platform = ROOT / 'platforms' / platform_name
    defaults = json.loads((platform / 'Platform.json').read_text())
    platform_config = platform / 'ios' / (series_key + '.json')
    platform_release = json.loads(platform_config.read_text())
    release = _merge(common, platform_release)
    platform_patches = defaults.get('patches', {})
    release['patch_scopes'] = {'ios': common.get('patches', {}),
                               'platform': platform_release.get('patches', {})}
    kinds = dict.fromkeys(('kernel', 'system', 'device_tree', *common.get('patches', {}),
                           *platform_patches, *platform_release.get('patches', {})))
    release['patches'] = {
        kind: list(dict.fromkeys([
            *common.get('patches', {}).get(kind, []),
            *platform_patches.get(kind, []),
            *platform_release.get('patches', {}).get(kind, []),
        ]))
        for kind in kinds
    }

    release['firmware_sources'] = defaults['firmware_sources']
    release['roles'] = {**defaults['roles'], **release.get('roles', {})}
    mother = release['firmware_sources'][release['roles']['kernel']]
    resolved_version = explicit_version or DEFAULT_RELEASES.get(series_key) or f'{series_key}.0'
    known = RELEASES.get(resolved_version, {})
    resolved_build = known.get('build')
    build_pinned = bool(explicit_version and resolved_build)
    if not explicit_version or not known:
        # A series can be selected with only the system archive on disk.
        sources = release['firmware_sources']
        candidates = set(firmware_directory().glob('*.ipsw'))
        for key in (*sources, *release['roles']):
            if path := os.getenv(f'A7_{key.upper()}_IPSW'):
                candidates.add(Path(path).expanduser())
        if os.getenv('A7_IPSW'):
            candidates = {Path(os.environ['A7_IPSW']).expanduser()}
        versions = {(m['ProductVersion'], m['ProductBuildVersion']) for path in candidates
                    if (m := ipsw_manifest(path)) and m['ProductVersion'].split('.')[0] == series_key
                    and (not explicit_version or m['ProductVersion'] == explicit_version)
                    and any(has_device_class(m, s['board']) for s in sources.values())}
        if len(versions) == 1:
            resolved_version, resolved_build = versions.pop()
            known = RELEASES.get(resolved_version, {})
    workspace_subdir = known.get('workspace_subdir', release.get('workspace_subdir'))
    if workspace_subdir is not None:
        release['workspace_subdir'] = workspace_subdir

    release.update({
        'major': major,
        'series': series_key,
        'darwin_major': release.get('darwin_major') or int(release['darwin'].split('.')[0]),
        'version': resolved_version,
        'build': resolved_build,
        'version_pinned': explicit_version is not None,
        'build_pinned': build_pinned,
        'sdk_source': VERSIONS['sdks'][release['sdk']],
        'mother_board': mother['board'],
        'mother_code': mother['code'],
        'donors': defaults.get('donors', {}),
        'board_registry': defaults.get('board_registry', 'boards/apple/A7.json'),
        'default_board': defaults.get('default_board', 'n51ap'),
        'platform_dir': str(platform.relative_to(ROOT)),
        'patch_dir': defaults.get('patch_dir', f'patches/platforms/{platform_name}'),
        'config': str(Path('ios') / SERIES_FILES[series_key]),
        'platform': platform_name,
        'platform_config': str(platform_config.relative_to(ROOT)),
        'kernel_configs': ['kernel/configs/default.json', common['kernel_config'],
                           defaults['kernel_config'], *release.get('kernel_overrides', [])]})
    release['ipsw'] = str(resolve_source(release, 'kernel')['ipsw'])
    return release


def kernel_configuration(release=None):
    release = release or ios_profile()
    config = {}
    flags = []
    for path in release['kernel_configs']:
        layer = json.loads((ROOT / path).read_text())
        flags.extend(layer.pop('runtime_cflags_append', []))
        config = _merge(config, layer)
    config['runtime_cflags'] += flags
    make = config['make']
    make['BUILD_CONFIGS'] = '^'.join(make[key] for key in ('KERNEL_CONFIGS', 'ARCH_CONFIGS', 'MACHINE_CONFIGS'))
    return config


def target_workspace(workspace, version=None):
    release = ios_profile(version)
    subdir = release.get('workspace_subdir') or release.get('build') or release['version']
    return workspace / subdir
