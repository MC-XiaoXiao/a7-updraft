"""IPSW inventory, online Apple CDN download (via IPSW.me metadata), and local import."""
from __future__ import annotations

import hashlib
import json
import os
from pathlib import Path
import plistlib
import shutil
import subprocess
import urllib.error
import urllib.request
from zipfile import BadZipFile, ZipFile

from project import ROOT
from project.build import context, releases
from project.i18n import tr

REGISTRY = json.loads((ROOT / 'boards/apple/A7.json').read_text())
BOARDS = REGISTRY['boards']

MOTHER_PRODUCT = 'iPad5,1'
MOTHER_NAME = 'iPad mini 4'
FAIRPLAY_PRODUCT = 'iPhone8,4'
FAIRPLAY_NAME = 'iPhone SE'


def _read_manifest(path: Path) -> dict | None:
    if not path.is_file():
        return None
    try:
        with ZipFile(path) as archive:
            return plistlib.loads(archive.read('BuildManifest.plist'))
    except (OSError, KeyError, BadZipFile, plistlib.InvalidFileException):
        return None


def _has_device_class(manifest: dict, device_class: str) -> bool:
    target = device_class.lower()
    return any(
        str(item.get('Info', {}).get('DeviceClass', '')).lower() == target
        for item in manifest.get('BuildIdentities', [])
    )


def _find_mother_ipsw(release: dict) -> Path | None:
    direct = Path(release['ipsw'])
    if direct.is_file():
        manifest = _read_manifest(direct)
        if manifest and _has_device_class(manifest, release['mother_board']):
            return direct
    fw_dir = releases.firmware_directory()
    if not fw_dir.is_dir():
        return None
    for path in sorted(fw_dir.glob(f"iPad_*_{release['version']}_*_Restore.ipsw")):
        manifest = _read_manifest(path)
        if not manifest or not _has_device_class(manifest, release['mother_board']):
            continue
        try:
            releases.validate_ipsw_manifest(manifest, release, path.name)
        except ValueError:
            continue
        return path
    return None


def _find_fairplay_ipsw(release: dict, board: str) -> Path | None:
    fw_dir = releases.firmware_directory()
    if not fw_dir.is_dir():
        return None
    for path in sorted(fw_dir.glob(f"iPhone_*_{release['version']}_*_Restore.ipsw")):
        manifest = _read_manifest(path)
        if not manifest or not _has_device_class(manifest, board):
            continue
        try:
            releases.validate_ipsw_manifest(manifest, release, path.name)
        except ValueError:
            continue
        return path
    return None


def required_ipsws(board: str, version: str, *, roles: tuple[str, ...] | None = None) -> list[dict]:
    """Return required target-version IPSW entries and their local presence."""
    board = board.lower()
    if board not in BOARDS:
        raise ValueError(tr(f'Unknown board: {board}', f'未知机型板型: {board}'))
    release = releases.ios_profile(version)

    profile = context.board_profile(board, version)
    if roles is None and (
        'rootfs_manifest' in profile or not str(profile.get('product', '')).startswith('iPhone')
    ):
        roles = ('mother',)
    specs = [
        {
            'role': 'mother',
            'label': tr(
                f"{MOTHER_NAME} Base IPSW (iOS {release['version']})",
                f"{MOTHER_NAME} 母版 IPSW (iOS {release['version']})",
            ),
            'product': MOTHER_PRODUCT,
            'device_class': release['mother_board'],
            'version': release['version'],
            'build': release.get('build'),
        },
        {
            'role': 'fairplay',
            'label': tr(
                f"{FAIRPLAY_NAME} Donor IPSW (iOS {release['version']})",
                f"{FAIRPLAY_NAME} 辅助 IPSW (iOS {release['version']})",
            ),
            'product': FAIRPLAY_PRODUCT,
            'device_class': release['donors']['phone']['board'],
            'version': release['version'],
            'build': release.get('build'),
        },
    ]
    if roles is not None:
        specs = [item for item in specs if item['role'] in roles]
    for item in specs:
        item['path'] = (_find_mother_ipsw(release) if item['role'] == 'mother'
                        else _find_fairplay_ipsw(release, item['device_class']))
        item['present'] = item['path'] is not None
    return specs


def lookup_online(product: str, version: str, build: str | None = None) -> dict:
    """Query IPSW.me API for the official Apple CDN URL and checksums."""
    url = f'https://api.ipsw.me/v4/device/{product}?type=ipsw'
    req = urllib.request.Request(url, headers={'User-Agent': 'a7-updraft'})
    try:
        with urllib.request.urlopen(req, timeout=15) as resp:
            data = json.loads(resp.read().decode('utf-8'))
    except (urllib.error.URLError, TimeoutError, OSError, json.JSONDecodeError) as err:
        raise RuntimeError(tr(
            f'Failed to query online firmware info ({product} iOS {version}): {err}',
            f'查询在线固件信息失败 ({product} iOS {version}): {err}',
        )) from err

    matches = [f for f in data.get('firmwares', []) if f.get('version') == version]
    if build:
        matches = [f for f in matches if f.get('buildid') == build]
    if not matches:
        raise ValueError(tr(
            f'No online iOS {version} firmware found for {product}; verify the version or import locally',
            f'未在线上找到 {product} 的 iOS {version} 固件，请确认版本号或选择自行导入',
        ))

    fw = matches[0]
    dl_url = fw.get('url')
    if not dl_url:
        raise ValueError(tr(
            f'Missing download URL for {product} iOS {version}',
            f'{product} iOS {version} 缺少下载地址',
        ))
    return {
        'product': product,
        'version': fw.get('version') or version,
        'build': fw.get('buildid') or build or '',
        'url': dl_url,
        'filename': dl_url.rsplit('/', 1)[-1],
        'filesize': int(fw.get('filesize') or 0),
        'sha256': (fw.get('sha256sum') or '').lower(),
        'sha1': (fw.get('sha1sum') or '').lower(),
    }


def validate_ipsw_file(path: Path, spec: dict, release: dict) -> dict:
    """Verify an IPSW zip's BuildManifest matches the target role, board, and version."""
    if not path.is_file():
        raise ValueError(tr(f'File does not exist: {path}', f'文件不存在: {path}'))
    manifest = _read_manifest(path)
    if manifest is None:
        raise ValueError(tr(
            f'Invalid IPSW file (missing BuildManifest.plist): {path.name}',
            f'不是有效的 IPSW 文件 (缺少 BuildManifest.plist): {path.name}',
        ))

    actual_ver = str(manifest.get('ProductVersion', ''))
    actual_build = str(manifest.get('ProductBuildVersion', ''))
    if not _has_device_class(manifest, spec['device_class']):
        raise ValueError(tr(
            f'{path.name} does not contain required device configuration ({spec["device_class"]}); check if the wrong device IPSW was selected',
            f'{path.name} 不包含所需设备配置 ({spec["device_class"]})，请检查是否选错机型固件',
        ))
    try:
        releases.validate_ipsw_manifest(manifest, release, path.name)
    except ValueError as err:
        raise ValueError(tr(
            f'{path.name} version mismatch (got iOS {actual_ver} {actual_build}, need iOS {spec["version"]})',
            f'{path.name} 版本不匹配 (实际为 iOS {actual_ver} {actual_build}，需要 iOS {spec["version"]})',
        )) from err
    return {'version': actual_ver, 'build': actual_build}


def _verify_hash(path: Path, algo: str, expected: str) -> None:
    print(tr(
        f'Verifying {algo.upper()} ({path.name})...',
        f'正在校验 {algo.upper()} ({path.name})...',
    ), flush=True)
    with path.open('rb') as src:
        actual = hashlib.file_digest(src, algo).hexdigest().lower()
    if actual != expected.lower():
        raise ValueError(tr(
            f'{path.name} {algo.upper()} verification failed (expected {expected}, got {actual})',
            f'{path.name} {algo.upper()} 校验失败 (期望 {expected}，实际 {actual})',
        ))


def _standard_dest_name(spec: dict, meta: dict, fallback: str) -> str:
    ver = meta['version'] or spec['version']
    build = meta['build'] or spec.get('build') or 'Unknown'
    if spec['role'] == 'mother':
        return f'iPad_64bit_TouchID_{ver}_{build}_Restore.ipsw'
    if spec['role'] == 'fairplay':
        return f'iPhone_4.0_64bit_{ver}_{build}_Restore.ipsw'
    if fallback.lower().endswith('.ipsw'):
        return fallback
    return f'{spec["product"]}_{ver}_{build}_Restore.ipsw'


def download_ipsw(board: str, version: str, *, roles: tuple[str, ...] | None = None, force: bool = False) -> list[dict]:
    """Download required IPSWs into firmware/ with resume and checksum verification."""
    fw_dir = releases.firmware_directory()
    fw_dir.mkdir(parents=True, exist_ok=True)
    release = releases.ios_profile(version)
    specs = required_ipsws(board, version, roles=roles)
    results = []

    for spec in specs:
        if spec['present'] and not force:
            results.append({'role': spec['role'], 'path': str(spec['path']), 'action': 'reused'})
            continue

        info = lookup_online(spec['product'], spec['version'], spec.get('build'))
        dest = fw_dir / info['filename']
        part = fw_dir / (info['filename'] + '.part')
        size_gb = info['filesize'] / (1024 ** 3) if info['filesize'] else 0
        size_s = f' ({size_gb:.2f} GB)' if size_gb else ''
        print(tr(f'\nDownloading {spec["label"]}{size_s}', f'\n正在下载 {spec["label"]}{size_s}'), flush=True)
        print(tr(f'File: {info["filename"]}', f'文件: {info["filename"]}'), flush=True)

        curl = shutil.which('curl')
        if curl:
            subprocess.run(
                [curl, '-fL', '--continue-at', '-', '--progress-bar', '-o', str(part), info['url']],
                check=True,
            )
        else:
            req = urllib.request.Request(info['url'], headers={'User-Agent': 'a7-updraft'})
            with urllib.request.urlopen(req, timeout=30) as resp, part.open('wb') as dst:
                total = int(resp.headers.get('Content-Length') or info['filesize'] or 0)
                done = 0
                last_pct = -1
                while True:
                    chunk = resp.read(1024 * 1024)
                    if not chunk:
                        break
                    dst.write(chunk)
                    done += len(chunk)
                    if total:
                        pct = int(done * 100 / total)
                        if pct != last_pct and pct % 5 == 0:
                            print(tr(f'  Downloaded {pct}%', f'  已下载 {pct}%'), flush=True)
                            last_pct = pct

        if info['filesize'] and part.stat().st_size != info['filesize']:
            part.unlink(missing_ok=True)
            raise ValueError(tr(
                f'{info["filename"]} file size mismatch; removed incomplete file',
                f'{info["filename"]} 文件大小不匹配，已删除不完整文件',
            ))
        if info['sha256']:
            try:
                _verify_hash(part, 'sha256', info['sha256'])
            except ValueError:
                part.unlink(missing_ok=True)
                raise
        elif info['sha1']:
            try:
                _verify_hash(part, 'sha1', info['sha1'])
            except ValueError:
                part.unlink(missing_ok=True)
                raise

        meta = validate_ipsw_file(part, spec, release)
        final_name = _standard_dest_name(spec, meta, info['filename'])
        final_dest = fw_dir / final_name
        os.replace(part, final_dest)
        print(tr(f'Saved: {final_dest}', f'已保存: {final_dest}'), flush=True)
        results.append({'role': spec['role'], 'path': str(final_dest), 'action': 'downloaded'})

    return results


def import_ipsw(source: str | Path, board: str, version: str, role: str) -> dict:
    """Validate a user-supplied IPSW and link/copy it into firmware/."""
    raw = str(source).strip()
    if len(raw) >= 2 and raw[0] == raw[-1] and raw[0] in ("'", '"'):
        raw = raw[1:-1]
    if not raw:
        raise ValueError(tr('File path cannot be empty', '文件路径不能为空'))
    src = Path(raw).expanduser().resolve()
    release = releases.ios_profile(version)
    specs = required_ipsws(board, version, roles=(role,))
    if not specs:
        raise ValueError(tr(f'Unknown IPSW role: {role}', f'未知固件类型: {role}'))
    spec = specs[0]
    meta = validate_ipsw_file(src, spec, release)

    fw_dir = releases.firmware_directory()
    fw_dir.mkdir(parents=True, exist_ok=True)
    dest = (fw_dir / _standard_dest_name(spec, meta, src.name)).resolve()

    if src == dest:
        return {'role': role, 'path': str(dest), 'action': 'in_place'}

    tmp = fw_dir / (dest.name + '.import.tmp')
    tmp.unlink(missing_ok=True)
    try:
        os.link(src, tmp)
        os.replace(tmp, dest)
        action = 'linked'
    except OSError:
        tmp.unlink(missing_ok=True)
        print(tr(f'Importing {src.name} -> {dest.name}...', f'正在导入 {src.name} -> {dest.name}...'), flush=True)
        with src.open('rb') as rf, tmp.open('wb') as wf:
            shutil.copyfileobj(rf, wf, length=4 * 1024 * 1024)
        os.replace(tmp, dest)
        action = 'copied'
    return {'role': role, 'path': str(dest), 'action': action}
