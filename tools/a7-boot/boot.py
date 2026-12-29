#!/usr/bin/env python3
"""A7 USB boot attempts using checkra1n 1337; success requires Pongo USB."""
from __future__ import annotations

import argparse
import ctypes
from datetime import datetime, timezone
import hashlib
import json
import math
import os
from pathlib import Path
import re
import signal
import shutil
import subprocess
import sys
import threading
import time

HERE = Path(__file__).resolve().parent
_PR_SET_PDEATHSIG = 1
_LIBC = None
if sys.platform == 'linux':
    try:
        _LIBC = ctypes.CDLL(None)
        _LIBC.prctl.argtypes = (ctypes.c_int, ctypes.c_ulong, ctypes.c_ulong, ctypes.c_ulong, ctypes.c_ulong)
        _LIBC.prctl.restype = ctypes.c_int
    except (OSError, AttributeError):
        _LIBC = None


def artifact(name: str) -> dict:
    info = json.loads((HERE / 'sources.json').read_text())['artifacts'][name].copy()
    local = HERE / 'local-artifacts.json'
    if name in ('Pongo-a7stock1.bin', 'Pongo-palera1n-usbfix-f7965441.bin', 'pongoterm', 'pongoterm-a7') and local.exists():
        info.update(json.loads(local.read_text())['artifacts'].get(name, {}))
    path = HERE / info['path']
    if not path.is_file():
        raise ValueError(f'Missing {path}; run ./project.sh device bootstrap')
    return info


def devices() -> list[dict[str, str]]:
    result = []
    for node in sorted(Path('/sys/bus/usb/devices').iterdir()):
        try:
            if (node / 'idVendor').read_text().strip() != '05ac':
                continue
            item = {'port': node.name, 'pid': (node / 'idProduct').read_text().strip()}
            for key in ('serial', 'product', 'busnum', 'devnum'):
                path = node / key
                item[key] = path.read_text().strip() if path.exists() else ''
            result.append(item)
        except OSError:
            continue  # Disconnect/re-enumeration during the snapshot.
    return result


def _child_setup(parent_pid: int, sig: int = signal.SIGKILL):
    def setup() -> None:
        if _LIBC is not None:
            _LIBC.prctl(_PR_SET_PDEATHSIG, sig, 0, 0, 0)
            if os.getppid() != parent_pid:
                os._exit(1)
    return setup


def _kill_group(proc: subprocess.Popen, sig: int) -> None:
    try:
        os.killpg(proc.pid, sig)
        return
    except (ProcessLookupError, PermissionError):
        pass
    try:
        proc.send_signal(sig)
    except ProcessLookupError:
        pass


def terminate(proc: subprocess.Popen, *, force: bool = False) -> None:
    if proc.poll() is not None:
        return
    interrupted: BaseException | None = None
    if not force:
        _kill_group(proc, signal.SIGINT)
        try:
            proc.wait(timeout=3)
            return
        except subprocess.TimeoutExpired:
            pass
        except BaseException as exc:
            interrupted = exc
    _kill_group(proc, signal.SIGKILL)
    while proc.poll() is None:
        try:
            proc.wait()
        except BaseException as exc:
            if interrupted is None:
                interrupted = exc
            _kill_group(proc, signal.SIGKILL)
    if interrupted is not None:
        raise interrupted


def boot(args: argparse.Namespace) -> int:
    port = getattr(args, 'target_port', None)

    def snapshot():
        current = devices()
        if port is None:
            return current
        # The uploader has no DFU selector. Never let it choose another DFU device.
        return [d for d in current if d['pid'] == '1227' or d['port'] == port]

    before = snapshot()
    targets = [d for d in before if d['pid'] in ('1227', '4141')]
    if len(targets) != 1:
        raise ValueError('Exactly one DFU/Pongo USB device is required')
    if port and (targets[0]['port'] != port or targets[0]['serial'] != args.target_serial):
        raise ValueError('Selected DFU identity changed before upload')
    if targets[0]['pid'] == '4141':
        print('Pongo USB is already present; use the shell command')
        return 0
    if not re.search(r'\bCPID:8960\b', targets[0]['serial']):
        raise ValueError('The DFU target is not A7 / CPID:8960')
    program = HERE / 'bin' / f'checkra1n-{args.version}'
    image = args.image.resolve()
    artifact(program.name)
    if not image.is_file():
        raise ValueError(f'Pongo image missing: {image}')
    stamp = datetime.now(timezone.utc).strftime('%Y%m%dT%H%M%S.%fZ')
    session = HERE / 'logs' / stamp
    session.mkdir(parents=True, exist_ok=False)
    shutil.copy2(image, session / 'Pongo.bin')
    command = [str(program), '-p', '-V', '-n', '-v', '-k', str(image),
               '-l', str(session / 'checkra1n-detail.log')]
    print(f'Logs: {session}', flush=True)
    report = {'command': command, 'image_sha256': hashlib.sha256(image.read_bytes()).hexdigest(),
              'before': before, 'pongo_usb_seen': False,
              'checkm8_logged': False, 'success': False, 'persistent_write_requested': False}
    deadline = time.monotonic() + args.timeout
    last_state = before
    pongo_since = None
    pongo_ready = False
    proc = None
    cancelled = False
    previous_handlers: dict[int, object] = {}

    def on_terminate(signum: int, _frame) -> None:
        nonlocal cancelled
        cancelled = True
        raise SystemExit(128 + signum)

    if threading.current_thread() is threading.main_thread():
        for sig_name in ('SIGTERM', 'SIGHUP'):
            sig = getattr(signal, sig_name, None)
            if sig is not None:
                prev = signal.getsignal(sig)
                if prev != signal.SIG_IGN:
                    previous_handlers[sig] = prev
                    signal.signal(sig, on_terminate)
    try:
        try:
            with (session / 'checkra1n.log').open('wb') as log:
                proc = subprocess.Popen(
                    command,
                    stdin=subprocess.DEVNULL,
                    stdout=log,
                    stderr=subprocess.STDOUT,
                    start_new_session=True,
                    preexec_fn=_child_setup(os.getpid()) if _LIBC is not None else None,
                )
                while time.monotonic() < deadline:
                    current = snapshot()
                    if current != last_state:
                        report.setdefault('usb_changes', []).append(current)
                        print(json.dumps(current, ensure_ascii=False), flush=True)
                        last_state = current
                    if any(d['pid'] == '4141' for d in current):
                        report['pongo_usb_seen'] = True
                        if pongo_since is None:
                            pongo_since = time.monotonic()
                        elif time.monotonic() - pongo_since >= 1:
                            pongo_ready = True
                            break  # Release the loader before starting a shell client.
                    else:
                        pongo_since = None
                    if proc.poll() is not None:
                        if report['pongo_usb_seen'] or time.monotonic() + 5 >= deadline:
                            break
                    if proc.poll() is not None and any(d['pid'] == '12a8' for d in current):
                        break
                    time.sleep(0.25)
        except BaseException:
            cancelled = True
            raise
        finally:
            if proc is not None:
                terminate(proc, force=cancelled or not pongo_ready)
                report['checkra1n_returncode'] = proc.returncode
            log_path = session / 'checkra1n.log'
            output = log_path.read_text(errors='replace') if log_path.is_file() else ''
            report['checkm8_logged'] = 'Checkmate!' in output
            report['after'] = snapshot()
            # A log saying "Booting PongoOS" only proves upload was attempted.
            report['success'] = any(d['pid'] == '4141' for d in report['after'])
            (session / 'result.json').write_text(json.dumps(report, indent=2) + '\n')
            print(json.dumps(report, indent=2), flush=True)
    finally:
        for sig, handler in previous_handlers.items():
            signal.signal(sig, handler)
    return 0 if report['success'] else 1


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest='command', required=True)
    setup = sub.add_parser('bootstrap', help='Download pinned loader and rebuild PongoOS USB tools')
    setup.add_argument('-j', '--jobs', type=int, default=4)
    sub.add_parser('status', help='Read Apple USB identities without opening devices')
    run = sub.add_parser('boot', help='Attempt A7 checkm8 and stop at a Pongo shell')
    run.add_argument('--timeout', type=float, default=60)
    run.add_argument('--version', choices=['0.1337.3', '0.1337.2'], default='0.1337.2')
    run.add_argument('--image', type=Path,
                     default=HERE / 'payloads/Pongo-a7stock1.bin')
    shell = sub.add_parser('shell', help='Open pongoterm on an existing Pongo USB device')
    shell.add_argument('--upstream', action='store_true',
                       help='Use the original client for comparison')
    args = parser.parse_args()
    try:
        if args.command == 'bootstrap':
            from bootstrap import prepare
            if args.jobs < 1:
                raise ValueError('Jobs must be positive')
            prepare(args.jobs)
            return 0
        if args.command == 'status':
            print(json.dumps(devices(), ensure_ascii=False, indent=2))
            return 0
        if args.command == 'shell':
            if len([d for d in devices() if d['pid'] == '4141']) != 1:
                raise ValueError('Exactly one Pongo USB device (05ac:4141) is required')
            client = 'pongoterm' if args.upstream else 'pongoterm-a7'
            program = HERE / 'bin' / client
            artifact(client)
            os.execv(str(program), [client, '-n'])
        if not math.isfinite(args.timeout) or not 1 <= args.timeout <= 300:
            raise ValueError('Timeout must be between 1 and 300 seconds')
        return boot(args)
    except (OSError, ValueError, KeyError, RuntimeError, subprocess.CalledProcessError) as error:
        print(f'Error: {error}', file=sys.stderr)
        return 2
    except KeyboardInterrupt:
        return 130


if __name__ == '__main__':
    raise SystemExit(main())
