"""Shared A7 Pongo upload, image preparation and USB handoff."""
from __future__ import annotations

import hashlib
from pathlib import Path
import re


def _fields(raw: bytes) -> dict[str, int]:
    return {key.decode(): int(value, 16) for key, value in re.findall(rb'([\w.-]+)=0x([\da-fA-F]+)', raw)}


def upload(pongo, log, paths, session: Path, report: dict, *, record=None) -> None:
    debug = record is None
    recovery_mode = bool(paths.get('ramdisk'))

    def command(name: str, file_key: str | None = None, timeout=2) -> bytes:
        if file_key:
            path = paths[file_key]
            if debug and file_key in ('dt_fragment', 'trustcache', 'ramdisk'):
                key = 'dtpatch' if file_key == 'dt_fragment' else file_key
                report[key] = str(path)
                report[key + '_sha256'] = hashlib.sha256(path.read_bytes()).hexdigest()
            pongo.upload(path)
        result = pongo.command(name, timeout, log=log)
        if debug:
            print(result.decode(errors='replace'), end='', flush=True)
        return result

    def memory(address: int, size: int) -> bytes:
        return pongo.readmem(address - 0x400000000, size, log=log)

    timeout = .8 if debug else 2
    module = command('modload', 'loader', timeout)
    if not debug and b'Loaded module a7_xnu_loader' not in module:
        raise RuntimeError('Pongo loader failed')
    result = command('a7info', timeout=timeout)
    if debug:
        if b'handoff.abi=0x0000000000000002' not in result:
            raise RuntimeError('Pongo A7 handoff ABI 2 required')
        report['handoff_abi'] = 2
        if b'trace.cell0=0x0000000000ffff00' not in result:
            raise RuntimeError('Pongo handoff trace positive control failed')
        report['trace_positive_control_readback'] = '0x00ffff00'
        if b'trace.jump_probe=0x0000000000ff8000' not in result:
            raise RuntimeError('Pongo assembly trace positive control failed')
        report['jump_positive_control_readback'] = '0x00ff8000'
    else:
        report['info'] = _fields(result)
        if not recovery_mode and report['info'].get('handoff.abi') != 2:
            raise RuntimeError('Expected handoff ABI 2')
    if paths.get('dt_fragment') and (debug or not recovery_mode):
        dt = command('a7dtpatch', 'dt_fragment')
        if not debug and _fields(dt).get('ios13.dt-fragment-bytes') != paths['dt_fragment'].stat().st_size:
            raise RuntimeError('DeviceTree fragment length mismatch')
    if paths.get('trustcache'):
        trustcache = command('a7trustcache', 'trustcache')
        if not debug:
            address = _fields(trustcache)['image.address']
            expected = paths['trustcache'].read_bytes()
            if recovery_mode:
                expected = expected[:32]
            actual = memory(address, len(expected))
            (session / 'trustcache-readback.bin').write_bytes(actual)
            if actual != expected:
                raise RuntimeError('Trustcache USB readback mismatch')
            report['trustcache_verified_bytes'] = len(actual)

    bootargs_str = report['boot_args']
    raw = command('a7load ' + bootargs_str, 'kernelcache')
    if debug:
        if b'A7 image prepared' not in raw:
            raise RuntimeError('Pongo did not confirm Mach-O preparation')
        if paths.get('dt_fragment') and b'ios13.filesystems: System role=1, Data role=64' not in raw:
            raise RuntimeError('Pongo did not confirm iOS13 filesystem DT patch')
        if paths.get('dt_fragment') and b'ios13.root-device:' not in raw:
            raise RuntimeError('Pongo did not confirm the root-matching device')
    else:
        new = _fields(raw)
        report['loaded'] = new
        if b'A7 image prepared' not in raw or not new.get('new.entry'):
            raise RuntimeError('No prepared kernel entry')
        tokens = bootargs_str.split()
        if 'a7.handoff-ns=1' in tokens and 'a7.no-monitor=1' not in tokens and 'monitor_call.patched' not in new:
            raise RuntimeError('Loader did not patch monitor_call for non-secure handoff')
        if ('a7.handoff-ns=1' in tokens or 'a7.secondary-reset=1' in tokens) and 'a7.secondary-reset=0' not in tokens:
            if new.get('secondary_reset.status') != 0:
                raise RuntimeError('Secondary CPU reset vector setup failed')
            if new.get('secondary_reset.boot_status') != 0:
                raise RuntimeError('Boot CPU WFI reset vector setup failed')
        if not recovery_mode and (
            b'ios13.filesystems:' not in raw
            or ('ios13.root-device: ' + record['system_device'] + ' ').encode() not in raw
        ):
            raise RuntimeError('Missing filesystem handoff')
        if (not recovery_mode or record.get('sepfw_relocation_required')) and not new.get('new.SEPFW.address'):
            raise RuntimeError('Missing SEPFW address')
    if recovery_mode:
        ramdisk = command('a7ramdisk', 'ramdisk')
        if not debug and not _fields(ramdisk).get('image.address'):
            raise RuntimeError('Missing ramdisk address')
    if not debug:
        block = memory(new['new.boot_args'], 0x180 if recovery_mode else 0x6c + 608)
        (session / 'boot_args.bin').write_bytes(block)
        if block[0x6c:].split(b'\0')[0] != bootargs_str.encode():
            raise RuntimeError('boot_args USB readback mismatch')
        report['boot_args_verified'] = True


def bootx(pongo, report: dict) -> None:
    import usb.core

    # Disconnect during handoff is not evidence that the new kernel ran.
    try:
        pongo.device.ctrl_transfer(0x21, 3, 0, 0, b'bootx\n', timeout=2000)
    except usb.core.USBError as error:
        report['handoff_usb_error'] = str(error)
