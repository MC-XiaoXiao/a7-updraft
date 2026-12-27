"""Resolve an iOS target series (13/14/15), its XNU source tree and firmware."""
from functools import lru_cache
import json
import os
from pathlib import Path
import plistlib
import re
from zipfile import ZipFile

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
def _read_ipsw_manifest(path_str: str, mtime_ns: int, size: int) -> dict:
    with ZipFile(path_str) as archive:
        manifest = plistlib.loads(archive.read('BuildManifest.plist'))
    return {
        'version': manifest.get('ProductVersion'),
        'build': manifest.get('ProductBuildVersion'),
    }


def ipsw_metadata(path: Path) -> dict | None:
    if not path.is_file():
        return None
    stat = path.stat()
    return _read_ipsw_manifest(str(path), stat.st_mtime_ns, stat.st_size)


def discover_ipsw(directory: Path, template: str, major: str, version: str | None = None) -> Path | None:
    if not directory.is_dir():
        return None
    pattern = template.format(version=version or f'{major}.*', build='*')
    matches = sorted(path for path in directory.glob(pattern) if path.is_file())
    if len(matches) == 1:
        return matches[0]
    return None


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

    mother = defaults['mother']
    donors = defaults.get('donors', {})
    fw_dir = firmware_directory()
    env_ipsw = os.environ.get('A7_IPSW')
    env_ipsw_path = Path(env_ipsw).expanduser().resolve() if env_ipsw else None

    version_pinned = explicit_version is not None
    build_pinned = False
    resolved_version = explicit_version
    resolved_build = None
    workspace_subdir = release.get('workspace_subdir')
    ipsw = env_ipsw_path

    if explicit_version is not None:
        known = RELEASES.get(explicit_version)
        if known:
            resolved_build = known.get('build')
            build_pinned = bool(resolved_build)
            if 'workspace_subdir' in known:
                workspace_subdir = known['workspace_subdir']
        else:
            candidate = env_ipsw_path or discover_ipsw(fw_dir, mother['archive'], series_key, explicit_version)
            if candidate is not None:
                meta = ipsw_metadata(candidate)
                if meta is not None:
                    actual_major = (int(meta['version'].split('.')[0])
                                    if meta['version'] and meta['version'][0].isdigit()
                                    else build_ios_major(meta['build']))
                    if actual_major is not None and actual_major != major:
                        raise ValueError(
                            f"{candidate.name}: expected iOS {major}.x, got {meta['version'] or meta['build']}"
                        )
                    if meta['version'] and meta['version'] != explicit_version:
                        raise ValueError(
                            f"{candidate.name}: expected iOS {explicit_version}, got {meta['version']}"
                        )
                    resolved_build = meta['build']
                if ipsw is None:
                    ipsw = candidate
    else:
        candidate = env_ipsw_path or discover_ipsw(fw_dir, mother['archive'], series_key)
        if candidate is not None:
            meta = ipsw_metadata(candidate)
            if meta is not None:
                actual_major = (int(meta['version'].split('.')[0])
                                if meta['version'] and meta['version'][0].isdigit()
                                else build_ios_major(meta['build']))
                if actual_major is not None and actual_major != major:
                    raise ValueError(
                        f"{candidate.name}: expected iOS {major}.x, got {meta['version'] or meta['build']}"
                    )
                resolved_version = meta['version'] or DEFAULT_RELEASES.get(series_key) or f'{series_key}.0'
                resolved_build = meta['build']
                known = RELEASES.get(resolved_version)
                if known and known.get('build') == resolved_build and 'workspace_subdir' in known:
                    workspace_subdir = known['workspace_subdir']
                if ipsw is None:
                    ipsw = candidate
        if resolved_version is None:
            resolved_version = DEFAULT_RELEASES.get(series_key) or f'{series_key}.0'
            known = RELEASES.get(resolved_version, {})
            resolved_build = known.get('build')
            if 'workspace_subdir' in known:
                workspace_subdir = known['workspace_subdir']

    if ipsw is None:
        archive = mother['archive'].format(version=resolved_version, build=resolved_build or '*')
        ipsw = (fw_dir / archive).resolve()

    if workspace_subdir is not None:
        release['workspace_subdir'] = workspace_subdir

    return {**release,
            'major': major,
            'series': series_key,
            'darwin_major': release.get('darwin_major') or int(release['darwin'].split('.')[0]),
            'version': resolved_version,
            'build': resolved_build,
            'version_pinned': version_pinned,
            'build_pinned': build_pinned,
            'sdk_source': VERSIONS['sdks'][release['sdk']],
            'ipsw': str(ipsw),
            'mother_board': mother['board'],
            'mother_code': mother.get('code', mother['board'].removesuffix('ap').upper()),
            'donors': donors,
            'board_registry': defaults.get('board_registry', 'boards/apple/A7.json'),
            'default_board': defaults.get('default_board', 'n51ap'),
            'platform_dir': str(platform.relative_to(ROOT)),
            'patch_dir': defaults.get('patch_dir', f'patches/platforms/{platform_name}'),
            'config': str(Path('ios') / SERIES_FILES[series_key]),
            'platform': platform_name,
            'platform_config': str(platform_config.relative_to(ROOT)),
            'kernel_configs': ['kernel/configs/default.json', common['kernel_config'],
                               defaults['kernel_config'], *release.get('kernel_overrides', [])]}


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
