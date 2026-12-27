"""Package, index, and fetch prebuilt A7 XNU kernels and rebuilt kexts."""
from __future__ import annotations

import argparse
from datetime import datetime, timezone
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
    prepare,
    source_entries,
    source_link_report,
)
from project.build.ipsw import decompress_kernelcache, mother_kernelcache
from project.build.native import digest
from project.build.releases import validate_ipsw_manifest
from project.device.ipsw import MOTHER_PRODUCT, lookup_online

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


def fetch_mother_kernelcache(ios: str | None = None, output: Path | None = None) -> Path:
    """Obtain the decompressed mother iPad5,1 kernelcache from local IPSW or Apple CDN via pzb."""
    ctx = context.activate(ios)
    release = ctx.release
    if Path(release['ipsw']).is_file():
        kc = mother_kernelcache(release['version'])
        if output is not None and output.resolve() != kc.resolve():
            output.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(kc, output)
            return output.resolve()
        return kc

    pzb = context.DEPS / 'sshrd/Linux/pzb'
    if not pzb.is_file():
        raise RuntimeError(f'Missing {pzb}; run ./project.sh --ios {release["version"]} bootstrap first')
    board = release['mother_board']
    build_id = release.get('build') or release['version']
    cache_dir = ROOT / 'build/firmware' / build_id / f'{board}-remote'
    kc = cache_dir / 'kernelcache'
    if not kc.is_file():
        cache_dir.mkdir(parents=True, exist_ok=True)
        info = lookup_online(MOTHER_PRODUCT, release['version'], release.get('build'))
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
    if output is not None and output.resolve() != kc.resolve():
        output.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(kc, output)
        return output.resolve()
    return kc


def _pack_tar_gz(source_dir: Path, output: Path) -> None:
    output.parent.mkdir(parents=True, exist_ok=True)
    tmp = output.with_suffix(output.suffix + '.tmp')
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
    """Compile all unique kexts once and package kernel + portable board manifests into a tar.gz."""
    ctx = context.activate(ios)
    release = ctx.release
    kernel_stripped = ctx.build / 'output' / ctx.kernel_file
    kernel_unstripped = ctx.build / 'output' / (ctx.kernel_file + '.unstripped')
    verification = ctx.build / 'output' / f'verification-{ctx.target.lower()}.json'
    if not kernel_stripped.is_file() or not kernel_unstripped.is_file():
        raise FileNotFoundError(
            f'Missing compiled kernel under {ctx.build / "output"}; run ./project.sh --ios {release["version"]} build kernel first'
        )

    source_image = source.expanduser().resolve() if source else fetch_mother_kernelcache(release['version'])
    source_sha = digest(source_image)
    kernel_sha = digest(kernel_stripped)
    kernel_unstripped_sha = digest(kernel_unstripped)

    all_profiles = context.board_profiles(release['version'])
    board_list = [b.lower() for b in (boards or list(all_profiles))]
    for b in board_list:
        if b not in all_profiles:
            raise ValueError(f'Unknown board: {b}')

    plans = {b: driver_plan(b, ios=release['version']) for b in board_list}
    all_drivers = sorted({d for plan in plans.values() for d in plan['drivers']})

    output_dir = output_dir.expanduser().resolve()
    output_dir.mkdir(parents=True, exist_ok=True)

    with tempfile.TemporaryDirectory(prefix=f'prebuilt-ios{release["version"]}-') as tmp:
        work = Path(tmp)
        compile_dir = work / 'compile'
        compile_dir.mkdir()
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
            dbg_dir = work / 'compile-debug'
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
            for key, changes in variant['personality_overrides'].items():
                personality = info['IOKitPersonalities'][key]
                personality.update(changes['set'])
                for prop in changes['remove']:
                    personality.pop(prop)
            info_path.write_bytes(plistlib.dumps(info))
            cand = dbg_dir / 'generated/A7DebugUSB-family-symbols.txt'
            if cand.is_file():
                lines = imported_bindings([debug_bundle], [cand]).splitlines()
                debug_bindings = {sym: int(addr, 16) for addr, sym in (line.split(',', 1) for line in lines)}

        stage = work / 'stage'
        (stage / 'kernel').mkdir(parents=True)
        shutil.copy2(kernel_stripped, stage / 'kernel' / kernel_stripped.name)
        shutil.copy2(kernel_unstripped, stage / 'kernel' / kernel_unstripped.name)
        if verification.is_file():
            shutil.copy2(verification, stage / 'kernel' / verification.name)

        kexts_stage = stage / 'kexts'
        kexts_stage.mkdir()
        for bundle in bundles:
            shutil.copytree(bundle, kexts_stage / bundle.name)
        if debug_bundle is not None:
            dbg_kexts = stage / 'kexts-debug'
            dbg_kexts.mkdir()
            shutil.copytree(debug_bundle, dbg_kexts / debug_bundle.name)

        inspected = inspect_kernelcache(source_image)
        for board in board_list:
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
            'mother_source_sha256': source_sha,
            'boards': board_list,
            'has_debug': debug_bundle is not None,
        }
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
    part = dest.with_suffix(dest.suffix + '.part')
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


def _install_board_drivers(stage: Path, board: str, ios: str, *, debug: bool = False) -> Path | None:
    board_key = f'{board}-debug' if debug else board
    src_board = stage / 'boards' / board_key
    if not src_board.is_dir():
        return None
    profile = context.board_profile(board, ios)
    target = ROOT / profile['workspace'] / ('drivers-debug' if debug else 'drivers')
    tmp = target.with_name(target.name + '.prebuilt.tmp')
    if tmp.exists():
        shutil.rmtree(tmp)
    try:
        shutil.copytree(src_board, tmp)
        record = json.loads((tmp / 'platform-manifest.json').read_text())
        kexts_list = (tmp / 'kexts.txt').read_text().splitlines()
        for filename, member in zip(kexts_list, record['members'], strict=True):
            if member['source'] != 'rebuilt':
                continue
            src_kext = (
                stage / 'kexts-debug' / filename
                if debug and (stage / 'kexts-debug' / filename).is_dir()
                else stage / 'kexts' / filename
            )
            if not src_kext.is_dir():
                raise ValueError(f'Prebuilt archive is missing kext bundle {filename}')
            shutil.copytree(src_kext, tmp / filename)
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
) -> dict:
    """Install kernel and board driver packages from a local prebuilt tar.gz archive."""
    with tempfile.TemporaryDirectory(prefix='a7-prebuilt-unpack-') as tmp:
        stage = Path(tmp)
        with tarfile.open(archive, 'r:gz') as tar:
            tar.extractall(stage, filter='data')
        inner = json.loads((stage / 'manifest.json').read_text())
        version = ios or inner['ios']
        ctx = context.activate(version)
        if inner['ios'] != ctx.release['version']:
            raise ValueError(f'Prebuilt archive is for iOS {inner["ios"]}, expected {ctx.release["version"]}')

        out_dir = ctx.build / 'output'
        out_dir.mkdir(parents=True, exist_ok=True)
        kernel_updated = False
        for name in (ctx.kernel_file, ctx.kernel_file + '.unstripped', f'verification-{ctx.target.lower()}.json'):
            src = stage / 'kernel' / name
            if not src.is_file():
                continue
            dst = out_dir / name
            if not dst.is_file() or digest(dst) != digest(src):
                tmp_dst = dst.with_name(dst.name + '.tmp')
                shutil.copy2(src, tmp_dst)
                tmp_dst.replace(dst)
                if name.startswith(ctx.kernel_file):
                    kernel_updated = True

        boards_to_install = [board.lower()] if board else list(inner.get('boards', ()))
        installed_dirs: dict[str, str] = {}
        for b in boards_to_install:
            native_dir = _install_board_drivers(stage, b, version, debug=False)
            if native_dir is not None:
                installed_dirs[b] = str(native_dir)
            if with_debug and inner.get('has_debug'):
                debug_dir = _install_board_drivers(stage, b, version, debug=True)
                if debug_dir is not None:
                    installed_dirs[f'{b}-debug'] = str(debug_dir)

        receipt = {
            **inner,
            'archive': archive.name,
            'archive_sha256': digest(archive),
            'kernel_updated': kernel_updated,
            'installed_drivers': installed_dirs,
        }
        (out_dir / 'prebuilt-receipt.json').write_text(json.dumps(receipt, indent=2) + '\n')
        return receipt


def ensure_prebuilt(
    ios: str | None = None,
    *,
    board: str | None = None,
    with_debug: bool = False,
    force: bool = False,
    repo: str | None = None,
    tag: str | None = None,
) -> dict:
    """Fetch the latest prebuilt archive from GitHub Releases and install kernel + kexts."""
    ctx = context.activate(ios)
    version = ctx.release['version']
    manifest = fetch_remote_manifest(repo, tag)
    entry = manifest.get('releases', {}).get(version)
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

    receipt_path = ctx.build / 'output/prebuilt-receipt.json'
    target_board = board.lower() if board else None
    up_to_date = False
    if not force and not downloaded and receipt_path.is_file():
        try:
            prev = json.loads(receipt_path.read_text())
            stripped_path = ctx.build / 'output' / ctx.kernel_file
            unstripped_path = ctx.build / 'output' / (ctx.kernel_file + '.unstripped')
            kernel_ok = (
                stripped_path.is_file()
                and unstripped_path.is_file()
                and digest(unstripped_path) == entry['kernel_unstripped_sha256']
            )
            drivers_ok = True
            if target_board:
                prof = context.board_profile(target_board, version)
                base_ws = ROOT / prof['workspace']
                pm_path = base_ws / 'drivers/platform-manifest.json'
                drivers_ok = (
                    pm_path.is_file()
                    and json.loads(pm_path.read_text()).get('kernel_sha256') == entry['kernel_unstripped_sha256']
                )
                if with_debug and entry.get('has_debug'):
                    dbg_pm = base_ws / 'drivers-debug/platform-manifest.json'
                    drivers_ok = (
                        drivers_ok
                        and dbg_pm.is_file()
                        and json.loads(dbg_pm.read_text()).get('kernel_sha256') == entry['kernel_unstripped_sha256']
                    )
            up_to_date = (
                prev.get('archive_sha256') == entry['sha256']
                and kernel_ok
                and drivers_ok
            )
        except (OSError, ValueError):
            up_to_date = False

    if up_to_date:
        return {**json.loads(receipt_path.read_text()), 'downloaded': False, 'reused_cache': True}

    receipt = install_archive(cached, version, board=target_board, with_debug=with_debug)
    return {**receipt, 'downloaded': downloaded, 'reused_cache': not downloaded}


def drivers_ready(
    directory: Path,
    board: str,
    release: dict,
    kernel_sha: str,
    source_sha: str,
    *,
    debug: bool = False,
) -> bool:
    """Return True if a packaged drivers directory matches the target board, kernel, and mother ABI."""
    manifest_path = directory / 'platform-manifest.json'
    if not manifest_path.is_file():
        return False
    try:
        record = json.loads(manifest_path.read_text())
    except (OSError, ValueError):
        return False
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
    return True


def status(ios: str | None = None, board: str | None = None, *, repo: str | None = None, tag: str | None = None) -> dict:
    ctx = context.activate(ios)
    version = ctx.release['version']
    receipt_path = ctx.build / 'output/prebuilt-receipt.json'
    local = json.loads(receipt_path.read_text()) if receipt_path.is_file() else None
    remote = None
    remote_error = None
    try:
        remote = fetch_remote_manifest(repo, tag).get('releases', {}).get(version)
    except (OSError, urllib.error.URLError, ValueError) as err:
        remote_error = str(err)
    return {
        'ios': version,
        'board': (board or ctx.default_board).lower(),
        'enabled': enabled(),
        'release_url': release_base_url(repo, tag),
        'local': local,
        'remote': remote,
        'remote_error': remote_error,
        'up_to_date': bool(local and remote and local.get('archive_sha256') == remote.get('sha256')),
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

    p_kc = sub.add_parser('fetch-mother-kc', help='fetch decompressed mother iPad5,1 kernelcache via pzb')
    p_kc.add_argument('--output', type=Path)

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
        path = fetch_mother_kernelcache(ios, args.output)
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
