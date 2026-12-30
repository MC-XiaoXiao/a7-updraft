"""Local registry of prepared A7 firmware images and per-ECID flashed systems."""
from __future__ import annotations

from datetime import datetime, timezone
import json
import os
from pathlib import Path

from project import ROOT
from project.build import context, releases
from project.device.usb import BOARDS, ecid
from project.i18n import system_label as _system_label, tr

PLATFORM_BUILD = ROOT / 'build/apple/s5l8960x'
STATE_PATH = PLATFORM_BUILD / 'flash-state.json'

_SKIP_SCAN_DIRS = {
    'boot', 'debug-kc', 'device-resources', 'drivers', 'drivers-debug',
    'flash-helpers', 'gpu', 'headers', 'layers', 'loader', 'logs', 'obj',
    'output', 'sdk', 'sessions', 'ssh-keys', 'sshrd', 'userland',
}
_REQUIRED_PREPARED_ASSETS = ('pongo', 'loader', 'native', 'overlay', 'trustcache', 'DeviceTree.raw', 'ipsw')
_REQUIRED_BOOT_ASSETS = ('pongo', 'loader', 'trustcache', 'kernelcache', 'dt_fragment')


def _now_iso() -> str:
    return datetime.now(timezone.utc).strftime('%Y-%m-%dT%H:%M:%SZ')


def _mtime_iso(path: Path) -> str:
    try:
        ts = path.stat().st_mtime
    except OSError:
        return _now_iso()
    return datetime.fromtimestamp(ts, timezone.utc).strftime('%Y-%m-%dT%H:%M:%SZ')


def _rel_path(path: Path | str) -> str:
    p = Path(path)
    try:
        return str(p.resolve().relative_to(ROOT))
    except ValueError:
        return str(p.resolve())


def _abs_path(path: Path | str) -> Path:
    p = Path(path)
    return p if p.is_absolute() else (ROOT / p)


def _norm_dev(dev: str | None) -> str:
    return (dev or '').strip().removeprefix('/dev/')


def slot_dir_name(mode: str, system_name: str | None = None) -> str:
    sys_name = system_name or ('SystemB' if mode == 'dual' else 'SystemC')
    if (mode == 'dual' and sys_name == 'SystemB') or (mode == 'triple' and sys_name == 'SystemC'):
        return mode
    return sys_name


def _empty_state() -> dict:
    return {'version': 1, 'images': {}, 'devices': {}}


def _save_state(state: dict, path: Path = STATE_PATH) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    tmp = path.with_name(path.name + '.tmp')
    tmp.write_text(json.dumps(state, indent=2, ensure_ascii=False) + '\n')
    os.replace(tmp, path)


def _read_json(path: Path) -> dict | None:
    try:
        data = json.loads(path.read_text())
    except (OSError, ValueError):
        return None
    return data if isinstance(data, dict) else None


def _sort_installs(installs: list[dict]) -> list[dict]:
    return sorted(
        installs,
        key=lambda item: (
            0 if item.get('mode') == 'dual' else 1,
            item.get('system_name') or '',
            item.get('updated_at') or '',
            item.get('system_device') or '',
        ),
    )


def _discover_manifests(rec_path: Path, mode: str, system_name: str | None) -> dict[str, str]:
    slot = slot_dir_name(mode, system_name)
    candidates = [rec_path.parent / 'boot' / slot]
    if slot != mode:
        candidates.append(rec_path.parent / 'boot' / mode)
    for boot_dir in candidates:
        native = boot_dir / 'boot-manifest-native.json'
        if not native.is_file():
            continue
        out = {'native': _rel_path(native)}
        debug = boot_dir / 'boot-manifest-debug.json'
        if debug.is_file():
            out['debug'] = _rel_path(debug)
        return out
    return {}


def _build_prepared_entry(ws: Path, prepared: dict, *, updated_at: str | None = None) -> dict:
    manifest_path = ws / 'prepared-manifest.json'
    ios_ver = str(prepared.get('ios') or '')
    major = int(prepared.get('major') or (ios_ver.split('.')[0] if ios_ver and ios_ver[0].isdigit() else 0))
    assets = prepared.get('assets') or {}
    return {
        'board': str(prepared.get('board') or '').lower(),
        'ios': ios_ver,
        'major': major,
        'build': str(prepared.get('build') or ''),
        'workspace': _rel_path(ws),
        'manifest': _rel_path(manifest_path),
        'has_debug_kc': 'debug' in assets,
        'updated_at': updated_at or _mtime_iso(manifest_path),
    }


def system_board(record: dict) -> str:
    # Before system and kernel sources were separated, both used the mother IPSW.
    return (record.get('system_board') or record.get('kernel_board') or record.get('mother_board')
            or releases.ios_profile(record['ios'])['mother_board'])


def _build_install_entry(ws: Path, rec: dict, manifests: dict[str, str | Path], *,
                         record_path: Path | None = None, updated_at: str | None = None) -> dict:
    mode = str(rec.get('mode') or 'dual')
    sys_name = rec.get('system_name') or ('SystemB' if mode == 'dual' else 'SystemC')
    data_name = rec.get('data_name') or ('DataB' if mode == 'dual' else 'DataC')
    ios_ver = str(rec.get('ios') or '')
    major = int(rec.get('major') or (ios_ver.split('.')[0] if ios_ver and ios_ver[0].isdigit() else 0))
    norm_manifests = {k: _rel_path(v) for k, v in manifests.items() if v}
    return {
        'ios': ios_ver,
        'major': major,
        'build': str(rec.get('build') or ''),
        'system_board': system_board(rec),
        'mode': mode,
        'system_name': sys_name,
        'data_name': data_name,
        'label': _system_label(mode, sys_name),
        'system_device': _norm_dev(rec.get('system_device')),
        'data_device': _norm_dev(rec.get('data_device')),
        'bag_key': str(rec.get('bag_key') or ''),
        'workspace': _rel_path(ws),
        'record': _rel_path(record_path) if record_path else '',
        'manifests': norm_manifests,
        'session': _rel_path(rec['session']) if rec.get('session') else '',
        'updated_at': updated_at or (_mtime_iso(record_path) if record_path else _now_iso()),
    }


def _ensure_device(state: dict, chip: str, board: str, *, updated_at: str | None = None) -> dict:
    board = board.lower()
    meta = BOARDS.get(board, {})
    dev = state['devices'].setdefault(chip, {
        'ecid': chip,
        'board': board,
        'model': meta.get('model') or board,
        'product': meta.get('product') or '',
        'updated_at': updated_at or _now_iso(),
        'installs': [],
    })
    dev['ecid'] = chip
    if board:
        dev['board'] = board
        if meta:
            dev['model'] = meta.get('model') or dev.get('model') or board
            dev['product'] = meta.get('product') or dev.get('product') or ''
    if updated_at and updated_at > (dev.get('updated_at') or ''):
        dev['updated_at'] = updated_at
    return dev


def _unlink_stale_record_files(chip: str, entry: dict) -> None:
    """Remove stale latest-install-*.json files pointing to the same ECID and system_device."""
    sys_dev = _norm_dev(entry.get('system_device'))
    mode = entry.get('mode') or ''
    candidates: list[Path] = []
    rec = entry.get('record')
    if rec:
        candidates.append(_abs_path(rec))
    ws = entry.get('workspace')
    if ws and mode:
        ws_path = _abs_path(ws)
        candidates.append(ws_path / 'devices' / chip / f'latest-install-{mode}.json')
        candidates.append(ws_path / f'latest-install-{mode}.json')
    seen: set[Path] = set()
    for candidate in candidates:
        resolved = candidate.resolve()
        if resolved in seen or not resolved.is_file():
            continue
        seen.add(resolved)
        data = _read_json(resolved)
        if not data:
            continue
        try:
            rec_chip = ecid(str(data.get('ecid', '')))
        except ValueError:
            continue
        if rec_chip == chip and _norm_dev(data.get('system_device')) == sys_dev:
            resolved.unlink(missing_ok=True)


def _walk_workspaces(scan_root: Path) -> list[Path]:
    if not scan_root.is_dir():
        return []
    found: list[Path] = []
    for root, dirs, files in os.walk(scan_root):
        dirs[:] = sorted(d for d in dirs if d not in _SKIP_SCAN_DIRS)
        cur = Path(root)
        has_prepared = 'prepared-manifest.json' in files
        has_install = any(f.startswith('latest-install-') and f.endswith('.json') for f in files)
        has_devices = 'devices' in dirs
        if has_prepared or has_install or has_devices:
            found.append(cur)
            if 'devices' in dirs:
                dirs.remove('devices')
    return found


def sync_from_workspaces(*, path: Path = STATE_PATH, scan_root: Path = PLATFORM_BUILD) -> dict:
    """Scan local flash workspaces and merge discovered prepared images and ECID installs."""
    state = _read_json(path) if path.is_file() else None
    if not state or state.get('version') != 1:
        state = _empty_state()
    state.setdefault('images', {})
    state.setdefault('devices', {})

    scan_resolved = scan_root.resolve()
    for ws_rel, img in list(state['images'].items()):
        manifest_raw = img.get('manifest')
        if not manifest_raw:
            state['images'].pop(ws_rel, None)
            continue
        manifest_path = _abs_path(manifest_raw).resolve()
        try:
            manifest_path.relative_to(scan_resolved)
            in_scan_root = True
        except ValueError:
            in_scan_root = False
        if in_scan_root and not manifest_path.is_file():
            state['images'].pop(ws_rel, None)

    discovered_installs: dict[tuple[str, str, str], tuple[int, str, str, dict]] = {}
    for ws in _walk_workspaces(scan_root):
        prep_file = ws / 'prepared-manifest.json'
        if prep_file.is_file():
            prep = _read_json(prep_file)
            if prep and prep.get('board') and prep.get('ios'):
                ws_rel = _rel_path(ws)
                state['images'][ws_rel] = _build_prepared_entry(ws, prep)

        record_files: list[tuple[int, Path]] = []
        dev_root = ws / 'devices'
        if dev_root.is_dir():
            for dev_dir in sorted(dev_root.iterdir()):
                if not dev_dir.is_dir():
                    continue
                for rec_file in sorted(dev_dir.glob('latest-install-*.json')):
                    record_files.append((2, rec_file))
        for rec_file in sorted(ws.glob('latest-install-*.json')):
            record_files.append((1, rec_file))

        for priority, rec_file in record_files:
            rec = _read_json(rec_file)
            if not rec or not rec.get('board') or not rec.get('ecid') or not rec.get('system_device'):
                continue
            try:
                chip = ecid(str(rec['ecid']))
            except ValueError:
                continue
            board = str(rec['board']).lower()
            if board not in BOARDS:
                continue
            mode = str(rec.get('mode') or ('triple' if 'triple' in rec_file.name else 'dual'))
            manifests = _discover_manifests(rec_file, mode, rec.get('system_name'))
            entry = _build_install_entry(ws, rec, manifests, record_path=rec_file)
            key = (chip, entry['system_device'], entry['data_device'])
            prev = discovered_installs.get(key)
            if prev is None or (priority, entry['updated_at']) > (prev[0], prev[3]['updated_at']):
                discovered_installs[key] = (priority, chip, board, entry)

    for _, chip, board, entry in discovered_installs.values():
        dev = _ensure_device(state, chip, board, updated_at=entry['updated_at'])
        kept = [
            old for old in dev['installs']
            if not (old.get('system_device') == entry['system_device'] and old.get('data_device') == entry['data_device'])
        ]
        kept.append(entry)
        dev['installs'] = _sort_installs(kept)

    _save_state(state, path)
    return state


def load_state(*, path: Path = STATE_PATH, auto_seed: bool = True, scan_root: Path = PLATFORM_BUILD) -> dict:
    if path.is_file():
        data = _read_json(path)
        if data and data.get('version') == 1:
            data.setdefault('images', {})
            data.setdefault('devices', {})
            return data
    if auto_seed:
        return sync_from_workspaces(path=path, scan_root=scan_root)
    return _empty_state()


def record_prepared(ws: Path, prepared: dict, *, path: Path = STATE_PATH) -> dict:
    state = load_state(path=path)
    ws_rel = _rel_path(ws)
    entry = _build_prepared_entry(ws, prepared, updated_at=_now_iso())
    state['images'][ws_rel] = entry
    _save_state(state, path)
    return entry


def record_install(ws: Path, install: dict, manifests: dict[str, Path], *,
                   record_path: Path | None = None,
                   live_volumes: list[dict] | None = None,
                   deleted_devices: list[str] | None = None,
                   refresh: bool = False,
                   path: Path = STATE_PATH) -> dict:
    state = load_state(path=path)
    chip = ecid(str(install['ecid']))
    board = str(install['board']).lower()
    now = _now_iso()
    entry = _build_install_entry(ws, install, manifests, record_path=record_path, updated_at=now)
    dev = _ensure_device(state, chip, board, updated_at=now)
    dev['updated_at'] = now

    deleted_set = {_norm_dev(d) for d in (deleted_devices or ()) if d}
    live_devs = {_norm_dev(v.get('device')) for v in live_volumes} if live_volumes is not None else None
    sys_dev = entry['system_device']
    data_dev = entry['data_device']

    kept: list[dict] = []
    dropped: list[dict] = []
    for old in dev['installs']:
        old_sys = _norm_dev(old.get('system_device'))
        old_data = _norm_dev(old.get('data_device'))
        if refresh:
            if old_sys == sys_dev and old_data == data_dev:
                continue
            kept.append(old)
            continue
        is_deleted = old_sys in deleted_set or old_data in deleted_set
        is_same_slice = old_sys == sys_dev or old_data == data_dev
        is_same_slot = bool(entry.get('system_name')) and old.get('system_name') == entry.get('system_name')
        is_dual_conflict = entry['mode'] == 'dual' and old.get('mode') == 'dual'
        is_missing_live = live_devs is not None and (old_sys not in live_devs or old_data not in live_devs)
        if is_deleted or is_same_slice or is_same_slot or is_dual_conflict or is_missing_live:
            if not (old.get('workspace') == entry['workspace'] and old.get('mode') == entry['mode'] and is_same_slice):
                dropped.append(old)
            continue
        kept.append(old)

    for old in dropped:
        _unlink_stale_record_files(chip, old)

    kept.append(entry)
    dev['installs'] = _sort_installs(kept)
    _save_state(state, path)
    return entry


def reconcile_volumes(chip: str, live_volumes: list[dict], *,
                      deleted_devices: list[str] | None = None,
                      path: Path = STATE_PATH) -> list[dict]:
    state = load_state(path=path)
    norm_chip = ecid(chip)
    dev = state['devices'].get(norm_chip)
    if not dev:
        return []
    live_devs = {_norm_dev(v.get('device')) for v in live_volumes}
    deleted_set = {_norm_dev(d) for d in (deleted_devices or ()) if d}
    kept: list[dict] = []
    removed: list[dict] = []
    for item in dev.get('installs', []):
        sys_dev = _norm_dev(item.get('system_device'))
        data_dev = _norm_dev(item.get('data_device'))
        if sys_dev in deleted_set or data_dev in deleted_set or sys_dev not in live_devs or data_dev not in live_devs:
            removed.append(item)
        else:
            kept.append(item)
    if not removed:
        return []
    for item in removed:
        _unlink_stale_record_files(norm_chip, item)
    if kept:
        dev['installs'] = kept
        dev['updated_at'] = _now_iso()
    else:
        state['devices'].pop(norm_chip, None)
    _save_state(state, path)
    return removed


def prepared_matches(prepared, board, release):
    if prepared['board'] != board or prepared['ios'] != release['version']:
        return False
    roles = context.board_profile(board, release['version'])['roles']
    kernel = prepared.get('kernel_board') or prepared.get('mother_board')
    sources = release['firmware_sources']
    return (system_board(prepared) == sources[roles['system']]['board']
            and kernel == sources[roles['kernel']]['board']
            and prepared.get('gpu_reference_board', kernel) == sources[roles['gpu_reference']]['board'])


def image_status(img: dict) -> tuple[bool, str]:
    manifest_raw = img.get('manifest')
    if not manifest_raw:
        return False, tr('Missing prepared-manifest.json', '缺少 prepared-manifest.json')
    manifest_path = _abs_path(manifest_raw)
    if not manifest_path.is_file():
        return False, tr('Missing prepared-manifest.json', '缺少 prepared-manifest.json')
    rec = _read_json(manifest_path)
    if not rec:
        return False, tr('Failed to parse prepared-manifest.json', 'prepared-manifest.json 无法解析')
    release = releases.ios_profile(img.get('ios') or rec['ios'])
    if not prepared_matches(rec, img.get('board') or rec['board'], release):
        return False, tr('Prepared firmware sources changed', '已制作固件的来源已变更')
    assets = rec.get('assets') or {}
    missing = []
    for key in _REQUIRED_PREPARED_ASSETS:
        entry = assets.get(key)
        if not entry or not entry.get('path'):
            missing.append(key)
            continue
        asset_path = _abs_path(entry['path'])
        if not asset_path.is_file():
            missing.append(key)
    if missing:
        return False, tr('Missing ', '缺少 ') + ', '.join(missing)
    return True, ''


def _boot_manifest_ready(manifest_raw: str | None) -> tuple[bool, str, str]:
    if not manifest_raw:
        return False, '', tr('Missing boot manifest', '缺少引导清单')
    manifest_path = _abs_path(manifest_raw)
    if not manifest_path.is_file():
        return False, '', tr(f'Missing {manifest_path.name}', f'缺少 {manifest_path.name}')
    rec = _read_json(manifest_path)
    if not rec:
        return False, '', tr(f'Failed to parse {manifest_path.name}', f'{manifest_path.name} 无法解析')
    assets = rec.get('assets') or {}
    missing = []
    for key in _REQUIRED_BOOT_ASSETS:
        entry = assets.get(key)
        if not entry or not entry.get('path'):
            missing.append(key)
            continue
        raw_p = Path(entry['path'])
        asset_path = raw_p if raw_p.is_absolute() else (manifest_path.parent / raw_p).resolve()
        if not asset_path.is_file():
            missing.append(key)
    if missing:
        return False, '', tr('Missing ', '缺少 ') + ', '.join(missing)
    return True, str(manifest_path.resolve()), ''


def install_boot_status(inst: dict) -> dict:
    manifests = inst.get('manifests') or {}
    native_ok, native_abs, native_err = _boot_manifest_ready(manifests.get('native'))
    debug_ok, debug_abs, _ = _boot_manifest_ready(manifests.get('debug')) if manifests.get('debug') else (False, '', '')
    return {
        **inst,
        'label': _system_label(inst.get('mode'), inst.get('system_name')),
        'ready': native_ok,
        'debug_ready': debug_ok,
        'native_manifest': native_abs if native_ok else '',
        'debug_manifest': debug_abs if debug_ok else '',
        'missing_reason': '' if native_ok else native_err,
    }


def list_images(*, board: str | None = None, state: dict | None = None, path: Path = STATE_PATH) -> list[dict]:
    data = state if state is not None else load_state(path=path)
    want_board = board.lower() if board else None
    out = []
    for ws_rel, img in sorted(
        data.get('images', {}).items(),
        key=lambda kv: (kv[1].get('board', ''), kv[1].get('ios', ''), kv[0]),
    ):
        if want_board and (img.get('board') or '').lower() != want_board:
            continue
        ready, reason = image_status(img)
        out.append({**img, 'workspace': ws_rel, 'ready': ready, 'missing_reason': reason})
    return out


def device_boot_options(chip: str, board: str | None = None, *,
                        state: dict | None = None, path: Path = STATE_PATH) -> dict:
    data = state if state is not None else load_state(path=path)
    norm_chip = ecid(chip)
    want_board = board.lower() if board else None
    dev = data.get('devices', {}).get(norm_chip)
    installs = []
    if dev is not None:
        dev_board = (dev.get('board') or '').lower()
        if not want_board or not dev_board or dev_board == want_board:
            for item in dev.get('installs', []):
                installs.append(install_boot_status(item))
    prepared = [img for img in list_images(board=want_board, state=data) if img['ready']] if want_board else []
    return {
        'ecid': norm_chip,
        'board': want_board or (dev.get('board') if dev else ''),
        'installs': installs,
        'prepared_for_board': prepared,
    }


def device_summary_tag(chip: str | None, board: str | None = None, *,
                       state: dict | None = None, path: Path = STATE_PATH) -> str:
    if not chip:
        return ''
    opts = device_boot_options(chip, board, state=state, path=path)
    parts = []
    for item in opts['installs']:
        tag = f"{item.get('ios') or '?'}/{_system_label(item.get('mode'), item.get('system_name'))}"
        if not item['ready']:
            tag += tr(' (missing image)', '(缺镜像)')
        parts.append(tag)
    return ', '.join(parts)


def installs_for_workspace(ws: Path, board: str, ios_ver: str, *,
                           state: dict | None = None, path: Path = STATE_PATH) -> list[dict]:
    data = state if state is not None else load_state(path=path)
    ws_rel = _rel_path(ws)
    want_board = board.lower()
    matched = []
    for chip, dev in sorted(data.get('devices', {}).items()):
        if (dev.get('board') or '').lower() != want_board:
            continue
        for item in dev.get('installs', []):
            if item.get('workspace') == ws_rel and str(item.get('ios') or '') == str(ios_ver):
                matched.append({**item, 'board': want_board, 'ecid': chip})
    return matched


def find_device_install(chip: str, *, mode: str | None = None, system_device: str | None = None,
                        workspace: Path | None = None, state: dict | None = None,
                        path: Path = STATE_PATH) -> dict | None:
    data = state if state is not None else load_state(path=path)
    norm_chip = ecid(chip)
    dev = data.get('devices', {}).get(norm_chip)
    if not dev:
        return None
    want_sys = _norm_dev(system_device) if system_device else None
    want_ws = _rel_path(workspace) if workspace else None
    for item in dev.get('installs', []):
        if want_ws and item.get('workspace') != want_ws:
            continue
        if want_sys and _norm_dev(item.get('system_device')) != want_sys:
            continue
        if mode and item.get('mode') != mode:
            continue
        return {**item, 'board': dev.get('board'), 'ecid': norm_chip}
    return None
