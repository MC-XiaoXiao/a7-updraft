"""Validate, package, resolve, and collect precompiled A7 Metal shader caches."""
from __future__ import annotations

import argparse
import gzip
import hashlib
import io
import json
from pathlib import Path
import plistlib
import struct
import subprocess
import sys
import tarfile
import tempfile
from zipfile import ZipFile

from project import ROOT
from project.build import releases, rootfs
from project.i18n import tr

LPPM_MAGIC = 0x14D50504C
EMPTY_LPPM = struct.pack('<6Q', LPPM_MAGIC, 1, 48, 40, 48, 0)
CACHE_FILES = ('pipelines.A7', 'functions')


def parse_lppm(data: bytes, label: str = '<memory>') -> tuple[int, int, dict[bytes, bytes]]:
    """Validate an LPPM Metal pipeline/function cache blob and return (major, minor, key->sha256)."""
    if len(data) < 40:
        raise ValueError(f'{label}: truncated LPPM header ({len(data)} bytes)')
    magic, major, minor, length, table, blobs = struct.unpack_from('<QIIQQQ', data, 0)
    if magic != LPPM_MAGIC or major != 1 or length != len(data):
        raise ValueError(f'{label}: invalid LPPM header (magic={magic:#x}, major={major}, length={length}, actual={len(data)})')
    if not 40 <= table <= len(data) - 8:
        raise ValueError(f'{label}: invalid LPPM table offset {table}')
    count, = struct.unpack_from('<Q', data, table)
    table_end = table + 8 + 48 * count
    if not table_end <= blobs <= len(data):
        raise ValueError(f'{label}: overlapping LPPM table and blobs')
    entries: dict[bytes, bytes] = {}
    for index in range(count):
        key, offset, size = struct.unpack_from('<32sQQ', data, table + 8 + index * 48)
        if key in entries or offset + size > len(data) - blobs:
            raise ValueError(f'{label}: invalid LPPM record {index}')
        entries[key] = hashlib.sha256(data[blobs + offset:blobs + offset + size]).digest()
    return major, minor, entries


def valid_lppm_bytes(data: bytes) -> bool:
    try:
        parse_lppm(data)
        return True
    except ValueError:
        return False


def repo_cache_dir(release: dict) -> Path:
    return ROOT / release['platform_dir'] / 'resources/shader-cache'


def repo_cache_path(release: dict) -> Path | None:
    build = release.get('build')
    if not build:
        return None
    return repo_cache_dir(release) / f'{build}.tar.gz'


def read_cache_entries(source: Path) -> tuple[list[Path], dict[Path, bytes]]:
    """Load and validate A7 .pipelinelib cache files from a directory or tar archive."""
    if source.is_dir():
        libs = sorted({
            p.parent.relative_to(source)
            for p in source.rglob('pipelines.A7')
            if p.is_file() and p.parent.name.endswith('.pipelinelib')
        })
        if not libs:
            return [], {}
        files: dict[Path, bytes] = {}
        for lib in libs:
            for name in CACHE_FILES:
                target = source / lib / name
                if target.is_file():
                    data = target.read_bytes()
                    if not valid_lppm_bytes(data):
                        raise ValueError(tr(
                            f'Invalid Metal shader pipeline cache header: {target}',
                            f'无效的 Metal 着色器管线缓存头: {target}',
                        ))
                    files[lib / name] = data
        return libs, files

    if source.is_file() and tarfile.is_tarfile(source):
        with tarfile.open(source) as tar:
            members = {
                Path(m.name.lstrip('/')): m
                for m in tar.getmembers()
                if m.isfile()
            }
            libs = sorted({
                p.parent
                for p in members
                if p.name == 'pipelines.A7' and p.parent.name.endswith('.pipelinelib')
            })
            if not libs:
                return [], {}
            files = {}
            for lib in libs:
                for name in CACHE_FILES:
                    rel = lib / name
                    if rel in members:
                        data = tar.extractfile(members[rel]).read()
                        if not valid_lppm_bytes(data):
                            raise ValueError(tr(
                                f'Invalid Metal shader pipeline cache header: {source}:{rel.as_posix()}',
                                f'无效的 Metal 着色器管线缓存头: {source}:{rel.as_posix()}',
                            ))
                        files[rel] = data
            return libs, files

    return [], {}


def pack_archive(files: dict[Path, bytes], output: Path) -> dict:
    """Validate LPPM cache entries and write a deterministic gzip-compressed tar archive."""
    libs = sorted({
        rel.parent
        for rel in files
        if rel.name == 'pipelines.A7' and rel.parent.name.endswith('.pipelinelib')
    })
    if not libs:
        raise ValueError('No pipelines.A7 entries to pack')
    validated: dict[str, bytes] = {}
    summary_files = []
    for lib in libs:
        for name in CACHE_FILES:
            rel = lib / name
            if rel not in files:
                continue
            data = files[rel]
            major, minor, entries = parse_lppm(data, rel.as_posix())
            if name == 'pipelines.A7' and not entries:
                raise ValueError(f'{rel.as_posix()}: pipelines.A7 has no entries')
            key = rel.as_posix().lstrip('/')
            validated[key] = data
            summary_files.append({
                'path': '/' + key,
                'bytes': len(data),
                'entries': len(entries),
                'version': f'{major}/{minor}',
                'sha256': hashlib.sha256(data).hexdigest(),
            })

    output.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.NamedTemporaryFile(dir=output.parent, suffix='.tmp', delete=False) as tmp:
        tmp_path = Path(tmp.name)
    try:
        with tmp_path.open('wb') as raw, gzip.GzipFile(filename='', mode='wb', fileobj=raw, mtime=0) as gz:
            with tarfile.open(fileobj=gz, mode='w', format=tarfile.USTAR_FORMAT) as tar:
                for name, data in sorted(validated.items()):
                    info = tarfile.TarInfo(name)
                    info.size = len(data)
                    info.mode = 0o644
                    info.uid = info.gid = info.mtime = 0
                    info.uname, info.gname = 'root', 'wheel'
                    tar.addfile(info, io.BytesIO(data))
        tmp_path.chmod(0o644)
        tmp_path.replace(output)
    finally:
        tmp_path.unlink(missing_ok=True)

    return {
        'archive': str(output),
        'archive_bytes': output.stat().st_size,
        'archive_sha256': hashlib.sha256(output.read_bytes()).hexdigest(),
        'libraries': [lib.as_posix() for lib in libs],
        'files': summary_files,
    }


def stock_pipelinelibs(ipsw: Path, board: str) -> dict[Path, set[str]]:
    """Return all .pipelinelib directories containing pipelines.desc in the system IPSW."""
    with ZipFile(ipsw) as zf:
        bm = plistlib.loads(zf.read('BuildManifest.plist'))
        dmg = next(i['Manifest']['OS']['Info']['Path'] for i in bm['BuildIdentities'] if i['Info']['DeviceClass'] == board)
    out = subprocess.check_output(
        [str(rootfs.reader()), '-ipsw', str(ipsw), '-dmg', dmg, '-stream-mode', 'inventory', 'System'],
        text=True,
    )
    libs: dict[Path, set[str]] = {}
    for line in out.splitlines():
        if '.pipelinelib/' not in line:
            continue
        path = json.loads(line).get('path', '').lstrip('/')
        if '.pipelinelib/' in path:
            base, rest = path.split('.pipelinelib/', 1)
            libs.setdefault(Path(base + '.pipelinelib'), set()).add(rest)
    return {lib: names for lib, names in sorted(libs.items()) if 'pipelines.desc' in names}


def _open_device_console(expected_build: str):
    import usb.core
    from console import Console
    from runtime_system import execute_args

    errors = []
    for dev in usb.core.find(find_all=True, idVendor=0x05ac, idProduct=0x4142):
        console = None
        try:
            console = Console(device=dev)
            sysver = plistlib.loads(execute_args(console, 30, 'cat', '/System/Library/CoreServices/SystemVersion.plist'))
            live_build = sysver.get('ProductBuildVersion')
            if live_build == expected_build:
                return console
            errors.append(f'bus {dev.bus} addr {dev.address}: build {live_build} != {expected_build}')
            console.close()
        except Exception as exc:
            errors.append(f'bus {dev.bus} addr {dev.address}: {exc}')
            if console is not None:
                console.close()
    detail = '; '.join(errors) if errors else 'no A7DebugUSB device connected'
    raise RuntimeError(f'No live A7 device matching build {expected_build}: {detail}')


def collect_from_device(ios: str, *, board=None, tool: str = '/usr/local/n51/bin/agx-pipeline-precompile',
                        merge: bool = True, only: list[str] | None = None,
                        output: Path | None = None, timeout: float = 600.0) -> dict:
    """Precompile and strict-verify missing/selected .pipelinelib caches on a booted A7 device via USB console."""
    boot_dir = ROOT / 'tools/a7-boot'
    if str(boot_dir) not in sys.path:
        sys.path.insert(0, str(boot_dir))
    from runtime_system import execute_args
    from runtime_trust import upload

    release = releases.ios_profile(ios)
    system = releases.resolve_source(release, 'system', board=board or release['default_board'])
    target_archive = output or repo_cache_path(release)
    if target_archive is None:
        raise ValueError(f"Release {release['version']} has no pinned build identifier")

    existing_libs: set[Path] = set()
    files: dict[Path, bytes] = {}
    if merge and target_archive.is_file():
        libs_list, files = read_cache_entries(target_archive)
        existing_libs = set(libs_list)

    all_libs = stock_pipelinelibs(system['ipsw'], system['board'])
    targets = [
        lib for lib in all_libs
        if (only and any(token in lib.as_posix() for token in only))
        or (not only and lib not in existing_libs)
    ]
    if not targets:
        return pack_archive(files, target_archive)

    console = _open_device_console(release['build'])
    try:
        work_root = f"/private/var/tmp/a7-precompile-{release['build']}"
        execute_args(console, 30, 'rm', '-rf', work_root)
        execute_args(console, 30, 'mkdir', '-p', work_root)
        seed_path = f'{work_root}/empty.lppm'
        upload(console, seed_path, EMPTY_LPPM, 30)
        execute_args(console, 20, 'chmod', '644', seed_path)
        result = None
        try:
            for lib in targets:
                lib_id = lib.parent.name.replace('.framework', '') + '-' + lib.stem
                sys_lib = '/' + lib.as_posix()
                sys_fw = '/' + lib.parent.as_posix()
                work_fw = f'{work_root}/w/{lib_id}'
                work_lib = f'{work_fw}/{lib.name}'
                out_dir = f'{work_root}/o/{lib_id}'
                has_stock_fn = 'functions' in all_libs[lib]

                execute_args(console, 30, 'mkdir', '-p', work_lib, out_dir)
                metallibs = execute_args(
                    console, 30, 'find', sys_fw, '-maxdepth', '1', '-name', '*.metallib',
                ).decode().splitlines()
                for ml in metallibs:
                    ml = ml.strip()
                    if ml:
                        execute_args(console, 60, 'cp', ml, f'{work_fw}/{Path(ml).name}')
                        execute_args(console, 20, 'chmod', '644', f'{work_fw}/{Path(ml).name}')
                execute_args(console, 60, 'cp', f'{sys_lib}/pipelines.desc', f'{work_lib}/pipelines.desc')
                execute_args(console, 20, 'cp', seed_path, f'{work_lib}/pipelines.A7')
                if has_stock_fn:
                    execute_args(console, 60, 'cp', f'{sys_lib}/functions', f'{work_lib}/functions')
                else:
                    execute_args(console, 20, 'cp', seed_path, f'{work_lib}/functions')
                for dpath in (work_root, f'{work_root}/w', f'{work_root}/o', work_fw, work_lib, out_dir):
                    execute_args(console, 20, 'chmod', '755', dpath)
                for fname in ('pipelines.desc', 'pipelines.A7', 'functions'):
                    execute_args(console, 20, 'chmod', '644', f'{work_lib}/{fname}')

                print(f'[{release["build"]}] building {lib_id}...', flush=True)
                build_log = f'{out_dir}/build.log'
                execute_args(
                    console, timeout, 'bash', '-c',
                    f'"$1" build "$2" "$3" > "$4" 2>&1; printf "EXIT=%s\\n" "$?" >> "$4"',
                    'a7-sc', tool, work_lib, out_dir, build_log,
                )
                build_text = execute_args(console, 60, 'cat', build_log).decode(errors='replace')
                build_lines = [ln for ln in build_text.splitlines() if ln.strip()]
                print('  build:', build_lines[-2:], flush=True)
                for fln in [ln for ln in build_lines if ' FAILED ' in ln][:10]:
                    print('  build_fail:', fln, flush=True)
                if not any(ln.startswith('RESULT ') for ln in build_lines):
                    raise RuntimeError(f'{lib_id}: build failed before RESULT:\n' + '\n'.join(build_lines[-10:]))

                for fname in CACHE_FILES:
                    execute_args(console, 20, 'chmod', '644', f'{out_dir}/{fname}')
                print(f'[{release["build"]}] verifying {lib_id} (mobile, strict)...', flush=True)
                verify_log = f'{out_dir}/verify.log'
                execute_args(
                    console, timeout, 'bash', '-c',
                    f'"$1" verify "$2" "$3" --user mobile > "$4" 2>&1; printf "EXIT=%s\\n" "$?" >> "$4"',
                    'a7-sc', tool, work_lib, out_dir, verify_log,
                )
                verify_text = execute_args(console, 60, 'cat', verify_log).decode(errors='replace')
                verify_lines = [ln for ln in verify_text.splitlines() if ln.strip()]
                print('  verify:', verify_lines[-2:], flush=True)
                for fln in [ln for ln in verify_lines if ' FAILED ' in ln][:10]:
                    print('  verify_fail:', fln, flush=True)
                build_res = next(ln for ln in reversed(build_lines) if ln.startswith('RESULT '))
                verify_res = next((ln for ln in reversed(verify_lines) if ln.startswith('RESULT ')), '')
                if not verify_res or 'runtime_compilation_disabled=1' not in verify_res or 'global_cache_disabled=1' not in verify_res:
                    raise RuntimeError(f'{lib_id}: strict verify failed:\n' + '\n'.join(verify_lines[-10:]))
                b_kv = dict(tok.split('=', 1) for tok in build_res.split()[1:] if '=' in tok)
                v_kv = dict(tok.split('=', 1) for tok in verify_res.split()[1:] if '=' in tok)
                if int(v_kv.get('passed', '0')) <= 0 or v_kv.get('passed') != b_kv.get('passed'):
                    raise RuntimeError(f'{lib_id}: verify mismatch build={build_res} verify={verify_res}')

                for name in CACHE_FILES:
                    raw = gzip.decompress(execute_args(console, 120, 'gzip', '-c', f'{out_dir}/{name}'))
                    _, _, entries = parse_lppm(raw, f'{lib.as_posix()}/{name}')
                    if name == 'pipelines.A7' and not entries:
                        raise RuntimeError(f'{lib_id}: empty pipelines.A7')
                    if name == 'functions' and has_stock_fn and release['major'] >= 14:
                        stock_raw = gzip.decompress(execute_args(console, 120, 'gzip', '-c', f'{sys_lib}/functions'))
                        _, _, stock_entries = parse_lppm(stock_raw, f'stock:{lib.as_posix()}/functions')
                        changed = [k for k in stock_entries if entries.get(k) != stock_entries[k]]
                        if changed:
                            raise RuntimeError(f'{lib_id}: {len(changed)} stock function entries changed')
                    files[lib / name] = raw
                # Checkpoint archive after each verified library.
                result = pack_archive(files, target_archive)
                execute_args(console, 30, 'rm', '-rf', work_fw, out_dir)
        finally:
            execute_args(console, 60, 'rm', '-rf', work_root)
    finally:
        console.close()

    return result or pack_archive(files, target_archive)


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest='action', required=True)

    p_pack = sub.add_parser('pack', help='validate and pack a directory or archive into the repo shader-cache tar.gz')
    p_pack.add_argument('--ios', required=True)
    p_pack.add_argument('--input', type=Path, required=True)
    p_pack.add_argument('--output', type=Path)

    p_verify = sub.add_parser('verify', help='validate an archive or directory against the target IPSW')
    p_verify.add_argument('--ios', required=True)
    p_verify.add_argument('--board')
    p_verify.add_argument('--input', type=Path)

    p_collect = sub.add_parser('collect', help='precompile and verify missing libraries on a live A7 device')
    p_collect.add_argument('--ios', required=True)
    p_collect.add_argument('--board')
    p_collect.add_argument('--tool', default='/usr/local/n51/bin/agx-pipeline-precompile')
    p_collect.add_argument('--only', action='append', default=[])
    p_collect.add_argument('--no-merge', action='store_true')
    p_collect.add_argument('--output', type=Path)
    p_collect.add_argument('--timeout', type=float, default=600.0)

    args = parser.parse_args(argv)
    release = releases.ios_profile(args.ios)
    if args.action == 'pack':
        _, files = read_cache_entries(args.input.expanduser().resolve())
        out = args.output or repo_cache_path(release)
        print(json.dumps(pack_archive(files, out), indent=2))
        return 0
    if args.action == 'verify':
        src = args.input or repo_cache_path(release)
        libs, files = read_cache_entries(src)
        if not libs:
            raise ValueError(f'No valid A7 shader caches in {src}')
        system = releases.resolve_source(release, 'system', board=args.board or release['default_board'])
        stock = stock_pipelinelibs(system['ipsw'], system['board'])
        missing = [lib.as_posix() for lib in libs if lib not in stock]
        if missing:
            raise ValueError(f'Cache libraries absent from target IPSW: {missing}')
        uncovered = [lib.as_posix() for lib in stock if lib not in set(libs)]
        print(json.dumps({
            'ios': release['version'],
            'build': release['build'],
            'source': str(src),
            'libraries': len(libs),
            'files': len(files),
            'stock_total': len(stock),
            'uncovered': uncovered,
        }, indent=2))
        return 0
    result = collect_from_device(
        args.ios, board=args.board, tool=args.tool, merge=not args.no_merge,
        only=args.only or None, output=args.output, timeout=args.timeout,
    )
    print(json.dumps(result, indent=2))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
