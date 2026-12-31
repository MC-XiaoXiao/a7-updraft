"""Offline assembly, SSHRD recovery, APFS installation, and USB boot for A7 boards."""
from __future__ import annotations

import argparse
import collections
import contextlib
import hashlib
import http.client
import io
import json
import os
from pathlib import Path
import plistlib
import re
import shlex
import shutil
import struct
import subprocess
import sys
import tarfile
import tempfile
import threading
import time
import unicodedata
from zipfile import ZipFile

from project import ROOT
from project.build import context, ios13, releases, rootfs, signing
from project.device import apfs as apfs_mod
from project.device import bagkey as bagkey_mod
from project.device import helpers as helpers_mod
from project.device import ipsw as ipsw_mod
from project.device import sshrd as sshrd_mod
from project.device import state as state_mod
from project.device.state import prepared_matches as _prepared_matches
from project.device.pongo import bootx, upload
from project.device.usb import (
    BOARDS, BOOT, IDENTITY_CMD, _matches, _one, _selected_usb,
    boot_device, ecid, live_identity, monitor, monitor_native,
    mux_devices, probe_devices, remote_shell, ssh_command, transport,
    usb_devices, usb_ssh_endpoints,
)
from project.i18n import is_zh, system_label as _system_label, tr

DAEMONS = '/System/Library/LaunchDaemons/'
BLUETOOTH_JOB = DAEMONS + 'com.apple.bluetoothd.plist'
# The bundled Dropbear 2015.71 supports ECDSA but predates Ed25519.
USB_SSH_KEY = 'ssh-keys/id_ecdsa'
BT_AUDIO_HAL_PLUGIN = 'System/Library/Audio/Plug-Ins/HAL/BTAudioHALPlugin.driver'
SEP = 'usr/standalone/firmware/sep-firmware.img4'
TICKET = 'System/Library/Caches/apticket.der'
FACTORYDATA = Path('System/Library/Caches/com.apple.factorydata')
BASEBAND_FIRMWARE = Path('usr/local/standalone/firmware')
BASEBAND_UPDATE = Path('usr/standalone/update')
VERSION = 'System/Library/CoreServices/SystemVersion.plist'
TOOLS_MOUNT = '/mnt6/.a7-install-tools'
CRYPTEX_DIRS = {'Cryptex1,SystemOS': 'OS', 'Cryptex1,AppOS': 'App'}
_JSON_OUTPUT = False


def _rel_path(path: Path | str) -> str:
    p = Path(path)
    try:
        return str(p.resolve().relative_to(ROOT))
    except ValueError:
        return str(p)


def _board_display(board: str | None) -> str:
    if not board:
        return tr('Unknown device', '未知设备')
    meta = BOARDS.get(board.lower())
    return f"{meta['model']} ({board})" if meta else board


def _progress(message: str) -> None:
    stream = sys.stderr if _JSON_OUTPUT else sys.stdout
    print(message, file=stream, flush=True)


_PROGRESS_RE = re.compile(r'^progress entries=(\d+) bytes=(\d+)$')


def _disp_width(text: str) -> int:
    return sum(2 if unicodedata.east_asian_width(ch) in ('W', 'F') else 1 for ch in text)


def _trim_width(text: str, max_cols: int) -> str:
    used = 0
    out = []
    for ch in text:
        w = 2 if unicodedata.east_asian_width(ch) in ('W', 'F') else 1
        if used + w > max_cols:
            break
        out.append(ch)
        used += w
    return ''.join(out)


def _fmt_size(n: float) -> str:
    value = float(n)
    for unit in ('B', 'K', 'M', 'G', 'T'):
        if value < 1024 or unit == 'T':
            return f'{value:.0f}{unit}' if unit == 'B' else f'{value:.1f}{unit}iB'
        value /= 1024
    return f'{n:.0f}B'


def _fmt_duration(seconds: float) -> str:
    total = max(0, int(seconds))
    mins, secs = divmod(total, 60)
    hours, mins = divmod(mins, 60)
    return f'{hours:d}:{mins:02d}:{secs:02d}' if hours else f'{mins:02d}:{secs:02d}'


class _ProgressBar:
    """Single-line TTY progress bar with throttled plain-text fallback."""

    def __init__(self, total_bytes: int = 0, total_items: int = 0, *, unit: str | None = None):
        self.total_bytes = max(0, int(total_bytes))
        self.total_items = max(0, int(total_items))
        self.unit = tr(' items', '项') if unit is None else unit
        self.done_bytes = 0
        self.done_items = 0
        self.note = ''
        self.stream = sys.stderr if _JSON_OUTPUT else sys.stdout
        self.tty = self.stream.isatty()
        self.start = time.monotonic()
        self.last_draw = 0.0
        self.last_bucket = -1
        self.samples: collections.deque[tuple[float, int]] = collections.deque()
        self._drawn = False
        self._closed = False

    def _fraction(self, finished: bool) -> float | None:
        if finished:
            return 1.0
        if self.total_bytes > 0:
            return min(1.0, self.done_bytes / self.total_bytes)
        if self.total_items > 0:
            return min(1.0, self.done_items / self.total_items)
        return None

    def _rate(self, now: float, *, finished: bool) -> float | None:
        if self.total_bytes > 0 or self.done_bytes > 0:
            if finished:
                elapsed = now - self.start
                return self.done_bytes / elapsed if elapsed > 0 and self.done_bytes > 0 else None
            while len(self.samples) > 1 and now - self.samples[0][0] > 4.0:
                self.samples.popleft()
            if len(self.samples) >= 2:
                dt = self.samples[-1][0] - self.samples[0][0]
                db = self.samples[-1][1] - self.samples[0][1]
                if dt >= 0.5 and db > 0:
                    return db / dt
            elapsed = now - self.start
            return self.done_bytes / elapsed if elapsed >= 0.5 and self.done_bytes > 0 else None
        return None

    def _eta(self, now: float, rate: float | None) -> float | None:
        if self.total_bytes > 0 and rate and rate > 0:
            rem = self.total_bytes - self.done_bytes
            return rem / rate if rem > 0 else 0.0
        if self.total_items > 0 and self.done_items > 0:
            elapsed = now - self.start
            if elapsed >= 0.5:
                item_rate = self.done_items / elapsed
                rem = self.total_items - self.done_items
                return rem / item_rate if rem > 0 else 0.0
        return None

    def _format_parts(self, now: float, *, finished: bool) -> tuple[float | None, list[str]]:
        frac = self._fraction(finished)
        parts: list[str] = []
        if frac is not None:
            parts.append(f'{frac * 100.0:5.1f}%')
        if self.total_bytes > 0:
            done_b = self.total_bytes if (finished and self.done_bytes == 0) else self.done_bytes
            parts.append(f'{_fmt_size(done_b)}/{_fmt_size(self.total_bytes)}')
        elif self.done_bytes > 0:
            parts.append(_fmt_size(self.done_bytes))
        if self.total_items > 0:
            done_i = self.total_items if (finished and self.done_items == 0) else self.done_items
            parts.append(f'{done_i}/{self.total_items}{self.unit}')
        elif self.done_items > 0:
            parts.append(f'{self.done_items}{self.unit}')
        rate = self._rate(now, finished=finished)
        if self.note and not finished:
            parts.append(self.note)
        elif finished:
            if rate:
                parts.append(f'{_fmt_size(rate)}/s')
            parts.append(tr(
                f'elapsed {_fmt_duration(now - self.start)}',
                f'耗时{_fmt_duration(now - self.start)}',
            ))
        else:
            if rate:
                parts.append(f'{_fmt_size(rate)}/s')
            eta = self._eta(now, rate)
            if eta is not None:
                parts.append(tr(
                    f'ETA {_fmt_duration(eta)}',
                    f'剩余{_fmt_duration(eta)}',
                ))
        return frac, parts

    def _render(self, now: float, *, force: bool = False, finished: bool = False) -> None:
        if self._closed:
            return
        frac, parts = self._format_parts(now, finished=finished)
        if not self.tty:
            if finished:
                print('  ' + ' '.join(parts), file=self.stream, flush=True)
                self._closed = True
                return
            if self.note and force:
                print(f'  {self.note}', file=self.stream, flush=True)
                return
            if frac is not None:
                bucket = int(frac * 10)
                if bucket > self.last_bucket and 0 < bucket < 10:
                    self.last_bucket = bucket
                    print('  ' + ' '.join(parts), file=self.stream, flush=True)
            elif now - self.last_draw >= 5.0:
                self.last_draw = now
                print('  ' + ' '.join(parts), file=self.stream, flush=True)
            return

        if not force and not finished and now - self.last_draw < 0.1:
            return
        self.last_draw = now
        cols = shutil.get_terminal_size((80, 24)).columns
        tail = ' ' + ' '.join(parts)
        if frac is not None:
            bar_w = 24 if cols >= 100 else (16 if cols >= 80 else 10)
            filled = int(round(frac * bar_w))
            if filled >= bar_w:
                bar = '=' * bar_w
            elif filled > 0:
                bar = '=' * (filled - 1) + '>' + '-' * (bar_w - filled)
            else:
                bar = '-' * bar_w
            line = f'  [{bar}]{tail}'
        else:
            line = ' ' + tail
        if _disp_width(line) >= cols:
            line = _trim_width(line, max(10, cols - 1))
        end = '\n' if finished else ''
        self.stream.write('\r\033[K' + line + end)
        self.stream.flush()
        self._drawn = not finished
        if finished:
            self._closed = True

    def update(self, done_bytes: int | None = None, done_items: int | None = None, *,
               force: bool = False) -> None:
        now = time.monotonic()
        if done_bytes is not None:
            self.done_bytes = max(self.done_bytes, int(done_bytes))
            self.samples.append((now, self.done_bytes))
        if done_items is not None:
            self.done_items = max(self.done_items, int(done_items))
        self._render(now, force=force, finished=False)

    def set_note(self, note: str) -> None:
        self.note = note
        self._render(time.monotonic(), force=True, finished=False)

    def finish(self) -> None:
        self.note = ''
        self._render(time.monotonic(), force=True, finished=True)

    def abort(self) -> None:
        if self.tty and self._drawn and not self._closed:
            self.stream.write('\n')
            self.stream.flush()
            self._drawn = False
        self._closed = True


def _tail_text(path: Path, max_lines: int = 25) -> str:
    if not path.is_file():
        return ''
    try:
        lines = [ln for ln in path.read_text(errors='replace').splitlines() if ln.strip()]
    except OSError:
        return ''
    return '\n'.join(lines[-max_lines:])


def _run_logged(label: str, cmd: list[str], log_path: Path, *, cwd: Path = ROOT) -> None:
    _progress(label)
    log_path.parent.mkdir(parents=True, exist_ok=True)
    with log_path.open('wb') as log:
        proc = subprocess.run(cmd, cwd=cwd, stdout=log, stderr=subprocess.STDOUT)
    if proc.returncode != 0:
        tail = _tail_text(log_path, 30)
        msg = tr(
            f'{label} failed (exit={proc.returncode})\nLog file: {_rel_path(log_path)}',
            f'{label} 失败 (exit={proc.returncode})\n日志文件: {_rel_path(log_path)}',
        )
        if tail:
            msg += tr(f'\n--- Error output ---\n{tail}', f'\n--- 错误输出 ---\n{tail}')
        raise RuntimeError(msg)


def _load(path: Path) -> dict:
    return json.loads(path.read_text())


def _save(path: Path, obj: dict) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(obj, indent=2, default=str) + '\n')


def _sha(path: Path) -> str:
    with path.open('rb') as src:
        return hashlib.file_digest(src, 'sha256').hexdigest()


def _asset(path: Path) -> dict:
    return {'path': str(path.resolve()), 'sha256': _sha(path)}


def _checked(entry: dict, base: Path = ROOT) -> Path:
    return base / entry['path']


def _img4_tool() -> Path:
    tool = context.DEPS / 'sshrd/Linux/img4'
    if not tool.is_file():
        raise RuntimeError(tr(
            f'Missing tool {tool}; run ./project.sh bootstrap first',
            f'缺少工具 {tool}，请先执行 ./project.sh bootstrap',
        ))
    return tool


def workspace_dir(args, board: str) -> Path:
    ws = getattr(args, 'workspace', None)
    if ws:
        return Path(ws).expanduser().resolve()
    ios = getattr(args, 'ios', None)
    return (ROOT / context.board_profile(board, ios)['workspace'] / 'flash').resolve()


def _device_dir(ws: Path, chip: str) -> Path:
    return ws / 'devices' / ecid(chip)


def _checkpoint_path(ws: Path, chip: str) -> Path:
    return _device_dir(ws, chip) / 'flash-checkpoint.json'


def _checkpoint_summary(completed: list[str]) -> tuple[str, str]:
    if 'data_seeded' in completed and 'overlay' in completed:
        return (
            tr('Completed 6/7 (data volume)', '已完成 6/7 (数据分区)'),
            tr('Resume from [7/7] unmount & finalize', '从 [7/7] 卸载与收尾继续'),
        )
    if 'overlay' in completed:
        return (
            tr('Completed 4/7 (overlay)', '已完成 4/7 (覆盖层)'),
            tr('Resume from [5/7] load SEP', '从 [5/7] 加载 SEP 继续'),
        )
    if 'compressed' in completed:
        return (
            tr('Completed 3/7 (compressed files)', '已完成 3/7 (压缩文件)'),
            tr('Resume from [4/7] overlay', '从 [4/7] 覆盖层继续'),
        )
    return (
        tr('Completed 2/7 (plain files)', '已完成 2/7 (普通文件)'),
        tr('Resume from [3/7] compressed files', '从 [3/7] 压缩文件继续'),
    )


def _load_resumable_checkpoint(ws: Path, live: dict, volumes: list[dict], prepared: dict) -> dict | None:
    path = _checkpoint_path(ws, live['ecid'])
    if not path.is_file():
        return None
    try:
        ckpt = _load(path)
    except (OSError, ValueError):
        return None
    if (
        ckpt.get('version') != 1
        or ckpt.get('board') != live['board']
        or ecid(ckpt.get('ecid', '')) != live['ecid']
        or ckpt.get('ios') != prepared.get('ios')
        or ckpt.get('build') != prepared.get('build')
        or ckpt.get('system_board', prepared.get('mother_board')) != prepared.get('system_board', prepared.get('mother_board'))
        or ckpt.get('os_dmg') != prepared.get('os_dmg')
        or ckpt.get('ipsw') != str(_checked(prepared['assets']['ipsw']))
        or list(ckpt.get('exclude_paths') or []) != list(prepared.get('exclude_paths') or [])
    ):
        return None
    completed = [s for s in ('plain', 'compressed', 'overlay', 'data_seeded') if s in (ckpt.get('completed_stages') or ())]
    if 'plain' not in completed:
        return None
    session = Path(ckpt.get('session') or '')
    before_inv = session / 'apfs-before/inventory.json'
    if not before_inv.is_file():
        return None
    try:
        before = _load(before_inv)['volumes']
    except (OSError, KeyError, ValueError):
        return None
    if any(not (session / 'apfs-before' / f"block-{old['paddr']}.bin").is_file() for old in before):
        return None
    by_slice = {v['slice']: v for v in volumes}
    sys_slot = ckpt.get('system_slot')
    sys_vol = by_slice.get(sys_slot)
    if sys_vol is None or sys_vol['name'] != ckpt.get('system_name') or sys_vol['encrypted'] != 'UNENCRYPTED':
        return None
    if any(by_slice.get(old['slice'], {}).get('name') != old['name'] for old in before):
        return None
    native_tar = ws / 'device-resources' / live['ecid'] / 'native-personalization.tar'
    if 'overlay' in completed and (
        ckpt.get('overlay_sha256') != prepared['assets']['overlay']['sha256']
        or ckpt.get('dyld_cache_patch_sha256') != (prepared['assets'].get('dyld_cache_patch') or {}).get('sha256')
        or ckpt.get('dyld_cache_patch_meta_sha256') != prepared['assets'].get('dyld_cache_patch_meta', {}).get('sha256')
        or not native_tar.is_file() or ckpt.get('native_sha256') != _sha(native_tar)
    ):
        completed.remove('overlay')
    if 'data_seeded' in completed:
        data_vol = by_slice.get(ckpt.get('data_slot'))
        if (
            data_vol is None
            or data_vol['name'] != ckpt.get('data_name')
            or data_vol['encrypted'] != 'encrypted'
            or not ckpt.get('systembag_sha256')
        ):
            completed = [s for s in completed if s != 'data_seeded']
    return {**ckpt, 'completed_stages': completed}


def installed_modes_for(ws: Path, chip: str | None = None) -> list[str]:
    if chip:
        dev_dir = _device_dir(ws, chip)
        per_dev = [m for m in ('dual', 'triple') if (dev_dir / f'latest-install-{m}.json').is_file()]
        if per_dev:
            return per_dev
    modes = []
    for m in ('dual', 'triple'):
        latest = ws / f'latest-install-{m}.json'
        if not latest.is_file():
            continue
        if chip:
            try:
                if ecid(_load(latest)['ecid']) != ecid(chip):
                    continue
            except (OSError, KeyError, ValueError):
                continue
        modes.append(m)
    return modes


def validate_ios_version(raw: str, *, require_ipsw: bool = True) -> tuple[dict | None, str | None]:
    text = raw.strip()
    if not text:
        return None, tr('Version cannot be empty', '版本号不能为空')
    try:
        releases.parse_ios_target(text)
        rel = releases.ios_profile(text)
    except ValueError:
        return None, tr(
            f'Unsupported version "{text}"; only iOS 13 / 14 / 15 are supported',
            f'不支持的版本 "{text}"，仅支持 iOS 13 / 14 / 15',
        )
    if require_ipsw:
        source = releases.resolve_source(rel, 'system', board=context.DEFAULT_BOARD)
        ipsw = source['ipsw']
        if not source['present']:
            return rel, tr(
                f'IPSW for iOS {rel["version"]} not found ({ipsw.name})',
                f'未找到 iOS {rel["version"]} 对应的 IPSW 文件 ({ipsw.name})',
            )
    return rel, None


def _board_ws_for(board: str, ios: str) -> Path:
    return ROOT / context.board_profile(board, ios)['workspace'] / 'flash'


def _prepared_status(board, ios):
    manifest = _board_ws_for(board, ios) / 'prepared-manifest.json'
    return state_mod.image_status({'manifest': str(manifest), 'board': board, 'ios': ios})[0]


def _menu_info_lines(ios: str | None, board: str, *, query_sshrd: bool = True,
                     env_only: bool = False) -> list[str]:
    ctx = context.activate(ios)
    rel = ctx.release
    host_ready = int(all((
        (context.BIN / 'arm-apple-darwin11-ld').exists(),
        (context.PREFIX / 'libexec/iig-6153').is_file(),
        not context.XNU_CONFIG.get('xnu_type_builtins') or context.XNU_CLANG.is_file(),
        ctx.sdk_source.is_dir(),
        (context.DEPS / 'sshrd/Linux/img4').is_file(),
        (context.DEPS / 'sshtars/ssh.tar.gz').is_file(),
        (ROOT / 'build/host/kernelcache_patcher/kernelcache_patcher').is_file(),
    )))
    usb_ready = int(all((
        (ROOT / 'tools/a7-boot/bin/checkra1n-0.1337.2').is_file(),
        (ROOT / 'tools/a7-boot/payloads/Pongo-a7stock1.bin').is_file(),
    )))
    lines = [f"ENV|{host_ready}|{usb_ready}|{rel['version']}|{rel.get('build') or '?'}"]
    if env_only:
        return lines

    fw_cur = int(_prepared_status(board, rel['version']))
    rd_cur = int(sshrd_mod.find_sshrd_manifest(board) is not None)
    lines.append(f'STATE|{board}|{fw_cur}|{rd_cur}')

    state = state_mod.load_state()
    for img in state_mod.list_images(state=state):
        lines.append('|'.join((
            'IMG',
            img.get('board') or '',
            img.get('ios') or '',
            img.get('build') or '',
            str(int(bool(img.get('ready')))),
            str(int(bool(img.get('has_debug_kc')))),
            (img.get('workspace') or '').replace('|', ' '),
        )))

    for ver in releases.VERSIONS['default_releases'].values():
        meta = releases.VERSIONS['releases'].get(ver, {})
        prof = releases.ios_profile(ver)
        has_ipsw = int(releases.resolve_source(prof, 'system', board=board)['present'])
        lines.append(f"REL|{ver}|{meta.get('build') or prof.get('build') or ''}|{has_ipsw}")

    for bname, bmeta in BOARDS.items():
        lines.append(f"BOARD|{bname}|{bmeta['model']}|{bmeta['product']}")

    for dev in probe_devices(query_sshrd=query_sshrd):
        dboard = dev.get('board') or ''
        fw_ready = ''
        if dboard:
            fw_ready = str(int(_prepared_status(dboard, rel['version'])))
        installed = state_mod.device_summary_tag(dev.get('ecid'), dboard or None, state=state)
        is_a7 = '' if dev.get('is_a7') is None else str(int(bool(dev['is_a7'])))
        panic = str(int(bool(dev.get('panic_active'))))
        dev_id = '' if dev.get('device_id') is None else str(dev['device_id'])
        mux_ok = '' if 'mux_connected' not in dev else str(int(bool(dev['mux_connected'])))
        fields = [
            'DEV',
            dev.get('port') or '',
            dev.get('mode') or dev.get('pid') or '',
            dboard,
            dev.get('ecid') or '',
            dev_id,
            dev.get('ios_version') or '',
            dev.get('product_type') or '',
            is_a7,
            panic,
            fw_ready,
            installed,
            dev.get('product') or '',
            mux_ok,
            dev.get('cpid') or '',
        ]
        lines.append('|'.join(f.replace('|', ' ') for f in fields))
    return lines


def status(args) -> dict:
    usb = probe_devices(query_sshrd=True)
    try:
        listed = mux_devices()
    except (OSError, EOFError):
        listed = None
    boards = {d['board'] for d in usb if d['board'] and _matches(args, d)}
    selected_boards = [args.board] if args.board else sorted(boards or BOARDS)
    records = {}
    for board in selected_boards:
        ws = workspace_dir(args, board)
        sshrd_path = sshrd_mod.find_sshrd_manifest(board)
        per_device = {}
        dev_root = ws / 'devices'
        if dev_root.is_dir():
            for entry in sorted(dev_root.iterdir()):
                if entry.is_dir():
                    per_device[entry.name] = installed_modes_for(ws, entry.name)
        records[board] = {
            'workspace': str(ws),
            'sshrd_manifest': str(sshrd_path) if sshrd_path else None,
            'devices': per_device,
            **{
                name: (_load(ws / name).get('board') if (ws / name).exists() else None)
                for name in ('prepared-manifest.json', 'latest-install-dual.json', 'latest-install-triple.json')
            },
        }
    return {'ios': releases.ios_profile(args.ios)['version'], 'usb': usb, 'usbmux': listed, 'boards': records}


def _stock(ipsw: Path, board: str, names: list[str]) -> dict[str, bytes]:
    with rootfs.stream(ipsw, board, [n.lstrip('/') for n in names]) as archive:
        return {'/' + m.name.lstrip('/'): archive.extractfile(m).read() for m in archive if m.isfile()}


def _identity(archive: ZipFile, release: dict, board: str) -> dict:
    manifest = plistlib.loads(archive.read('BuildManifest.plist'))
    releases.validate_ipsw_manifest(manifest, release, Path(archive.filename).name)
    return next(i['Manifest'] for i in manifest['BuildIdentities'] if i['Info']['DeviceClass'] == board)


def _fairplay_job(names) -> str:
    job, = (n for n in names if n.startswith(DAEMONS + 'com.apple.fairplayd.') and n.endswith('.plist'))
    return job


def _fairplay_source(profile: dict, release: dict, override: Path | None, binary: str,
                     job: str) -> tuple[Path | None, dict[str, bytes]]:
    from project.build.system import system_configuration
    config = system_configuration(profile['board'], release['version'])
    source = releases.resolve_source(release, config['groups']['fairplay']['source'], profile=profile)
    path = override.expanduser().resolve() if override else source['ipsw']
    names = [binary, job, release['launchd_cache']]
    if override or source['present']:
        with ZipFile(path) as archive:
            _identity(archive, release, source['board'])
        return path, _stock(path, source['board'], names)
    with tempfile.TemporaryFile() as stream:
        subprocess.run([*rootfs.source_command(source), '-tar', *names], stdout=stream, check=True)
        stream.seek(0)
        with tarfile.open(fileobj=stream) as archive:
            return None, {name: archive.extractfile(name.lstrip('/')).read() for name in names}


def _installed_systems_for(board: str, chip: str | None = None) -> list[dict]:
    """Discover installed OS versions and dual/triple modes for a board (optionally scoped by ECID)."""
    candidates_set = {_board_ws_for(board, ver).resolve() for ver in releases.VERSIONS['releases']}
    board_root = (ROOT / context.board_profile(board, releases.DEFAULT_RELEASES['13'])['workspace']).resolve()
    if (board_root / 'flash').is_dir():
        candidates_set.add((board_root / 'flash').resolve())
    for path in board_root.glob('*/flash'):
        if path.is_dir():
            candidates_set.add(path.resolve())
    candidates = sorted(path for path in candidates_set if path.is_dir())
    seen: set[tuple[str, str]] = set()
    items: list[dict] = []
    norm_chip = ecid(chip) if chip else None
    for ws in candidates:
        for mode in ('dual', 'triple'):
            rec_path = None
            if norm_chip:
                dev_latest = _device_dir(ws, norm_chip) / f'latest-install-{mode}.json'
                if dev_latest.is_file():
                    rec_path = dev_latest
            if rec_path is None:
                board_latest = ws / f'latest-install-{mode}.json'
                if board_latest.is_file():
                    if norm_chip:
                        try:
                            if ecid(_load(board_latest)['ecid']) == norm_chip:
                                rec_path = board_latest
                        except (OSError, KeyError, ValueError):
                            pass
                    else:
                        rec_path = board_latest
            if rec_path is None:
                continue
            try:
                rec = _load(rec_path)
                if (rec.get('board') or '').lower() != board.lower():
                    continue
                ios_ver = str(rec.get('ios') or context.RELEASE['version'])
                build = str(rec.get('build') or '')
                key = (ios_ver, mode)
                if key in seen:
                    continue
                seen.add(key)
                items.append({
                    'ios': ios_ver,
                    'build': build,
                    'mode': mode,
                    'ecid': rec.get('ecid') or '',
                    'record': str(rec_path),
                    'workspace': str(ws),
                    'label': _system_label(mode, rec.get('system_name')),
                })
            except (OSError, ValueError):
                continue
    return items


def _bluetooth_source(
    board: str,
    override: Path | None,
    names: list[str] | None = None,
) -> tuple[Path | None, dict[str, bytes]]:
    requested = names or ['/usr/sbin/bluetoothd', '/usr/sbin/BlueTool']
    last_error = None
    for candidate in dict.fromkeys((board, *BOARDS)):
        try:
            ipsw, _, _ = sshrd_mod.discover_ios12_ipsw(candidate, override)
        except ValueError as error:
            last_error = error
            continue
        data = _stock(ipsw, candidate, requested)
        if all(n in data for n in requested):
            return ipsw, data
    if override is not None and last_error is not None:
        raise last_error
    donor = context.RELEASE['donors']['ios12']
    cache = ROOT / 'build/rootfs' / board / donor['build']
    profile = context.board_profile(board)
    files = {name: cache / name.lstrip('/') for name in requested}
    if '/usr/sbin/bluetoothd' in files:
        bundled = ROOT / profile['bluetoothd']
        if bundled.is_file():
            files['/usr/sbin/bluetoothd'] = bundled
    missing = [name.lstrip('/') for name, path in files.items() if not path.is_file()]
    if missing:
        source = dict(donor, product=profile['product'], board=board, present=False)
        subprocess.run([*rootfs.source_command(source), '-out', cache, *missing], check=True)
    return None, {name: path.read_bytes() for name, path in files.items()}


def _pipeline_cache_source(board: str, version: str, override: Path | None):
    from project.gpu import shader_cache
    release = releases.ios_profile(version)
    profile = context.board_profile(board, version)
    platform_root = releases.target_workspace(ROOT / 'build' / release['platform'], version)
    repo_archive = shader_cache.repo_cache_path(release)
    repo_dir = shader_cache.repo_cache_dir(release) / release['build'] if release.get('build') else None
    candidates = [override.expanduser().resolve()] if override else [
        ROOT / profile['workspace'] / 'gpu/pipeline-cache/root',
        platform_root / 'gpu/pipeline-cache/root',
        platform_root / 'gpu/coreanimation-cache-package/root',
        *(p for p in (repo_archive, repo_dir) if p is not None),
    ]
    best: tuple[Path, list[Path], dict[Path, bytes]] | None = None
    for source in candidates:
        libs, files = shader_cache.read_cache_entries(source)
        if libs and (best is None or len(libs) > len(best[1])):
            best = (source, libs, files)
    if best is not None:
        return best
    if override is not None:
        raise ValueError(tr(
            f'No precompiled A7 shader pipeline cache found under {override}',
            f'在 {override} 下未找到预编译的 A7 着色器管线缓存',
        ))
    return None, [], {}


def _put(path: Path, data: bytes, mode: int = 0o644) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.unlink(missing_ok=True)
    path.write_bytes(data)
    path.chmod(mode)


def _stage_fairplay(root: Path, profile: dict, release: dict, override: Path | None,
                    target: str, entries: dict) -> Path | None:
    mother = _fairplay_job(entries)
    if target == mother:
        return None
    binary = '/usr/sbin/' + Path(target).stem.removeprefix('com.apple.')
    donor, phone = _fairplay_source(profile, release, override, binary, target)
    binary_path = root / binary.lstrip('/')
    _put(binary_path, phone[binary], 0o555)
    if release['major'] >= 17:
        from project.build.arm64e import translate_macho_file
        binary_path.chmod(0o755)
        translate_macho_file(binary_path, resign=True, page_shift=12)
        binary_path.chmod(0o555)
    _put(root / target.lstrip('/'), phone[target])
    del entries[mother]
    entries[target] = plistlib.loads(phone[release['launchd_cache']])['LaunchDaemons'][target]
    return donor


def _merged_cache(cache: dict, signature: bytes, jobs: dict, *, page_shift: int | None = None) -> tuple[bytes, bytes]:
    cache['LaunchDaemons'].update(jobs)
    data = plistlib.dumps(cache, fmt=plistlib.FMT_BINARY, sort_keys=False)
    return data, signing.sign_cache(data, signature, page_shift=page_shift)


def _pack(root: Path, output: Path) -> dict[str, str]:
    files = {}
    with tarfile.open(output, 'w') as tar:
        for path in sorted(root.rglob('*')):
            name = path.relative_to(root).as_posix()
            info = tar.gettarinfo(str(path), name)
            info.uid = info.gid = info.mtime = 0
            info.uname, info.gname = 'root', 'wheel'
            if info.isfile():
                files[name] = _sha(path)
                with path.open('rb') as src:
                    tar.addfile(info, src)
            else:
                tar.addfile(info)
    _save(output.parent / 'system-files.json', files)
    return files


def _build_assets(args, board: str, ws: Path, layers: Path, release: dict):
    from project.build import cache as cache_mod, camera, prebuilt, system as system_mod
    from project.build.drivers import driver_plan, packaged_digest
    from project.build.ipsw import mother_kernelcache
    from project.gpu import package_stack
    profile = context.board_profile(board, args.ios)
    build = ROOT / profile['workspace']
    logs = ws / 'logs'
    jobs = str(getattr(args, 'jobs', 4))
    version = release['version']
    kinds = ('native', 'debug') if getattr(args, 'with_debug_kc', False) else ('native',)
    force = getattr(args, 'force_prebuilt', False)
    use_prebuilt = force or (not args.rebuild and not getattr(args, 'no_prebuilt', False) and prebuilt.enabled())
    want_drivers = dict.fromkeys(kinds, False)
    pb_receipt = None
    remote = None
    if use_prebuilt:
        _progress(tr(f'[2/7] Checking Actions prebuilts (iOS {version})...',
                     f'[2/7] 检查 Actions 预编译包 (iOS {version})...'))
        try:
            remote = prebuilt.fetch_remote_manifest().get('releases', {}).get(version)
            if not remote:
                raise ValueError(f'No prebuilt release for iOS {version}')
        except (OSError, ValueError, http.client.HTTPException) as err:
            _progress(tr(f'[2/7] Prebuilt unavailable ({err}), building locally',
                         f'[2/7] 预编译包不可用 ({err})，使用本地编译'))

    state = prebuilt.inspect_local_state(version, board, with_debug='debug' in kinds, remote_entry=remote)
    fetch_failed = use_prebuilt and remote is None
    if remote:
        changes = {kind: prebuilt.source_divergence(version, board, remote, debug=kind == 'debug')
                   for kind in kinds}
        want_kernel = force or (state['kernel_origin'] != 'local' and not changes['native']['kernel'])
        if not want_kernel:
            _progress(tr('[2/7] Using local kernel and drivers. Restore CI outputs with prebuilt fetch.',
                         '[2/7] 使用本地内核和驱动。用 prebuilt fetch 恢复 CI 产物。'))
        else:
            for kind in kinds:
                key = 'drivers_debug_origin' if kind == 'debug' else 'drivers_origin'
                want_drivers[kind] = force or (state[key] != 'local' and not changes[kind]['drivers'])
                if not want_drivers[kind]:
                    _progress(tr(f'[2/7] Using local {kind} drivers. Restore CI outputs with prebuilt fetch.',
                                 f'[2/7] 使用本地 {kind} 驱动。用 prebuilt fetch 恢复 CI 产物。'))
            try:
                pb_receipt = prebuilt.ensure_prebuilt(
                    version, board=board, remote_entry=remote, install_kernel=True,
                    install_drivers=any(want_drivers.values()), install_native=want_drivers['native'],
                    with_debug=want_drivers.get('debug', False),
                )
            except (OSError, ValueError, http.client.HTTPException, subprocess.CalledProcessError, tarfile.TarError) as err:
                fetch_failed = True
                want_drivers = dict.fromkeys(kinds, False)
                _progress(tr(f'[2/7] Prebuilt unavailable ({err}), building locally',
                             f'[2/7] 预编译包不可用 ({err})，使用本地编译'))
    if fetch_failed and pb_receipt is None:
        receipt_path = context.BUILD / 'output/prebuilt-receipt.json'
        local_receipt = _load(receipt_path) if receipt_path.is_file() else None
        if local_receipt and state['kernel_origin'] == 'prebuilt':
            local_changes = {
                kind: prebuilt.source_divergence(version, board, local_receipt, debug=kind == 'debug')
                for kind in kinds
            }
            if force or not local_changes['native']['kernel']:
                pb_receipt = local_receipt
                for kind in kinds:
                    key = 'drivers_debug_origin' if kind == 'debug' else 'drivers_origin'
                    want_drivers[kind] = (state.get(key) == 'prebuilt'
                                          and (force or not local_changes[kind]['drivers']))
                _progress(tr('[2/7] Offline: reusing intact local prebuilt outputs',
                             '[2/7] 离线：复用完整的本地预编译产物'))

    def project_cmd(label: str, log_name: str, action: str, what: str, *options: str) -> None:
        _run_logged(
            label,
            [str(ROOT / 'project.sh'), '--ios', release['version'], action, what, '--board', board, *options],
            logs / f'{log_name}.log',
        )

    kernel = context.BUILD / 'output' / (context.KERNEL_FILE + '.unstripped')
    stripped = context.BUILD / 'output' / context.KERNEL_FILE
    verify_cmd = [str(ROOT / 'project.sh'), '--ios', release['version'], 'verify', 'kernel', '-j', jobs]
    reuse_kernel = False
    local_kernel = state['kernel_origin'] == 'local'
    origin_path = kernel.parent / 'kernel-origin.json'
    if local_kernel and origin_path.is_file():
        origin = _load(origin_path)
        built_from = origin.get('kernel_sources_sha256')
        if ((origin.get('kernel_sha256') and origin['kernel_sha256'] != _sha(stripped))
                or (origin.get('kernel_unstripped_sha256') and origin['kernel_unstripped_sha256'] != _sha(kernel))
                or (built_from and built_from != prebuilt.kernel_sources_digest(version))):
            local_kernel = False
    if not args.rebuild and (pb_receipt or local_kernel) and kernel.exists() and stripped.exists():
        log_path = logs / 'verify-kernel.log'
        log_path.parent.mkdir(parents=True, exist_ok=True)
        with log_path.open('wb') as log:
            reuse_kernel = subprocess.run(verify_cmd, cwd=ROOT, stdout=log, stderr=subprocess.STDOUT).returncode == 0
    if reuse_kernel:
        _progress(tr(
            f'[2/7] Reusing existing XNU kernel ({_rel_path(kernel)})',
            f'[2/7] 复用已有 XNU 内核 ({_rel_path(kernel)})',
        ))
    else:
        _run_logged(
            tr(
                f'[2/7] Building XNU kernel (iOS {release["version"]}, -j {jobs})...',
                f'[2/7] 编译 XNU 内核 (iOS {release["version"]}, -j {jobs})...',
            ),
            [str(ROOT / 'project.sh'), '--ios', release['version'], 'build', 'kernel', '-j', jobs],
            logs / 'build-kernel.log',
        )
        _run_logged(
            tr('[2/7] Verifying XNU kernel...', '[2/7] 校验 XNU 内核...'),
            verify_cmd,
            logs / 'verify-kernel.log',
        )
    kernel_sha = _sha(kernel)
    loader = sshrd_mod.ensure_loader(secondary_reset=True, rebuild=args.rebuild)
    paths = {'pongo': sshrd_mod.pongo_image(), 'loader': loader}

    kernel_origin = 'prebuilt' if pb_receipt and reuse_kernel else 'local'
    mother_sha = _sha(mother_kernelcache(version, board))
    for kind in kinds:
        debug = kind == 'debug'
        kind_label = tr('Debug USB', '调试 USB') if debug else tr('Native USB', '原生 USB')
        out = build / 'debug-kc' if debug else build
        kc = out / 'output' / ('kernelcache.' + board)
        report = kc.with_name(kc.name + '.verification.json')
        kc_inputs = kc.with_name(kc.name + '.inputs.json')
        drivers_dir = build / ('drivers-debug' if debug else 'drivers')
        use_drivers = (kernel_origin == 'prebuilt' and want_drivers[kind] and prebuilt.drivers_ready(
            drivers_dir, board, release, kernel_sha, mother_sha, debug=debug, check_plan=not force
        ))
        drivers_origin = 'prebuilt' if use_drivers else 'local'
        expected_kc_inputs = cache_mod.inputs_digest(board, release, kernel_sha, mother_sha256=mother_sha, debug=debug)

        def verified(*, check_inputs: bool = True) -> bool:
            if not kc.exists() or not report.exists():
                return False
            if check_inputs:
                if not kc_inputs.exists():
                    return False
                saved_inputs = _load(kc_inputs)
                if saved_inputs.get('inputs_sha256') != expected_kc_inputs:
                    return False
                if (saved_inputs.get('kernel_origin') != kernel_origin
                        or saved_inputs.get('drivers_origin') != drivers_origin
                        or not drivers_dir.is_dir()
                        or saved_inputs.get('drivers_digest') != packaged_digest(drivers_dir)):
                    return False
                if use_drivers and saved_inputs.get('prebuilt_sha256') != pb_receipt['archive_sha256']:
                    return False
            result = _load(report)
            bundle_ids = set(result.get('bundle_ids', []))
            return (
                result.get('status') == 'passed'
                and result.get('sha256') == _sha(kc)
                and result.get('local_kernel_sha256') == kernel_sha
                and ('com.apple.driver.ProvInfoIOKit' in bundle_ids or release['major'] >= 16)
                and ('org.n51.driver.A7DebugUSB' in bundle_ids) == debug
                and ('com.apple.driver.AppleSynopsysOTGDevice' in bundle_ids) == (not debug)
                and {'com.apple.driver.AppleS5L8960XUSB', 'com.apple.driver.usb.AppleUSBHostT7000'} <= bundle_ids
            )

        if args.rebuild or not verified():
            options, driver_args = [], []
            if debug:
                options = ['--workspace', str(out), '--drivers-directory', str(drivers_dir)]
                driver_args = ['--output-directory', str(drivers_dir), '--usb-debug-peripheral']
                plan = driver_plan(board, ios=release['version'])
                for name in dict.fromkeys([*plan['default']['rebuilt'], 'A7DebugUSB']):
                    driver_args.extend(['--driver', name])
            if use_drivers:
                _progress(tr(
                    f'[3/7] Using prebuilt {kind_label} drivers ({board})',
                    f'[3/7] 使用预编译 {kind_label} 驱动 ({board})',
                ))
            else:
                project_cmd(
                    tr(f'[3/7] Building {kind_label} drivers ({board})...', f'[3/7] 编译 {kind_label} 驱动 ({board})...'),
                    f'build-drivers-{kind}', 'build', 'drivers', '-j', jobs, *driver_args,
                )
            project_cmd(
                tr(f'[3/7] Packaging {kind_label} kernelcache...', f'[3/7] 打包 {kind_label} kernelcache...'),
                f'build-kernelcache-{kind}', 'build', 'kernelcache', '-j', jobs, *options,
            )
            if not verified(check_inputs=False):
                kc_inputs.unlink(missing_ok=True)
                raise ValueError(tr(
                    f'{kind_label} kernelcache verification failed: {kc}',
                    f'{kind_label} kernelcache 校验未通过: {kc}',
                ))
            inputs_meta = {
                'board': board,
                'ios': release['version'],
                'build': release['build'],
                'debug': debug,
                'inputs_sha256': expected_kc_inputs,
                'kernel_origin': kernel_origin,
                'drivers_origin': drivers_origin,
                'drivers_digest': packaged_digest(drivers_dir),
            }
            if use_drivers:
                inputs_meta['prebuilt_sha256'] = pb_receipt.get('archive_sha256')
            _save(kc_inputs, inputs_meta)
        else:
            _progress(tr(
                f'[3/7] Reusing existing {kind_label} kernelcache',
                f'[3/7] 复用已有 {kind_label} kernelcache',
            ))
        paths[kind] = kc

    system_dir = layers / 'board-system'
    resources = system_dir / 'system-files.json'
    expected_system_digest = system_mod.configuration_digest(board, release['version'])
    if (
        args.rebuild
        or not resources.exists()
        or not (system_dir / 'system-overlay.tar').exists()
        or _load(resources).get('board') != board
        or _load(resources).get('build') != release['build']
        or _load(resources).get('config_sha256') != expected_system_digest
    ):
        project_cmd(
            tr(f'[4/7] Building board system layer ({board})...', f'[4/7] 构建机型系统层 ({board})...'),
            'build-system', 'build', 'system', '--output-directory', str(system_dir),
        )
    else:
        _progress(tr('[4/7] Reusing existing board system layer', '[4/7] 复用已有机型系统层'))

    gpu = package_stack.output_directory(context.BUILD / 'gpu', board, version) / 'overlay.tar'
    platform_gpu = gpu.parent / 'products'
    gpu_report = gpu.with_name('manifest.json')
    expected_gpu_digest = package_stack.input_digest(release, board)
    if (
        args.rebuild
        or not gpu.exists()
        or not gpu_report.exists()
        or _load(gpu_report).get('target') != release['build']
        or _load(gpu_report).get('input_sha256') != expected_gpu_digest
    ):
        _run_logged(
            tr('[4/7] Building GPU userspace components...', '[4/7] 构建 GPU 用户态组件...'),
            [
                str(ROOT / 'project.sh'), '--ios', release['version'],
                'build', 'gpu', '--board', board, '--userspace-only', '-j', jobs, '--output', str(platform_gpu),
            ],
            logs / 'build-gpu.log',
        )
        _run_logged(
            tr('[4/7] Packaging GPU userspace overlay...', '[4/7] 打包 GPU 用户态覆盖层...'),
            [
                str(ROOT / 'project.sh'), '--ios', release['version'],
                'build', 'gpu-userspace', '--board', board, '--products', str(platform_gpu), '--output', str(gpu.parent),
            ],
            logs / 'build-gpu-userspace.log',
        )
    else:
        _progress(tr('[4/7] Reusing existing GPU userspace overlay', '[4/7] 复用已有 GPU 用户态覆盖层'))
    archives = [system_dir / 'system-overlay.tar', gpu]
    camera_included = False
    if 'camera_profile' in profile:
        cam_dir = layers / 'camera'
        cam_report = cam_dir / 'camera-overlay.json'
        cam_tar = cam_dir / 'camera-system-overlay.tar'
        expected_cam_digest = camera.input_digest(board, release)
        if (
            args.rebuild
            or not cam_tar.exists()
            or not cam_report.exists()
            or _load(cam_report).get('board') != board
            or _load(cam_report).get('build') != release['build']
            or _load(cam_report).get('input_sha256') != expected_cam_digest
        ):
            project_cmd(
                tr(f'[4/7] Building camera userspace overlay ({board})...', f'[4/7] 构建相机用户态覆盖层 ({board})...'),
                'build-camera', 'build', 'camera', '--output-directory', str(cam_dir),
            )
        else:
            _progress(tr('[4/7] Reusing existing camera userspace overlay', '[4/7] 复用已有相机用户态覆盖层'))
        archives.append(cam_tar)
        camera_included = True
    return paths, archives, camera_included, gpu_report


def _shell_layers(ws: Path, layers: Path, version: str) -> list[Path]:
    from project.build import debug_shell, runtime_system, usb_ssh
    archive = context.DEPS / 'sshtars/ssh.tar.gz'
    if not archive.is_file():
        raise RuntimeError(tr(
            f'Missing {archive}; run ./project.sh bootstrap first',
            f'缺少 {archive}，请先执行 ./project.sh bootstrap',
        ))
    shell = layers / 'debug-shell'
    with (layers / 'debug-shell.log').open('w') as log, contextlib.redirect_stdout(log):
        debug_shell.build(shell, archive, None)
    with (layers / 'runtime-system.log').open('w') as log, contextlib.redirect_stdout(log):
        runtime_system.build(layers / 'runtime-system')
    binary = layers / 'runtime-system/root/usr/local/n51/bin/a7-runtime-trust'
    binary.parent.mkdir(parents=True, exist_ok=True)
    linker = shutil.which('ld64.lld')
    if not linker:
        raise RuntimeError(tr(
            'ld64.lld is required to compile a7-runtime-trust',
            '编译 a7-runtime-trust 需要 ld64.lld',
        ))
    _run_logged(
        tr(
            '[5/7] Building runtime trust loader (a7-runtime-trust)...',
            '[5/7] 编译运行时信任加载工具 (a7-runtime-trust)...',
        ),
        [
            str(ROOT / 'tools/prefix/bin/clang-arm64'), '-isysroot', str(context.SDK_SOURCE),
            '-O2', '-Wno-fuse-ld-path', '-fuse-ld=' + linker,
            f'-Wl,-platform_version,ios,{version},{version},-adhoc_codesign',
            str(BOOT / 'runtime_trust.c'), '-o', str(binary),
        ],
        ws / 'logs/build-runtime-trust.log',
    )
    signing.verify(binary)
    key = ws / USB_SSH_KEY
    key.parent.mkdir(parents=True, exist_ok=True)
    os.chmod(key.parent, 0o700)
    if not key.exists():
        subprocess.run(['ssh-keygen', '-q', '-t', 'ecdsa', '-b', '256', '-N', '', '-C', 'a7-usb', '-f', str(key)], check=True)
    with (layers / 'ssh-service.log').open('w') as log, contextlib.redirect_stdout(log):
        usb_ssh.stage(layers / 'ssh-service', None, archive, key.with_suffix('.pub'))
    return [shell / 'root', layers / 'runtime-system/root', layers / 'ssh-service/root']


def _verify_package(out: Path, cache: str, jobs: dict, target: str, *,
                    extra_entries: dict[str, list[bytes]] | None = None, major: int = 13) -> None:
    cache_name = Path(cache).name
    data = (out / cache_name).read_bytes()
    sig = (out / (cache_name + '.sig')).read_bytes()
    entries = plistlib.loads(data)['LaunchDaemons']
    if _fairplay_job(entries) != target or any(entries.get(k) != v for k, v in jobs.items()):
        raise ValueError(tr(
            'Merged launchd jobs do not match staged jobs',
            '合并后的 launchd 任务与暂存任务不一致',
        ))
    directories = signing.code_directory_hashes(sig)
    if not directories:
        raise ValueError(tr(
            'launchd cache is missing standalone CodeDirectory signature',
            'launchd 缓存缺少独立 CodeDirectory 签名',
        ))
    for i in range(struct.unpack_from('>I', sig, 8)[0]):
        pos = struct.unpack_from('>I', sig, 16 + i * 8)[0]
        magic, length = struct.unpack_from('>II', sig, pos)
        if magic != 0xfade0c02:
            continue
        cd = sig[pos:pos + length]
        start = struct.unpack_from('>I', cd, 16)[0]
        size, alg, _, exponent = cd[36:40]
        page = 1 << exponent
        algorithm = {1: 'sha1', 2: 'sha256', 3: 'sha256', 4: 'sha384'}[alg]
        expected = b''.join(
            hashlib.new(algorithm, data[n:n + page]).digest()[:size]
            for n in range(0, len(data), page)
        )
        if cd[start:] != expected:
            raise ValueError(tr(
                'launchd cache signature verification failed',
                'launchd 缓存签名校验失败',
            ))
    files = _load(out / 'system-files.json')
    with tarfile.open(out / 'system-overlay.tar') as tar:
        actual = {}
        for m in tar:
            if m.uid or m.gid:
                raise ValueError(tr(
                    f'Overlay file owner is not root:wheel: {m.name}',
                    f'覆盖层文件属主非 root:wheel: {m.name}',
                ))
            if m.isfile():
                actual[m.name] = hashlib.file_digest(tar.extractfile(m), 'sha256').hexdigest()
    if actual != files or any(
        files[(cache + suffix).lstrip('/')] != _sha(out / (cache_name + suffix))
        for suffix in ('', '.sig')
    ):
        raise ValueError(tr(
            'System overlay contents do not match system-files.json or signed cache',
            '系统覆盖层内容与 system-files.json 或已签名缓存不一致',
        ))
    module = (out / 'userland.trustcache').read_bytes()
    _, width = ios13._trust_format(module)
    trusted = {module[i:i + width] for i in range(24, len(module), width)}
    if any(entry.ljust(width, b'\0') not in trusted for entry in directories):
        raise ValueError(tr(
            'userland trustcache is missing launchd cache signature entry',
            'userland trustcache 缺少 launchd 缓存签名项',
        ))
    for name, extra in (extra_entries or {}).items():
        if any(entry.ljust(width, b'\0') not in trusted for entry in extra):
            raise ValueError(tr(
                f'userland trustcache is missing extra signature entry: {name}',
                f'userland trustcache 缺少附加签名项: {name}',
            ))
    if (out / 'boot.trustcache').read_bytes() != ios13.boot_trustcache(out, module, major):
        raise ValueError(tr('boot.trustcache verification mismatch', 'boot.trustcache 校验不匹配'))


def prepare(args) -> dict:
    from project.build.wifi import stage_userspace
    from project.build import binary_patch, coreui, fstab_spec, system
    board = args.board or boot_device(args)['board']
    release = releases.ios_profile(args.ios)
    profile = context.board_profile(board, args.ios)
    major = release['major']
    ws = workspace_dir(args, board)
    layers, out = ws / 'layers', ws / 'userland'
    layers.mkdir(parents=True, exist_ok=True)
    out.mkdir(exist_ok=True)
    kernel_source = releases.resolve_source(release, 'kernel', profile=profile)
    system_source = releases.resolve_source(release, 'system', profile=profile)
    ipsw, system_board = system_source['ipsw'], system_source['board']
    if not system_source['present']:
        raise ValueError(tr(f'Target IPSW does not exist: {ipsw}', f'目标 IPSW 不存在: {ipsw}'))
    _progress(tr(
        f'[1/7] Extracting target DeviceTree and StaticTrustCache ({_board_display(board)}, iOS {release["version"]})...',
        f'[1/7] 提取目标系统 DeviceTree 与 StaticTrustCache ({_board_display(board)}, iOS {release["version"]})...',
    ))
    img4 = _img4_tool()
    with ZipFile(ipsw) as archive:
        manifest = _identity(archive, release, system_board)
        boot_assets = ios13.extract_boot_assets(archive, manifest, out, img4, major)

    flash_cfg = release['flash']
    paths, archives, camera_included, gpu_report = _build_assets(args, board, ws, layers, release)
    paths.update(boot_assets)
    if flash_cfg.get('fstab_spec'):
        fstab = layers / 'fstab-spec'
        with (layers / 'fstab-spec.log').open('w') as log, contextlib.redirect_stdout(log):
            fstab_spec.build_fstab_spec_overlay(ipsw, fstab, board=system_board)
        archives.append(fstab / 'overlay.tar')

    roots = _shell_layers(ws, layers, release['version'])
    roots.append(coreui.prepare(release, system_source))

    binary_recipes = [ROOT / p for p in release.get('patches', {}).get('binaries', ())]
    if binary_recipes:
        bin_dir = layers / 'binary-patches'
        bin_root = bin_dir / 'root'
        if bin_root.exists():
            shutil.rmtree(bin_root)
        bin_root.mkdir(parents=True, exist_ok=True)
        target_specs = [(recipe_path, _load(recipe_path)['path']) for recipe_path in binary_recipes]
        stock_bins = _stock(ipsw, system_board, [path for _, path in target_specs])
        for recipe_path, target_path in target_specs:
            rel = target_path.lstrip('/')
            stock_file = bin_dir / 'stock' / rel
            _put(stock_file, stock_bins[target_path], 0o755)
            with (layers / f'{recipe_path.stem}.log').open('w') as log, contextlib.redirect_stdout(log):
                binary_patch.apply_profile(
                    stock_file, bin_root / rel, recipe_path, root=bin_root, release=release,
                )
        roots.append(bin_root)

    sources = system.system_configuration(board, release['version'])['sources']
    if 'wifi-userspace' in sources:
        wifi = layers / 'wifi-firmware'
        with (layers / 'wifi-firmware.log').open('w') as log, contextlib.redirect_stdout(log):
            stage_userspace(system.source_path(sources['wifi-userspace']), wifi)
        roots.append(wifi / 'system-overlay')

    bt_donor = None
    bt_patched = False
    fairplay_target = f"{DAEMONS}com.apple.fairplayd.{profile['fairplay_variant']}.plist"
    bt_patch = flash_cfg.get('bluetooth_patch')
    if bt_patch and not getattr(args, 'skip_bluetooth', False):
        _progress(tr(
            '[5/7] Preparing Bluetooth and wireless userspace components...',
            '[5/7] 准备蓝牙与无线用户态组件...',
        ))
        bt_dir = layers / 'bluetooth'
        bluetool_der = bool(flash_cfg.get('bluetool_der', major >= 15))
        if flash_cfg.get('bluetooth_source') == 'target':
            target_bt = _stock(ipsw, system_board, ['/usr/sbin/bluetoothd', '/usr/sbin/BlueTool'])
            bt_donor, bt_files = _bluetooth_source(
                board, getattr(args, 'bluetooth_ipsw', None), names=['/usr/sbin/BlueTool'],
            )
            stock_bt = target_bt['/usr/sbin/bluetoothd']
            target_bluetool_xml = (
                binary_patch.extract_entitlements_xml(target_bt['/usr/sbin/BlueTool'])
                if bluetool_der else None
            )
        else:
            bt_donor, bt_files = _bluetooth_source(board, getattr(args, 'bluetooth_ipsw', None))
            stock_bt = bt_files['/usr/sbin/bluetoothd']
            target_bluetool_xml = None
        _put(bt_dir / 'stock/bluetoothd', stock_bt, 0o755)
        with (layers / 'bluetooth-patch.log').open('w') as log, contextlib.redirect_stdout(log):
            binary_patch.apply_profile(
                bt_dir / 'stock/bluetoothd', bt_dir / 'root/usr/sbin/bluetoothd',
                ROOT / bt_patch,
            )
        if '/usr/sbin/BlueTool' in bt_files:
            bluetool_out = bt_dir / 'root/usr/sbin/BlueTool'
            _put(bluetool_out, bt_files['/usr/sbin/BlueTool'], 0o755)
            if bluetool_der:
                binary_patch.resign_der_entitlements(bluetool_out, target_bluetool_xml)
        roots.append(bt_dir / 'root')
        bt_patched = True

    shader_override = getattr(args, 'pipeline_cache_dir', None)
    shader_root, shader_libs, shader_files = _pipeline_cache_source(
        board, release['version'], shader_override
    )
    if shader_root is not None:
        shader_stage = layers / 'pipeline-cache/root'
        if shader_stage.exists():
            shutil.rmtree(shader_stage)
        for rel, content in shader_files.items():
            _put(shader_stage / rel, content, 0o644)
        roots.append(shader_stage)

    _progress(tr(
        '[6/7] Merging system overlay, launchd cache, and signed trustcache...',
        '[6/7] 合并系统覆盖层、launchd 缓存与签名 trustcache...',
    ))
    cache = release['launchd_cache']
    cache_name = Path(cache).name
    descs = ['/' + (lib / 'pipelines.desc').as_posix() for lib in shader_libs]
    stock_paths = [cache, cache + '.sig', *descs]
    oblit_prefs = '/System/Library/Obliteration/GlobalPreferences.plist'
    oblit_updates = flash_cfg.get('obliteration_prefs') or {}
    if oblit_updates:
        stock_paths.append(oblit_prefs)
    original = _stock(ipsw, system_board, stock_paths)
    missing_libs = [d for d in descs if d not in original]
    if missing_libs:
        raise ValueError(tr(
            f'Target IPSW is missing shader pipeline cache libraries: {missing_libs}',
            f'目标 IPSW 中缺少着色器管线缓存库: {missing_libs}',
        ))

    overlay = out / 'system-overlay.tar'
    with tempfile.TemporaryDirectory(dir=ws) as tmp:
        root = Path(tmp)
        for path in archives:
            with tarfile.open(path) as tar:
                tar.extractall(root, filter='data')
        if shader_override is not None:
            for prior in list(root.rglob('pipelines.A7')):
                if prior.is_file() and prior.parent.name.endswith('.pipelinelib'):
                    prior.unlink(missing_ok=True)
                    (prior.parent / 'functions').unlink(missing_ok=True)
        for layer in roots:
            shutil.copytree(layer, root, dirs_exist_ok=True, symlinks=True)
        wifi_job = release['wifi_loader_job']
        legacy_wifi_plist = DAEMONS + 'com.apple.wifiFirmwareLoaderLegacy.plist'
        if wifi_job != legacy_wifi_plist:
            (root / legacy_wifi_plist.lstrip('/')).unlink(missing_ok=True)
        daemon_names = [
            wifi_job,
            *(DAEMONS + 'org.n51.usb-' + s + '.plist' for s in ('shell', 'power', 'ssh')),
        ]
        jobs = {
            n: plistlib.loads((root / n.lstrip('/')).read_bytes())
            for n in daemon_names
            if (root / n.lstrip('/')).is_file()
        }
        staged_cache = root / cache.lstrip('/')
        base_cache_bytes = staged_cache.read_bytes() if staged_cache.is_file() else original[cache]
        launchd_cache = plistlib.loads(base_cache_bytes)
        rootfs_manifest = rootfs.load_rootfs_manifest(profile, release)
        if rootfs_manifest and rootfs_manifest['copy']:
            with tarfile.open(rootfs.ensure_donor_tar(profile, release)) as tar:
                donor_cache = plistlib.loads(tar.extractfile(cache.lstrip('/')).read())
                for item in tar:
                    if item.name == cache.lstrip('/'):
                        continue
                    tar.extract(item, root, filter='data')
                    name = '/' + item.name
                    if name in donor_cache['LaunchDaemons']:
                        jobs[name] = donor_cache['LaunchDaemons'][name]
        gpu = _load(gpu_report)
        launchd_cache['SystemLibraryTreeState'].update(gpu['SystemLibraryTreeState'])
        if (
            wifi_job not in jobs
            and (root / 'usr/libexec/wifiFirmwareLoaderLegacy').is_file()
            and wifi_job in launchd_cache['LaunchDaemons']
        ):
            updated_wifi = dict(launchd_cache['LaunchDaemons'][wifi_job])
            updated_wifi['ProgramArguments'] = ['/usr/libexec/wifiFirmwareLoaderLegacy']
            if major >= 16:
                updated_wifi['LaunchEvents']['com.apple.iokit.matching']['com.apple.wifiFirmwareLoader'] = {
                    'IOProviderClass': 'AppleBCMWLANCoreFirmwareLoader',
                }
            jobs[wifi_job] = updated_wifi
            _put(root / wifi_job.lstrip('/'), plistlib.dumps(updated_wifi, fmt=plistlib.FMT_XML, sort_keys=False))
        donor = _stage_fairplay(root, profile, release, getattr(args, 'fairplay_ipsw', None),
                                fairplay_target, launchd_cache['LaunchDaemons'])
        if donor:
            paths['fairplay_ipsw'] = donor
        if not bt_patched and BLUETOOTH_JOB in launchd_cache['LaunchDaemons']:
            disabled_bt = dict(launchd_cache['LaunchDaemons'][BLUETOOTH_JOB])
            disabled_bt['Disabled'] = True
            jobs[BLUETOOTH_JOB] = disabled_bt
            _put(
                root / BLUETOOTH_JOB.lstrip('/'),
                plistlib.dumps(disabled_bt, fmt=plistlib.FMT_XML, sort_keys=False),
            )
        for key, extra_env in (flash_cfg.get('launchd_env') or {}).items():
            if key in launchd_cache['LaunchDaemons']:
                job = dict(launchd_cache['LaunchDaemons'][key])
                env = dict(job.get('EnvironmentVariables') or {})
                env.update(extra_env)
                job['EnvironmentVariables'] = env
                jobs[key] = job
        if oblit_updates:
            prefs = plistlib.loads(original[oblit_prefs])
            prefs.update(oblit_updates)
            _put(root / oblit_prefs.lstrip('/'), plistlib.dumps(prefs, fmt=plistlib.FMT_BINARY, sort_keys=False))
        for plist in sorted((root / DAEMONS.lstrip('/')).glob('*.plist')):
            name = DAEMONS + plist.name
            if name not in launchd_cache['LaunchDaemons'] and name not in jobs:
                jobs[name] = plistlib.loads(plist.read_bytes())
        data, sig = _merged_cache(launchd_cache, original[cache + '.sig'], jobs,
                                  page_shift=12 if major >= 16 else None)
        for suffix, content in (('', data), ('.sig', sig)):
            _put(root / (cache + suffix).lstrip('/'), content)
            _put(out / (cache_name + suffix), content)
        _pack(root, overlay)

    extra_trust: dict[str, list[bytes]] = {}
    cache_recipes = []
    for path in release.get('patches', {}).get('shared_cache', ()):
        capability = _load(ROOT / path).get('capability')
        if not capability or profile.get('capabilities', {}).get(capability):
            cache_recipes.append(ROOT / path)
    if cache_recipes or major >= 16:
        from project.gpu.target_root import CACHE, target_root
        stock_cache = target_root(release, profile=profile) / CACHE
        extra_trust = _prepare_dyld_cache(stock_cache, out, cache_recipes, paths,
                                          page_shift=12 if major >= 16 else None,
                                          include_all_members=major >= 16)

    module, hashes = signing.overlay_trustcache(overlay, extra_entries=extra_trust,
                                                version=2 if major >= 16 else 1)
    (out / 'userland.trustcache').write_bytes(module)
    boot_cache = out / 'boot.trustcache'
    previous_cache = boot_cache.read_bytes() if boot_cache.is_file() else None
    boot_cache.write_bytes(ios13.boot_trustcache(out, module, major))
    _progress(tr('[7/7] Verifying offline firmware package and signatures...', '[7/7] 校验离线固件包与签名...'))
    _verify_package(out, cache, jobs, fairplay_target, extra_entries=extra_trust, major=major)

    paths.update(
        ipsw=ipsw,
        overlay=overlay,
        trustcache=boot_cache,
        **{n: out / n for n in ('system-files.json', 'userland.trustcache', cache_name, cache_name + '.sig')},
    )
    if bt_donor is not None:
        paths['bluetooth_ipsw'] = bt_donor

    record = {
        'board': board,
        'ios': release['version'],
        'major': major,
        'build': release['build'],
        'mother_board': kernel_source['board'],
        'kernel_board': kernel_source['board'],
        'system_board': system_board,
        'gpu_reference_board': gpu['gpu_reference'],
        'os_dmg': manifest['OS']['Info']['Path'],
        'signed_files': len(hashes),
        'camera_included': camera_included,
        'bluetooth_patched': bt_patched,
        'pipeline_cache_included': shader_root is not None,
        'pipeline_cache_source': _rel_path(shader_root) if shader_root is not None else None,
        'pipeline_cache_libraries': [lib.as_posix() for lib in shader_libs],
        'assets': {k: _asset(p) for k, p in paths.items()},
    }
    exclude_paths = list(rootfs_manifest['exclude']) if rootfs_manifest and rootfs_manifest['exclude'] else []
    if not bt_patched and BT_AUDIO_HAL_PLUGIN not in exclude_paths:
        exclude_paths.append(BT_AUDIO_HAL_PLUGIN)
    if exclude_paths:
        record['exclude_paths'] = exclude_paths
        with tempfile.NamedTemporaryFile('w', dir=ws, suffix='.txt', delete=False) as tf:
            tf.write('\n'.join(exclude_paths) + '\n')
            tmp_exc = Path(tf.name)
        try:
            record['rootfs_stats'] = rootfs.stream_stats(ipsw, record['os_dmg'], exclude_file=tmp_exc)
        finally:
            tmp_exc.unlink(missing_ok=True)
    else:
        record['rootfs_stats'] = rootfs.stream_stats(ipsw, record['os_dmg'])
    if major >= 16:
        record['cryptex_components'] = {key: manifest[key]['Info']['Path'] for key in CRYPTEX_DIRS}
        stats = {'OS': record['rootfs_stats']}
        for key, dmg in record['cryptex_components'].items():
            stats[key] = rootfs.stream_stats(ipsw, dmg, board=system_board, component=key)
        record['component_stats'] = stats
        record['rootfs_stats'] = {k: sum(v[k] for v in stats.values()) for k in stats['OS']}
    _save(ws / 'prepared-manifest.json', record)
    state_mod.record_prepared(ws, record)
    _refresh_install_manifests(ws, record, previous_cache)
    return record


def _installed_pair(ws: Path, live: dict, mode: str, system: str | None) -> dict | None:
    """An explicit volume takes precedence over the default installation mode."""
    pattern = 'latest-install-*.json' if system else f'latest-install-{mode}.json'
    for directory in (_device_dir(ws, live['ecid']), ws):
        for path in directory.glob(pattern):
            rec = _load(path)
            if (rec.get('board') == live['board'] and ecid(rec['ecid']) == live['ecid']
                    and (not system or Path(rec['system_device']).name == Path(system).name)):
                return {'mode': path.stem.removeprefix('latest-install-'), **rec}
    return state_mod.find_device_install(
        live['ecid'], system_device=system, mode=None if system else mode, workspace=None if system else ws,
    )


def _same_install(boot: dict, installed: dict) -> bool:
    return (ecid(boot['ecid']) == ecid(installed['ecid']) and boot['ios'] == installed['ios']
            and all(Path(boot[k]).name == Path(installed[k]).name for k in ('system_device', 'data_device')))


def _installed_boot_records(ws: Path, installed: dict) -> dict:
    """Resolve the actual pair, since a mode alias can point at another installation."""
    mode = installed['mode']
    slot = state_mod.slot_dir_name(mode, installed.get('system_name'))
    root = _device_dir(ws, installed['ecid']) / 'boot'
    records = {}
    for kind in ('native', 'debug'):
        for folder in dict.fromkeys((root / slot, root / mode, ws / 'boot' / mode)):
            path = folder / f'boot-manifest-{kind}.json'
            if not path.is_file():
                continue
            boot = _load(path)
            if _same_install(boot, installed):
                for asset in boot['assets'].values():
                    asset['path'] = str((folder / asset['path']).resolve())
                records[kind] = boot
                break
    return records


def _refresh_install_manifests(ws, record, previous_cache: bytes | None = None):
    board = record['board']
    install_records: list[tuple[str, dict]] = []
    seen_refresh: set[tuple[str, str, str]] = set()
    for installed in state_mod.installs_for_workspace(ws, board, record['ios']):
        key = (ecid(installed['ecid']), installed['system_device'], installed['data_device'])
        seen_refresh.add(key)
        install_records.append((installed['mode'], installed))
    dev_root = ws / 'devices'
    if dev_root.is_dir():
        for dev_dir in sorted(dev_root.iterdir()):
            if not dev_dir.is_dir():
                continue
            for mode in ('dual', 'triple'):
                latest = dev_dir / f'latest-install-{mode}.json'
                if latest.exists():
                    installed = _load(latest)
                    key = (ecid(installed['ecid']), installed['system_device'], installed['data_device'])
                    if key not in seen_refresh:
                        seen_refresh.add(key)
                        install_records.append((mode, installed))
    for mode in ('dual', 'triple'):
        latest = ws / f'latest-install-{mode}.json'
        if latest.exists():
            installed = _load(latest)
            key = (ecid(installed['ecid']), installed['system_device'], installed['data_device'])
            if key not in seen_refresh:
                seen_refresh.add(key)
                install_records.append((mode, installed))
    for mode, installed in install_records:
        if (installed.get('board') == board and installed.get('ios') == record['ios']
                and state_mod.system_board(installed) == state_mod.system_board(record)):
            # Preparing new files does not install a different keybagd on this System.
            boot = _installed_boot_records(ws, installed).get('native')
            trust = boot['assets']['trustcache'] if boot else None
            if trust and _checked(trust) == _checked(record['assets']['trustcache']):
                # Legacy manifests shared the package path that prepare just replaced.
                if (previous_cache and trust['sha256'] != record['assets']['trustcache']['sha256']
                        and hashlib.sha256(previous_cache).hexdigest() == trust['sha256']):
                    slot = state_mod.slot_dir_name(mode, installed.get('system_name'))
                    pinned = _device_dir(ws, installed['ecid']) / 'boot' / slot / 'boot.trustcache'
                    _put(pinned, previous_cache)
                    trust = _asset(pinned)
                else:
                    trust = None
            write_boot_manifests(
                ws, record, installed, mode,
                installed['system_device'], installed['data_device'], installed['session'],
                system_name=installed.get('system_name'), data_name=installed.get('data_name'),
                refresh_state=True, trustcache_override=trust,
                bag_key=installed.get('bag_key') or (boot and boot.get('bag_key')),
            )


def _session_dir(ws: Path, name: str) -> Path:
    path = ws / 'sessions' / f'{name}-{time.time_ns()}'
    path.mkdir(parents=True)
    return path


def _require_sshrd(live: dict, sh, message: str) -> None:
    bootargs = live.get('bootargs') or sh('sysctl -n kern.bootargs').decode(errors='replace')
    if 'rd=md0' not in bootargs.split():
        raise RuntimeError(message)


def recovery_session(args, port: str | None = None, expected_ecid: str | None = None):
    found = []
    for number, actual_port in usb_ssh_endpoints(args, port):
        sh = remote_shell(number)
        try:
            live = live_identity(sh(IDENTITY_CMD, timeout=10))
        except (subprocess.SubprocessError, ValueError):
            continue
        live.update(device_id=number, port=actual_port)
        if live['board'] and _matches(args, live) and (not expected_ecid or live['ecid'] == expected_ecid):
            found.append((live, sh))
    return _one(found)


def _fmt_vol_list(vols: list[dict]) -> str:
    return ' + '.join(
        f"{v['name']} ({v['device']}, {apfs_mod.human_bytes(v['used_bytes'])})"
        for v in vols
    )


def secondary_groups(volumes: list[dict]) -> list[dict]:
    """Group existing non-primary OS volumes (slice >= 3, role in None/System/Data)."""
    sec = [v for v in volumes if v['slice'] >= 3 and v['role'] in (0, 1, 0x40)]
    used_slices: set[int] = set()
    groups: list[dict] = []

    dual_vols = [v for v in sec if v['role'] in (1, 0x40) or v['name'] in ('SystemB', 'DataB')]
    if dual_vols:
        used_slices.update(v['slice'] for v in dual_vols)
        groups.append({
            'kind': 'dual',
            'label': _system_label('dual', 'SystemB'),
            'target_system': 'SystemB',
            'target_data': 'DataB',
            'slices': [v['slice'] for v in dual_vols],
            'volumes': dual_vols,
            'used_bytes': sum(v['used_bytes'] for v in dual_vols),
            'desc': _fmt_vol_list(dual_vols),
        })

    by_suffix: dict[str, list[dict]] = {}
    order: list[str] = []
    others: list[dict] = []
    for v in sec:
        if v['slice'] in used_slices:
            continue
        name = v['name']
        suffix = None
        if name.startswith('System') and len(name) > 6:
            suffix = name[6:]
        elif name.startswith('Data') and len(name) > 4:
            suffix = name[4:]
        if suffix:
            if suffix not in by_suffix:
                by_suffix[suffix] = []
                order.append(suffix)
            by_suffix[suffix].append(v)
        else:
            others.append(v)

    for suffix in order:
        gvols = by_suffix[suffix]
        groups.append({
            'kind': 'triple',
            'label': _system_label('triple', f'System{suffix}'),
            'target_system': f'System{suffix}',
            'target_data': f'Data{suffix}',
            'slices': [v['slice'] for v in gvols],
            'volumes': gvols,
            'used_bytes': sum(v['used_bytes'] for v in gvols),
            'desc': _fmt_vol_list(gvols),
        })

    for v in others:
        groups.append({
            'kind': 'other',
            'label': tr(f"Other volume ({v['name']})", f"其他分区 ({v['name']})"),
            'target_system': '',
            'target_data': '',
            'slices': [v['slice']],
            'volumes': [v],
            'used_bytes': v['used_bytes'],
            'desc': _fmt_vol_list([v]),
        })
    return groups


def next_volume_pair(volumes: list[dict]) -> tuple[str, str, str, str]:
    """Return (mode, system_name, data_name, label) for adding a new non-conflicting OS."""
    names = {v['name'] for v in volumes}
    has_dual_role = any(v['role'] in (1, 0x40) for v in volumes)
    if not has_dual_role and 'SystemB' not in names and 'DataB' not in names:
        return 'dual', 'SystemB', 'DataB', _system_label('dual', 'SystemB')
    for ch in 'CDEFGHIJKLMNOPQRSTUVWXYZ':
        sys_n, data_n = f'System{ch}', f'Data{ch}'
        if sys_n not in names and data_n not in names:
            return 'triple', sys_n, data_n, _system_label('triple', sys_n)
    raise ValueError(tr('No available system volume names left', '已无可用的系统分区命名'))


def conflicting_volumes(volumes: list[dict], mode: str, system: str | None = None,
                        data: str | None = None) -> tuple[tuple[str, str], list[dict]]:
    suffix = 'B' if mode == 'dual' else 'C'
    names = system or ('System' + suffix), data or ('Data' + suffix)
    if names[0] == names[1]:
        raise ValueError(tr('Specify two distinct unused volume names', '请指定两个未占用且不同的分区名'))
    conflicts = [
        v for v in volumes
        if v['name'] in names or (mode == 'dual' and v['role'] in (1, 0x40))
    ]
    return names, conflicts


def volume_names(volumes: list[dict], mode: str, system: str | None = None,
                 data: str | None = None) -> tuple[str, str]:
    names, conflicts = conflicting_volumes(volumes, mode, system, data)
    if conflicts:
        desc = _fmt_vol_list(conflicts)
        if mode == 'dual':
            raise ValueError(tr(
                f'Conflicting volumes found: {desc}. Pass --replace to overwrite, or use --mode triple to add a new volume.',
                f'检测到已有冲突分区: {desc}。可加 --replace 覆盖旧分区，或改用 --mode triple 新增分区。',
            ))
        raise ValueError(tr(
            f'Volumes with the same name already exist: {desc}. Pass --replace to overwrite, or use --system-name/--data-name.',
            f'检测到已有同名分区: {desc}。可加 --replace 覆盖旧分区，或用 --system-name/--data-name 指定新分区名。',
        ))
    return names


def _ensure_sep(sh, volumes: list[dict]) -> None:
    """Load native SEP firmware before deleting/creating encrypted APFS volumes."""
    if sh('if /usr/libexec/seputil --ping >/dev/null 2>&1; then echo ok; fi', timeout=15).strip() == b'ok':
        return
    candidates = [v for v in volumes if v['role'] == 0 and v['encrypted'] == 'UNENCRYPTED']
    if not candidates:
        raise RuntimeError(tr(
            'No unencrypted native System volume found; cannot load SEP firmware',
            '找不到未加密的原生 System 分区，无法加载 SEP 固件',
        ))
    mounts = sh('/sbin/mount', timeout=15).decode(errors='replace')
    for volume in sorted(candidates, key=lambda v: (v['name'] != 'System', v['slice'])):
        node = apfs_mod.disk_node(volume['slice'])
        already = f'{node} on /mnt1 ' in mounts
        if not already:
            sh(f'mkdir -p /mnt1\nmount_apfs -o ro {node} /mnt1', timeout=30)
        try:
            if sh(f'if test -f /mnt1/{SEP}; then echo yes; fi', timeout=10).strip() != b'yes':
                continue
            sh(
                f'/usr/libexec/seputil --load /mnt1/{SEP}\n'
                'for _ in 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15; do /usr/libexec/seputil --ping && break; sleep 1; done\n'
                '/usr/libexec/seputil --ping',
                timeout=120,
            )
            return
        finally:
            if not already:
                sh('/sbin/umount /mnt1 || true', timeout=30)
    raise RuntimeError(tr(
        f'Native System volume is missing {SEP}; cannot load SEP firmware',
        f'原生 System 分区缺少 {SEP}，无法加载 SEP 固件',
    ))


def _parse_replace_slices(spec: str | None) -> list[int]:
    if not spec:
        return []
    slices = []
    for part in spec.split(','):
        text = part.strip()
        if not text:
            continue
        num = int(text)
        if num not in slices:
            slices.append(num)
    return slices


def _reuse_slots(deleted_vols: list[dict], mode: str,
                 names: tuple[str, str]) -> tuple[int | None, int | None]:
    """Pick original APFS slots to reuse when recreating replaced System/Data volumes."""
    if not deleted_vols:
        return None, None
    remaining = sorted(deleted_vols, key=lambda v: v['slice'])

    def take(predicate) -> int | None:
        for i, vol in enumerate(remaining):
            if predicate(vol):
                return remaining.pop(i)['slice']
        return None

    sys_slot = (
        take(lambda v: v['name'] == names[0] and v.get('encrypted') != 'encrypted')
        or take(lambda v: v['name'] == names[0])
        or (take(lambda v: v['role'] == 1) if mode == 'dual' else None)
    )
    data_slot = (
        take(lambda v: v['name'] == names[1] and v.get('encrypted') == 'encrypted')
        or take(lambda v: v['name'] == names[1])
        or (take(lambda v: v['role'] == 0x40) if mode == 'dual' else None)
    )
    if sys_slot is None:
        sys_slot = (
            take(lambda v: v.get('encrypted') != 'encrypted')
            or take(lambda _v: True)
        )
    if data_slot is None:
        data_slot = (
            take(lambda v: v.get('encrypted') == 'encrypted')
            or take(lambda _v: True)
        )
    return sys_slot, data_slot


def _is_binary_bytes(data: bytes) -> bool:
    sample = data[:4096]
    if not sample:
        return False
    if b'\x00' in sample:
        return True
    ctrl = sum(1 for b in sample if b < 32 and b not in (9, 10, 13))
    return ctrl * 10 > len(sample)


def _role_label(role: int) -> str:
    if not is_zh():
        return apfs_mod.ROLES.get(role, f'0x{role:02x}')
    return {
        0x00: '无',
        0x01: '系统',
        0x02: '用户',
        0x04: 'Recovery',
        0x08: 'VM',
        0x10: 'Preboot',
        0x20: 'Installer',
        0x40: '数据',
        0x80: 'Baseband',
        0xC0: 'Update',
        0x100: 'xART',
        0x140: 'Hardware',
    }.get(role, f'0x{role:02x}')


def _volume_plan_lines(args) -> list[str]:
    live, sh = recovery_session(args)
    _require_sshrd(live, sh, tr(
        'Volume inspection requires the device to be in SSHRD',
        '分区检测需要设备运行在 SSHRD 环境中',
    ))
    inv = apfs_mod.Apfs(sh).inventory()
    vols = inv['volumes']
    state_mod.reconcile_volumes(live['ecid'], vols)
    total = inv['container_bytes']
    used = inv['used_bytes']
    free = max(0, total - used)
    groups = secondary_groups(vols)
    next_mode, next_sys, next_data, next_label = next_volume_pair(vols)
    lines = [
        '|'.join((
            'CONT', live['board'], live['ecid'],
            apfs_mod.human_bytes(used), apfs_mod.human_bytes(total),
            apfs_mod.human_bytes(free), str(len(groups)),
        ))
    ]
    for grp in groups:
        lines.append('|'.join((
            'GRP', grp['kind'], grp['label'].replace('|', ' '),
            grp['target_system'], grp['target_data'],
            ','.join(str(s) for s in grp['slices']),
            grp['desc'].replace('|', ' '),
        )))
    for v in vols:
        enc_s = tr('Encrypted', '已加密') if v.get('encrypted') == 'encrypted' else tr('Unencrypted', '未加密')
        row = (
            str(v['slice']), v['device'], v['name'].replace('|', ' '),
            _role_label(v['role']), enc_s, apfs_mod.human_bytes(v['used_bytes']),
        )
        lines.append('|'.join(('ALLVOL', *row)))
        if v['slice'] >= 3 and v['role'] in (0, 1, 0x40):
            lines.append('|'.join(('VOL', *row)))
    lines.append('|'.join(('NEXT', next_mode, next_sys, next_data, next_label)))
    ws = workspace_dir(args, live['board'])
    prepared_path = ws / 'prepared-manifest.json'
    if prepared_path.is_file():
        try:
            prepared = _load(prepared_path)
            ckpt = _load_resumable_checkpoint(ws, live, vols, prepared)
        except (OSError, KeyError, ValueError):
            ckpt = None
        if ckpt is not None:
            done_s, next_s = _checkpoint_summary(ckpt['completed_stages'])
            lines.append('|'.join((
                'RESUME', ckpt['mode'], ckpt['system_name'], ckpt['data_name'],
                ckpt['system_device'], done_s.replace('|', ' '), next_s.replace('|', ' '),
            )))
    return lines


def _capture_baseband(sh, destination: Path) -> None:
    payload = sh(
        'cd /mnt6\nset --\n'
        f'for path in {BASEBAND_FIRMWARE}/Baseband* {BASEBAND_UPDATE}/*.bbfw; do\n'
        '  if test -e "$path" || test -L "$path"; then set -- "$@" "$path"; fi\n'
        'done\nif test "$#" -gt 0; then tar -cpf - "$@"; fi',
        timeout=180,
    )
    destination.mkdir(exist_ok=True)
    if payload:
        with tarfile.open(fileobj=io.BytesIO(payload)) as tar:
            # An absolute link is rooted on SystemA. Preserve its spelling in the snapshot.
            for member in tar:
                tar.extract(member, destination, filter='tar' if member.issym() else 'data')


def _stage_baseband(source: Path, root: Path, preboot: str, mirror: bool) -> None:
    def materialize(path, dest):
        if path.is_symlink():
            link = Path('/') / path.parent.relative_to(source) / path.readlink()
            materialize(source / Path(os.path.normpath(link)).relative_to('/'), dest)
        elif path.is_dir():
            dest.mkdir(parents=True, exist_ok=True)
            for child in path.iterdir():
                materialize(child, dest / child.name)
        else:
            _put(dest, path.read_bytes())

    for path in (source / BASEBAND_UPDATE).glob('*.bbfw'):
        materialize(path, root / BASEBAND_UPDATE / path.name)

    firmware = source / BASEBAND_FIRMWARE
    target = root / BASEBAND_FIRMWARE
    for tree in firmware.glob('Baseband*'):
        if tree.name in ('Baseband', 'Baseband2'):
            materialize(tree, target / tree.name)
    # Some primary systems only have Baseband2. CommCenter needs a real Baseband directory.
    for family in (target / 'Baseband2').glob('*'):
        runtime = target / 'Baseband' / family.name
        if family.is_dir() and not runtime.exists():
            shutil.copytree(family, runtime)
    if mirror and target.is_dir():
        shutil.copytree(target, root / preboot / BASEBAND_FIRMWARE)
    for path in root.rglob('*'):
        if path.is_dir():
            path.chmod(0o755)


def _package_native(folder: Path, chip: str, *, major: int = 14, cellular: bool = False) -> Path:
    ticket = (folder / 'apticket.der').read_bytes()
    if (folder / 'sep-ticket.der').read_bytes() != ticket:
        raise ValueError(tr(
            'SEP ticket does not match device apticket',
            'SEP ticket 与本机 apticket 不一致',
        ))
    preboot = 'private/preboot/' + hashlib.sha1(ticket).hexdigest().upper()
    archive = folder / 'native-personalization.tar'
    flash_config = releases.ios_profile(str(major))['flash']
    baseband = folder / 'baseband'
    record = {'ecid': chip}
    with tempfile.TemporaryDirectory(dir=folder) as tmp:
        for name in (TICKET, SEP):
            for prefix in ('', preboot):
                _put(Path(tmp) / prefix / name, (folder / Path(name).name).read_bytes())
        factory = folder / FACTORYDATA.name
        factory_files = [
            path for path in factory.iterdir()
            if path.is_file() and not path.is_symlink()
        ] if factory.is_dir() else []
        targets = []
        if factory.is_dir():
            targets.append(Path(tmp) / FACTORYDATA)
        if flash_config.get('factorydata_hardware_copy'):
            targets.append(Path(tmp) / 'private/var/hardware/FactoryData' / FACTORYDATA)
        for target in targets:
            target.mkdir(parents=True, exist_ok=True)
            for part in (target, *target.parents):
                if part == Path(tmp):
                    break
                part.chmod(0o755)
            for path in factory_files:
                _put(target / path.name, path.read_bytes())
        if cellular and baseband.is_dir():
            _stage_baseband(baseband, Path(tmp), preboot, flash_config.get('sync_preboot_firmware'))
            record['baseband_captured'] = True
            record['baseband_paths'] = sorted(str(p.relative_to(baseband)) for p in baseband.rglob('*'))
        _pack(Path(tmp), archive)
    _save(archive.with_suffix('.json'), {
        **record,
        'archive': _asset(archive),
        'manifest': _asset(folder / 'system-files.json'),
    })
    return archive


def _native_cached(archive: Path, cellular: bool) -> bool:
    return archive.is_file() and (not cellular or _load(archive.with_suffix('.json')).get('baseband_captured', False))


def native_resources(ws: Path, chip: str, volumes: list[dict], sh, *, major: int = 14, cellular: bool = False) -> Path:
    relative = Path('device-resources') / chip
    folder = ws / relative
    archive = folder / 'native-personalization.tar'
    cached = archive.exists()
    if cached:
        record = _load(archive.with_suffix('.json'))
        if ecid(record['ecid']) != chip:
            raise ValueError(tr(
                f'Cached device personalization identity mismatch: {archive}',
                f'本机个性化资源身份不匹配: {archive}',
            ))
        if not cellular or record.get('baseband_captured'):
            return _package_native(folder, chip, major=major, cellular=cellular)
    folder.mkdir(parents=True, exist_ok=True)
    candidates = [v for v in volumes if v['role'] == 0 and v['encrypted'] == 'UNENCRYPTED']
    for volume in sorted(candidates, key=lambda v: v['name'] != 'System'):
        sh(f"mkdir -p /mnt6\nmount_apfs -o ro {apfs_mod.disk_node(volume['slice'])} /mnt6")
        try:
            if not sh(f'if test -f /mnt6/{VERSION}; then echo yes; fi'):
                continue
            if cellular:
                _capture_baseband(sh, folder / 'baseband')
            if cached:
                break
            for name in (VERSION, SEP, TICKET):
                (folder / Path(name).name).write_bytes(sh('cat /mnt6/' + name))
            root = f'/mnt6/{FACTORYDATA}'
            files = sh(f'if test -d {root}; then find {root} -maxdepth 1 -type f -print0; fi')
            for path in files.decode().split('\0')[:-1]:
                _put(folder / FACTORYDATA.name / Path(path).name, sh('cat ' + shlex.quote(path)))
            break
        finally:
            sh('umount /mnt6')
    else:
        raise ValueError(tr(
            'No unencrypted native System volume found',
            '找不到未加密的原生 System 分区',
        ))
    if not cached:
        subprocess.run([str(_img4_tool()), '-i', 'sep-firmware.img4', '-m', 'sep-ticket.der'],
                       cwd=folder, check=True)
    return _package_native(folder, chip, major=major, cellular=cellular)


def _runtime_apfs_device(device: str, major: int) -> str:
    return re.sub(r'^disk0s1s(\d+)$', r'disk1s\1', device) if major >= 16 else device


def build_boot_args(major: int, system: str, usb: str, *, cpus: int | None = None,
                    wdt: int = -1, wfi: int | None = None) -> str:
    if cpus is None:
        cpus = 2
    if cpus == 1:
        cpu = 'cpus=1 jtag=0' if wfi == 1 else 'cpus=1 wfi=0 jtag=1'
    else:
        cpu = 'wfi=0 jtag=0' if wfi == 0 else 'jtag=0'
    is_debug = usb == 'debug'
    usb_flag = int(is_debug)
    debug_flags = '0x2014e' if is_debug else '0x20146'
    boot_cfg = releases.ios_profile(str(major))['flash']['boot_args']
    parts = [
        f'rd={_runtime_apfs_device(system, major)}', '-v', 'keepsyms=1', f'debug={debug_flags}',
        'serial=0', f'a7.usb={usb_flag}', 'a7.boot-stop=0',
        *boot_cfg.get('pre_cpu_tokens', ()),
        'a7.handoff-ns=1', cpu,
        *boot_cfg['tokens'],
    ]
    parts.extend(boot_cfg.get('perf_tokens', ()))
    parts.append(f'wdt={wdt}')
    return ' '.join(parts)


def _fragment(path: Path, tree: dict, system: str, data: str) -> dict:
    _put(path, ios13.installation_fragment(_checked(tree).read_bytes(), system, data))
    return _asset(path)


def write_boot_manifests(ws: Path, prepared: dict, live: dict, mode: str,
                         system: str, data: str, session, *,
                         system_name: str | None = None, data_name: str | None = None,
                         live_volumes: list[dict] | None = None,
                         deleted_devices: list[str] | None = None,
                         refresh_state: bool = False,
                         trustcache_override: dict | None = None,
                         bag_key: str | None = None,
                         installed_boot: dict | None = None) -> dict:
    assets = prepared['assets']
    major = int(prepared.get('major') or str(prepared['ios']).split('.')[0])
    chip = ecid(live['ecid'])
    sys_name = system_name or ('SystemB' if mode == 'dual' else 'SystemC')
    dat_name = data_name or ('DataB' if mode == 'dual' else 'DataC')
    trustcache_asset = trustcache_override or assets['trustcache']
    install = {
        'board': live['board'],
        'ecid': chip,
        'mode': mode,
        'ios': prepared['ios'],
        'major': major,
        'build': prepared['build'],
        'system_board': state_mod.system_board(prepared),
        'system_device': system,
        'data_device': data,
        'system_name': sys_name,
        'data_name': dat_name,
        'session': str(session),
    }
    if bag_key:
        install['bag_key'] = bag_key

    runtime_system = _runtime_apfs_device(system, major)
    runtime_data = _runtime_apfs_device(data, major)
    retained = installed_boot or {}
    if refresh_state and installed_boot is None and 'debug' not in assets:
        retained = {'debug': _installed_boot_records(ws, install).get('debug')}

    def write_dir(out: Path) -> dict[str, Path]:
        dt = None if installed_boot else _fragment(
            out / f'ios{major}-dt-fragment.bin', assets['DeviceTree.raw'], runtime_system, runtime_data)
        written: dict[str, Path] = {}
        for kind in ('native', 'debug'):
            path = out / f'boot-manifest-{kind}.json'
            # Migration keeps the deployed boot chain. A native-only refresh also
            # keeps an installed debug kernel and its matching loader/arguments.
            prior = retained.get(kind)
            if prior:
                files = {**prior['assets'], 'trustcache': trustcache_asset}
                boot = {**prior, **install, 'trustcache': trustcache_asset['path'], 'assets': files}
                if dt is not None:
                    files['dt_fragment'] = dt
                    boot.update(device_tree=dt['path'], raw_tree=assets['DeviceTree.raw'])
                _save(path, boot)
                written[kind] = path
                continue
            if installed_boot or kind not in assets:
                path.unlink(missing_ok=True)
                continue
            files = {key: assets[key] for key in ('pongo', 'loader')}
            files.update(trustcache=trustcache_asset, kernelcache=assets[kind], dt_fragment=dt)
            _save(path, {
                **install,
                'usb_mode': kind,
                'boot_args': build_boot_args(major, system, kind),
                'assets': files,
                'raw_tree': assets['DeviceTree.raw'],
                'system': runtime_system,
                'data': runtime_data,
                'device_tree': dt['path'],
                'kernelcache': assets[kind]['path'],
                'loader': assets['loader']['path'],
                'trustcache': trustcache_asset['path'],
            })
            written[kind] = path
        shutil.copyfile(out / 'boot-manifest-native.json', out / 'boot-manifest.json')
        return written

    dev_dir = _device_dir(ws, chip)
    slot_dir = state_mod.slot_dir_name(mode, sys_name)
    canonical_manifests = write_dir(dev_dir / 'boot' / slot_dir)
    _save(dev_dir / f'latest-install-{mode}.json', install)

    write_dir(ws / 'boot' / mode)
    _save(ws / f'latest-install-{mode}.json', install)

    state_mod.record_install(
        ws, install, canonical_manifests,
        record_path=dev_dir / f'latest-install-{mode}.json',
        live_volumes=live_volumes,
        deleted_devices=deleted_devices,
        refresh=refresh_state,
    )
    return install


def _stream_base(stage: str, *, ipsw: Path, os_dmg: str, device_id: int,
                 system_device: str, system_mount: str, receipt_dir: Path,
                 data_device: str | None = None, data_mount: str | None = None,
                 writer: str | None = None, readback: bool = False,
                 exclude_file: Path | None = None,
                 total_bytes: int = 0, total_items: int = 0,
                 major: int = 13, board: str | None = None, component: str = 'OS') -> dict:
    """Stream base OS rootfs (plain / compressed / seed-data) over USB SSH."""
    sh = remote_shell(device_id)
    ssh = ssh_command(device_id)

    def wrap(cmd: str) -> str:
        return 'export PATH=/usr/bin:/bin:/usr/sbin:/sbin\nset -e\nset -o pipefail\n' + cmd

    mounts = sh('/sbin/mount').decode(errors='replace')
    required_mounts = [(system_device, system_mount)]
    if stage == 'seed-data':
        required_mounts.append((data_device, data_mount))
    for device, point in required_mounts:
        if not any(line.startswith(device + ' on ' + point + ' (') for line in mounts.splitlines()):
            raise RuntimeError(tr(f'{device} is not mounted at {point}', f'{device} 未挂载到 {point}'))

    target_root = shlex.quote(system_mount)
    if component != 'OS':
        target_root += '/private/preboot/Cryptexes/' + CRYPTEX_DIRS[component]
        receipt_dir = receipt_dir / component
        receipt_dir.mkdir(exist_ok=True)
        if stage == 'plain':
            sh(f'mkdir -p {target_root}')
    elif stage == 'plain':
        sh(f'test ! -e {target_root}/sbin/launchd')

    record = {
        'stage': stage,
        'ipsw': str(ipsw),
        'os_dmg': os_dmg,
        'system_device': system_device,
        'system_mount': system_mount,
        'data_device': data_device,
        'data_mount': data_mount,
        'complete': False,
        'compressed_readback': readback,
    }

    if stage == 'seed-data':
        cmd = (
            f'tar -cpf - -C {target_root}/private/var --exclude=./keybags . | '
            f'tar --numeric-owner -xpf - -C {shlex.quote(data_mount)}\n'
        )
        if releases.ios_profile(str(major))['flash'].get('seed_obliteration_prefs'):
            cmd += (
                f'cat {target_root}/System/Library/Obliteration/GlobalPreferences.plist '
                f'> {shlex.quote(data_mount)}/mobile/Library/Preferences/.GlobalPreferences.plist\n'
            )
        cmd += '/bin/sync'
        result = sh(cmd, timeout=600)
        (receipt_dir / 'seed-data.log').write_bytes(result)
        record['keybags_excluded'] = True
        record['complete'] = True
    else:
        source_cmd = rootfs.stream_command(
            ipsw, os_dmg, stage, exclude_file=exclude_file, board=board, component=component,
            manifest=receipt_dir / f'{stage}-source.jsonl',
            skip_compressed_hash=(stage == 'compressed' and not readback),
        )
        bar = _ProgressBar(total_bytes=total_bytes, total_items=total_items)
        processes: list[subprocess.Popen] = []
        try:
            with (receipt_dir / f'{stage}-source.log').open('wb') as slog, \
                    (receipt_dir / f'{stage}-device.log').open('wb') as dlog:
                source = subprocess.Popen(source_cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
                processes.append(source)
                feeder = source
                if stage == 'plain':
                    feeder = subprocess.Popen(['gzip', '-1c'], stdin=source.stdout, stdout=subprocess.PIPE, stderr=slog)
                    source.stdout.close()
                    processes.append(feeder)
                    remote_cmd = f'gzip -dc | tar --numeric-owner -xpf - -C {target_root}'
                else:
                    remote_cmd = shlex.quote(writer) + ' ' + target_root
                    if not readback:
                        remote_cmd += ' --no-readback'
                target = subprocess.Popen([*ssh, wrap(remote_cmd)], stdin=feeder.stdout, stdout=dlog, stderr=dlog)
                feeder.stdout.close()
                processes.append(target)

                bar.update(0, 0, force=True)
                last_entries, last_bytes = 0, 0
                assert source.stderr is not None
                for raw_line in source.stderr:
                    text = raw_line.decode(errors='replace').strip()
                    match = _PROGRESS_RE.match(text)
                    if match:
                        last_entries = int(match.group(1))
                        last_bytes = int(match.group(2))
                        bar.update(last_bytes, last_entries)
                    else:
                        slog.write(raw_line)
                source.stderr.close()
                if last_entries or last_bytes:
                    slog.write(f'entries={last_entries} bytes={last_bytes}\n'.encode())

                exit_codes = [proc.wait() for proc in processes[:-1]]
                bar.set_note(tr('Waiting for device flush...', '等待设备落盘...'))
                exit_codes.append(target.wait())
                record['exit_codes'] = exit_codes
            record['complete'] = not any(record['exit_codes'])
            if record['complete']:
                bar.set_note(tr('Syncing disk...', '同步磁盘...'))
                sh('/bin/sync', timeout=180)
                bar.finish()
            else:
                bar.abort()
        except BaseException:
            bar.abort()
            for proc in processes:
                if proc.poll() is None:
                    proc.terminate()
            for proc in processes:
                if proc.poll() is None:
                    try:
                        proc.wait(timeout=5)
                    except subprocess.TimeoutExpired:
                        proc.kill()
            raise

    _save(receipt_dir / f'{stage}-result.json', record)
    if not record['complete']:
        details = []
        for tag, lp in (
            (tr('Source log', '源端日志'), receipt_dir / f'{stage}-source.log'),
            (tr('Device log', '设备端日志'), receipt_dir / f'{stage}-device.log'),
        ):
            t = _tail_text(lp, 15)
            if t:
                details.append(f'--- {tag} ({_rel_path(lp)}) ---\n{t}')
        msg = tr(
            f'Base image write stage {stage!r} failed (exit_codes={record.get("exit_codes")})',
            f'基础镜像写入阶段 {stage!r} 失败 (exit_codes={record.get("exit_codes")})',
        )
        if details:
            msg += '\n' + '\n'.join(details)
        raise RuntimeError(msg)
    return record


def _stream_archives(device_id: int, archives: list[Path], target_mount: str) -> None:
    ssh = ssh_command(device_id)
    # Only Data provisioning or an explicit migration installs the paired daemon.
    remote = (
        'export PATH=/usr/bin:/bin:/usr/sbin:/sbin\nset -e\nset -o pipefail\n'
        f'tar --numeric-owner --exclude={bagkey_mod.KEYBAGD_REMOTE_REL} -xpf - -C {shlex.quote(target_mount)}'
    )
    total = sum(path.stat().st_size for path in archives)
    bar = _ProgressBar(total_bytes=total)
    sent = 0
    bar.update(0, force=True)
    try:
        for idx, path in enumerate(archives):
            proc = subprocess.Popen(
                [*ssh, remote],
                stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.PIPE,
            )
            try:
                assert proc.stdin is not None
                with path.open('rb') as src:
                    while chunk := src.read(256 * 1024):
                        proc.stdin.write(chunk)
                        sent += len(chunk)
                        bar.update(sent)
                proc.stdin.close()
            except BrokenPipeError:
                try:
                    proc.stdin.close()
                except OSError:
                    pass
            proc.stdin = None
            if idx == len(archives) - 1:
                bar.set_note(tr('Waiting for device flush...', '等待设备落盘...'))
            out, err = proc.communicate(timeout=600)
            if proc.returncode != 0:
                raise subprocess.CalledProcessError(proc.returncode, proc.args, output=out, stderr=err)
        bar.finish()
    except BaseException:
        bar.abort()
        raise


def _verify_files(device_id: int, archives: list[Path], session: Path) -> None:
    wanted = {}
    for path in archives:
        with tarfile.open(path) as tar:
            for member in tar:
                if member.isfile() and member.name.removeprefix('./') != bagkey_mod.KEYBAGD_REMOTE_REL:
                    wanted[member.name] = hashlib.file_digest(tar.extractfile(member), 'sha256').hexdigest()
    _progress(tr('  Verifying overlay files readback...', '  回读校验覆盖层文件...'))
    ssh = ssh_command(device_id)
    remote = (
        'export PATH=/usr/bin:/bin:/usr/sbin:/sbin\nset -e\nset -o pipefail\n'
        'cd /mnt6\nwhile IFS= read -r p; do ./.a7-install-tools/fscheck digest "$p"; done'
    )
    payload = ('\n'.join(wanted) + '\n').encode()
    bar = _ProgressBar(total_items=len(wanted), unit=tr(' files', '文件'))
    bar.update(done_items=0, force=True)
    proc = subprocess.Popen(
        [*ssh, remote],
        stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.PIPE,
    )

    def feed_stdin() -> None:
        try:
            assert proc.stdin is not None
            proc.stdin.write(payload)
            proc.stdin.close()
        except OSError:
            pass

    feeder = threading.Thread(target=feed_stdin, daemon=True)
    feeder.start()
    lines: list[bytes] = []
    try:
        assert proc.stdout is not None
        for line in proc.stdout:
            lines.append(line)
            bar.update(done_items=len(lines))
        proc.stdout.close()
        err = proc.stderr.read() if proc.stderr is not None else b''
        if proc.stderr is not None:
            proc.stderr.close()
        rc = proc.wait(timeout=600)
        feeder.join(timeout=5)
        raw = b''.join(lines)
        if rc != 0:
            raise subprocess.CalledProcessError(rc, proc.args, output=raw, stderr=err)
        bar.finish()
    except BaseException:
        bar.abort()
        if proc.poll() is None:
            proc.terminate()
        raise
    (session / 'installed-digests.jsonl').write_bytes(raw)
    actual = {r['path']: r['sha256'] for r in map(json.loads, raw.splitlines())}
    if actual != wanted:
        raise RuntimeError(tr(
            f'Written file readback mismatch: {set(wanted.items()) - set(actual.items())}',
            f'已写入文件回读校验不匹配: {set(wanted.items()) - set(actual.items())}',
        ))


def _preboot_dir(ws: Path, chip: str) -> str:
    ticket = (ws / 'device-resources' / chip / 'apticket.der').read_bytes()
    return 'private/preboot/' + hashlib.sha1(ticket).hexdigest().upper()


def _sync_preboot_firmware(sh, ws: Path, chip: str, session: Path) -> dict:
    """Mirror /usr/standalone/firmware into iOS 14+ bindfs preboot source and verify readback."""
    preboot = _preboot_dir(ws, chip)
    src_dir = '/mnt6/usr/standalone/firmware'
    dst_dir = f'/mnt6/{preboot}/usr/standalone/firmware'
    sh(
        'export PATH=/usr/bin:/bin:/usr/sbin:/sbin\nset -e\nset -o pipefail\n'
        f'mkdir -p {shlex.quote(dst_dir)}\n'
        f'tar -cpf - -C {shlex.quote(src_dir)} . | tar --numeric-owner -xpf - -C {shlex.quote(dst_dir)}',
        timeout=120,
    )
    verified = {}
    for rel in ('sep-firmware.img4', 'oscar/CoreMotionOscarFirmware.image'):
        src = f'{src_dir}/{rel}'
        dst = f'{dst_dir}/{rel}'
        present = sh(f'if test -f {shlex.quote(src)}; then echo yes; fi', timeout=15).strip() == b'yes'
        if not present:
            continue
        want = json.loads(sh(f'{TOOLS_MOUNT}/fscheck digest {shlex.quote(src)}', timeout=30))['sha256']
        got = json.loads(sh(f'{TOOLS_MOUNT}/fscheck digest {shlex.quote(dst)}', timeout=30))['sha256']
        if got != want:
            raise RuntimeError(tr(
                f'Preboot firmware readback mismatch: {rel} ({got} != {want})',
                f'preboot 固件回读不匹配: {rel} ({got} != {want})',
            ))
        verified[rel] = got
    record = {'preboot': preboot, 'verified': verified}
    _save(session / 'preboot-firmware.json', record)
    return record


def _prepare_dyld_cache(source: Path, out: Path, recipes: list[Path], paths: dict, *,
                        page_shift: int | None = None, include_all_members: bool = False) -> dict:
    from project.build.shared_cache_patch import build_deltas
    from project.gpu.target_root import CACHE

    meta = build_deltas(source, out, recipes, page_shift=page_shift, include_all_members=include_all_members)
    paths['dyld_cache_patch_meta'] = out / 'dyld-cache-patch.json'
    _save(paths['dyld_cache_patch_meta'], meta)
    entries = {}
    for member in meta['members']:
        paths['dyld_cache_patch' + member['name'].removeprefix(CACHE.name)] = out / member['delta_file']
        entries[member['relative_path']] = [bytes.fromhex(member['entry_hex'])]
    return entries


def _apply_dyld_cache_patch(sh, files: dict, session: Path, *, major: int = 13) -> dict:
    from project.gpu.target_root import CACHE

    meta = _load(files['dyld_cache_patch_meta']) if 'dyld_cache_patch_meta' in files else {}
    members = meta.get('members', [dict(name=CACHE.name, relative_path=CACHE.as_posix(), cdhash=meta.get('cdhash'))])
    results = []
    for member in members:
        delta = files['dyld_cache_patch' + member['name'].removeprefix(CACHE.name)]
        target = ('/mnt6/private/preboot/Cryptexes/OS/' if major >= 16 else '/mnt6/') + member['relative_path']
        cmd = f'{TOOLS_MOUNT}/a7-cache-patch {shlex.quote(target)}'
        if member['cdhash']:
            cmd += ' ' + member['cdhash']
        result = json.loads(sh(cmd, delta.read_bytes(), timeout=180))
        results.append(dict(name=member['name'], **result))
    summary = dict(status='patched' if any(r['status'] == 'patched' for r in results) else 'already_patched',
                   edits=sum(r['edits'] for r in results), members=results)
    if len(results) == 1:
        summary.update(result)
    _save(session / 'dyld-cache-patch.json', summary)
    return summary


def _prepare_device_mobilekeybag(sh, ws: Path) -> Path:
    output = ws / 'helpers/MobileKeyBag.preserve-BAG1'
    if output.is_file():
        return output
    native = sh(f'/bin/cat {helpers_mod.MOBILEKEYBAG_REMOTE}', timeout=60)
    return helpers_mod.patch_mobilekeybag(native, output)


def volumes_cmd(args) -> dict:
    live, sh = recovery_session(args)
    _require_sshrd(live, sh, tr(
        'Volume management requires the device to be in SSHRD',
        '分区管理需要设备运行在 SSHRD 环境中',
    ))
    apfs = apfs_mod.Apfs(sh)
    action = args.vol_action
    if action == 'list':
        return {'device': live, 'mounts': sh('/sbin/mount').decode(errors='replace').splitlines(),
                **apfs.inventory()}
    if action == 'unmount':
        mounts = sh('/sbin/mount').decode(errors='replace')
        unmounted = []
        for line in mounts.splitlines():
            if line.startswith('/dev/disk0s1s'):
                point = line.split(' on ', 1)[1].split(' (', 1)[0]
                sh(f'/sbin/umount {shlex.quote(point)}', timeout=60)
                unmounted.append(point)
        return {'device': live, 'unmounted': unmounted, 'remaining_mounts': sh('/sbin/mount').decode(errors='replace').splitlines()}
    if action == 'delete':
        slots = _parse_replace_slices(getattr(args, 'slices', None))
        if getattr(args, 'slice', None) is not None and args.slice not in slots:
            slots.append(args.slice)
        if not slots:
            raise ValueError(tr(
                'Deleting volumes requires --slice N or --slices N,M',
                '删除分区需要通过 --slice N 或 --slices N,M 指定分区编号',
            ))
        inv = apfs.inventory()['volumes']
        by_slice = {v['slice']: v for v in inv}
        targets = []
        for slot in slots:
            if slot <= 2:
                raise ValueError(tr(
                    'Refusing to delete native System A volume (slice 1 or 2)',
                    '拒绝删除系统A 原生分区 (slice 1 或 2)',
                ))
            if slot not in by_slice:
                raise ValueError(tr(
                    f'Volume {apfs_mod.disk_node(slot)} does not exist',
                    f'分区 {apfs_mod.disk_node(slot)} 不存在',
                ))
            targets.append(by_slice[slot])
        mounts = sh('/sbin/mount').decode(errors='replace')
        for v in targets:
            node = v['device']
            for line in mounts.splitlines():
                if line.startswith(node + ' on '):
                    point = line.split(' on ', 1)[1].split(' (', 1)[0]
                    sh(f'/sbin/umount {shlex.quote(point)}', timeout=60)
        if any(v['encrypted'] == 'encrypted' for v in targets):
            _progress(tr(
                'Loading device SEP firmware to delete encrypted volume...',
                '加载本机 SEP 固件以删除加密分区...',
            ))
            _ensure_sep(sh, inv)
        deleted = []
        freed_bag_keys = []
        after = None
        for v in sorted(targets, key=lambda item: item['slice'], reverse=True):
            _progress(tr(
                f"Deleting volume {v['name']} ({v['device']})...",
                f"删除分区 {v['name']} ({v['device']})...",
            ))
            res = apfs.delete_volume(v['slice'])
            deleted.append(res['deleted'])
            after = res['after']
        if any(v['encrypted'] == 'encrypted' and v['slice'] >= 3 for v in targets):
            locker_path = helpers_mod.build_helpers()['locker']
            remote_locker = '/tmp/a7-locker'
            sh(f'/bin/cat > {remote_locker}\n/bin/chmod 755 {remote_locker}', locker_path.read_bytes(), timeout=60)
            try:
                remaining_slices = {
                    item['slice'] for item in ((after.get('volumes', []) if isinstance(after, dict) else after) or [])
                }
                for v in targets:
                    if v['encrypted'] == 'encrypted' and v['slice'] >= 3 and v['slice'] not in remaining_slices:
                        ok, msg = bagkey_mod.free(sh, remote_locker, v['slice'])
                        if ok:
                            freed_bag_keys.append(bagkey_mod.tag(v['slice']))
            finally:
                sh(f'/bin/rm -f {remote_locker} || true', timeout=30)
        if after is not None:
            after_vols = after.get('volumes', []) if isinstance(after, dict) else after
            state_mod.reconcile_volumes(
                live['ecid'], after_vols, deleted_devices=[v['device'] for v in targets],
            )
        return {'device': live, 'deleted': deleted, 'freed_bag_keys': freed_bag_keys, 'after': after}
    raise ValueError(tr(f'Unknown volume action: {action}', f'未知的分区操作: {action}'))


def flash(args) -> dict:
    live, sh = recovery_session(args)
    ws = workspace_dir(args, live['board'])
    prepared_path = ws / 'prepared-manifest.json'
    if not prepared_path.is_file():
        raise ValueError(tr(
            f'{prepared_path} not found; run ./project.sh --ios {args.ios} flash prepare --board {live["board"]} first',
            f'未找到 {prepared_path}，请先执行 ./project.sh --ios {args.ios} flash prepare --board {live["board"]}',
        ))
    prepared = _load(prepared_path)
    release = releases.ios_profile(args.ios)
    profile = context.board_profile(live['board'], args.ios)
    cellular = bool(profile.get('capabilities', {}).get('cellular'))
    if not _prepared_matches(prepared, live['board'], release):
        raise ValueError(tr(
            f'Prepared firmware package ({prepared["board"]} iOS {prepared["ios"]}) '
            f'does not match current device ({live["board"]}) or target version (iOS {release["version"]})',
            f'已准备固件包 ({prepared["board"]} iOS {prepared["ios"]}) '
            f'与当前设备 ({live["board"]}) 或目标版本 (iOS {release["version"]}) 不匹配',
        ))
    files = {k: _checked(v) for k, v in prepared['assets'].items() if k not in ('fairplay_ipsw', 'bluetooth_ipsw')}
    _require_sshrd(live, sh, tr(
        'Flashing requires the device to be in SSHRD',
        '烧录系统需要设备运行在 SSHRD 环境中',
    ))

    ckpt_path = _checkpoint_path(ws, live['ecid'])
    resume = bool(getattr(args, 'resume', False))
    apfs = apfs_mod.Apfs(sh)
    initial_vols = apfs.inventory()['volumes']
    built_helpers = helpers_mod.build_helpers()
    mkb_path = _prepare_device_mobilekeybag(sh, ws)
    upload_tools = {
        'fscheck': built_helpers['fscheck'],
        'a7-decmpfs': built_helpers['a7-decmpfs'],
        'a7-cache-patch': built_helpers['a7-cache-patch'],
        'create_systembag': built_helpers['create_systembag'],
        'locker': built_helpers['locker'],
        'MobileKeyBag.preserve-BAG1': mkb_path,
    }

    deleted_devs: list[str] = []
    if resume:
        ckpt = _load_resumable_checkpoint(ws, live, initial_vols, prepared)
        if ckpt is None:
            raise ValueError(tr(
                'No resumable flash checkpoint found (or target firmware/volumes changed); start a fresh flash',
                '未找到可断点续传的刷机进度（或目标固件/分区已变化），请重新刷入',
            ))
        session = Path(ckpt['session'])
        mode = ckpt['mode']
        names = (ckpt['system_name'], ckpt['data_name'])
        sys_slot = int(ckpt['system_slot'])
        system_dev = apfs_mod.disk_node(sys_slot)
        data_slot = ckpt.get('data_slot')
        data_dev = apfs_mod.disk_node(data_slot) if data_slot else None
        target_data_slot = ckpt.get('target_data_slot') or data_slot
        initial = ckpt.get('systembag_sha256')
        done = set(ckpt['completed_stages'])
        before = _load(session / 'apfs-before/inventory.json')['volumes']
        exclude_file = None
        if prepared.get('exclude_paths'):
            exclude_file = session / 'exclude-paths.txt'
            if not exclude_file.is_file():
                exclude_file.write_text('\n'.join(prepared['exclude_paths']) + '\n')
        done_s, next_s = _checkpoint_summary(ckpt['completed_stages'])
        _progress(tr(
            f'Resuming flash: reusing {names[0]} ({system_dev}) — {done_s}, {next_s}',
            f'断点续传: 复用 {names[0]} ({system_dev}) — {done_s}，{next_s}',
        ))

        mounts_raw = sh('/sbin/mount').decode(errors='replace')
        native_cached = _native_cached(ws / 'device-resources' / live['ecid'] / 'native-personalization.tar', cellular)
        for line in mounts_raw.splitlines():
            if not line.startswith('/dev/disk0s1s'):
                continue
            if native_cached and line.startswith(f'{system_dev} on /mnt6 ('):
                continue
            point = line.split(' on ', 1)[1].split(' (', 1)[0]
            sh(f'/sbin/umount {shlex.quote(point)}', timeout=60)
        native_tar = native_resources(ws, live['ecid'], before, sh, major=release['major'], cellular=cellular)
        if 'overlay' in done and ckpt.get('native_sha256') != _sha(native_tar):
            done.remove('overlay')
        mounts_now = sh('/sbin/mount').decode(errors='replace')
        if not any(line.startswith(f'{system_dev} on /mnt6 (') for line in mounts_now.splitlines()):
            sh(f'mkdir -p /mnt6 /mnt7\nmount_apfs {system_dev} /mnt6')
        if 'overlay' not in done or 'data_seeded' not in done:
            sh(f'mkdir -p {TOOLS_MOUNT}')
            for name, path in upload_tools.items():
                sh(f'cat > {TOOLS_MOUNT}/{name}\nchmod 755 {TOOLS_MOUNT}/{name}', path.read_bytes())
    else:
        session = _session_dir(ws, 'flash')
        exclude_file = None
        if prepared.get('exclude_paths'):
            exclude_file = session / 'exclude-paths.txt'
            exclude_file.write_text('\n'.join(prepared['exclude_paths']) + '\n')

        mounts_raw = sh('/sbin/mount')
        if b'/dev/disk0s1s' in mounts_raw:
            if getattr(args, 'unmount', False):
                for line in mounts_raw.decode(errors='replace').splitlines():
                    if line.startswith('/dev/disk0s1s'):
                        point = line.split(' on ', 1)[1].split(' (', 1)[0]
                        sh(f'/sbin/umount {shlex.quote(point)}', timeout=60)
            else:
                raise RuntimeError(tr(
                    'Unmount mounted APFS volumes before installing (or pass --unmount)',
                    '安装前请先卸载已挂载的 APFS 分区（或附加 --unmount）',
                ))

        mode = args.mode
        _, conflicts = conflicting_volumes(initial_vols, mode, args.system_name, args.data_name)
        requested_slices = _parse_replace_slices(getattr(args, 'replace_slices', None))
        by_slice = {v['slice']: v for v in initial_vols}
        to_delete_map: dict[int, dict] = {}
        for s in requested_slices:
            if s not in by_slice:
                raise ValueError(tr(
                    f'Volume to delete /dev/disk0s1s{s} does not exist',
                    f'要删除的分区 /dev/disk0s1s{s} 不存在',
                ))
            to_delete_map[s] = by_slice[s]
        if getattr(args, 'replace', False):
            for v in conflicts:
                to_delete_map[v['slice']] = v
        remaining_conflicts = [v for v in conflicts if v['slice'] not in to_delete_map]
        if remaining_conflicts:
            volume_names(initial_vols, mode, args.system_name, args.data_name)
        if to_delete_map:
            for v in to_delete_map.values():
                if v['slice'] <= 2 or v['role'] not in (0, 1, 0x40):
                    raise ValueError(tr(
                        f"Refusing to delete protected system volume: {v['name']} ({v['device']})",
                        f"拒绝删除系统保护分区: {v['name']} ({v['device']})",
                    ))
            apfs.capture(session, 'apfs-before-replace')
            if any(v['encrypted'] == 'encrypted' for v in to_delete_map.values()):
                _progress(tr(
                    'Loading device SEP firmware to delete encrypted old volume...',
                    '加载本机 SEP 固件以删除加密旧分区...',
                ))
                _ensure_sep(sh, initial_vols)
            for slot in sorted(to_delete_map, reverse=True):
                vol = to_delete_map[slot]
                _progress(tr(
                    f"Deleting old volume {vol['name']} ({vol['device']})...",
                    f"删除旧分区 {vol['name']} ({vol['device']})...",
                ))
                apfs.delete_volume(slot)
                deleted_devs.append(vol['device'])
        before = apfs.capture(session, 'apfs-before')['volumes']
        names = volume_names(before, mode, args.system_name, args.data_name)
        target_sys_slot, target_data_slot = _reuse_slots(list(to_delete_map.values()), mode, names)
        ckpt_path.unlink(missing_ok=True)
        native_tar = native_resources(ws, live['ecid'], before, sh, major=release['major'], cellular=cellular)

        if target_sys_slot is not None:
            _progress(tr(
                f'[1/7] Rebuilding system volume {names[0]} at original slot {apfs_mod.disk_node(target_sys_slot)}...',
                f'[1/7] 在原槽位 {apfs_mod.disk_node(target_sys_slot)} 重建系统分区 {names[0]}...',
            ))
        else:
            _progress(tr(f'[1/7] Creating system volume {names[0]}...', f'[1/7] 创建系统分区 {names[0]}...'))
        sys_slot, _, _ = apfs.append_volume(
            names[0],
            encrypted=False,
            slot=target_sys_slot,
            reserved_slots=(target_data_slot,) if target_data_slot is not None else (),
        )
        system_dev = apfs_mod.disk_node(sys_slot)
        sh(f'mkdir -p /mnt6 /mnt7\nmount_apfs {system_dev} /mnt6\nmkdir -p {TOOLS_MOUNT}')
        for name, path in upload_tools.items():
            sh(f'cat > {TOOLS_MOUNT}/{name}\nchmod 755 {TOOLS_MOUNT}/{name}', path.read_bytes())

        data_slot = None
        data_dev = None
        initial = None
        done: set[str] = set()
        ckpt = {
            'version': 1,
            'board': live['board'],
            'ecid': live['ecid'],
            'ios': prepared['ios'],
            'build': prepared['build'],
            'mode': mode,
            'system_name': names[0],
            'data_name': names[1],
            'system_slot': sys_slot,
            'system_device': system_dev,
            'data_slot': None,
            'data_device': None,
            'target_data_slot': target_data_slot,
            'systembag_sha256': None,
            'session': str(session),
            'ipsw': str(files['ipsw']),
            'system_board': prepared.get('system_board', prepared['mother_board']),
            'os_dmg': prepared['os_dmg'],
            'exclude_paths': list(prepared.get('exclude_paths') or []),
            'overlay_sha256': None,
            'completed_stages': [],
        }

    def save_ckpt() -> None:
        ckpt['completed_stages'] = [s for s in ('plain', 'compressed', 'overlay', 'data_seeded') if s in done]
        ckpt['data_slot'] = data_slot
        ckpt['data_device'] = data_dev
        ckpt['target_data_slot'] = target_data_slot
        ckpt['systembag_sha256'] = initial
        _save(ckpt_path, ckpt)

    major = release['major']
    stats = None
    if 'plain' not in done or 'compressed' not in done:
        stats = prepared.get('rootfs_stats')
        if not (isinstance(stats, dict) and {'plain_entries', 'plain_bytes', 'compressed_entries', 'compressed_bytes'} <= stats.keys()):
            _progress(tr('Calculating target OS image file sizes...', '统计目标系统镜像文件大小...'))
            stats = rootfs.stream_stats(files['ipsw'], prepared['os_dmg'], exclude_file=exclude_file)

    def stream_images(stage: str, **options) -> None:
        images = {'OS': prepared['os_dmg']}
        if major >= 16:
            images.update(prepared['cryptex_components'])
        for component, dmg in images.items():
            sizes = prepared['component_stats'][component] if major >= 16 else stats
            _stream_base(
                stage, ipsw=files['ipsw'], os_dmg=dmg, board=prepared.get('system_board'), component=component,
                device_id=live['device_id'], system_device=system_dev, system_mount='/mnt6', receipt_dir=session,
                exclude_file=exclude_file if component == 'OS' else None,
                total_bytes=sizes[stage + '_bytes'], total_items=sizes[stage + '_entries'], **options,
            )

    if 'plain' in done:
        _progress(tr('[2/7] Already completed, skipping base OS files (plain)', '[2/7] 已完成，跳过基础系统文件 (普通文件)'))
    else:
        _progress(tr('[2/7] Writing base OS files (plain)...', '[2/7] 写入基础系统文件 (普通文件)...'))
        stream_images('plain')
        if major >= 16:
            sh('ln -sfn ../../../private/preboot/Cryptexes/OS/System/Library/Caches/com.apple.dyld '
               '/mnt6/System/Library/Caches/com.apple.dyld')
        done.add('plain')
        save_ckpt()

    if 'compressed' in done:
        _progress(tr('[3/7] Already completed, skipping base OS files (compressed decmpfs)', '[3/7] 已完成，跳过基础系统文件 (压缩文件 decmpfs)'))
    else:
        _progress(tr('[3/7] Writing base OS files (compressed decmpfs)...', '[3/7] 写入基础系统文件 (压缩文件 decmpfs)...'))
        stream_images('compressed', writer=TOOLS_MOUNT + '/a7-decmpfs',
                      readback=getattr(args, 'compressed_readback', False))
        done.add('compressed')
        save_ckpt()

    slot_dir_rel = state_mod.slot_dir_name(mode, names[0])
    slot_boot_dir = _device_dir(ws, live['ecid']) / 'boot' / slot_dir_rel
    archives = [files['overlay'], native_tar]
    if 'overlay' in done:
        _progress(tr('[4/7] Already completed, skipping board overlay and device personalization', '[4/7] 已完成，跳过机型覆盖层与本机个性化配置'))
    else:
        _progress(tr('[4/7] Writing board overlay and device personalization...', '[4/7] 写入机型覆盖层与本机个性化配置...'))
        # A changed overlay invalidates only that stage, not a completed Data setup.
        seeded = ckpt.get('slot_trustcache') if 'data_seeded' in done else None
        entries = bagkey_mod.installed_keybagd_entries(sh, _checked(seeded)) if seeded else []
        _stream_archives(live['device_id'], archives, '/mnt6')
        if not args.skip_readback_verify:
            _verify_files(live['device_id'], archives, session)
        if release['flash'].get('sync_preboot_firmware'):
            _sync_preboot_firmware(sh, ws, live['ecid'], session)
        if 'dyld_cache_patch_meta' in files or 'dyld_cache_patch' in files:
            _apply_dyld_cache_patch(sh, files, session, major=major)
        if entries:
            ckpt['slot_trustcache'] = bagkey_mod.build_slot_trustcache(
                files['trustcache'], entries, slot_boot_dir / 'boot.trustcache', major)
        ckpt['overlay_sha256'] = prepared['assets']['overlay']['sha256']
        ckpt['native_sha256'] = _sha(native_tar)
        ckpt['dyld_cache_patch_sha256'] = prepared['assets'].get('dyld_cache_patch', {}).get('sha256')
        ckpt['dyld_cache_patch_meta_sha256'] = prepared['assets'].get('dyld_cache_patch_meta', {}).get('sha256')
        done.add('overlay')
        save_ckpt()

    bag_key = ckpt.get('bag_key') if resume else None
    slot_trustcache = ckpt.get('slot_trustcache') if resume else None
    if 'data_seeded' in done:
        _progress(tr('[5/7] Data volume ready, skipping SEP load', '[5/7] 数据分区已就绪，跳过 SEP 加载'))
        _progress(tr(
            f'[6/7] Already completed, skipping encrypted data volume {names[1]} and systembag setup',
            f'[6/7] 已完成，跳过加密数据分区 {names[1]} 与 systembag 初始化',
        ))
    else:
        _progress(tr('[5/7] Loading device SEP firmware...', '[5/7] 加载本机 SEP 固件...'))
        sep_cmd = (
            f'if ! /usr/libexec/seputil --ping; then /usr/libexec/seputil --load /mnt6/{SEP}; '
            'for _ in 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15; do /usr/libexec/seputil --ping && break; sleep 1; done; '
            '/usr/libexec/seputil --ping; fi'
        )
        (session / 'sep.log').write_bytes(sh(sep_cmd, timeout=120))

        data_apfs = apfs_mod.Apfs(sh)
        if resume:
            existing_data = next(
                (v for v in data_apfs.inventory()['volumes']
                 if v['slice'] >= 3 and v['role'] == 0
                 and (v['slice'] == data_slot or v['name'] == names[1])),
                None,
            )
            if existing_data is not None:
                _progress(tr(
                    f"Cleaning up incomplete data volume {existing_data['name']} ({existing_data['device']})...",
                    f"清理上次未完成的数据分区 {existing_data['name']} ({existing_data['device']})...",
                ))
                if target_data_slot is None:
                    target_data_slot = existing_data['slice']
                data_apfs.delete_volume(existing_data['slice'])
                data_slot = None
                data_dev = None
                save_ckpt()
            if target_data_slot is not None and any(v[0] == target_data_slot for v in data_apfs.volumes()):
                target_data_slot = None
        if target_data_slot is not None:
            _progress(tr(
                f'[6/7] Rebuilding encrypted data volume {names[1]} at original slot {apfs_mod.disk_node(target_data_slot)} and initializing systembag...',
                f'[6/7] 在原槽位 {apfs_mod.disk_node(target_data_slot)} 重建加密数据分区 {names[1]} 并初始化 systembag...',
            ))
        else:
            _progress(tr(
                f'[6/7] Creating encrypted data volume {names[1]} and initializing systembag...',
                f'[6/7] 创建加密数据分区 {names[1]} 并初始化 systembag...',
            ))
        data_slot, _, data_sb = data_apfs.append_volume(names[1], encrypted=True, slot=target_data_slot)
        if data_apfs.enc_state(data_sb) != 'encrypted':
            raise RuntimeError(tr('Newly created data volume is not encrypted', '新建的数据分区未启用加密'))
        data_dev = apfs_mod.disk_node(data_slot)
        save_ckpt()
        bag_key = bagkey_mod.reserve(sh, f'{TOOLS_MOUNT}/locker', data_slot)
        bag = '/mnt7/keybags/systembag.kb'
        sh(
            f'mount_apfs -o protect {data_dev} /mnt7\nmkdir -p /mnt7/keybags\nchmod 700 /mnt7/keybags\n'
            f'{TOOLS_MOUNT}/create_systembag --create /mnt7 {TOOLS_MOUNT}/MobileKeyBag.preserve-BAG1\n'
            f'test -s {bag}',
            timeout=120,
        )
        adopt_info = bagkey_mod.adopt_systembag(
            sh, f'{TOOLS_MOUNT}/locker', data_slot, mount='/mnt7', local_tmp=session / 'systembag.pre-retag.kb',
        )
        initial = adopt_info['sha256']
        stock_keybagd = _stock(
            files['ipsw'], state_mod.system_board(prepared), ['/usr/libexec/keybagd'],
        )['/usr/libexec/keybagd']
        keybagd_info = bagkey_mod.install_keybagd(
            sh, stock_keybagd, data_slot, slot_boot_dir / f'keybagd-{bag_key}', mount='/mnt6',
        )
        slot_trustcache = bagkey_mod.build_slot_trustcache(
            files['trustcache'], keybagd_info['entries'], slot_boot_dir / 'boot.trustcache', major,
        )
        _stream_base(
            'seed-data', ipsw=files['ipsw'], os_dmg=prepared['os_dmg'],
            device_id=live['device_id'], system_device=system_dev, system_mount='/mnt6',
            data_device=data_dev, data_mount='/mnt7', receipt_dir=session,
            major=major,
        )
        digest_cmd = f'{TOOLS_MOUNT}/fscheck digest {bag}'
        if json.loads(sh(digest_cmd))['sha256'] != initial:
            raise RuntimeError(tr(
                'Data volume seeding unexpectedly modified systembag.kb',
                '数据分区初始化意外改动了 systembag.kb',
            ))
        ckpt['bag_key'] = bag_key
        ckpt['slot_trustcache'] = slot_trustcache
        done.add('data_seeded')
        save_ckpt()

    _progress(tr(
        '[7/7] Unmounting volumes, setting volume group, and generating boot manifests...',
        '[7/7] 卸载分区、设置卷组并生成引导配置...',
    ))
    unmount_cmds = [f'rm -rf {TOOLS_MOUNT}', 'sync']
    cur_mounts = sh('/sbin/mount').decode(errors='replace')
    for point in ('/mnt7', '/mnt6'):
        if f' on {point} (' in cur_mounts:
            unmount_cmds.append(f'umount {point}')
    unmount_cmds.append('mount')
    mounts = sh('\n'.join(unmount_cmds), timeout=180)
    if b'/dev/disk0s1s' in mounts:
        raise RuntimeError(tr('APFS mount points remain after unmounting', '卸载后仍有残留的 APFS 挂载点'))

    slots = (sys_slot, data_slot)
    group_uuid = None
    if mode == 'dual':
        group_apfs = apfs_mod.Apfs(sh)
        group_apfs.capture(session, 'apfs-before-group')
        group_uuid = group_apfs.apply_group(slots, names)

    after_apfs = apfs_mod.Apfs(sh)
    after = after_apfs.capture(session, 'apfs-after')['volumes']
    apfs_mod.verify_preserved(session, before, after)
    roles = {v['slice']: v['role'] for v in after}
    expected_roles = (1, 0x40) if mode == 'dual' else (0, 0)
    if tuple(roles[s] for s in slots) != expected_roles:
        raise RuntimeError(tr(
            f'Final APFS volume roles do not match expected values: {roles}',
            f'最终 APFS 分区角色不符合预期: {roles}',
        ))

    _save(session / 'result.json', {
        **live,
        'system_device': system_dev,
        'data_device': data_dev,
        'bag_key': bag_key,
        'group_uuid': group_uuid,
        'systembag_sha256': initial,
        'readback_verified': not args.skip_readback_verify,
        'preserved_slices': [v['slice'] for v in before],
    })
    result = write_boot_manifests(
        ws, prepared, live, mode, Path(system_dev).name, Path(data_dev).name, session,
        system_name=names[0], data_name=names[1],
        live_volumes=after, deleted_devices=deleted_devs,
        trustcache_override=slot_trustcache, bag_key=bag_key,
    )
    ckpt_path.unlink(missing_ok=True)
    return result


def update_system(args) -> dict:
    """Update overlay, preboot firmware, and dyld cache delta on an already-installed volume via SSHRD."""
    live, sh = recovery_session(args)
    ws = workspace_dir(args, live['board'])
    prepared_path = ws / 'prepared-manifest.json'
    if not prepared_path.is_file():
        raise ValueError(tr(
            f'{prepared_path} not found; run ./project.sh --ios {args.ios} flash prepare --board {live["board"]} first',
            f'未找到 {prepared_path}，请先执行 ./project.sh --ios {args.ios} flash prepare --board {live["board"]}',
        ))
    prepared = _load(prepared_path)
    release = releases.ios_profile(args.ios)
    profile = context.board_profile(live['board'], args.ios)
    cellular = bool(profile.get('capabilities', {}).get('cellular'))
    if not _prepared_matches(prepared, live['board'], release):
        raise ValueError(tr(
            f'Prepared firmware package ({prepared["board"]} iOS {prepared["ios"]}) '
            f'does not match current device ({live["board"]}) or target version (iOS {release["version"]})',
            f'已准备固件包 ({prepared["board"]} iOS {prepared["ios"]}) '
            f'与当前设备 ({live["board"]}) 或目标版本 (iOS {release["version"]}) 不匹配',
        ))
    _require_sshrd(live, sh, tr(
        'In-place system update requires the device to be in SSHRD',
        '原位更新系统需要设备运行在 SSHRD 环境中',
    ))

    mode = args.mode
    system_dev_arg = getattr(args, 'system_device', None)
    installed = _installed_pair(ws, live, mode, system_dev_arg)
    if installed is not None:
        mode = installed.get('mode', mode)
        if installed.get('ios') and installed['ios'] != prepared['ios']:
            raise ValueError(tr(
                f"Installed system is iOS {installed['ios']}, prepared firmware is iOS {prepared['ios']}. Reinstall the system.",
                f"已安装系统为 iOS {installed['ios']}，准备的固件为 iOS {prepared['ios']}，请重新安装系统。",
            ))
        current = state_mod.system_board(installed)
        target = state_mod.system_board(prepared)
        if current != target:
            raise ValueError(tr(
                f'Installed system uses {current}, prepared firmware uses {target}. Reinstall the system.',
                f'已安装系统底包为 {current}，准备的底包为 {target}，请重新安装系统。',
            ))

    if system_dev_arg:
        system_dev = system_dev_arg if system_dev_arg.startswith('/dev/') else '/dev/' + system_dev_arg
    elif installed is not None:
        system_dev = '/dev/' + installed['system_device'].removeprefix('/dev/')
    else:
        raise ValueError(tr(
            f'No {mode} install record found; specify the target system volume via --system-device',
            f'未找到 {mode} 安装记录，请通过 --system-device 指定目标系统分区',
        ))

    apfs = apfs_mod.Apfs(sh)
    volumes = apfs.inventory()['volumes']
    target_vol = next((v for v in volumes if v['device'] == system_dev), None)
    if target_vol is None:
        raise ValueError(tr(
            f'Target system volume does not exist: {system_dev}',
            f'目标系统分区不存在: {system_dev}',
        ))
    if target_vol['slice'] <= 2 or target_vol['encrypted'] != 'UNENCRYPTED':
        raise ValueError(tr(
            f'Refusing in-place modification of native or encrypted volume: {system_dev} ({target_vol["name"]})',
            f'拒绝原位修改原生或加密分区: {system_dev} ({target_vol["name"]})',
        ))

    mounts_raw = sh('/sbin/mount')
    if b'/dev/disk0s1s' in mounts_raw:
        if getattr(args, 'unmount', False):
            for line in mounts_raw.decode(errors='replace').splitlines():
                if line.startswith('/dev/disk0s1s'):
                    point = line.split(' on ', 1)[1].split(' (', 1)[0]
                    sh(f'/sbin/umount {shlex.quote(point)}', timeout=60)
        else:
            raise RuntimeError(tr(
                'Unmount mounted APFS volumes before updating (or pass --unmount)',
                '更新前请先卸载已挂载的 APFS 分区（或附加 --unmount）',
            ))

    files = {k: _checked(v) for k, v in prepared['assets'].items() if k not in ('fairplay_ipsw', 'bluetooth_ipsw')}
    built_helpers = helpers_mod.build_helpers()
    session = _session_dir(ws, 'update-system')
    native_tar = native_resources(ws, live['ecid'], volumes, sh, major=release['major'], cellular=cellular)
    boot = _installed_boot_records(ws, installed).get('native') if installed else None
    bag_key = (installed and installed.get('bag_key')) or (boot and boot.get('bag_key'))
    slot_trustcache = None

    _progress(tr(
        f'[1/4] Mounting target system volume {target_vol["name"]} ({system_dev})...',
        f'[1/4] 挂载目标系统分区 {target_vol["name"]} ({system_dev})...',
    ))
    sh(f'mkdir -p /mnt6\nmount_apfs {system_dev} /mnt6\nmkdir -p {TOOLS_MOUNT}')
    try:
        prior_cache = _checked(boot['assets']['trustcache']) if boot else None
        entries = bagkey_mod.installed_keybagd_entries(sh, prior_cache) if installed else []
        for name in ('fscheck', 'a7-cache-patch'):
            sh(f'cat > {TOOLS_MOUNT}/{name}\nchmod 755 {TOOLS_MOUNT}/{name}', built_helpers[name].read_bytes())

        archives = [files['overlay'], native_tar]
        _progress(tr(
            '[2/4] Writing updated system overlay and device personalization...',
            '[2/4] 写入更新后的系统覆盖层与本机个性化配置...',
        ))
        _stream_archives(live['device_id'], archives, '/mnt6')
        if not args.skip_readback_verify:
            _verify_files(live['device_id'], archives, session)
        if not prepared.get('bluetooth_patched'):
            sh(f'rm -rf /mnt6/{BT_AUDIO_HAL_PLUGIN}')

        preboot_result = None
        if release['flash'].get('sync_preboot_firmware'):
            _progress(tr(
                '[3/4] Syncing preboot firmware directory and applying shared cache patch...',
                '[3/4] 同步 preboot 固件目录并应用共享缓存补丁...',
            ))
            preboot_result = _sync_preboot_firmware(sh, ws, live['ecid'], session)
        else:
            _progress(tr('[3/4] Applying shared cache patch...', '[3/4] 应用共享缓存补丁...'))

        cache_result = None
        if 'dyld_cache_patch_meta' in files or 'dyld_cache_patch' in files:
            cache_result = _apply_dyld_cache_patch(sh, files, session, major=release['major'])

        if entries:
            slot = state_mod.slot_dir_name(mode, installed.get('system_name'))
            slot_trustcache = bagkey_mod.build_slot_trustcache(
                files['trustcache'], entries, _device_dir(ws, live['ecid']) / 'boot' / slot / 'boot.trustcache',
                release['major'],
            )

        _progress(tr('[4/4] Syncing disk and unmounting volume...', '[4/4] 同步磁盘并卸载分区...'))
        mounts = sh(f'rm -rf {TOOLS_MOUNT}\nsync\numount /mnt6\nmount', timeout=180)
        if b'/dev/disk0s1s' in mounts:
            raise RuntimeError(tr('APFS mount points remain after unmounting', '卸载后仍有残留的 APFS 挂载点'))
    except BaseException:
        sh(f'rm -rf {TOOLS_MOUNT} || true\numount /mnt6 || true', timeout=60)
        raise

    if installed is not None and installed['system_device'].removeprefix('/dev/') == Path(system_dev).name:
        write_boot_manifests(
            ws, prepared, live, mode,
            installed['system_device'], installed['data_device'], session,
            system_name=installed.get('system_name'), data_name=installed.get('data_name'),
            refresh_state=True,
            trustcache_override=slot_trustcache, bag_key=bag_key,
        )

    result = {
        **live,
        'ios': prepared['ios'],
        'build': prepared['build'],
        'mode': mode,
        'system_device': system_dev,
        'system_name': target_vol['name'],
        'preboot_firmware': preboot_result,
        'dyld_cache_patch': cache_result,
        'session': str(session),
    }
    _save(session / 'result.json', result)
    return result


def _boot_manifest(args, ws: Path, live: dict, session: Path) -> dict:
    path = args.manifest
    if path is None:
        # Named installs share a mode, but each System/Data pair owns its boot files.
        installed = _installed_pair(ws, live, args.mode, args.system_device)
        mode = installed['mode'] if installed else args.mode
        slot = state_mod.slot_dir_name(mode, installed and installed.get('system_name'))
        per_dev = _device_dir(ws, live['ecid']) / 'boot' / slot / f'boot-manifest-{args.usb_mode}.json'
        path = per_dev if per_dev.is_file() else ws / 'boot' / mode / f'boot-manifest-{args.usb_mode}.json'
    if not path.is_file():
        if args.usb_mode == 'debug' and args.manifest is None:
            raise ValueError(tr(
                f'Debug USB boot manifest not found: {path}; build it with flash prepare --with-debug-kc first',
                f'未找到调试 USB 引导清单: {path}，请先使用 flash prepare --with-debug-kc 生成',
            ))
        raise ValueError(tr(
            f'Boot manifest not found: {path}; run flash install first or specify --manifest',
            f'未找到引导清单: {path}，请先执行 flash install 或通过 --manifest 指定',
        ))
    record = _load(path)
    if record['board'] != live['board'] or ecid(record['ecid']) != live['ecid']:
        raise ValueError(tr(
            'Installed OS board or ECID does not match the connected USB device',
            '已安装系统的机型或 ECID 与当前 USB 设备不匹配',
        ))
    for entry in record['assets'].values():
        entry['path'] = str((path.parent / entry['path']).resolve())
    if not args.manifest and ((record['mode'], record['usb_mode']) != (mode, args.usb_mode)
                              or (installed and not _same_install(record, installed))):
        raise ValueError(tr(
            'Boot manifest does not match the selected installation or USB mode',
            '引导清单与所选安装或 USB 类型不匹配',
        ))
    major = int(record.get('major') or str(record.get('ios', context.RELEASE['version'])).split('.')[0])
    if args.system_device or args.data_device:
        for key in ('system_device', 'data_device'):
            record[key] = (getattr(args, key) or record[key]).removeprefix('/dev/')
        tree = record['raw_tree']
        tree['path'] = str((path.parent / tree['path']).resolve())
        record['system'] = _runtime_apfs_device(record['system_device'], major)
        record['data'] = _runtime_apfs_device(record['data_device'], major)
        record['assets']['dt_fragment'] = _fragment(
            session / f'ios{major}-dt-fragment.bin', tree, record['system'], record['data'],
        )
        record['device_tree'] = record['assets']['dt_fragment']['path']
    if args.cpus or args.wfi is not None or args.wdt is not None or args.system_device or args.data_device:
        values = dict(t.split('=', 1) for t in record['boot_args'].split() if '=' in t)
        prev_cpus = int(values.get('cpus', '2'))
        cpus = args.cpus or prev_cpus
        if args.wfi is not None:
            wfi = args.wfi
        elif args.cpus == 1:
            wfi = 0
        elif args.cpus == 2 and prev_cpus == 1:
            wfi = 1
        else:
            wfi = int(values.get('wfi', '1'))
        wdt = args.wdt if args.wdt is not None else int(values.get('wdt', '-1'))
        record['boot_args'] = build_boot_args(major, record['system_device'], record['usb_mode'],
                                              cpus=cpus, wdt=wdt, wfi=wfi)
    return record


def _verified_assets(record: dict, recovery_mode: bool) -> dict[str, Path]:
    required = ('pongo', 'loader', 'trustcache', 'kernelcache', 'ramdisk' if recovery_mode else 'dt_fragment')
    missing = set(required) - record['assets'].keys()
    if missing:
        raise ValueError(tr(
            f'Missing required boot assets: {sorted(missing)}',
            f'缺少必要的引导资产: {sorted(missing)}',
        ))
    return {key: _checked(entry) for key, entry in record['assets'].items()}


def _launch(args, recovery_mode: bool) -> dict:
    from usb_transport import Pongo
    live = boot_device(args)
    ws = workspace_dir(args, live['board'])
    session = _session_dir(ws, args.command)
    if recovery_mode:
        _progress(tr(
            f'[1/3] Preparing SSHRD recovery assets ({_board_display(live["board"])})...',
            f'[1/3] 准备 SSHRD 恢复资源 ({_board_display(live["board"])})...',
        ))
        record = sshrd_mod.load_sshrd_manifest(
            live['board'],
            sshrd_manifest=getattr(args, 'sshrd_manifest', None),
            sshrd_dir=getattr(args, 'sshrd_dir', None),
            ios12_ipsw=getattr(args, 'ios12_ipsw', None),
            auto_prepare=not getattr(args, 'no_auto_prepare', False),
        )
    else:
        record = _boot_manifest(args, ws, live, session)
        sys_label = _system_label(record.get('mode'), record.get('system_name'))
        usb_label = tr('Debug USB', '调试 USB') if record.get('usb_mode') == 'debug' else tr('Native USB', '原生 USB')
        _progress(tr(
            f'[1/3] Loading boot configuration ({_board_display(live["board"])} | iOS {record.get("ios")} | {sys_label} | {usb_label})...',
            f'[1/3] 加载引导配置 ({_board_display(live["board"])} | iOS {record.get("ios")} | {sys_label} | {usb_label})...',
        ))
    paths = _verified_assets(record, recovery_mode)
    if not live['ecid']:
        raise ValueError(tr('Failed to read USB device ECID', '无法读取 USB 设备 ECID'))
    report = {'session': session, 'usb': live, 'boot_args': record['boot_args'], 'assets': record['assets']}
    try:
        if live['pid'] == '1227':
            _progress(tr(
                '[2/3] Booting device into PongoOS via checkra1n...',
                '[2/3] 正在通过 checkra1n 引导设备进入 PongoOS...',
            ))
            options = argparse.Namespace(
                version='0.1337.2', image=paths['pongo'], timeout=args.timeout,
                target_port=live['port'], target_serial=live['serial'],
            )
            with (session / 'dfu.log').open('w') as log, contextlib.redirect_stdout(log):
                if transport.boot(options):
                    tail = _tail_text(session / 'dfu.log', 20)
                    msg = tr(
                        f'PongoOS boot failed; PongoOS USB device not detected\nLog: {_rel_path(session / "dfu.log")}',
                        f'PongoOS 引导失败，未检测到 PongoOS USB 设备\n日志: {_rel_path(session / "dfu.log")}',
                    )
                    if tail:
                        msg += tr(f'\n--- DFU log ---\n{tail}', f'\n--- DFU 日志 ---\n{tail}')
                    raise RuntimeError(msg)
            live = _one([
                d for d in usb_devices()
                if d['pid'] == '4141' and d['port'] == live['port']
                and d['board'] == live['board'] and d['ecid'] == live['ecid']
            ])
        else:
            _progress(tr(
                '[2/3] Device is already in PongoOS, skipping DFU exploit',
                '[2/3] 设备已处于 PongoOS，跳过 DFU 引导',
            ))
        _progress(tr(
            '[3/3] Uploading kernel and boot images and triggering boot...',
            '[3/3] 正在上传内核与启动镜像并触发启动...',
        ))
        with contextlib.closing(Pongo(device=_selected_usb(live))) as pongo, (session / 'pongo.log').open('wb') as log:
            upload(pongo, log, paths, session, report, record=record)
            report['boot_requested'] = True
            _save(session / 'result.json', report)
            bootx(pongo, report)
        if recovery_mode:
            _progress(tr(
                'Waiting for SSHRD to boot and establish USB SSH connection...',
                '等待 SSHRD 启动并建立 USB SSH 连接...',
            ))
            deadline = time.monotonic() + args.timeout
            while time.monotonic() < deadline:
                try:
                    target, sh = recovery_session(args, live['port'], live['ecid'])
                except (ValueError, OSError, EOFError):
                    time.sleep(.5)
                    continue
                if target['board'] != live['board']:
                    raise ValueError(tr(
                        'SSHRD reported hw.model does not match target board',
                        'SSHRD 报告的 hw.model 与目标机型不匹配',
                    ))
                report['sshrd'] = dict(target, summary=sh('uname -a\nsysctl hw.model kern.bootargs\nmount').decode())
                break
            else:
                raise RuntimeError(tr(
                    f'Timed out waiting for SSHRD to boot (session log: {_rel_path(session)})',
                    f'等待 SSHRD 启动超时 (会话日志: {_rel_path(session)})',
                ))
        elif not args.no_monitor:
            _progress(tr('Waiting for target OS to boot...', '等待目标系统启动...'))
            if record['usb_mode'] == 'debug':
                report['monitor'] = monitor(args.timeout, session, port=live['port'])
            else:
                report['monitor'] = monitor_native(args.timeout, live['port'])
        return report
    except Exception as error:
        report['error'] = str(error)
        pongo_tail = _tail_text(session / 'pongo.log', 15)
        if pongo_tail and 'Pongo' not in str(error) and '日志:' not in str(error) and 'Log:' not in str(error):
            raise RuntimeError(tr(
                f'{error}\nSession log: {_rel_path(session)}\n--- Pongo log ---\n{pongo_tail}',
                f'{error}\n会话日志: {_rel_path(session)}\n--- Pongo 日志 ---\n{pongo_tail}',
            )) from error
        raise
    finally:
        _save(session / 'result.json', report)


def migrate_keybag(args) -> dict:
    """Migrate an existing non-primary install's systembag.kb and keybagd to RS<NN> via SSHRD."""
    live, sh = recovery_session(args)
    ws = workspace_dir(args, live['board'])
    prepared = _load(ws / 'prepared-manifest.json')
    release = releases.ios_profile(args.ios)
    _require_sshrd(live, sh, tr(
        'Keybag migration requires the device to be in SSHRD',
        '钥匙包迁移需要设备运行在 SSHRD 环境中',
    ))
    requested = getattr(args, 'system_device', None)
    installed = _installed_pair(ws, live, args.mode, requested)
    if installed is None:
        raise ValueError(tr(f'No installed system matches {requested or args.mode}',
                            f'未找到匹配的已安装系统 {requested or args.mode}'))
    mode = installed['mode']
    installed_boot = _installed_boot_records(ws, installed)
    if (installed['build'] != prepared['build'] or state_mod.system_board(installed) != state_mod.system_board(prepared)
            or 'native' not in installed_boot):
        raise ValueError(tr('Keybag migration requires matching installed firmware and boot manifest',
                            '钥匙包迁移需要匹配已安装系统的固件和引导清单'))
    system_dev = '/dev/' + installed['system_device'].removeprefix('/dev/')
    data_dev = '/dev/' + installed['data_device'].removeprefix('/dev/')
    data_slice = int(re.search(r's(\d+)$', data_dev).group(1))
    if data_slice < 3:
        raise ValueError(f'Refusing to migrate primary Data volume {data_dev}')

    apfs = apfs_mod.Apfs(sh)
    volumes = apfs.inventory()['volumes']
    _ensure_sep(sh, volumes)

    files = {k: _checked(v) for k, v in prepared['assets'].items() if k not in ('fairplay_ipsw', 'bluetooth_ipsw')}
    locker_path = helpers_mod.build_helpers()['locker']
    session = _session_dir(ws, 'migrate-keybag')
    slot_dir_rel = state_mod.slot_dir_name(mode, installed.get('system_name'))
    slot_boot_dir = _device_dir(ws, live['ecid']) / 'boot' / slot_dir_rel

    sh(f'mkdir -p /mnt6 /mnt7\nmount_apfs {system_dev} /mnt6\nmount_apfs -o protect {data_dev} /mnt7\nmkdir -p {TOOLS_MOUNT}')
    try:
        sh(f'/bin/cat > {TOOLS_MOUNT}/locker\n/bin/chmod 755 {TOOLS_MOUNT}/locker', locker_path.read_bytes(), timeout=60)
        adopt_info = bagkey_mod.adopt_systembag(
            sh, f'{TOOLS_MOUNT}/locker', data_slice, mount='/mnt7', local_tmp=session / 'systembag.pre-retag.kb',
        )
        stock_keybagd = _stock(
            files['ipsw'], state_mod.system_board(prepared), ['/usr/libexec/keybagd'],
        )['/usr/libexec/keybagd']
        keybagd_info = bagkey_mod.install_keybagd(
            sh, stock_keybagd, data_slice, slot_boot_dir / f"keybagd-{adopt_info['tag']}", mount='/mnt6',
        )
        slot_trustcache = bagkey_mod.build_slot_trustcache(
            _checked(installed_boot['native']['assets']['trustcache']), keybagd_info['entries'],
            slot_boot_dir / 'boot.trustcache', release['major'],
        )
        mounts = sh(f'rm -rf {TOOLS_MOUNT}\nsync\numount /mnt7\numount /mnt6\nmount', timeout=180)
        if b'/dev/disk0s1s' in mounts:
            raise RuntimeError(tr('APFS mount points remain after unmounting', '卸载后仍有残留的 APFS 挂载点'))
    except BaseException:
        sh(f'rm -rf {TOOLS_MOUNT} || true\numount /mnt7 || true\numount /mnt6 || true', timeout=60)
        raise

    write_boot_manifests(
        ws, prepared, live, mode,
        Path(system_dev).name, Path(data_dev).name, session,
        system_name=installed.get('system_name'), data_name=installed.get('data_name'),
        refresh_state=True,
        trustcache_override=slot_trustcache, bag_key=adopt_info['tag'], installed_boot=installed_boot,
    )
    result = {
        **live,
        'ios': prepared['ios'],
        'build': prepared['build'],
        'mode': mode,
        'system_device': system_dev,
        'data_device': data_dev,
        'bag_key': adopt_info['tag'],
        'previous_tag': adopt_info['previous_tag'],
        'migrated': adopt_info['migrated'],
        'systembag_sha256': adopt_info['sha256'],
        'keybagd_sha256': keybagd_info['sha256'],
        'keybagd_cdhashes': keybagd_info['cdhashes'],
        'trustcache': slot_trustcache,
        'session': str(session),
    }
    _save(session / 'result.json', result)
    return result


def boot_cmd(args) -> dict:
    return _launch(args, False)


def sshrd_cmd(args) -> dict:
    return _launch(args, True)


def prepare_sshrd_cmd(args) -> dict:
    board = args.board or boot_device(args)['board']
    return sshrd_mod.prepare_sshrd(
        board,
        ios12_ipsw=args.ios12_ipsw,
        output_dir=args.output_directory,
        ssh_tar=args.ssh_tar,
        rebuild=args.rebuild,
    )


def _evidence(run, identity: dict, ios: str | None) -> dict:
    commands = {
        'uname': 'uname -a',
        'sysctl': (
            'sysctl hw.model hw.ncpu hw.activecpu kern.boottime kern.bootargs kern.osversion '
            'kern.a7_wfi_cpu0_reset kern.a7_wfi_cpu1_reset '
            'kern.a7_wfi_cpu0_inplace kern.a7_wfi_cpu1_inplace'
        ),
        'mount': 'mount',
        'kextstat': 'kextstat',
        'ioreg': "ioreg -l -w0 | grep -Ei 'PMU|DPTX|DisplayPipe|AGX|Multitouch|AppleBCMWLANCore|ProvInfoIOKit|FirmwareLoaded'",
        'processes': "ps ax | grep -E '[b]ackboardd|[S]pringBoard'",
        'crashes': 'ls -lt /Library/Logs/CrashReporter | head -30',
    }
    result = {k: run(v + ' 2>&1 || true').decode(errors='replace') for k, v in commands.items()}
    release = releases.ios_profile(ios)
    required_ioreg = ['PMU', 'DPTX', 'DisplayPipe', 'AGX', 'Multitouch', 'AppleBCMWLANCore']
    if release['major'] < 16:
        required_ioreg.append('ProvInfoIOKit')
    result['checks'] = {
        name: name.lower() in result['ioreg'].lower()
        for name in required_ioreg
    }
    result['checks'].update({n: n in result['processes'] for n in ('backboardd', 'SpringBoard')})
    expected_build = release.get('build')
    if expected_build:
        result['checks']['build'] = expected_build in result['sysctl']
    return {**identity, **result}


def verify_boot(args) -> dict:
    debug = [d for d in usb_devices() if d['pid'] == '4142' and args.port in (None, d['port'])]
    if args.usb_mode == 'debug' or (args.usb_mode == 'auto' and debug and args.device_id is None):
        from console import Console

        def run(cmd: str) -> bytes:
            with io.TextIOWrapper(io.BytesIO()) as output, contextlib.redirect_stdout(output):
                code = console.execute(cmd, 45)
                if code:
                    raise RuntimeError(tr(f'Console command failed: {cmd}', f'Console 命令执行失败: {cmd}'))
                return output.buffer.getvalue()

        found = []
        for device in debug:
            with contextlib.closing(Console(device=_selected_usb(device))) as console:
                live = dict(live_identity(run(IDENTITY_CMD)), port=device['port'], usb_mode='debug')
                if live['board'] and _matches(args, live):
                    found.append((live, device))
        live, device = _one(found)
        with contextlib.closing(Console(device=_selected_usb(device))) as console:
            return _evidence(run, live, args.ios)

    boards = [args.board] if args.board else list(BOARDS)
    workspaces = [args.workspace.resolve()] if args.workspace else []
    if not workspaces:
        workspaces = [workspace_dir(args, b) for b in boards]

    found = []
    for number, port in usb_ssh_endpoints(args):
        for ws in workspaces:
            key = ws / USB_SSH_KEY
            if not key.exists():
                continue
            run = remote_shell(number, key)
            try:
                live = dict(live_identity(run(IDENTITY_CMD)), port=port, device_id=number, usb_mode='native')
            except (subprocess.CalledProcessError, ValueError):
                continue
            if live['board'] and _matches(args, live):
                found.append((live, run))
                break
    live, run = _one(found)
    return _evidence(run, live, args.ios)


def build_parser(prog: str = './project.sh flash') -> argparse.ArgumentParser:
    cli = argparse.ArgumentParser(prog=prog, description=__doc__)
    commands = cli.add_subparsers(dest='command', required=True)
    default_ios = os.environ.get('A7_IOS_TARGET') or releases.ios_profile()['version']

    def add_common(p: argparse.ArgumentParser, name: str) -> None:
        p.add_argument('--board', type=str.lower, choices=BOARDS)
        p.add_argument('--ios', default=default_ios)
        p.add_argument('--workspace', type=Path)
        p.add_argument('--port')
        p.add_argument('--ecid', type=ecid)
        p.add_argument('--json', action='store_true', help='print raw JSON result')
        if name in ('sshrd', 'install', 'flash', 'update-system', 'volumes', 'verify-boot', 'status'):
            p.add_argument('--device-id', type=int)

    p_status = commands.add_parser('status', help='inspect USB devices, usbmux, and workspace readiness')
    add_common(p_status, 'status')

    p_prep = commands.add_parser('prepare', help='assemble offline kernel, userland, and trustcache package')
    add_common(p_prep, 'prepare')
    p_prep.add_argument('-j', '--jobs', type=int, default=context.JOBS)
    source = p_prep.add_mutually_exclusive_group()
    source.add_argument('--rebuild', action='store_true')
    source.add_argument('--no-prebuilt', action='store_true', help='compile kernel and drivers locally')
    source.add_argument('--force-prebuilt', action='store_true', help='use CI outputs even with local edits or builds')
    p_prep.add_argument('--with-debug-kc', action='store_true', help='also build optional A7DebugUSB debug kernelcache')
    p_prep.add_argument('--skip-bluetooth', action='store_true')
    p_prep.add_argument('--fairplay-ipsw', type=Path)
    p_prep.add_argument('--bluetooth-ipsw', type=Path)
    p_prep.add_argument('--pipeline-cache-dir', type=Path)

    p_prep_rd = commands.add_parser('prepare-sshrd', help='prepare offline iOS 12 SSHRD recovery assets')
    add_common(p_prep_rd, 'prepare-sshrd')
    p_prep_rd.add_argument('--ios12-ipsw', type=Path)
    p_prep_rd.add_argument('--ssh-tar', type=Path)
    p_prep_rd.add_argument('--output-directory', type=Path)
    p_prep_rd.add_argument('--rebuild', action='store_true')

    p_sshrd = commands.add_parser('sshrd', help='exploit DFU/Pongo and boot iOS 12 SSHRD over USB')
    add_common(p_sshrd, 'sshrd')
    p_sshrd.add_argument('--timeout', type=float, default=60)
    p_sshrd.add_argument('--sshrd-manifest', type=Path)
    p_sshrd.add_argument('--sshrd-dir', type=Path)
    p_sshrd.add_argument('--ios12-ipsw', type=Path)
    p_sshrd.add_argument('--no-auto-prepare', action='store_true')

    p_vol = commands.add_parser('volumes', help='inspect, unmount, or delete non-primary APFS volumes on SSHRD')
    add_common(p_vol, 'volumes')
    p_vol.add_argument('vol_action', choices=('list', 'unmount', 'delete'), default='list', nargs='?')
    p_vol.add_argument('--slice', type=int, help='APFS slice number (>= 3) for delete')
    p_vol.add_argument('--slices', help='comma-separated APFS slice numbers (>= 3) for delete')

    for alias in ('install', 'flash'):
        p_inst = commands.add_parser(alias, help='flash prepared OS onto new APFS System/Data volumes via SSHRD')
        add_common(p_inst, alias)
        p_inst.add_argument('--mode', choices=('dual', 'triple'), default='dual')
        p_inst.add_argument('--system-name')
        p_inst.add_argument('--data-name')
        p_inst.add_argument('--unmount', action='store_true', help='unmount existing APFS mounts before flashing')
        p_inst.add_argument('--replace', action='store_true', help='delete conflicting secondary APFS volumes before flashing')
        p_inst.add_argument('--replace-slices', help='comma-separated non-primary slice numbers (>= 3) to delete before flashing')
        p_inst.add_argument('--resume', action='store_true', help='resume an interrupted flash from the last completed stage')
        p_inst.add_argument('--skip-readback-verify', action='store_true')
        p_inst.add_argument('--compressed-readback', action='store_true')

    p_upd = commands.add_parser('update-system', help='in-place update overlay, preboot firmware, and dyld cache delta via SSHRD')
    add_common(p_upd, 'update-system')
    p_upd.add_argument('--mode', choices=('dual', 'triple'), default='dual')
    p_upd.add_argument('--system-device', help='explicit APFS system device (e.g. disk0s1s8)')
    p_upd.add_argument('--unmount', action='store_true', help='unmount existing APFS mounts before updating')
    p_upd.add_argument('--skip-readback-verify', action='store_true')

    p_mig = commands.add_parser('migrate-keybag', help='migrate existing non-primary systembag.kb and keybagd to RS<NN> via SSHRD')
    add_common(p_mig, 'migrate-keybag')
    p_mig.add_argument('--mode', choices=('dual', 'triple'), default='dual')
    p_mig.add_argument('--system-device', help='explicit APFS system device (e.g. disk0s1s10)')

    p_boot = commands.add_parser('boot', help='boot an installed secondary system from DFU or PongoOS')
    add_common(p_boot, 'boot')
    p_boot.add_argument('--mode', choices=('dual', 'triple'), default='dual')
    p_boot.add_argument('--timeout', type=float, default=120)
    p_boot.add_argument('--usb-mode', choices=('native', 'debug'), default='native')
    p_boot.add_argument('--manifest', type=Path)
    p_boot.add_argument('--system-device')
    p_boot.add_argument('--data-device')
    p_boot.add_argument('--cpus', type=int, choices=(1, 2))
    p_boot.add_argument('--wfi', type=int, choices=(0, 1))
    p_boot.add_argument('--wdt', type=int)
    p_boot.add_argument('--no-monitor', action='store_true')

    p_ver = commands.add_parser('verify-boot', help='collect runtime verification evidence over USB SSH or Console')
    add_common(p_ver, 'verify-boot')
    p_ver.add_argument('--usb-mode', choices=('auto', 'native', 'debug'), default='auto')

    p_ipsw = commands.add_parser('ipsw', help='inspect, download, or import required IPSW files')
    add_common(p_ipsw, 'ipsw')
    p_ipsw.add_argument('ipsw_action', choices=('status', 'download', 'import'), default='status', nargs='?')
    p_ipsw.add_argument('--role', help='firmware role (default: system)')
    p_ipsw.add_argument('--path', type=Path, help='local IPSW path for import')
    p_ipsw.add_argument('--force', action='store_true', help='re-download even if present locally')

    p_menu = commands.add_parser('_menu-info', help=argparse.SUPPRESS)
    p_menu.add_argument('--ios', default=default_ios)
    p_menu.add_argument('--board', type=str.lower, choices=BOARDS, default=context.DEFAULT_BOARD)
    p_menu.add_argument('--no-sshrd-query', action='store_true')
    p_menu.add_argument('--env-only', action='store_true')

    p_val = commands.add_parser('_validate-ios', help=argparse.SUPPRESS)
    p_val.add_argument('version')
    p_val.add_argument('--allow-missing-ipsw', action='store_true')

    p_ipsw_menu = commands.add_parser('_ipsw-status', help=argparse.SUPPRESS)
    p_ipsw_menu.add_argument('--ios', default=default_ios)
    p_ipsw_menu.add_argument('--board', type=str.lower, choices=BOARDS, default=context.DEFAULT_BOARD)
    p_ipsw_menu.add_argument('--role', help='firmware role (default: system)')

    p_inst_list = commands.add_parser('_installed-systems', help=argparse.SUPPRESS)
    p_inst_list.add_argument('--board', type=str.lower, choices=BOARDS, required=True)
    p_inst_list.add_argument('--ecid', type=ecid, required=True)

    p_prep_chk = commands.add_parser('_prepared-status', help=argparse.SUPPRESS)
    p_prep_chk.add_argument('--board', type=str.lower, choices=BOARDS, required=True)
    p_prep_chk.add_argument('--ios', default=default_ios)

    p_vplan = commands.add_parser('_volume-plan', help=argparse.SUPPRESS)
    add_common(p_vplan, 'volumes')

    return cli


def ipsw_cmd(args) -> dict:
    board = args.board or context.DEFAULT_BOARD
    roles = (args.role,) if args.role else None
    if args.ipsw_action == 'status':
        return {'board': board, 'ios': args.ios, 'items': ipsw_mod.required_ipsws(board, args.ios, roles=roles)}
    if args.ipsw_action == 'download':
        return {'board': board, 'ios': args.ios, 'results': ipsw_mod.download_ipsw(board, args.ios, roles=roles, force=args.force)}
    if not args.path:
        raise ValueError(tr(
            'Importing IPSW requires --path',
            '导入 IPSW 需要指定 --path',
        ))
    return ipsw_mod.import_ipsw(args.path, board, args.ios, args.role or 'system')


def _print_summary(command: str, args, result: dict) -> None:
    if command == 'prepare':
        ws = _rel_path(Path(result['assets']['overlay']['path']).parents[1])
        print(tr('\nFirmware prepared:', '\n固件准备完成:'))
        print(tr(f'  Board: {_board_display(result.get("board"))}', f'  机型: {_board_display(result.get("board"))}'))
        print(tr(f'  Version: iOS {result.get("ios")} ({result.get("build")})', f'  版本: iOS {result.get("ios")} ({result.get("build")})'))
        print(tr(f'  Workspace: {ws}', f'  工作区: {ws}'))
        shader_libs = result.get('pipeline_cache_libraries') or []
        if result.get('pipeline_cache_included'):
            print(tr(
                f'  Shader cache: included ({len(shader_libs)} precompiled libraries)',
                f'  着色器缓存: 已包含 ({len(shader_libs)} 个预编译库)',
            ))
        else:
            print(tr('  Shader cache: not included', '  着色器缓存: 未包含'))
        if 'dyld_cache_patch_meta' in result['assets']:
            print(tr('  Shared cache patch: included', '  共享缓存补丁: 已包含'))
        if not result.get('bluetooth_patched') and not releases.ios_profile(result['ios'])['flash'].get('bluetooth_patch'):
            print(tr(
                f'  Note: iOS {result.get("ios")} does not include Bluetooth patches yet',
                f'  说明: iOS {result.get("ios")} 暂不含蓝牙补丁',
            ))
    elif command == 'prepare-sshrd':
        print(tr('\nSSHRD assets prepared:', '\nSSHRD 资源准备完成:'))
        print(tr(f'  Board: {_board_display(result.get("board"))}', f'  机型: {_board_display(result.get("board"))}'))
        print(tr(f'  Manifest: {_rel_path(result.get("manifest", ""))}', f'  清单: {_rel_path(result.get("manifest", ""))}'))
    elif command == 'sshrd':
        rd = result.get('sshrd', {})
        print(tr('\nSSHRD ready:', '\nSSHRD 已就绪:'))
        print(tr(
            f'  Device: {_board_display(rd.get("board"))} | ECID: {rd.get("ecid")} | DeviceID: {rd.get("device_id")}',
            f'  设备: {_board_display(rd.get("board"))} | ECID: {rd.get("ecid")} | DeviceID: {rd.get("device_id")}',
        ))
        print(tr(f'  Session log: {_rel_path(result.get("session", ""))}', f'  会话日志: {_rel_path(result.get("session", ""))}'))
    elif command == 'migrate-keybag':
        print(tr('\nKeybag isolation migration complete:', '\n钥匙包槽位隔离迁移完成:'))
        print(tr(
            f'  Device: {_board_display(result.get("board"))} | ECID: {result.get("ecid")}',
            f'  设备: {_board_display(result.get("board"))} | ECID: {result.get("ecid")}',
        ))
        print(tr(
            f'  Tag: {result.get("previous_tag")} -> {result.get("bag_key")} (migrated={result.get("migrated")})',
            f'  标签: {result.get("previous_tag")} -> {result.get("bag_key")} (migrated={result.get("migrated")})',
        ))
        print(tr(
            f'  keybagd cdhash: {", ".join(result.get("keybagd_cdhashes") or [])}',
            f'  keybagd cdhash: {", ".join(result.get("keybagd_cdhashes") or [])}',
        ))
        print(tr(f'  Session log: {_rel_path(result.get("session", ""))}', f'  会话日志: {_rel_path(result.get("session", ""))}'))
    elif command in ('install', 'flash'):
        sys_label = _system_label(result.get('mode'), result.get('system_name'))
        print(tr('\nOS flashed:', '\n系统烧录完成:'))
        print(tr(
            f'  Device: {_board_display(result.get("board"))} | ECID: {result.get("ecid")}',
            f'  设备: {_board_display(result.get("board"))} | ECID: {result.get("ecid")}',
        ))
        print(tr(
            f'  OS: iOS {result.get("ios")} ({result.get("build")}) | {sys_label}',
            f'  系统: iOS {result.get("ios")} ({result.get("build")}) | {sys_label}',
        ))
        print(tr(
            f'  System volume: /dev/{result.get("system_device")} | Data volume: /dev/{result.get("data_device")}',
            f'  系统分区: /dev/{result.get("system_device")} | 数据分区: /dev/{result.get("data_device")}',
        ))
        print(tr(
            '  Put the device back into DFU mode, then choose Boot OS.',
            '  请将设备重新进入 DFU 模式，再选择引导系统。',
        ))
    elif command == 'update-system':
        print(tr('\nIn-place system update complete:', '\n系统原位更新完成:'))
        print(tr(
            f'  Device: {_board_display(result.get("board"))} | ECID: {result.get("ecid")}',
            f'  设备: {_board_display(result.get("board"))} | ECID: {result.get("ecid")}',
        ))
        print(tr(
            f'  OS: iOS {result.get("ios")} ({result.get("build")}) | {result.get("system_name")} ({result.get("system_device")})',
            f'  系统: iOS {result.get("ios")} ({result.get("build")}) | {result.get("system_name")} ({result.get("system_device")})',
        ))
        if result.get('dyld_cache_patch'):
            print(tr(
                f'  Shared cache patch: {result["dyld_cache_patch"].get("status")} ({result["dyld_cache_patch"].get("edits")} edits)',
                f'  共享缓存补丁: {result["dyld_cache_patch"].get("status")} ({result["dyld_cache_patch"].get("edits")} 处)',
            ))
        print(tr(f'  Session log: {_rel_path(result.get("session", ""))}', f'  会话日志: {_rel_path(result.get("session", ""))}'))
    elif command == 'migrate-keybag':
        print(tr('\nKeybag isolation migration complete:', '\n钥匙包槽位隔离迁移完成:'))
        print(tr(
            f'  Device: {_board_display(result.get("board"))} | ECID: {result.get("ecid")}',
            f'  设备: {_board_display(result.get("board"))} | ECID: {result.get("ecid")}',
        ))
        print(tr(
            f'  Tag: {result.get("previous_tag")} -> {result.get("bag_key")} (migrated={result.get("migrated")})',
            f'  标签: {result.get("previous_tag")} -> {result.get("bag_key")} (migrated={result.get("migrated")})',
        ))
        print(tr(
            f'  keybagd cdhash: {", ".join(result.get("keybagd_cdhashes") or [])}',
            f'  keybagd cdhash: {", ".join(result.get("keybagd_cdhashes") or [])}',
        ))
        print(tr(f'  Session log: {_rel_path(result.get("session", ""))}', f'  会话日志: {_rel_path(result.get("session", ""))}'))
    elif command == 'boot':
        usb = result.get('usb', {})
        mon = result.get('monitor')
        print(tr('\nBoot request sent:', '\n引导请求已发送:'))
        print(tr(
            f'  Device: {_board_display(usb.get("board"))} | ECID: {usb.get("ecid")}',
            f'  设备: {_board_display(usb.get("board"))} | ECID: {usb.get("ecid")}',
        ))
        if isinstance(mon, dict):
            if mon.get('native_usb_seen'):
                print(tr('  Status: Native USB enumeration detected', '  状态: 已检测到原生 USB 枚举'))
            elif mon.get('panic_observed'):
                print(tr(
                    f'  Status: Kernel panic detected; see {_rel_path(result.get("session", ""))}/panic-usb.txt',
                    f'  状态: 检测到内核崩溃，详见 {_rel_path(result.get("session", ""))}/panic-usb.txt',
                ))
            elif mon.get('xnu_usb_seen'):
                print(tr('  Status: DebugUSB connection detected', '  状态: 已检测到 DebugUSB 连接'))
            else:
                print(tr(
                    '  Status: Monitor timed out; target USB enumeration not detected',
                    '  状态: 监控超时，未检测到目标 USB 枚举',
                ))
        print(tr(f'  Session log: {_rel_path(result.get("session", ""))}', f'  会话日志: {_rel_path(result.get("session", ""))}'))
    elif command == 'migrate-keybag':
        print(tr('\nKeybag isolation migration complete:', '\n钥匙包槽位隔离迁移完成:'))
        print(tr(
            f'  Device: {_board_display(result.get("board"))} | ECID: {result.get("ecid")}',
            f'  设备: {_board_display(result.get("board"))} | ECID: {result.get("ecid")}',
        ))
        print(tr(
            f'  Tag: {result.get("previous_tag")} -> {result.get("bag_key")} (migrated={result.get("migrated")})',
            f'  标签: {result.get("previous_tag")} -> {result.get("bag_key")} (migrated={result.get("migrated")})',
        ))
        print(tr(
            f'  keybagd cdhash: {", ".join(result.get("keybagd_cdhashes") or [])}',
            f'  keybagd cdhash: {", ".join(result.get("keybagd_cdhashes") or [])}',
        ))
        print(tr(f'  Session log: {_rel_path(result.get("session", ""))}', f'  会话日志: {_rel_path(result.get("session", ""))}'))
    elif command == 'volumes':
        dev = result.get('device', {})
        action = getattr(args, 'vol_action', 'list')
        if action == 'list':
            print(tr(
                f'Current APFS volumes ({_board_display(dev.get("board"))}, ECID: {dev.get("ecid")}):',
                f'当前 APFS 分区 ({_board_display(dev.get("board"))}, ECID: {dev.get("ecid")}):',
            ))
            total = result.get('container_bytes') or 0
            used = result.get('used_bytes') or 0
            if total:
                free = max(0, total - used)
                print(tr(
                    f'  Container capacity: {apfs_mod.human_bytes(used)} used / {apfs_mod.human_bytes(total)} total'
                    f' ({apfs_mod.human_bytes(free)} free)',
                    f'  容器容量: 已用 {apfs_mod.human_bytes(used)} / 共 {apfs_mod.human_bytes(total)}'
                    f' (剩余 {apfs_mod.human_bytes(free)})',
                ))
            for vol in result.get('volumes', []):
                role_s = _role_label(vol.get('role', 0))
                enc_s = tr('Encrypted', '已加密') if vol.get('encrypted') == 'encrypted' else tr('Unencrypted', '未加密')
                size_s = apfs_mod.human_bytes(vol.get('used_bytes', 0))
                if is_zh():
                    print(f'  /dev/disk0s1s{vol["slice"]}  {vol.get("name", ""):<18s} {role_s:<8s} {enc_s}  {size_s}')
                else:
                    print(f'  /dev/disk0s1s{vol["slice"]}  {vol.get("name", ""):<18s} {role_s:<10s} {enc_s:<11s}  {size_s}')
        elif action == 'unmount':
            unmounted = result.get('unmounted', [])
            if unmounted:
                print(tr('Unmounted volumes:', '已卸载分区:'), ', '.join(unmounted))
            else:
                print(tr('No APFS volumes are currently mounted', '当前没有已挂载的 APFS 分区'))
        elif action == 'delete':
            deleted = result.get('deleted')
            if isinstance(deleted, list):
                desc = ', '.join(f"{v.get('name', '')} ({v.get('device', '')})" for v in deleted)
                print(tr(f'Deleted volumes: {desc}', f'已删除分区: {desc}'))
            elif isinstance(deleted, dict):
                print(tr(
                    f'Deleted volume: {deleted.get("name", "")} ({deleted.get("device", "")})',
                    f'已删除分区: {deleted.get("name", "")} ({deleted.get("device", "")})',
                ))
            else:
                print(tr(
                    f'Deleted volume /dev/disk0s1s{getattr(args, "slice", "?")}',
                    f'已删除分区 /dev/disk0s1s{getattr(args, "slice", "?")}',
                ))
            after = result.get('after') or {}
            after_vols = after.get('volumes', []) if isinstance(after, dict) else after
            for vol in after_vols:
                print(tr(
                    f'  Remaining: /dev/disk0s1s{vol["slice"]}  {vol.get("name", "")}',
                    f'  剩余: /dev/disk0s1s{vol["slice"]}  {vol.get("name", "")}',
                ))
    elif command == 'ipsw':
        action = getattr(args, 'ipsw_action', 'status')
        if action == 'status':
            print(tr(
                f'IPSW status ({_board_display(result.get("board"))} | iOS {result.get("ios")}):',
                f'IPSW 状态 ({_board_display(result.get("board"))} | iOS {result.get("ios")}):',
            ))
            for item in result.get('items', []):
                st = (
                    tr(f'Cached ({_rel_path(item["path"])})', f'已缓存 ({_rel_path(item["path"])})')
                    if item['present']
                    else tr('Missing', '未获取')
                )
                print(f'  - {item["label"]}: {st}')
        elif action == 'download':
            print(tr('\nIPSW acquisition complete:', '\nIPSW 获取完成:'))
            for item in result.get('results', []):
                act = (
                    tr('Reused local cache', '已复用本地缓存')
                    if item['action'] == 'reused'
                    else tr('Downloaded', '下载完成')
                )
                print(f'  - {item["role"]}: {act} ({_rel_path(item["path"])})')
        else:
            print(tr(f'Imported: {_rel_path(result.get("path", ""))}', f'导入完成: {_rel_path(result.get("path", ""))}'))
    elif command == 'status':
        print(tr(f'Target version: iOS {result.get("ios")}', f'目标版本: iOS {result.get("ios")}'))
        usb = result.get('usb', [])
        print(tr(f'Connected devices ({len(usb)}):', f'已连接设备 ({len(usb)}):'))
        for d in usb:
            label = (
                _board_display(d.get('board'))
                if d.get('board')
                else (d.get('product') or tr('Unknown device', '未识别设备'))
            )
            print(f'  - {d.get("port")} | {d.get("mode") or d.get("pid")} | {label} | ECID: {d.get("ecid") or "-"}')
    elif command == 'verify-boot':
        checks = result.get('checks', {})
        ok = [k for k, v in checks.items() if v]
        bad = [k for k, v in checks.items() if not v]
        print(tr(
            f'System verification ({_board_display(result.get("board"))} | {result.get("usb_mode")}):',
            f'系统验证 ({_board_display(result.get("board"))} | {result.get("usb_mode")}):',
        ))
        print(tr(f'  Passed ({len(ok)}): {", ".join(ok) or "-"}', f'  通过 ({len(ok)}): {", ".join(ok) or "-"}'))
        if bad:
            print(tr(f'  Failed ({len(bad)}): {", ".join(bad)}', f'  未通过 ({len(bad)}): {", ".join(bad)}'))


def main(argv: list[str] | None = None, *, prog: str = './project.sh flash') -> int:
    global _JSON_OUTPUT
    cli = build_parser(prog=prog)
    args = cli.parse_args(argv)
    if args.command == '_menu-info':
        print('\n'.join(_menu_info_lines(
            args.ios, args.board,
            query_sshrd=not args.no_sshrd_query,
            env_only=args.env_only,
        )))
        return 0
    if args.command == '_validate-ios':
        rel, err = validate_ios_version(args.version, require_ipsw=not args.allow_missing_ipsw)
        if err:
            print(f'ERR|{err}')
            return 1
        print(f"OK|{rel['version']}|{rel.get('build') or ''}")
        return 0
    if args.command == '_ipsw-status':
        roles = (args.role,) if args.role else None
        for item in ipsw_mod.required_ipsws(args.board, args.ios, roles=roles):
            path_s = str(item['path']) if item['path'] else ''
            print('|'.join((
                'IPSW', item['role'], str(int(item['present'])),
                item['label'].replace('|', ' '), path_s.replace('|', ' '),
            )))
        return 0
    if args.command == '_installed-systems':
        opts = state_mod.device_boot_options(args.ecid, args.board)
        for item in opts['installs']:
            ws_abs = str(state_mod._abs_path(item['workspace'])) if item.get('workspace') else ''
            print('|'.join((
                'INST',
                item.get('ios') or '',
                item.get('build') or '',
                item.get('mode') or '',
                opts['ecid'],
                ws_abs.replace('|', ' '),
                (item.get('record') or '').replace('|', ' '),
                _system_label(item.get('mode'), item.get('system_name')).replace('|', ' '),
                item.get('system_device') or '',
                item.get('data_device') or '',
                str(int(bool(item.get('ready')))),
                (item.get('native_manifest') or '').replace('|', ' '),
                (item.get('debug_manifest') or '').replace('|', ' '),
                (item.get('missing_reason') or '').replace('|', ' '),
            )))
        for img in opts['prepared_for_board']:
            print('|'.join((
                'PREP',
                img.get('ios') or '',
                img.get('build') or '',
                (img.get('workspace') or '').replace('|', ' '),
            )))
        return 0
    if args.command == '_prepared-status':
        rel = releases.ios_profile(args.ios)
        ws = _board_ws_for(args.board, rel['version'])
        manifest_path = ws / 'prepared-manifest.json'
        ready = 0
        build = rel.get('build') or ''
        if manifest_path.is_file():
            try:
                rec = _load(manifest_path)
                if _prepared_status(args.board, rel['version']):
                    ready = 1
                    build = str(rec.get('build') or build)
            except (OSError, ValueError):
                pass
        try:
            ws_rel = str(ws.relative_to(ROOT))
        except ValueError:
            ws_rel = str(ws)
        print(f'PREPARED|{ready}|{ws_rel}|{build}')
        return 0
    if args.command == '_volume-plan':
        try:
            print('\n'.join(_volume_plan_lines(args)))
            return 0
        except subprocess.CalledProcessError as error:
            print(tr(
                f'ERR|SSHRD command failed (exit={error.returncode}); ensure the device is still in SSHRD',
                f'ERR|SSHRD 命令执行失败 (exit={error.returncode})，请确认设备仍在 SSHRD 环境中',
            ))
            return 1
        except (ValueError, RuntimeError, OSError) as error:
            print(f'ERR|{error}')
            return 1
    if args.command == 'volumes' and args.vol_action == 'delete' and args.slice is None and not args.slices:
        cli.error(tr(
            'Deleting volumes requires --slice N or --slices N,M (N >= 3)',
            '删除分区需要指定 --slice N 或 --slices N,M (N >= 3)',
        ))
    _JSON_OUTPUT = bool(getattr(args, 'json', False))
    context.activate(args.ios)
    handlers = {
        'status': status,
        'prepare': prepare,
        'prepare-sshrd': prepare_sshrd_cmd,
        'sshrd': sshrd_cmd,
        'volumes': volumes_cmd,
        'install': flash,
        'flash': flash,
        'update-system': update_system,
        'migrate-keybag': migrate_keybag,
        'boot': boot_cmd,
        'verify-boot': verify_boot,
        'ipsw': ipsw_cmd,
    }
    try:
        result = handlers[args.command](args)
        if _JSON_OUTPUT:
            print(json.dumps(result, indent=2, default=str))
        else:
            _print_summary(args.command, args, result)
        return 0
    except subprocess.CalledProcessError as error:
        print(tr(
            f'Error: Command failed (exit={error.returncode})',
            f'Error: 命令执行失败 (exit={error.returncode})',
        ), file=sys.stderr)
        for stream_name, data in (('stderr', error.stderr), ('stdout', error.stdout)):
            if not data:
                continue
            if isinstance(data, bytes) and _is_binary_bytes(data):
                continue
            text = data.decode(errors='replace') if isinstance(data, bytes) else str(data)
            lines = [ln for ln in text.splitlines() if ln.strip()]
            if lines:
                print(f'--- {stream_name} ---\n' + '\n'.join(lines[-25:]), file=sys.stderr)
        return 2
    except (ValueError, RuntimeError, OSError) as error:
        print(f'Error: {error}', file=sys.stderr)
        return 2
    except KeyboardInterrupt:
        return 130


if __name__ == '__main__':
    raise SystemExit(main())
