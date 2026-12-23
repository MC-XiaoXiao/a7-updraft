#!/usr/bin/env python3
"""Upload an A7 kernelcache to PongoOS and capture the new kernel's USB log."""
from __future__ import annotations

import argparse
from datetime import datetime, timezone
import hashlib
import importlib.util
import json
from pathlib import Path
import struct
import shutil
import sys
import time

import usb.core
import usb.util

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
for _path in (str(ROOT / 'tools'), str(HERE)):
    if _path not in sys.path:
        sys.path.insert(0, _path)

from usb_transport import Pongo


def _load_local_boot():
    spec = importlib.util.spec_from_file_location('_a7_boot_boot', HERE / 'boot.py')
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


devices = _load_local_boot().devices


def monitor_native(seconds: float, port: str) -> dict:
    end = time.monotonic() + seconds
    while time.monotonic() < end:
        for device in devices():
            if device['port'] == port and device['pid'] in ('12a8', '12ab'):
                return {'native_usb_seen': True, 'native_usb_device': device,
                        'kernel_execution_verified': True, 'full_system_boot_verified': False}
        time.sleep(.1)
    return {'native_usb_seen': False, 'kernel_execution_verified': False,
            'full_system_boot_verified': False}


def monitor(seconds: float, session: Path, *, port=None) -> dict:
    end = time.monotonic() + seconds
    dev, info, console_info = None, None, None
    cursors = {0x40: None, 0x42: None}
    seen, last_stream = False, None
    panic_supported, panic_info, panic_cursor = None, None, 0
    panic_text_open = True
    with (session / 'xnu-usb.log').open('wb') as output, \
            (session / 'panic-usb.log').open('wb') as panic_output, \
            (session / 'panic-usb.txt').open('wb') as panic_text:
        while time.monotonic() < end:
            try:
                if dev is None:
                    def selected(device):
                        return port is None or str(device.bus) + '-' + '.'.join(map(str, device.port_numbers)) == port
                    dev = usb.core.find(idVendor=0x05ac, idProduct=0x4142, custom_match=selected)
                    if dev is None:
                        time.sleep(.1)
                        continue
                    seen = True
                    # Do not reset an already active configuration on reconnect.
                    if dev.get_active_configuration().bConfigurationValue != 1:
                        dev.set_configuration(1)
                    usb.util.claim_interface(dev, 0)
                # Query panic first: regular console/shell locks may be held by
                # stopped CPUs. Older images STALL this optional request.
                if panic_supported is not False:
                    try:
                        raw = bytes(dev.ctrl_transfer(0xc0, 0x48, 0, 0, 28, timeout=500))
                    except usb.core.USBError as error:
                        if error.errno != 32:
                            raise
                        panic_supported = False
                    else:
                        magic, version, active, first, length, failed, reserved = struct.unpack('<7I', raw)
                        if (magic, version, first) != (0x4137504e, 1, 0):
                            raise ValueError('Unexpected A7 panic protocol')
                        panic_supported = True
                        panic_info = dict(active=bool(active), length=length, usb_failed=failed)
                        if active:
                            while panic_cursor < length:
                                block = bytes(dev.ctrl_transfer(0xc0, 0x49, panic_cursor & 0xffff,
                                    panic_cursor >> 16, min(4096, length - panic_cursor), timeout=500))
                                if not block:
                                    raise RuntimeError('Empty USB panic response before end of log')
                                panic_output.write(block)
                                panic_output.flush()
                                # The native buffer can append binary kcdata
                                # after its NUL-padded text. Preserve every byte
                                # in .log; display/export the text prefix alone.
                                if panic_text_open:
                                    prefix, separator, _ = block.partition(b'\0')
                                    panic_text.write(prefix)
                                    panic_text.flush()
                                    print(prefix.decode(errors='replace'), end='', flush=True)
                                    panic_text_open = not separator
                                panic_cursor += len(block)
                            # Keep the panic file available even if collection
                            # was interrupted and resumed after a USB timeout.
                            break
                streams = [(0x40, 'early kprintf')]
                if dev.bcdDevice >= 1:
                    streams.append((0x42, 'native console'))
                for request, label in streams:
                    raw = bytes(dev.ctrl_transfer(0xc0, request, 0, 0, 28, timeout=500))
                    magic, version, first, next_byte, stage, failed, core = struct.unpack('<7I', raw)
                    if (magic, version) != (0x41374442, 1):
                        raise ValueError('Unexpected A7 debug protocol')
                    cursor = cursors[request]
                    if cursor is None or cursor < first:
                        cursor = first
                    while cursor < next_byte:
                        block = bytes(dev.ctrl_transfer(0xc0, request + 1, cursor & 0xffff,
                            cursor >> 16, min(4096, next_byte - cursor), timeout=500))
                        if not block:
                            break
                        if last_stream != request:
                            heading = ('\n[A7 ' + label + ']\n').encode()
                            output.write(heading)
                            print(heading.decode(), end='', flush=True)
                            last_stream = request
                        output.write(block)
                        output.flush()
                        print(block.decode(errors='replace'), end='', flush=True)
                        cursor += len(block)
                        # Preserve progress even when a later control transfer fails.
                        cursors[request] = cursor
                    cursors[request] = cursor
                    snapshot = dict(version=version, first=first, next=next_byte, stage=stage,
                                    usb_failed=failed, core_version=hex(core))
                    if request == 0x40:
                        info = snapshot
                    else:
                        console_info = snapshot
                time.sleep(.05)
            except usb.core.USBError:
                if dev is not None:
                    usb.util.dispose_resources(dev)
                dev = None
                time.sleep(.1)
    if dev is not None:
        usb.util.dispose_resources(dev)
    return {'xnu_usb_seen': seen, 'last_info': info, 'last_console_info': console_info,
            'panic_info': panic_info, 'panic_bytes': panic_cursor,
            'panic_observed': bool(panic_info and panic_info['active']),
            'panic_capture_complete': bool(panic_info and panic_info['active'] and panic_cursor == panic_info['length']),
            'kernel_execution_verified': info is not None or bool(panic_info and panic_info['active']),
            'full_system_boot_verified': False}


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
                                               '-v keepsyms=1 debug=0x14e serial=0 a7.usb=0 a7.boot-stop=0 radar_20804515=0 a7.handoff-ns=1 a7.no-monitor=1 cpus=1 wfi=0 jtag=1'))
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
            if len(args.boot_args.encode()) >= 608:
                raise ValueError('XNU 6153 boot arguments exceed 607 bytes')
            tokens = args.boot_args.split()
            if 'a7.ios13=1' in tokens:
                if expected_root:
                    if f'rd={expected_root}' not in tokens:
                        raise ValueError(f'Manifest requires rd={expected_root}')
                elif not any(token.startswith('rd=disk0s1s') for token in tokens):
                    raise ValueError('iOS13 disk boot requires an APFS root device (rd=disk0s1s*)')
                if ('cs_enforcement_disable=1' in tokens
                        and 'a7.debug-enabled=1' not in tokens):
                    raise ValueError('cs_enforcement_disable=1 requires a7.debug-enabled=1 for native AMFI')
                if not verification.get('legacy_sep', {}).get('applied'):
                    raise ValueError('iOS13 disk boot requires the verified legacy SEP/APFS patch set')
                if ('com.apple.driver.AppleT7000SmartIO' in verification.get('bundle_ids', [])
                        and not verification.get('a7_smartio', {}).get('applied')):
                    raise ValueError('A7 cannot boot the SmartIO bundle with its original A8 SIO firmware')
                if not args.dt_fragment or not args.trustcache or args.ramdisk:
                    raise ValueError('iOS13 disk boot requires its DT fragment and trust cache')
            pongo = Pongo()
            report['usb_port'] = str(pongo.device.bus) + '-' + '.'.join(map(str, pongo.device.port_numbers))
            try:
                with (session / 'pongo.log').open('wb') as log:
                    pongo.upload(args.loader)
                    for command in ('modload', 'a7info'):
                        result = pongo.command(command, .8, log=log)
                        print(result.decode(errors='replace'), end='', flush=True)
                        if command == 'a7info':
                            if b'handoff.abi=0x0000000000000002' not in result:
                                raise RuntimeError('Pongo A7 handoff ABI 2 required')
                            report['handoff_abi'] = 2
                            if b'trace.cell0=0x0000000000ffff00' not in result:
                                raise RuntimeError('Pongo handoff trace positive control failed')
                            report['trace_positive_control_readback'] = '0x00ffff00'
                            if b'trace.jump_probe=0x0000000000ff8000' not in result:
                                raise RuntimeError('Pongo assembly trace positive control failed')
                            report['jump_positive_control_readback'] = '0x00ff8000'
                    for name, path in (('dtpatch', args.dt_fragment), ('trustcache', args.trustcache)):
                        if not path:
                            continue
                        report[name] = str(path)
                        report[name + '_sha256'] = hashlib.sha256(path.read_bytes()).hexdigest()
                        pongo.upload(path)
                        result = pongo.command('a7' + name, 2, log=log)
                        print(result.decode(errors='replace'), end='', flush=True)
                    pongo.upload(args.kernelcache)
                    result = pongo.command('a7load ' + args.boot_args, 2, log=log)
                    print(result.decode(errors='replace'), end='', flush=True)
                    if b'A7 image prepared' not in result:
                        raise RuntimeError('Pongo did not confirm Mach-O preparation')
                    if args.dt_fragment and b'ios13.filesystems: System role=1, Data role=64' not in result:
                        raise RuntimeError('Pongo did not confirm iOS13 filesystem DT patch')
                    if args.dt_fragment and b'ios13.root-device:' not in result:
                        raise RuntimeError('Pongo did not confirm the root-matching device')
                    if args.ramdisk:
                        report['ramdisk'] = str(args.ramdisk)
                        report['ramdisk_sha256'] = hashlib.sha256(args.ramdisk.read_bytes()).hexdigest()
                        pongo.upload(args.ramdisk)
                        result = pongo.command('a7ramdisk', 2, log=log)
                        print(result.decode(errors='replace'), end='', flush=True)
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
                        # The device disconnects during this command; either result
                        # is an attempt, never evidence that the new kernel ran.
                        try:
                            pongo.device.ctrl_transfer(0x21, 3, 0, 0, b'bootx\n', timeout=2000)
                        except usb.core.USBError as error:
                            report['handoff_usb_error'] = str(error)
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
