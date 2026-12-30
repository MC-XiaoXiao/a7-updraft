#!/usr/bin/env python3
"""Upload an A7 kernelcache to PongoOS and capture the new kernel's USB log."""
from __future__ import annotations

import argparse
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import re
import shutil
import sys

import usb.core

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
for _path in (str(ROOT / 'tools'), str(HERE)):
    if _path not in sys.path:
        sys.path.insert(0, _path)

from project.device.pongo import bootx, upload
from project.device.usb import monitor, monitor_native
from usb_transport import Pongo


def _resolve_manifest_path(value: str, base: Path) -> Path:
    path = Path(value)
    if path.is_absolute():
        return path
    candidate = base / path
    return candidate if candidate.exists() else ROOT / path


def _load_manifest(path: Path) -> tuple[dict, dict]:
    manifest = json.loads(path.read_text())
    base = path.resolve().parent
    assets = manifest.get('assets', {})
    resolved = {}
    if 'kernelcache' in manifest:
        resolved['kernelcache'] = _resolve_manifest_path(manifest['kernelcache'], base)
    if 'loader' in manifest:
        resolved['loader'] = _resolve_manifest_path(manifest['loader'], base)
    dt_entry = manifest.get('device_tree') or manifest.get('dt_fragment')
    if dt_entry:
        resolved['dt_fragment'] = _resolve_manifest_path(dt_entry, base)
    tc_entry = manifest.get('trustcache')
    if tc_entry is None and isinstance(assets.get('trustcache'), dict):
        tc_entry = assets['trustcache'].get('path')
    if tc_entry:
        resolved['trustcache'] = _resolve_manifest_path(tc_entry, base)
    if 'ramdisk' in manifest:
        resolved['ramdisk'] = _resolve_manifest_path(manifest['ramdisk'], base)
    if 'boot_args' in manifest:
        resolved['boot_args'] = manifest['boot_args']
    if 'system' in manifest:
        resolved['system'] = manifest['system']
    if 'board' in manifest:
        resolved['board'] = manifest['board']
    if 'ios' in manifest:
        resolved['ios'] = manifest['ios']
    return manifest, resolved


def main():
    from project.build.context import BuildContext, DEFAULT_BOARD, board_profile

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--manifest', type=Path, help='boot-manifest.json supplying kernelcache, assets, and boot args')
    parser.add_argument('--ios', metavar='VERSION', help='iOS target used for default paths')
    parser.add_argument('--board', default=None, help='A7 board used for default paths')
    parser.add_argument('--kernelcache', type=Path)
    parser.add_argument('--loader', type=Path)
    parser.add_argument('--boot-args', default=None)
    parser.add_argument('--timeout', type=float, default=45)
    parser.add_argument('--ramdisk', type=Path, help='raw HFS root image; use rd=md0 in boot arguments')
    parser.add_argument('--trustcache', type=Path, help='serialized boot trust caches for the root image')
    parser.add_argument('--dt-fragment', type=Path, help='iOS13 filesystem/osenvironment DT fragment')
    parser.add_argument('--prepare-only', action='store_true')
    parser.add_argument('--monitor-only', action='store_true')
    args = parser.parse_args()
    manifest_data, manifest_fields = _load_manifest(args.manifest) if args.manifest else (None, {})
    ios = args.ios or manifest_fields.get('ios')
    board = args.board or manifest_fields.get('board') or DEFAULT_BOARD
    ctx = BuildContext.resolve(ios)
    profile = board_profile(board, ctx.release['version'])
    args.kernelcache = (args.kernelcache or manifest_fields.get('kernelcache')
                        or ROOT / profile['workspace'] / 'output' / f"kernelcache.{profile['board']}")
    args.loader = args.loader or manifest_fields.get('loader') or ctx.build / 'loader/a7-loader'
    args.dt_fragment = args.dt_fragment or manifest_fields.get('dt_fragment')
    args.trustcache = args.trustcache or manifest_fields.get('trustcache')
    args.ramdisk = args.ramdisk or manifest_fields.get('ramdisk')
    args.boot_args = (args.boot_args if args.boot_args is not None
                      else manifest_fields.get('boot_args',
                                               '-v keepsyms=1 debug=0x14e serial=0 a7.usb=0 a7.boot-stop=0 radar_20804515=0 a7.handoff-ns=1 cpus=1 wfi=0 jtag=1'))
    expected_root = manifest_fields.get('system')
    stamp = datetime.now(timezone.utc).strftime('%Y%m%dT%H%M%S.%fZ')
    session = HERE / 'logs' / stamp
    session.mkdir(parents=True)
    print('Logs:', session, flush=True)
    report = {'kernelcache': None if args.monitor_only else str(args.kernelcache), 'boot_requested': False,
              'persistent_write_requested': False}
    if args.manifest:
        report['manifest'] = str(args.manifest.resolve())
    try:
        if not args.monitor_only:
            report['boot_args'] = args.boot_args
            report['kernelcache_sha256'] = hashlib.sha256(args.kernelcache.read_bytes()).hexdigest()
            report['loader_sha256'] = hashlib.sha256(args.loader.read_bytes()).hexdigest()
            verification = json.loads(Path(str(args.kernelcache) + '.verification.json').read_text())
            if verification['status'] != 'passed':
                raise ValueError('Kernelcache verification did not pass')
            if len(args.boot_args.encode()) >= (1024 if 'a7.ios17=1' in args.boot_args.split() else 608):
                raise ValueError('XNU boot arguments exceed CommandLine limit')
            tokens = args.boot_args.split()
            for flag in ('a7.ios16=1', 'a7.ios17=1'):
                if flag in tokens and not any(d in tokens for d in ('a7.ios13=1', 'a7.disk=1')):
                    raise ValueError(f'{flag} requires a7.disk=1 for a7-loader')
            if any(flag in tokens for flag in ('a7.ios13=1', 'a7.disk=1')):
                if expected_root:
                    if f'rd={expected_root}' not in tokens:
                        raise ValueError(f'Manifest requires rd={expected_root}')
                elif not any(re.fullmatch(r'rd=(?:disk0s1s|disk1s)\d+', token) for token in tokens):
                    raise ValueError('Disk boot requires an APFS root device (rd=disk0s1s<N> or rd=disk1s<N>)')
                if ('cs_enforcement_disable=1' in tokens
                        and 'a7.debug-enabled=1' not in tokens):
                    raise ValueError('cs_enforcement_disable=1 requires a7.debug-enabled=1 for native AMFI')
                recipes = {Path(r['profile']).name for r in verification.get('kernel_patches', ()) if r.get('applied') and r.get('profile')}
                sep_ok = (verification.get('legacy_sep', {}).get('applied')
                          or {'sep-ans-generic-transfer-20H392.json', 'sks-v0-wire-20H392.json'} <= recipes
                          or {'sep-ans-generic-transfer-21H16.json', 'sks-v0-wire-21H16.json'} <= recipes)
                if not sep_ok:
                    raise ValueError('Disk boot requires the verified SEP/APFS patch set')
                bundle_ids = set(verification.get('bundle_ids', ()))
                smartio = verification.get('a7_smartio', {})
                if ({'com.apple.driver.AppleT7000SmartIO', 'com.apple.driver.AppleS8000SmartIO'} & bundle_ids
                        and (not smartio.get('applied') or smartio.get('compatible_with_a7') is False)):
                    raise ValueError('A7 cannot boot the SmartIO bundle with incompatible SIO firmware')
                if not args.dt_fragment or not args.trustcache or args.ramdisk:
                    raise ValueError('Disk boot requires its DT fragment and trust cache')
            pongo = Pongo()
            report['usb_port'] = str(pongo.device.bus) + '-' + '.'.join(map(str, pongo.device.port_numbers))
            try:
                with (session / 'pongo.log').open('wb') as log:
                    paths = {key: getattr(args, key) for key in
                             ('loader', 'dt_fragment', 'trustcache', 'kernelcache', 'ramdisk')}
                    upload(pongo, log, paths, session, report)
                    if args.prepare_only:
                        report['image_prepared'] = True
                    else:
                        # Preserve the exact image and symbols for this attempt.
                        unstripped = ctx.build / 'output' / (ctx.kernel_file + '.unstripped')
                        for path in (args.kernelcache, args.loader, args.dt_fragment, args.trustcache,
                                     Path(str(args.kernelcache) + '.verification.json'),
                                     unstripped):
                            if path is None:
                                continue
                            if path.is_file():
                                shutil.copy2(path, session / path.name)
                        symbol_dirs = [ctx.config,
                                       *(args.kernelcache.parent.parent / 'obj').glob('xnu-*/*')]
                        seen_dsyms = set()
                        for symbols in symbol_dirs:
                            if not symbols.is_dir():
                                continue
                            for path in symbols.glob('*.dSYM'):
                                if path.name not in seen_dsyms:
                                    seen_dsyms.add(path.name)
                                    shutil.copytree(path, session / path.name)
                        report['boot_requested'] = True
                        bootx(pongo, report)
            finally:
                pongo.close()
        if not args.prepare_only:
            if args.monitor_only or 'a7.usb=1' in args.boot_args.split():
                report.update(monitor(args.timeout, session))
            else:
                report.update(monitor_native(args.timeout, report['usb_port']))
    except (OSError, ValueError, RuntimeError, usb.core.USBError) as error:
        report['error'] = str(error)
    finally:
        (session / 'result.json').write_text(json.dumps(report, indent=2) + '\n')
        print(json.dumps(report, indent=2), flush=True)
    return 0 if report.get('image_prepared') or report.get('kernel_execution_verified') else 1


if __name__ == '__main__':
    raise SystemExit(main())
