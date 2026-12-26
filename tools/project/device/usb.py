"""Apple USB discovery, usbmux connections and boot monitoring."""
from __future__ import annotations

import json
from pathlib import Path
import plistlib
import re
import shlex
import shutil
import socket
import struct
import subprocess
import sys
import time

from project import ROOT
from project.build import context
from project.i18n import tr

BOOT = ROOT / 'tools/a7-boot'
if str(BOOT) not in sys.path:
    sys.path.insert(0, str(BOOT))
import boot as transport
import usb_ssh as mux

REGISTRY = json.loads((ROOT / 'boards/apple/A7.json').read_text())
BOARDS = REGISTRY['boards']
CHIP = int(REGISTRY['defaults']['chip_id'], 16)
BOOT_USB = ('1227', '4141')
NATIVE_USB = ('12a8', '12ab')
IDENTITY_CMD = 'sysctl -n hw.model\nioreg -p IODeviceTree -n chosen -r -l | grep unique-chip-id\nsysctl -n kern.bootargs'


def _sshpass_tool() -> str:
    bundled = context.DEPS / 'sshrd/Linux/sshpass'
    if bundled.is_file():
        return str(bundled)
    found = shutil.which('sshpass')
    if found:
        return found
    raise RuntimeError(tr(
        f'Missing sshpass ({bundled}); run ./project.sh bootstrap or install sshpass',
        f'缺少 sshpass ({bundled})，请先执行 ./project.sh bootstrap 或安装 sshpass',
    ))


def board_for(model: str) -> str | None:
    return next((b for b in BOARDS if b == model.strip().lower()), None)


def board_for_product(product: str) -> str | None:
    target = product.strip().lower()
    if not target:
        return None
    return next((b for b, meta in BOARDS.items() if meta['product'].lower() == target), None)


def _norm_udid(value: str) -> str:
    return value.strip().replace('-', '').lower()


def _is_normal_ios_usb(port: str) -> bool:
    """Distinguish normal-mode iOS (multi-config / PTP) from Restore/SSHRD via sysfs."""
    node = Path('/sys/bus/usb/devices') / port
    try:
        nconf = int((node / 'bNumConfigurations').read_text().strip())
        if nconf >= 2:
            return True
    except (OSError, ValueError):
        pass
    try:
        for child in node.iterdir():
            cls = child / 'bInterfaceClass'
            if cls.is_file() and cls.read_text().strip().lower() == '06':
                return True
    except OSError:
        pass
    return False


def _ideviceinfo_query(udid: str, *, simple: bool = False, timeout: float = 2.5) -> dict:
    tool = shutil.which('ideviceinfo')
    if not tool or not udid:
        return {}
    cmd = [tool, *(['-s'] if simple else []), '-u', udid]
    try:
        proc = subprocess.run(cmd, capture_output=True, text=True, timeout=timeout)
    except (OSError, subprocess.SubprocessError):
        return {}
    if proc.returncode != 0 or not proc.stdout:
        return {}
    wanted = {'HardwareModel', 'ProductType', 'ProductVersion', 'BuildVersion', 'UniqueChipID', 'DeviceName'}
    out = {}
    for line in proc.stdout.splitlines():
        if ':' not in line:
            continue
        k, v = line.split(':', 1)
        k, v = k.strip(), v.strip()
        if k in wanted and v:
            out[k] = v
    return out


def ecid(value: str) -> str:
    return f'{int(value, 16):016X}'


def identify(device: dict) -> dict:
    fields = dict(re.findall(r'\b(CPID|BDID|ECID):(?:0X)?([0-9A-F]+)', device['serial'].upper()))
    board = None
    cpid_hex = fields.get('CPID')
    is_a7 = None
    if cpid_hex is not None:
        is_a7 = int(cpid_hex, 16) == CHIP
        if is_a7 and 'BDID' in fields:
            board = next((b for b, p in BOARDS.items() if int(p['board_id'], 16) == int(fields['BDID'], 16)), None)
    mode = {'1227': 'dfu', '1281': 'recovery', '4141': 'pongo', '4142': 'debug_usb'}.get(device['pid'])
    if device['pid'] == '4142':
        is_a7 = True
    return dict(device, cpid=cpid_hex, bdid=fields.get('BDID'),
                ecid=ecid(fields['ECID']) if 'ECID' in fields else None,
                board=board, is_a7=is_a7, mode=mode)


def usb_devices() -> list[dict]:
    return [identify(d) for d in transport.devices()]


def mux_devices() -> list[dict]:
    with mux.connect_mux() as sock:
        return mux.request(sock, {'MessageType': 'ListDevices'})['DeviceList']


def lockdown_info(device_id: int, timeout: float = 1.5) -> dict | None:
    """Read unpaired lockdownd properties (HardwareModel, UniqueChipID, ProductVersion)."""
    try:
        with mux.connect_mux() as sock:
            reply = mux.request(sock, {
                'MessageType': 'Connect',
                'DeviceID': device_id,
                'PortNumber': socket.htons(62078),
            })
            if reply.get('Number') != 0:
                return None
            sock.settimeout(timeout)
            info = {}
            for key in ('HardwareModel', 'ProductType', 'ProductVersion', 'BuildVersion', 'UniqueChipID', 'DeviceName'):
                body = plistlib.dumps({'Request': 'GetValue', 'Key': key})
                sock.sendall(struct.pack('>I', len(body)) + body)
                length, = struct.unpack('>I', mux.receive(sock, 4))
                resp = plistlib.loads(mux.receive(sock, length))
                if 'Value' in resp:
                    info[key] = resp['Value']
            return info or None
    except (OSError, EOFError, ValueError, struct.error, plistlib.InvalidFileException):
        return None


def _debug_usb_status(dev: dict) -> dict:
    """Non-invasive EP0 status read on A7DebugUSB (never writes to PTY)."""
    result = {}
    match = re.search(r'XNU-(\d+)', dev.get('serial', ''))
    if match:
        result['xnu'] = match.group(1)
    try:
        import usb.core
        import usb.util
        handle = usb.core.find(
            idVendor=0x05ac, idProduct=0x4142,
            bus=int(dev['busnum']), address=int(dev['devnum']),
        )
        if handle is None:
            return result
        try:
            try:
                sh = struct.unpack('<7I', bytes(handle.ctrl_transfer(0xc0, 0x44, 0, 0, 28, timeout=300)))
                if sh[:2] == (0x41375348, 1):
                    result['shell_active'] = bool(sh[2])
            except Exception:
                pass
            try:
                pn = struct.unpack('<7I', bytes(handle.ctrl_transfer(0xc0, 0x48, 0, 0, 28, timeout=300)))
                if pn[:2] == (0x4137504e, 1):
                    result['panic_active'] = bool(pn[2])
            except Exception:
                pass
        finally:
            usb.util.dispose_resources(handle)
    except Exception:
        pass
    return result


def _is_sshrd_serial(serial: str | None) -> bool:
    return 'sshrd' in (serial or '').lower()


def _find_mux_ssh_ids(seen_ids: set[int], needed: int, device_id_filter: int | None = None) -> list[int]:
    if needed <= 0:
        return []
    if device_id_filter is not None:
        return [device_id_filter] if device_id_filter not in seen_ids and _mux_probe(device_id_filter, 22) else []
    upper = max(64, max(seen_ids, default=0) + 32)
    found: list[int] = []
    for candidate_id in range(1, upper + 1):
        if candidate_id in seen_ids:
            continue
        if _mux_probe(candidate_id, 22):
            found.append(candidate_id)
            if len(found) >= needed:
                break
    return found


def probe_devices(*, query_sshrd: bool = False) -> list[dict]:
    """Enumerate Apple USB devices with accurate mode, board, ECID, and usbmux identity."""
    devs = usb_devices()
    try:
        listed = mux_devices()
    except (OSError, EOFError):
        listed = []

    seen_mux_ids = set()
    unmatched_native = []

    for dev in devs:
        dev['device_id'] = None
        if dev['pid'] == '4142':
            dev.update(_debug_usb_status(dev))
            continue
        if dev['pid'] not in NATIVE_USB:
            continue
        loc = (int(dev['busnum']) << 16 | int(dev['devnum'])) if dev.get('busnum') and dev.get('devnum') else None
        dev_serial_norm = _norm_udid(dev.get('serial') or '')
        matched_item = None
        for item in listed:
            props = item.get('Properties', {})
            if props.get('ConnectionType', 'USB') != 'USB':
                continue
            mux_serial_norm = _norm_udid(str(props.get('SerialNumber') or ''))
            if (loc is not None and props.get('LocationID') == loc) or (
                dev_serial_norm and mux_serial_norm == dev_serial_norm
            ):
                matched_item = item
                break
        if matched_item is not None:
            dev_id = matched_item['DeviceID']
            seen_mux_ids.add(dev_id)
            dev['device_id'] = dev_id
            dev['mux_connected'] = True
            udid = str(matched_item.get('Properties', {}).get('SerialNumber') or dev.get('serial') or '')
            ld = lockdown_info(dev_id) or {}
            if not all(ld.get(k) for k in ('HardwareModel', 'UniqueChipID', 'ProductVersion')):
                for simple in (False, True):
                    extra = _ideviceinfo_query(udid, simple=simple)
                    for k, v in extra.items():
                        ld.setdefault(k, v)
                    if ld.get('HardwareModel') and ld.get('UniqueChipID'):
                        break
            if ld:
                hw = str(ld.get('HardwareModel', ''))
                prod = str(ld.get('ProductType', ''))
                dev['board'] = (board_for(hw) if hw else None) or (board_for_product(prod) if prod else None)
                if dev['board'] is not None:
                    dev['is_a7'] = True
                elif hw or prod:
                    dev['is_a7'] = False
                if ld.get('UniqueChipID') is not None:
                    try:
                        dev['ecid'] = f"{int(str(ld['UniqueChipID']), 0):016X}"
                    except ValueError:
                        pass
                dev['ios_version'] = ld.get('ProductVersion')
                dev['ios_build'] = ld.get('BuildVersion')
                dev['product_type'] = prod or None
                dev['device_name'] = ld.get('DeviceName')
                dev['mode'] = 'ios'
            else:
                dev['mode'] = 'sshrd' if _mux_probe(dev_id, 22) else 'ios'
        else:
            dev['mux_connected'] = False
            if _is_sshrd_serial(dev.get('serial')):
                dev['mode'] = 'sshrd'
            elif _is_normal_ios_usb(dev['port']):
                dev['mode'] = 'ios'
            else:
                dev['mode'] = 'restore'
            unmatched_native.append(dev)

    # Restore/SSHRD ramdisk lacks lockdownd and is hidden from usbmux ListDevices.
    if unmatched_native:
        sshrd_candidates = [d for d in unmatched_native if d['mode'] == 'sshrd']
        restore_candidates = [d for d in unmatched_native if d['mode'] == 'restore']
        candidates = sshrd_candidates or restore_candidates or unmatched_native
        open_ssh_ids = _find_mux_ssh_ids(seen_mux_ids, len(candidates))
        if open_ssh_ids:
            for dev, dev_id in zip(candidates, open_ssh_ids):
                dev['device_id'] = dev_id
                dev['mode'] = 'sshrd'
                dev['mux_connected'] = True
        if query_sshrd:
            for dev in unmatched_native:
                if dev['mode'] == 'sshrd' and dev['device_id'] is not None:
                    try:
                        live = live_identity(remote_shell(dev['device_id'])(IDENTITY_CMD, timeout=6))
                        dev['board'] = live['board']
                        dev['ecid'] = live['ecid']
                        dev['is_a7'] = dev['board'] is not None
                    except (subprocess.SubprocessError, ValueError, OSError):
                        pass
    return devs


def _one(items: list):
    if len(items) != 1:
        raise ValueError(tr(
            f'Expected 1 matching A7 device, found {len(items)}; specify --board, --port, --ecid, or --device-id',
            f'预期匹配 1 台 A7 设备，实际找到 {len(items)} 台，请通过 --board、--port、--ecid 或 --device-id 指定',
        ))
    return items[0]


def _matches(args, dev: dict) -> bool:
    for key in ('board', 'port', 'ecid'):
        wanted = getattr(args, key, None)
        if not wanted:
            continue
        actual = dev.get(key)
        if key == 'port' and actual is None and (getattr(args, 'ecid', None) or getattr(args, 'device_id', None)):
            continue
        if actual != wanted:
            return False
    return True


def boot_device(args) -> dict:
    return _one([d for d in usb_devices() if d['pid'] in BOOT_USB and d['board'] and _matches(args, d)])


def ssh_command(device_id: int, key: Path | None = None) -> list[str]:
    proxy = shlex.join([
        sys.executable, str(BOOT / 'usb_ssh.py'), '--proxy',
        '--device-id', str(device_id), '--port', '22',
    ])
    auth = (
        ['ssh', '-i', str(key), '-o', 'IdentitiesOnly=yes', '-o', 'BatchMode=yes']
        if key else
        [_sshpass_tool(), '-p', 'alpine', 'ssh']
    )
    return auth + [
        '-o', 'ProxyCommand=' + proxy,
        '-o', 'StrictHostKeyChecking=no',
        '-o', 'UserKnownHostsFile=/dev/null',
        '-o', 'LogLevel=ERROR',
        '-o', 'ConnectTimeout=5',
        'root@a7-usb',
    ]


def remote_shell(device_id: int, key: Path | None = None):
    command = ssh_command(device_id, key)

    def sh(code: str, data: bytes | None = None, timeout: float = 60) -> bytes:
        if not key:
            code = 'export PATH=/usr/bin:/bin:/usr/sbin:/sbin\nset -e\nset -o pipefail\n' + code
        io_kwargs = {'input': data} if data is not None else {'stdin': subprocess.DEVNULL}
        return subprocess.run(
            [*command, code], **io_kwargs, stdout=subprocess.PIPE, stderr=subprocess.PIPE,
            timeout=timeout, check=True,
        ).stdout

    return sh


def live_identity(raw: bytes) -> dict:
    lines = raw.splitlines()
    model = lines[0].decode().strip()
    value = re.search(rb'"unique-chip-id"\s*=\s*(?:\x1b\[[0-9;]*m)*<([\da-fA-F]+)>', raw)
    if not value:
        raise ValueError(tr('Failed to read unique-chip-id from device', '无法从设备读取 unique-chip-id'))
    bootargs = lines[-1].decode(errors='replace').strip() if len(lines) >= 3 else ''
    return {
        'board': board_for(model),
        'ecid': bytes.fromhex(value[1].decode())[::-1].hex().upper(),
        'bootargs': bootargs,
    }


def _mux_probe(device_id: int, tcp_port: int = 22) -> bool:
    try:
        with mux.connect_mux() as sock:
            sock.settimeout(2.0)
            reply = mux.request(sock, {
                'MessageType': 'Connect',
                'DeviceID': device_id,
                'PortNumber': socket.htons(tcp_port),
            })
            return reply.get('Number') == 0
    except (OSError, EOFError):
        return False


def usb_ssh_endpoints(args, port: str | None = None):
    target_port = port or getattr(args, 'port', None)
    device_id_filter = getattr(args, 'device_id', None)
    native = [d for d in usb_devices() if d['pid'] in NATIVE_USB and target_port in (None, d['port'])]
    seen_ids, matched_ports = set(), set()
    for item in mux_devices():
        props = item['Properties']
        if props.get('ConnectionType', 'USB') != 'USB' or device_id_filter not in (None, item['DeviceID']):
            continue
        location = props.get('LocationID')
        candidates = [d for d in native if (int(d['busnum']) << 16 | int(d['devnum'])) == location]
        if not candidates and props.get('SerialNumber'):
            candidates = [d for d in native if d['serial'] == props['SerialNumber']]
        if not candidates and len(native) == 1 and location is None:
            candidates = native
        if len(candidates) == 1:
            seen_ids.add(item['DeviceID'])
            matched_ports.add(candidates[0]['port'])
            yield item['DeviceID'], candidates[0]['port']
    # Restore/SSHRD devices lack lockdownd, so Linux usbmuxd hides them from ListDevices
    # while still accepting direct Connect requests by numeric DeviceID.
    unmatched = [d for d in native if d['port'] not in matched_ports]
    if not unmatched:
        return
    sshrd_unmatched = [d for d in unmatched if _is_sshrd_serial(d.get('serial'))]
    pool = sshrd_unmatched or unmatched
    inferred_port = pool[0]['port'] if len(pool) == 1 else None
    if device_id_filter is not None:
        if device_id_filter not in seen_ids:
            yield device_id_filter, inferred_port
        return
    for candidate_id in _find_mux_ssh_ids(seen_ids, len(pool), None):
        yield candidate_id, inferred_port


def _selected_usb(dev: dict):
    import usb.core
    found = usb.core.find(
        idVendor=0x05ac, idProduct=int(dev['pid'], 16),
        bus=int(dev['busnum']), address=int(dev['devnum']),
    )
    if found is None:
        raise RuntimeError(tr(
            f"USB device disconnected from port {dev['port']}",
            f"USB 设备已从端口 {dev['port']} 断开",
        ))
    return found


def monitor_native(seconds: float, port: str) -> dict:
    end = time.monotonic() + seconds
    while time.monotonic() < end:
        for device in transport.devices():
            if device['port'] == port and device['pid'] in ('12a8', '12ab'):
                return {'native_usb_seen': True, 'native_usb_device': device,
                        'kernel_execution_verified': True, 'full_system_boot_verified': False}
        time.sleep(.1)
    return {'native_usb_seen': False, 'kernel_execution_verified': False,
            'full_system_boot_verified': False}


def monitor(seconds: float, session: Path, *, port=None) -> dict:
    import usb.core
    import usb.util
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
