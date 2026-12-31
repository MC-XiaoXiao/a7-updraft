"""Package, index, and fetch prebuilt A7 XNU kernels and rebuilt kexts."""
from __future__ import annotations

import argparse
from datetime import datetime, timezone
import hashlib
import http.client
import json
import os
from pathlib import Path
import plistlib
import shutil
import subprocess
import tarfile
import tempfile
import urllib.error
import urllib.request

from project import ROOT
from project.abi.adapters import manifest_metadata
from project.analysis.kernelcache import inspect as inspect_kernelcache
from project.build import context
from project.build.drivers import (
    compile_kexts,
    configuration,
    driver_plan,
    imported_bindings,
    packaged_files,
    prepare,
    source_entries,
    source_link_report,
)
from project.build.kext import info_plist
from project.build.ipsw import decompress_kernelcache, local_kernelcache
from project.build.native import digest
from project.build.releases import ios_profile, resolve_source, validate_ipsw_manifest
from project.device.ipsw import lookup_online

DEFAULT_REPO = 'MC-XiaoXiao/a7-updraft'
DEFAULT_TAG = 'prebuilt-latest'
PREBUILT_CACHE = ROOT / 'build/cache/prebuilt'
MANIFEST_NAME = 'prebuilt-manifest.json'


def enabled() -> bool:
    return os.environ.get('A7_NO_PREBUILT', '').strip().lower() not in ('1', 'true', 'yes')


def repo_name(override: str | None = None) -> str:
    return (override or os.environ.get('A7_PREBUILT_REPO') or DEFAULT_REPO).strip()


def release_tag(override: str | None = None) -> str:
    return (override or os.environ.get('A7_PREBUILT_TAG') or DEFAULT_TAG).strip()


def release_base_url(repo: str | None = None, tag: str | None = None) -> str:
    override = os.environ.get('A7_PREBUILT_URL')
    if override:
        return override.rstrip('/')
    return f'https://github.com/{repo_name(repo)}/releases/download/{release_tag(tag)}'


def archive_name(version: str) -> str:
    return f'a7-updraft-prebuilt-ios{version}.tar.gz'


def _kernel_paths(release: dict) -> set[Path]:
    return {
        ROOT / 'patches/kernel' / f"xnu-{release['xnu']}",
        ROOT / 'patches/host/clang-xnu-types.patch',
        ROOT / 'kernel/configs', ROOT / release['platform_dir'] / 'kernel',
        ROOT / release['config'],
        ROOT / release['platform_dir'] / 'ios' / f"{release['version'].split('.')[0]}.json",
        ROOT / 'tools/compat',
    }


def _driver_paths(board: str, release: dict, debug: bool) -> set[Path]:
    plan = driver_plan(board, ios=release['version'])
    selected = [*plan['drivers'], 'A7DebugUSB'] if debug else plan['drivers']
    paths = {
        ROOT / 'drivers/Build.json', ROOT / 'drivers/include', ROOT / 'drivers/gpu/include',
        ROOT / 'abi/families', ROOT / release['platform_dir'] / 'resources/ios12',
        ROOT / release['platform_dir'] / 'ios' / f"{release['version'].split('.')[0]}.json",
        ROOT / 'tools/project/abi', ROOT / 'tools/project/build/drivers.py',
        ROOT / 'tools/project/build/kext.py', *(ROOT / p for p in plan['layers'].values()),
    }
    for entry in source_entries(configuration(), selected, release['version']):
        source = entry['source']
        paths.update((entry['recipe'], source))
        for unit in (entry, *entry.get('source_units', ())):
            if isinstance(unit, dict):
                for inc in unit.get('include_dirs', ()):
                    # Generated files and the extracted XNU tree are not portable source inputs.
                    if not inc.startswith(('{generated}', '{xnu}')):
                        paths.add((source / inc.format(root=ROOT, source=source)).resolve())
    return paths


def _sources_digest(paths: set[Path], payload: dict | None = None) -> str:
    files = {p for base in paths for p in (base.rglob('*') if base.is_dir() else (base,))
             if p.is_file() and '__pycache__' not in p.parts and p.suffix != '.pyc'}
    h = hashlib.sha256()
    if payload is not None:
        h.update(json.dumps(payload, sort_keys=True, separators=(',', ':')).encode() + b'\0')
    for path in sorted(files):
        h.update(path.relative_to(ROOT).as_posix().encode() + b'\0')
        h.update(bytes.fromhex(digest(path)))
    return h.hexdigest()


def kernel_sources_digest(ios: str) -> str:
    release = context.ios_profile(ios)
    return _sources_digest(_kernel_paths(release), {'kernel_configs': release.get('kernel_configs', [])})


def driver_sources_digest(board: str, release: dict, *, debug: bool = False) -> str:
    plan = driver_plan(board, ios=release['version'])
    return _sources_digest(_driver_paths(board, release, debug), {'roots': plan['roots']})


def _git_changed(commit: str, paths: set[Path]) -> bool:
    specs = [str(p.relative_to(ROOT)) for p in sorted(paths)]
    def git(*args):
        return subprocess.run(['git', *args], cwd=ROOT, capture_output=True)

    try:
        if git('cat-file', '-e', f'{commit}^{{commit}}').returncode:
            status = git('status', '--porcelain', '--', *specs)
            if status.returncode == 0:
                return bool(status.stdout)
            return False
        changed = git('diff', '--quiet', commit, '--', *specs)
        others = git('ls-files', '--others', '--exclude-standard', '--', *specs)
        return changed.returncode == 1 or bool(others.stdout)
    except OSError:
        return False


def source_divergence(ios: str, board: str, remote_entry: dict | None, *, debug: bool = False) -> dict[str, bool]:
    release = context.ios_profile(ios)
    entry = remote_entry or {}
    commit = entry.get('git_sha')
    key = board.lower() + ('-debug' if debug else '')
    kernel = entry.get('kernel_sources_sha256')
    drivers = entry.get('board_driver_sources_sha256', {}).get(key)
    return {
        'kernel': kernel_sources_digest(ios) != kernel if kernel else
                  bool(commit and _git_changed(commit, _kernel_paths(release))),
        'drivers': driver_sources_digest(board, release, debug=debug) != drivers if drivers else
                   bool(commit and _git_changed(commit, _driver_paths(board, release, debug))),
    }


def _git_sha() -> str:
    env_sha = os.environ.get('GITHUB_SHA')
    if env_sha:
        return env_sha[:12]
    try:
        return subprocess.check_output(
            ['git', 'rev-parse', '--short=12', 'HEAD'], cwd=ROOT, text=True, stderr=subprocess.DEVNULL
        ).strip()
    except (OSError, subprocess.SubprocessError):
        return 'unknown'


def _pzb_extract(pzb: Path, url: str, member: str, dest: Path) -> None:
    with tempfile.TemporaryDirectory() as tmp:
        proc = subprocess.run([str(pzb), '-g', member, url], cwd=tmp, capture_output=True, text=True)
        if proc.returncode != 0:
            detail = (proc.stderr or proc.stdout).strip().splitlines()[-10:]
            raise RuntimeError(f'pzb failed for {member} (exit {proc.returncode}): ' + '\n'.join(detail))
        fetched = Path(tmp) / Path(member).name
        if not fetched.is_file():
            raise RuntimeError(f'pzb did not produce {member}')
        dest.parent.mkdir(parents=True, exist_ok=True)
        shutil.move(str(fetched), str(dest))


def fetch_mother_kernelcache(ios: str | None = None, output: Path | None = None, *, board=None) -> Path:
    """Obtain the decompressed kernel role image from local IPSW or Apple CDN via pzb."""
    release = ios_profile(ios)
    source = resolve_source(release, 'kernel', board=board)
    kc = local_kernelcache(release, source) if source['present'] else remote_kernelcache(release, source)
    if output is not None and output.resolve() != kc.resolve():
        output.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(kc, output)
        return output.resolve()
    return kc


def remote_kernelcache(release, source):
    pzb = context.DEPS / 'sshrd/Linux/pzb'
    if not pzb.is_file():
        raise RuntimeError(f'Missing {pzb}; run ./project.sh --ios {release["version"]} bootstrap first')
    board = source['board']
    build_id = release.get('build') or release['version']
    cache_dir = ROOT / 'build/firmware' / build_id / f'{board}-remote'
    kc = cache_dir / 'kernelcache'
    if not kc.is_file():
        cache_dir.mkdir(parents=True, exist_ok=True)
        info = lookup_online(source['product'], release['version'], release.get('build'))
        manifest_path = cache_dir / 'BuildManifest.plist'
        if not manifest_path.is_file():
            _pzb_extract(pzb, info['url'], 'BuildManifest.plist', manifest_path)
        manifest = plistlib.loads(manifest_path.read_bytes())
        validate_ipsw_manifest(manifest, release, info['filename'])
        identity = next(
            (item for item in manifest['BuildIdentities'] if item['Info']['DeviceClass'] == board),
            None,
        )
        if identity is None:
            raise ValueError(f'{info["filename"]} has no build identity for {board}')
        member_path = identity['Manifest']['KernelCache']['Info']['Path']
        im4p_path = cache_dir / 'KernelCache.im4p'
        if not im4p_path.is_file():
            _pzb_extract(pzb, info['url'], member_path, im4p_path)
        data = decompress_kernelcache(im4p_path.read_bytes())
        with tempfile.TemporaryDirectory(dir=cache_dir) as tmp:
            pending = Path(tmp) / 'kernelcache'
            pending.write_bytes(data)
            pending.replace(kc)
    return kc


def _pack_tar_gz(source_dir: Path, output: Path) -> None:
    output.parent.mkdir(parents=True, exist_ok=True)
    tmp = output.with_name(f'{output.name}.{os.getpid()}.tmp')
    try:
        with tarfile.open(tmp, 'w:gz') as archive:
            for path in sorted(source_dir.rglob('*')):
                rel = path.relative_to(source_dir).as_posix()
                info = archive.gettarinfo(str(path), arcname=rel)
                info.uid = info.gid = 0
                info.uname = info.gname = 'root'
                info.mtime = 0
                if info.isfile():
                    with path.open('rb') as stream:
                        archive.addfile(info, stream)
                else:
                    archive.addfile(info)
        tmp.replace(output)
    finally:
        tmp.unlink(missing_ok=True)


def _stage_board_manifest(
    board: str,
    release: dict,
    source_image: Path,
    inspected: tuple[dict, list[dict]],
    kernel_sha: str,
    selected_names: list[str],
    bundle_map: dict[str, Path],
    driver_bindings: dict[str, dict[str, int]],
    dest_dir: Path,
    *,
    debug: bool = False,
    replaced_native: set[str] | None = None,
) -> dict:
    plan = driver_plan(board, ios=release['version'], selected=selected_names)
    roots = [name for name in plan['roots'] if name not in (replaced_native or ())]
    bundles = [bundle_map[name] for name in selected_names]
    dest_dir.mkdir(parents=True, exist_ok=True)
    record = prepare(source_image, dest_dir, bundles, roots, dry_run=True, inspected=inspected)

    symbols: dict[str, int] = {}
    for name in selected_names:
        for sym, addr in driver_bindings.get(name, {}).items():
            if sym in symbols and symbols[sym] != addr:
                raise ValueError(f'Conflicting native binding: {sym}')
            symbols[sym] = addr
    bindings_rel = None
    if symbols:
        bindings_path = dest_dir / 'generated/native-symbols.txt'
        bindings_path.parent.mkdir(parents=True, exist_ok=True)
        bindings_path.write_text(''.join(f'{addr:x},{sym}\n' for sym, addr in sorted(symbols.items())))
        bindings_rel = 'generated/native-symbols.txt'

    portable_plan = {
        **plan,
        'ipsw': None,
        'source': None,
        'output_directory': None,
    }
    members = {member['bundle'] for member in record['members']}
    record.update(
        board=plan['board'],
        ios=plan['ios'],
        build=plan['build'],
        driver_plan=portable_plan,
        status='drivers-packaged',
        source=None,
        kernel=None,
        kernel_sha256=kernel_sha,
        bindings=bindings_rel,
        kexts='kexts.txt',
        **manifest_metadata(members, context.board_profile(plan['board'], release['version'])),
    )
    if debug:
        record['usb_debug_peripheral'] = True
    (dest_dir / 'platform-manifest.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def pack_ios(
    ios: str | None,
    output_dir: Path,
    *,
    source: Path | None = None,
    boards: list[str] | None = None,
    with_debug: bool = True,
    jobs: int = 4,
) -> dict:
    """Compile kexts once per kernel source and package portable board manifests."""
    ctx = context.activate(ios)
    release = ctx.release
    kernel_stripped = ctx.build / 'output' / ctx.kernel_file
    kernel_unstripped = ctx.build / 'output' / (ctx.kernel_file + '.unstripped')
    verification = ctx.build / 'output' / f'verification-{ctx.target.lower()}.json'
    if not kernel_stripped.is_file() or not kernel_unstripped.is_file():
        raise FileNotFoundError(
            f'Missing compiled kernel under {ctx.build / "output"}; run ./project.sh --ios {release["version"]} build kernel first'
        )

    kernel_sha = digest(kernel_stripped)
    kernel_unstripped_sha = digest(kernel_unstripped)

    all_profiles = context.board_profiles(release['version'])
    board_list = [b.lower() for b in (boards or list(all_profiles))]
    for b in board_list:
        if b not in all_profiles:
            raise ValueError(f'Unknown board: {b}')

    groups = {}
    for board in board_list:
        key = None if source else all_profiles[board]['roles']['kernel']
        groups.setdefault(key, []).append(board)

    output_dir = output_dir.expanduser().resolve()
    output_dir.mkdir(parents=True, exist_ok=True)

    def stage_group(key, members):
        source_image = source.expanduser().resolve() if source else fetch_mother_kernelcache(
            release['version'], board=members[0])
        plans = {b: driver_plan(b, ios=release['version']) for b in members}
        all_drivers = sorted({d for plan in plans.values() for d in plan['drivers']})
        group_work = work / key if len(groups) > 1 else work
        bundle_root = stage / 'providers' / key if len(groups) > 1 else stage
        compile_dir = group_work / 'compile'
        compile_dir.mkdir(parents=True)
        bundles, bindings, _ = compile_kexts(source_image, kernel_unstripped, compile_dir, all_drivers, jobs=jobs)
        report = source_link_report(source_image, kernel_unstripped, compile_dir, bundles, bindings)
        if report['unresolved_symbols']:
            raise RuntimeError(
                f'Unresolved kext symbols ({len(report["unresolved_symbols"])}): {report["unresolved_symbols"][:10]}'
            )

        cfg = configuration()
        entries = source_entries(cfg, all_drivers, release['version'])
        bundle_map = {entry['name']: bundle for entry, bundle in zip(entries, bundles, strict=True)}
        driver_bindings: dict[str, dict[str, int]] = {}
        for entry in entries:
            sym_file = compile_dir / 'generated' / f'{entry["name"]}-family-symbols.txt'
            if sym_file.is_file():
                lines = imported_bindings([bundle_map[entry['name']]], [sym_file]).splitlines()
                driver_bindings[entry['name']] = {
                    sym: int(addr, 16) for addr, sym in (line.split(',', 1) for line in lines)
                }

        debug_bundle = None
        debug_bindings: dict[str, int] = {}
        debug_replaced: set[str] = set()
        if with_debug:
            dbg_dir = group_work / 'compile-debug'
            dbg_dir.mkdir()
            dbg_bundles, dbg_bindings, _ = compile_kexts(
                source_image, kernel_unstripped, dbg_dir, ['A7DebugUSB'], jobs=jobs
            )
            dbg_report = source_link_report(source_image, kernel_unstripped, dbg_dir, dbg_bundles, dbg_bindings)
            if dbg_report['unresolved_symbols']:
                raise RuntimeError(f'Unresolved A7DebugUSB symbols: {dbg_report["unresolved_symbols"][:10]}')
            dbg_entry = source_entries(cfg, ['A7DebugUSB'], release['version'])[0]
            variant = dbg_entry['variants']['peripheral']
            debug_replaced = set(variant['replaces_native'])
            debug_bundle = dbg_bundles[0]
            info_path = debug_bundle / 'Info.plist'
            info = plistlib.loads(info_path.read_bytes())
            for personality_name, changes in variant['personality_overrides'].items():
                personality = info['IOKitPersonalities'][personality_name]
                personality.update(changes['set'])
                for prop in changes['remove']:
                    personality.pop(prop)
            info_path.write_bytes(plistlib.dumps(info))
            cand = dbg_dir / 'generated/A7DebugUSB-family-symbols.txt'
            if cand.is_file():
                lines = imported_bindings([debug_bundle], [cand]).splitlines()
                debug_bindings = {sym: int(addr, 16) for addr, sym in (line.split(',', 1) for line in lines)}

        kexts_stage = bundle_root / 'kexts'
        kexts_stage.mkdir(parents=True)
        for bundle in bundles:
            shutil.copytree(bundle, kexts_stage / bundle.name)
        if debug_bundle is not None:
            dbg_kexts = bundle_root / 'kexts-debug'
            dbg_kexts.mkdir()
            shutil.copytree(debug_bundle, dbg_kexts / debug_bundle.name)

        inspected = inspect_kernelcache(source_image)
        for board in members:
            selected = plans[board]['drivers']
            _stage_board_manifest(
                board,
                release,
                source_image,
                inspected,
                kernel_unstripped_sha,
                selected,
                bundle_map,
                driver_bindings,
                stage / 'boards' / board,
            )
            if debug_bundle is not None:
                dbg_selected = list(dict.fromkeys([*selected, 'A7DebugUSB']))
                dbg_bmap = {**bundle_map, 'A7DebugUSB': debug_bundle}
                dbg_smap = {**driver_bindings, 'A7DebugUSB': debug_bindings}
                _stage_board_manifest(
                    board,
                    release,
                    source_image,
                    inspected,
                    kernel_unstripped_sha,
                    dbg_selected,
                    dbg_bmap,
                    dbg_smap,
                    stage / 'boards' / f'{board}-debug',
                    debug=True,
                    replaced_native=debug_replaced,
                )
        return digest(source_image)

    with tempfile.TemporaryDirectory(prefix=f'prebuilt-ios{release["version"]}-') as tmp:
        work = Path(tmp)
        stage = work / 'stage'
        (stage / 'kernel').mkdir(parents=True)
        shutil.copy2(kernel_stripped, stage / 'kernel' / kernel_stripped.name)
        shutil.copy2(kernel_unstripped, stage / 'kernel' / kernel_unstripped.name)
        if verification.is_file():
            shutil.copy2(verification, stage / 'kernel' / verification.name)

        source_hashes = {key: stage_group(key, members) for key, members in groups.items()}

        built_at = datetime.now(timezone.utc).strftime('%Y-%m-%dT%H:%M:%SZ')
        git_sha = _git_sha()
        inner_manifest = {
            'schema': 1,
            'ios': release['version'],
            'build': release['build'],
            'xnu': release['xnu'],
            'darwin': release['darwin'],
            'sdk': release['sdk'],
            'git_sha': git_sha,
            'built_at': built_at,
            'kernel_file': ctx.kernel_file,
            'kernel_sha256': kernel_sha,
            'kernel_unstripped_sha256': kernel_unstripped_sha,
            'kernel_sources_sha256': kernel_sources_digest(release['version']),
            'board_driver_sources_sha256': {
                board + ('-debug' if debug else ''): driver_sources_digest(board, release, debug=debug)
                for board in board_list for debug in ((False, True) if with_debug else (False,))
            },
            'boards': board_list,
            'has_debug': with_debug,
        }
        if len(groups) == 1:
            inner_manifest['mother_source_sha256'] = next(iter(source_hashes.values()))
        else:
            inner_manifest['kernel_source_sha256'] = source_hashes
            inner_manifest['board_kernel_sources'] = {b: k for k, members in groups.items() for b in members}
        (stage / 'manifest.json').write_text(json.dumps(inner_manifest, indent=2) + '\n')

        tar_path = output_dir / archive_name(release['version'])
        _pack_tar_gz(stage, tar_path)
        meta = {
            **inner_manifest,
            'archive': tar_path.name,
            'bytes': tar_path.stat().st_size,
            'sha256': digest(tar_path),
        }
        meta_path = output_dir / f'a7-updraft-prebuilt-ios{release["version"]}.json'
        meta_path.write_text(json.dumps(meta, indent=2) + '\n')
        return meta


def build_index(
    meta_paths: list[Path],
    output_dir: Path,
    *,
    repo: str | None = None,
    tag: str | None = None,
    existing_manifest: Path | None = None,
) -> dict:
    """Merge per-iOS build metadata JSONs into prebuilt-manifest.json and SHA256SUMS."""
    output_dir = output_dir.expanduser().resolve()
    output_dir.mkdir(parents=True, exist_ok=True)
    releases_map: dict[str, dict] = {}
    if existing_manifest and existing_manifest.is_file():
        prev = json.loads(existing_manifest.read_text())
        releases_map.update(prev.get('releases', {}))

    for path in sorted(meta_paths):
        entry = json.loads(path.read_text())
        releases_map[entry['ios']] = entry

    index = {
        'schema': 1,
        'repo': repo_name(repo),
        'tag': release_tag(tag),
        'updated_at': datetime.now(timezone.utc).strftime('%Y-%m-%dT%H:%M:%SZ'),
        'releases': dict(sorted(releases_map.items())),
    }
    (output_dir / MANIFEST_NAME).write_text(json.dumps(index, indent=2) + '\n')
    sums = [f"{entry['sha256']}  {entry['archive']}\n" for entry in index['releases'].values()]
    (output_dir / 'SHA256SUMS').write_text(''.join(sums))
    return index


def _http_get_bytes(url: str, *, timeout: int = 20) -> bytes:
    req = urllib.request.Request(url, headers={'User-Agent': 'a7-updraft'})
    with urllib.request.urlopen(req, timeout=timeout) as resp:
        return resp.read()


def _download_file(url: str, dest: Path) -> None:
    dest.parent.mkdir(parents=True, exist_ok=True)
    part = dest.with_name(f'{dest.name}.{os.getpid()}.part')
    curl = shutil.which('curl')
    try:
        if curl:
            subprocess.run(
                [curl, '-fLsS', '--retry', '3', '--connect-timeout', '20', '-o', str(part), url],
                check=True,
            )
        else:
            req = urllib.request.Request(url, headers={'User-Agent': 'a7-updraft'})
            with urllib.request.urlopen(req, timeout=60) as resp, part.open('wb') as dst:
                shutil.copyfileobj(resp, dst, length=1024 * 1024)
        part.replace(dest)
    finally:
        part.unlink(missing_ok=True)


def fetch_remote_manifest(repo: str | None = None, tag: str | None = None) -> dict:
    url = f'{release_base_url(repo, tag)}/{MANIFEST_NAME}'
    data = _http_get_bytes(url)
    return json.loads(data.decode('utf-8'))


def _read_record(path: Path) -> dict:
    try:
        return json.loads(path.read_text())
    except (OSError, ValueError):
        return {}


def _kernel_state(ctx, remote: dict) -> tuple[str, str | None, bool]:
    output = ctx.build / 'output'
    stripped = output / ctx.kernel_file
    symbols = output / (ctx.kernel_file + '.unstripped')
    symbols_sha = digest(symbols) if symbols.is_file() else None
    if not stripped.is_file() or not symbols_sha:
        return 'missing', symbols_sha, False
    stripped_sha = digest(stripped)

    def matches(record, require_both=False):
        checks = []
        if record.get('kernel_sha256'):
            checks.append(record['kernel_sha256'] == stripped_sha)
        if record.get('kernel_unstripped_sha256'):
            checks.append(record['kernel_unstripped_sha256'] == symbols_sha)
        return bool(checks) and all(checks) if not require_both else len(checks) == 2 and all(checks)

    origin = _read_record(output / 'kernel-origin.json')
    receipt = _read_record(output / 'prebuilt-receipt.json')
    if origin.get('origin') == 'local':
        if (origin.get('kernel_sha256') or origin.get('kernel_unstripped_sha256')) and not matches(origin):
            return 'modified', symbols_sha, matches(remote, True)
        return 'local', symbols_sha, matches(remote, True)
    if origin.get('origin') == 'prebuilt' or (not origin and receipt):
        recorded_ok = matches(receipt, True) and (
            not (origin.get('kernel_sha256') or origin.get('kernel_unstripped_sha256')) or matches(origin)
        )
        return ('prebuilt' if recorded_ok else 'modified'), symbols_sha, matches(remote, True)
    return 'local', symbols_sha, matches(remote)


def _driver_state(directory: Path, kernel_sha: str | None, remote: dict) -> tuple[str, bool]:
    manifest = directory / 'platform-manifest.json'
    if not manifest.is_file():
        return 'missing', False
    record = _read_record(manifest)
    if record.get('origin') != 'prebuilt':
        return 'local', False
    files = record.get('prebuilt_files')
    canonical = {key: value for key, value in record.items()
                 if key != 'origin' and not key.startswith('prebuilt_')}
    manifest_sha = hashlib.sha256(json.dumps(canonical, sort_keys=True, separators=(',', ':')).encode()).hexdigest()
    if (not kernel_sha or record.get('kernel_sha256') != kernel_sha or not files
            or files != packaged_files(directory, record)
            or record.get('prebuilt_manifest_sha256') != manifest_sha
            or any(p != manifest and p.relative_to(directory).as_posix() not in files
                   for p in directory.rglob('*') if p.is_file())):
        return 'modified', False
    return 'prebuilt', (kernel_sha == remote.get('kernel_unstripped_sha256')
                        and record.get('prebuilt_archive_sha256') == remote.get('sha256'))


def inspect_local_state(ios: str, board: str | None = None, *, with_debug: bool = False,
                        remote_entry: dict | None = None) -> dict:
    ctx = context.activate(ios)
    base = ROOT / context.board_profile(board or ctx.default_board, ios)['workspace']
    remote = remote_entry or {}
    origin, kernel_sha, matches = _kernel_state(ctx, remote)
    result = {'kernel_origin': origin, 'matches_remote': {'kernel': matches}}
    for name in ('drivers', 'drivers-debug'):
        if name == 'drivers-debug' and not with_debug and not (base / name).exists():
            continue
        key = name.replace('-', '_')
        result[key + '_origin'], result['matches_remote'][key] = _driver_state(base / name, kernel_sha, remote)
    return result


def _invalidate_kc(base: Path, board: str, debug: bool) -> None:
    workspace = base / 'debug-kc' if debug else base
    (workspace / 'output' / f'kernelcache.{board}.inputs.json').unlink(missing_ok=True)


def _install_board_drivers(stage: Path, board: str, ios: str, receipt: dict, *, debug: bool = False) -> Path:
    board_key = f'{board}-debug' if debug else board
    src_board = stage / 'boards' / board_key
    base = ROOT / context.board_profile(board, ios)['workspace']
    target = base / ('drivers-debug' if debug else 'drivers')
    tmp = target.with_name(f'{target.name}.{os.getpid()}.tmp')
    if tmp.exists():
        shutil.rmtree(tmp)
    try:
        shutil.copytree(src_board, tmp)
        record = json.loads((tmp / 'platform-manifest.json').read_text())
        canonical = hashlib.sha256(json.dumps(record, sort_keys=True, separators=(',', ':')).encode()).hexdigest()
        providers = receipt.get('board_kernel_sources')
        bundle_root = stage / 'providers' / providers[board] if providers else stage
        kexts_list = (tmp / 'kexts.txt').read_text().splitlines()
        for filename, member in zip(kexts_list, record['members'], strict=True):
            if member['source'] != 'rebuilt':
                continue
            src_kext = (
                bundle_root / 'kexts-debug' / filename
                if debug and (bundle_root / 'kexts-debug' / filename).is_dir()
                else bundle_root / 'kexts' / filename
            )
            if not src_kext.is_dir():
                raise ValueError(f'Prebuilt archive is missing kext bundle {filename}')
            shutil.copytree(src_kext, tmp / filename)
        record.update(origin='prebuilt', prebuilt_archive_sha256=receipt['archive_sha256'],
                      prebuilt_git_sha=receipt.get('git_sha'), prebuilt_manifest_sha256=canonical,
                      prebuilt_files=packaged_files(tmp, record))
        (tmp / 'platform-manifest.json').write_text(json.dumps(record, indent=2) + '\n')
        _invalidate_kc(base, board, debug)
        if target.exists():
            shutil.rmtree(target)
        target.parent.mkdir(parents=True, exist_ok=True)
        tmp.replace(target)
    finally:
        if tmp.exists():
            shutil.rmtree(tmp)
    return target


def install_archive(
    archive: Path,
    ios: str | None = None,
    *,
    board: str | None = None,
    with_debug: bool = False,
    install_kernel: bool = True,
    install_drivers: bool = True,
    install_native: bool = True,
) -> dict:
    """Install selected kernel and driver outputs from one verified archive."""
    with tempfile.TemporaryDirectory(prefix='a7-prebuilt-unpack-') as tmp:
        stage = Path(tmp)
        with tarfile.open(archive, 'r:gz') as tar:
            tar.extractall(stage, filter='data')
        inner = json.loads((stage / 'manifest.json').read_text())
        ctx = context.activate(ios or inner['ios'])
        version = ctx.release['version']
        if inner['ios'] != version:
            raise ValueError(f'Prebuilt archive is for iOS {inner["ios"]}, expected {version}')

        kernels = (ctx.kernel_file, ctx.kernel_file + '.unstripped')
        out_dir = ctx.build / 'output'
        boards = inner.get('boards', ())
        target = board.lower() if board else None
        packages = []
        if install_drivers:
            for b in ([target] if target else boards):
                for debug, enabled_mode in ((False, install_native), (True, with_debug)):
                    if not enabled_mode:
                        continue
                    key = b + ('-debug' if debug else '')
                    if not (stage / 'boards' / key / 'platform-manifest.json').is_file():
                        raise ValueError(f'Prebuilt archive is missing board {key}')
                    packages.append((b, debug))

        receipt = {**inner, 'archive': archive.name, 'archive_sha256': digest(archive),
                   'kernel_updated': False, 'installed_drivers': {}}
        previous_kernel = out_dir / (ctx.kernel_file + '.unstripped')
        previous_kernel_sha = digest(previous_kernel) if previous_kernel.is_file() else None
        kernel_will_update = install_kernel and any(
            (stage / 'kernel' / name).is_file()
            and (not (out_dir / name).is_file() or digest(out_dir / name) != digest(stage / 'kernel' / name))
            for name in kernels
        )
        sibling_packages = []
        if install_drivers and target and kernel_will_update and previous_kernel_sha:
            for sibling, profile in context.board_profiles(version).items():
                if sibling == target:
                    continue
                sibling_base = ROOT / profile['workspace']
                for debug in (False, True):
                    if debug and not inner.get('has_debug'):
                        continue
                    directory = sibling_base / ('drivers-debug' if debug else 'drivers')
                    if _driver_state(directory, previous_kernel_sha, {})[0] == 'prebuilt':
                        sibling_packages.append((sibling, debug))
        if install_kernel:
            for name in kernels:
                if not (stage / 'kernel' / name).is_file():
                    raise ValueError(f'Prebuilt archive is missing kernel/{name}')
            out_dir.mkdir(parents=True, exist_ok=True)
            for name in (*kernels, f'verification-{ctx.target.lower()}.json'):
                src = stage / 'kernel' / name
                dst = out_dir / name
                if src.is_file() and (not dst.is_file() or digest(dst) != digest(src)):
                    tmp_dst = dst.with_name(f'{name}.{os.getpid()}.tmp')
                    shutil.copy2(src, tmp_dst)
                    tmp_dst.replace(dst)
                    if name in kernels:
                        receipt['kernel_updated'] = True
            origin = {key: receipt.get(key) for key in
                      ('archive_sha256', 'git_sha', 'kernel_sha256', 'kernel_unstripped_sha256')}
            (out_dir / 'kernel-origin.json').write_text(json.dumps({'origin': 'prebuilt', **origin}, indent=2) + '\n')

        if receipt['kernel_updated']:
            for b, profile in context.board_profiles(version).items():
                base = ROOT / profile['workspace']
                for debug in (False, True):
                    _invalidate_kc(base, b, debug)
            packages.extend(sibling_packages)

        for b, debug in packages:
            directory = _install_board_drivers(stage, b, version, receipt, debug=debug)
            receipt['installed_drivers'][b + ('-debug' if debug else '')] = str(directory)
        if install_kernel:
            (out_dir / 'prebuilt-receipt.json').write_text(json.dumps(receipt, indent=2) + '\n')
        return receipt


def ensure_prebuilt(
    ios: str | None = None,
    *,
    board: str | None = None,
    with_debug: bool = False,
    install_kernel: bool = True,
    install_drivers: bool = True,
    install_native: bool = True,
    remote_entry: dict | None = None,
    force: bool = False,
    repo: str | None = None,
    tag: str | None = None,
) -> dict:
    """Fetch the latest prebuilt archive from GitHub Releases and install kernel + kexts."""
    ctx = context.activate(ios)
    version = ctx.release['version']
    entry = remote_entry or fetch_remote_manifest(repo, tag).get('releases', {}).get(version)
    if not entry:
        raise ValueError(f'No prebuilt release entry found for iOS {version}')

    PREBUILT_CACHE.mkdir(parents=True, exist_ok=True)
    cached = PREBUILT_CACHE / entry['archive']
    downloaded = False
    if force or not cached.is_file() or digest(cached) != entry['sha256']:
        url = f'{release_base_url(repo, tag)}/{entry["archive"]}'
        _download_file(url, cached)
        actual = digest(cached)
        if actual != entry['sha256']:
            cached.unlink(missing_ok=True)
            raise ValueError(
                f'{entry["archive"]} SHA-256 mismatch (expected {entry["sha256"]}, got {actual})'
            )
        downloaded = True

    prev = _read_record(ctx.build / 'output/prebuilt-receipt.json')
    if not force and not downloaded and prev.get('archive_sha256') == entry['sha256']:
        origin, kernel_sha, matches = _kernel_state(ctx, entry)
        kernel_ok = not install_kernel or (origin == 'prebuilt' and matches)
        boards = [board.lower()] if board else None
        if install_drivers and boards is None:
            with tarfile.open(cached, 'r:gz') as tar:
                boards = json.load(tar.extractfile('manifest.json'))['boards']
        modes = [name for name, requested in (('drivers', install_native), ('drivers-debug', with_debug))
                 if requested]
        drivers_ok = not install_drivers or (boards and all(
            _driver_state(ROOT / context.board_profile(b, version)['workspace'] / mode, kernel_sha, entry)[1]
            for b in boards for mode in modes
        ))
        if kernel_ok and drivers_ok:
            return {**prev, 'downloaded': False, 'reused_cache': True}

    receipt = install_archive(cached, version, board=board, with_debug=with_debug,
                              install_kernel=install_kernel, install_drivers=install_drivers,
                              install_native=install_native)
    return {**receipt, 'downloaded': downloaded, 'reused_cache': not downloaded}


def drivers_ready(
    directory: Path,
    board: str,
    release: dict,
    kernel_sha: str,
    source_sha: str,
    *,
    debug: bool = False,
    check_plan: bool = True,
) -> bool:
    """Return True if a packaged drivers directory matches the target board, kernel, and mother ABI."""
    if _driver_state(directory, kernel_sha, {})[0] != 'prebuilt':
        return False
    record = _read_record(directory / 'platform-manifest.json')
    if (
        record.get('status') != 'drivers-packaged'
        or record.get('board') != board
        or record.get('ios') != release['version']
        or record.get('build') != release['build']
        or record.get('kernel_sha256') != kernel_sha
        or record.get('source_sha256') != source_sha
        or bool(record.get('usb_debug_peripheral')) != debug
    ):
        return False
    kexts_file = directory / (record.get('kexts') or 'kexts.txt')
    if not kexts_file.is_file():
        return False
    files = kexts_file.read_text().splitlines()
    members = record.get('members') or []
    if len(files) != len(members):
        return False
    for filename, member in zip(files, members):
        if member.get('source') == 'rebuilt' and not (directory / filename / 'Info.plist').is_file():
            return False
    bindings = record.get('bindings')
    if bindings and not (directory / bindings).is_file():
        return False
    if not check_plan:
        return True
    plan = driver_plan(board, ios=release['version'])
    selected = [*plan['drivers'], 'A7DebugUSB'] if debug else plan['drivers']
    entries = source_entries(configuration(), selected, release['version'])
    expected = {plistlib.loads(info_plist(entry).read_bytes())['CFBundleIdentifier'] for entry in entries}
    return (expected == {m['bundle'] for m in members if m['source'] == 'rebuilt'}
            and (record.get('driver_plan') or {}).get('roots') == plan['roots'])


def status(ios: str | None = None, board: str | None = None, *, repo: str | None = None, tag: str | None = None) -> dict:
    ctx = context.activate(ios)
    version = ctx.release['version']
    receipt_path = ctx.build / 'output/prebuilt-receipt.json'
    local = _read_record(receipt_path) or None
    board = (board or ctx.default_board).lower()
    remote = None
    remote_error = None
    try:
        remote = fetch_remote_manifest(repo, tag).get('releases', {}).get(version)
    except (OSError, urllib.error.URLError, http.client.HTTPException, ValueError) as err:
        remote_error = str(err)
    debug_present = (ROOT / context.board_profile(board, version)['workspace'] / 'drivers-debug').exists()
    state = inspect_local_state(version, board, with_debug=debug_present, remote_entry=remote)
    return {
        'ios': version,
        'board': board,
        **state,
        'source_diverged': source_divergence(version, board, remote) if remote else None,
        'enabled': enabled(),
        'release_url': release_base_url(repo, tag),
        'local': local,
        'remote': remote,
        'remote_error': remote_error,
        'up_to_date': bool(local and remote and local.get('archive_sha256') == remote.get('sha256')
                           and state['kernel_origin'] == 'prebuilt'
                           and state['matches_remote']['kernel']
                           and state['matches_remote']['drivers']
                           and (state.get('drivers_debug_origin') is None
                                or state['matches_remote'].get('drivers_debug', False))),
    }


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(prog='./project.sh prebuilt', description=__doc__)
    sub = parser.add_subparsers(dest='action', required=True)

    p_fetch = sub.add_parser('fetch', help='download and install latest prebuilt kernel and kexts')
    p_fetch.add_argument('--board', help='board identifier (default: install all boards)')
    p_fetch.add_argument('--debug', action='store_true', help='also install A7DebugUSB peripheral driver package')
    p_fetch.add_argument('--force', action='store_true', help='re-download and reinstall even if up to date')
    p_fetch.add_argument('--repo', help='GitHub repository (owner/name)')
    p_fetch.add_argument('--tag', help='GitHub release tag')

    p_status = sub.add_parser('status', help='compare local and latest remote prebuilt builds')
    p_status.add_argument('--board')
    p_status.add_argument('--repo')
    p_status.add_argument('--tag')

    p_install = sub.add_parser('install', help='install from a local prebuilt tar.gz archive')
    p_install.add_argument('archive', type=Path)
    p_install.add_argument('--board')
    p_install.add_argument('--debug', action='store_true')

    p_kc = sub.add_parser('fetch-mother-kc', help='fetch decompressed kernel role image via pzb')
    p_kc.add_argument('--output', type=Path)
    p_kc.add_argument('--board')

    p_pack = sub.add_parser('pack', help='compile kexts and package prebuilt tar.gz for the selected iOS')
    p_pack.add_argument('--output-directory', type=Path, required=True)
    p_pack.add_argument('--source', type=Path, help='decompressed mother kernelcache')
    p_pack.add_argument('--board', action='append', help='board to include (repeatable; default: all)')
    p_pack.add_argument('--no-debug', action='store_true', help='omit A7DebugUSB peripheral debug package')
    p_pack.add_argument('-j', '--jobs', type=int, default=context.JOBS)

    p_idx = sub.add_parser('index', help='generate prebuilt-manifest.json and SHA256SUMS')
    p_idx.add_argument('--output-directory', type=Path, required=True)
    p_idx.add_argument('--repo')
    p_idx.add_argument('--tag')
    p_idx.add_argument('--existing-manifest', type=Path)
    p_idx.add_argument('metadata', type=Path, nargs='+')

    args = parser.parse_args(argv)
    ios = os.environ.get('A7_IOS_TARGET') or context.RELEASE['version']
    if args.action == 'fetch':
        result = ensure_prebuilt(
            ios, board=args.board, with_debug=args.debug, force=args.force, repo=args.repo, tag=args.tag
        )
    elif args.action == 'status':
        result = status(ios, args.board, repo=args.repo, tag=args.tag)
    elif args.action == 'install':
        result = install_archive(args.archive.expanduser().resolve(), ios, board=args.board, with_debug=args.debug)
    elif args.action == 'fetch-mother-kc':
        path = fetch_mother_kernelcache(ios, args.output, board=args.board)
        result = {'ios': ios, 'kernelcache': str(path), 'sha256': digest(path)}
    elif args.action == 'pack':
        result = pack_ios(
            ios,
            args.output_directory,
            source=args.source,
            boards=args.board,
            with_debug=not args.no_debug,
            jobs=args.jobs,
        )
    else:
        result = build_index(
            args.metadata,
            args.output_directory,
            repo=args.repo,
            tag=args.tag,
            existing_manifest=args.existing_manifest,
        )
    print(json.dumps(result, indent=2))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
