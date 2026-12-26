"""Offline iOS 12 SSHRD preparation and manifest discovery for A7 boards."""
from __future__ import annotations

import gzip
import hashlib
import json
from pathlib import Path
import plistlib
import shutil
import struct
import subprocess
import sys
import tempfile
from zipfile import ZipFile

from project import ROOT
from project.build import context, releases, signing
from project.i18n import tr

BOOT = ROOT / 'tools/a7-boot'
SSHRD_BOOT_ARGS = (
    'rd=md0 debug=0x2014e -v wdt=-1 nand-enable-reformat=1 -restore '
    'a7.ios12=1 a7.handoff-stock=1 cpus=1 jtag=1 wfi=0'
)
# Pongo's USB upload buffer accepts at most 128 MiB.
RAMDISK_MAX_BYTES = 133169152


def _sha256(path: Path) -> str:
    with path.open('rb') as src:
        return hashlib.file_digest(src, 'sha256').hexdigest()


def _asset(path: Path) -> dict:
    resolved = path.resolve()
    return {'path': str(resolved), 'bytes': resolved.stat().st_size, 'sha256': _sha256(resolved)}


def pongo_image() -> Path:
    sys.path.insert(0, str(BOOT))
    import boot as transport
    info = transport.artifact('Pongo-a7stock1.bin')
    return (BOOT / info['path']).resolve()


def ensure_loader(output: Path | None = None, *, secondary_reset: bool = True, rebuild: bool = False) -> Path:
    name = 'a7-loader' if secondary_reset else 'a7-loader-basic'
    loader = (output or context.BUILD / 'loader' / name).resolve()
    sources = list((ROOT / 'boot/a7-loader').glob('*.[ch]'))
    if rebuild or not loader.is_file() or max(p.stat().st_mtime for p in sources) > loader.stat().st_mtime:
        cmd = [sys.executable, str(BOOT / 'build_loader.py'), '--output', str(loader)]
        cmd.append('--secondary-reset' if secondary_reset else '--no-secondary-reset')
        subprocess.run(cmd, cwd=ROOT, check=True)
    return loader


def discover_ios12_ipsw(board: str, override: Path | None = None) -> tuple[Path, dict, dict]:
    """Locate an iOS 12 Restore IPSW containing an Erase BuildIdentity for board."""
    board = board.lower()
    if override is not None:
        candidates = [override.expanduser().resolve()]
    else:
        fw_dir = releases.firmware_directory()
        candidates = sorted(fw_dir.glob('*.ipsw')) if fw_dir.is_dir() else []
    for path in candidates:
        if not path.is_file():
            continue
        try:
            with ZipFile(path) as archive:
                manifest = plistlib.loads(archive.read('BuildManifest.plist'))
        except (OSError, KeyError, ValueError):
            continue
        version = str(manifest.get('ProductVersion', ''))
        if not version.startswith('12.'):
            continue
        identity = next(
            (item for item in manifest.get('BuildIdentities', [])
             if item.get('Info', {}).get('DeviceClass') == board
             and item.get('Info', {}).get('RestoreBehavior') == 'Erase'),
            None,
        )
        if identity is None:
            identity = next(
                (item for item in manifest.get('BuildIdentities', [])
                 if item.get('Info', {}).get('DeviceClass') == board),
                None,
            )
        if identity is not None:
            return path, manifest, identity
    raise ValueError(tr(
        f'No iOS 12 restore IPSW found for {board} in {releases.firmware_directory()}; '
        'place the matching iOS 12.5.x IPSW there or specify --ios12-ipsw.',
        f'在 {releases.firmware_directory()} 中未找到适用于 {board} 的 iOS 12 恢复固件，'
        '请放入对应的 iOS 12.5.x IPSW 或通过 --ios12-ipsw 指定。',
    ))


def merge_ios12_trustcache(restore_trustcache: bytes, ssh_overlay_tar: Path) -> tuple[bytes, dict]:
    """Merge stock iOS 12 RestoreTrustCache and ssh.tar entries into one v1 module."""
    version, = struct.unpack_from('<I', restore_trustcache, 0)
    count, = struct.unpack_from('<I', restore_trustcache, 20)
    if version != 1 or len(restore_trustcache) != 24 + 22 * count:
        raise ValueError(tr('Unsupported iOS 12 RestoreTrustCache format', '不支持的 iOS 12 RestoreTrustCache 格式'))
    extra, files = signing.overlay_trustcache(ssh_overlay_tar)
    entries = (
        {restore_trustcache[24 + i * 22:46 + i * 22] for i in range(count)}
        | {extra[i:i + 22] for i in range(24, len(extra), 22)}
    )
    packed = b''.join(sorted(entries))
    module = struct.pack('<I16sI', 1, hashlib.sha256(packed).digest()[:16], len(entries)) + packed
    serialized = struct.pack('<II', 1, 8) + module
    meta = {
        'format': 'serialized count=1 offset=8 followed by one raw v1 module',
        'restore_entries': count,
        'overlay_entries': (len(extra) - 24) // 22,
        'merged_entries': len(entries),
        'overlay_files': files,
    }
    return serialized, meta


def default_sshrd_dir(board: str) -> Path:
    profile = context.board_profile(board)
    return (ROOT / 'build' / context.PLATFORM / profile['board'] / 'sshrd').resolve()


def _select_board_identity(manifest: dict, board: str) -> dict | None:
    board = board.lower()
    identity = next(
        (item for item in manifest.get('BuildIdentities', [])
         if item.get('Info', {}).get('DeviceClass') == board
         and item.get('Info', {}).get('RestoreBehavior') == 'Erase'),
        None,
    )
    if identity is None:
        identity = next(
            (item for item in manifest.get('BuildIdentities', [])
             if item.get('Info', {}).get('DeviceClass') == board),
            None,
        )
    return identity


def _pzb_extract(pzb: Path, url: str, member: str, dest: Path, log_path: Path | None = None) -> None:
    with tempfile.TemporaryDirectory() as tmp:
        proc = subprocess.run([str(pzb), '-g', member, url], cwd=tmp, capture_output=True, text=True)
        if log_path is not None:
            log_path.parent.mkdir(parents=True, exist_ok=True)
            with log_path.open('a', encoding='utf-8', errors='replace') as lf:
                lf.write(f'$ pzb -g {member} {url}\n{proc.stdout}{proc.stderr}\n')
        if proc.returncode != 0:
            detail = (proc.stderr or proc.stdout).strip().splitlines()[-10:]
            msg = '\n'.join(detail)
            raise RuntimeError(
                tr(
                    f'pzb failed to extract {member} (exit {proc.returncode})',
                    f'pzb 提取 {member} 失败 (exit {proc.returncode})',
                )
                + (f':\n{msg}' if msg else '')
            )
        fetched = Path(tmp) / Path(member).name
        if not fetched.is_file():
            raise RuntimeError(tr(f'pzb did not produce target file: {member}', f'pzb 未输出目标文件: {member}'))
        dest.parent.mkdir(parents=True, exist_ok=True)
        shutil.move(str(fetched), str(dest))


def prepare_sshrd(board: str, *, ios12_ipsw: Path | None = None, output_dir: Path | None = None,
                  ssh_tar: Path | None = None, rebuild: bool = False) -> dict:
    """Build iOS 12 SSHRD boot assets for an A7 board (local IPSW or remote pzb partial download)."""
    profile = context.board_profile(board)
    board = profile['board']
    out = (output_dir or default_sshrd_dir(board)).resolve()
    out.mkdir(parents=True, exist_ok=True)
    tools_dir = context.DEPS / 'sshrd/Linux'
    for name in ('img4', 'KPlooshFinder', 'hfsplus'):
        if not (tools_dir / name).is_file():
            raise RuntimeError(tr(
                f'Missing tool {tools_dir / name}; run ./project.sh bootstrap first',
                f'缺少工具 {tools_dir / name}，请先执行 ./project.sh bootstrap',
            ))
    ssh_source = (ssh_tar or context.DEPS / 'sshtars/ssh.tar.gz').resolve()
    if not ssh_source.is_file():
        raise RuntimeError(tr(
            f'Missing {ssh_source}; run ./project.sh bootstrap first',
            f'缺少 {ssh_source}，请先执行 ./project.sh bootstrap',
        ))

    kernel_im4p = out / 'KernelCache.im4p'
    ramdisk_im4p = out / 'RestoreRamDisk.im4p'
    tc_im4p = out / 'RestoreTrustCache.im4p'
    dt_im4p = out / 'DeviceTree.im4p'
    targets = (
        ('KernelCache', kernel_im4p),
        ('RestoreRamDisk', ramdisk_im4p),
        ('RestoreTrustCache', tc_im4p),
        ('DeviceTree', dt_im4p),
    )

    source_desc: str
    pzb_log = out / 'pzb.log'
    try:
        ipsw, manifest, identity = discover_ios12_ipsw(board, ios12_ipsw)
        source_desc = str(ipsw)
        comp = identity['Manifest']
        print(tr(
            f'[SSHRD] Extracting recovery components from local IPSW ({board})...',
            f'[SSHRD] 从本地固件提取恢复组件 ({board})...',
        ), flush=True)
        with ZipFile(ipsw) as archive:
            for key, dest in targets:
                if rebuild or not dest.is_file():
                    dest.write_bytes(archive.read(comp[key]['Info']['Path']))
    except ValueError:
        if ios12_ipsw is not None:
            raise
        pzb = tools_dir / 'pzb'
        if not pzb.is_file():
            raise RuntimeError(tr(
                f'Missing tool {pzb}; run ./project.sh bootstrap first',
                f'缺少工具 {pzb}，请先执行 ./project.sh bootstrap',
            ))
        from project.device.ipsw import lookup_online
        product = profile.get('product')
        info = lookup_online(product, '12.5.8', '16H88')
        source_desc = info['url']
        manifest_file = out / 'BuildManifest.plist'
        if rebuild or not manifest_file.is_file():
            print(tr(
                f'[SSHRD] Fetching recovery components on demand ({product} 12.5.8)...',
                f'[SSHRD] 正在按需获取恢复组件 ({product} 12.5.8)...',
            ), flush=True)
            _pzb_extract(pzb, info['url'], 'BuildManifest.plist', manifest_file, pzb_log)
        manifest = plistlib.loads(manifest_file.read_bytes())
        identity = _select_board_identity(manifest, board)
        if identity is None:
            raise ValueError(tr(
                f'Online 12.5.8 BuildManifest does not contain configuration for {board}',
                f'线上 12.5.8 BuildManifest 不包含 {board} 的机型配置',
            ))
        comp = identity['Manifest']
        for key, dest in targets:
            if rebuild or not dest.is_file():
                _pzb_extract(pzb, info['url'], comp[key]['Info']['Path'], dest, pzb_log)

    kernel_raw = out / 'kernel.raw'
    kernel_patched = out / 'kernel.patched'
    ramdisk_dmg = out / 'ramdisk.dmg'
    restore_tc = out / 'restore.trustcache'
    dt_raw = out / f'DeviceTree.{board}.raw'
    unpacked_ssh = out / 'ssh.tar'

    if rebuild or not kernel_patched.is_file():
        print(tr('[SSHRD] Unpacking and patching recovery kernel...', '[SSHRD] 解包并修补恢复内核...'), flush=True)
        subprocess.run([str(tools_dir / 'img4'), '-i', str(kernel_im4p), '-o', str(kernel_raw)],
                       check=True, capture_output=True)
        subprocess.run([str(tools_dir / 'KPlooshFinder'), str(kernel_raw), str(kernel_patched)],
                       check=True, capture_output=True)

    if rebuild or not dt_raw.is_file():
        subprocess.run([str(tools_dir / 'img4'), '-i', str(dt_im4p), '-o', str(dt_raw)],
                       check=True, capture_output=True)

    if rebuild or not restore_tc.is_file():
        subprocess.run([str(tools_dir / 'img4'), '-i', str(tc_im4p), '-o', str(restore_tc)],
                       check=True, capture_output=True)

    if rebuild or not unpacked_ssh.is_file():
        raw_ssh = ssh_source.read_bytes()
        unpacked_ssh.write_bytes(gzip.decompress(raw_ssh) if ssh_source.suffix == '.gz' else raw_ssh)

    if rebuild or not ramdisk_dmg.is_file():
        print(tr('[SSHRD] Packing SSH Ramdisk...', '[SSHRD] 打包 SSH Ramdisk...'), flush=True)
        subprocess.run([str(tools_dir / 'img4'), '-i', str(ramdisk_im4p), '-o', str(ramdisk_dmg)],
                       check=True, capture_output=True)
        with (out / 'ramdisk-build.log').open('w') as log:
            for op in (['grow', str(RAMDISK_MAX_BYTES)], ['untar', str(unpacked_ssh)]):
                subprocess.run([str(tools_dir / 'hfsplus'), str(ramdisk_dmg), *op],
                               stdout=log, stderr=subprocess.STDOUT, check=True)

    print(tr('[SSHRD] Building merged trustcache...', '[SSHRD] 生成合并 trustcache...'), flush=True)

    boot_tc = out / 'boot.trustcache'
    tc_bytes, tc_meta = merge_ios12_trustcache(restore_tc.read_bytes(), unpacked_ssh)
    boot_tc.write_bytes(tc_bytes)

    loader = ensure_loader(rebuild=rebuild)
    pongo = pongo_image()

    record = {
        'board': board,
        'product': profile.get('product'),
        'version': manifest.get('ProductVersion'),
        'build': manifest.get('ProductBuildVersion'),
        'ipsw': source_desc,
        'boot_args': SSHRD_BOOT_ARGS,
        'sepfw_relocation_required': True,
        'assets': {
            'kernelcache': _asset(kernel_patched),
            'ramdisk': _asset(ramdisk_dmg),
            'loader': _asset(loader),
            'pongo': _asset(pongo),
            'trustcache': _asset(boot_tc),
            'stock_devicetree': _asset(dt_raw),
        },
        'trustcache': tc_meta,
    }
    manifest_path = out / 'preflight.pongo.json'
    manifest_path.write_text(json.dumps(record, indent=2) + '\n')
    return {'manifest': str(manifest_path), **record}


def find_sshrd_manifest(board: str, *, sshrd_manifest: Path | None = None,
                        sshrd_dir: Path | None = None) -> Path | None:
    board = board.lower()
    if sshrd_manifest is not None:
        return sshrd_manifest.expanduser().resolve()
    if sshrd_dir is not None:
        return (sshrd_dir.expanduser().resolve() / 'preflight.pongo.json')
    built = default_sshrd_dir(board) / 'preflight.pongo.json'
    if built.is_file():
        return built
    return None


def load_sshrd_manifest(board: str, *, sshrd_manifest: Path | None = None,
                        sshrd_dir: Path | None = None, ios12_ipsw: Path | None = None,
                        auto_prepare: bool = True) -> dict:
    board = board.lower()
    path = find_sshrd_manifest(board, sshrd_manifest=sshrd_manifest, sshrd_dir=sshrd_dir)
    if path is None or not path.is_file():
        if auto_prepare and sshrd_manifest is None and sshrd_dir is None:
            prepare_sshrd(board, ios12_ipsw=ios12_ipsw)
            path = default_sshrd_dir(board) / 'preflight.pongo.json'
        else:
            raise ValueError(tr(
                f'SSHRD manifest not found for {board}; run '
                f'./project.sh flash prepare-sshrd --board {board} or specify --sshrd-manifest.',
                f'未找到 {board} 的 SSHRD 资源清单，请先执行 '
                f'./project.sh flash prepare-sshrd --board {board} 或通过 --sshrd-manifest 指定。',
            ))
    record = json.loads(path.read_text())
    if record.get('board') != board:
        raise ValueError(tr(
            f'SSHRD manifest board {record.get("board")!r} does not match target board {board!r}',
            f'SSHRD 清单机型 {record.get("board")!r} 与目标机型 {board!r} 不匹配',
        ))
    if auto_prepare and sshrd_manifest is None and sshrd_dir is None:
        loader_asset = _asset(ensure_loader())
        if not record.get('sepfw_relocation_required') or record['assets'].get('loader') != loader_asset:
            record['sepfw_relocation_required'] = True
            record['assets']['loader'] = loader_asset
            path.write_text(json.dumps(record, indent=2) + '\n')
    record.pop('ecid', None)
    record.pop('usb_port', None)
    for entry in record['assets'].values():
        target = Path(entry['path'])
        if sshrd_dir and (sshrd_dir / target.name).exists():
            target = sshrd_dir.resolve() / target.name
        entry['path'] = str((path.parent / target).resolve())
    return record
