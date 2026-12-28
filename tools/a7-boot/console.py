#!/usr/bin/env python3
"""Interactive user-mode shell over A7DebugUSB; leaves the kernel log streams intact."""
from __future__ import annotations
import argparse
import os
import re
import select
import struct
import sys
import termios
import time
import tty
import uuid
import usb.core
import usb.util

# XNU ptcwrite applies backpressure at TTYHOG - 2.
PTY_INPUT_LIMIT = 1024 - 2

class Console:
    def __init__(self, *, device=None):
        self.device = device if device is not None else usb.core.find(idVendor=0x05ac, idProduct=0x4142)
        if self.device is None:
            raise RuntimeError('A7DebugUSB device is not connected')
        # EP0 needs no interface claim; kernel_debug.py may capture logs concurrently.
        info = self.info()
        if not info[2]:
            self.close()
            raise RuntimeError('n51-usb-shell is not running in the booted system')
        self.input = info[4]
        self.output = info[5]

    def close(self):
        usb.util.dispose_resources(self.device)

    def info(self):
        info = struct.unpack('<7I', bytes(self.device.ctrl_transfer(0xc0, 0x44, 0, 0, 28, timeout=1000)))
        if info[:2] != (0x41375348, 1):
            raise RuntimeError('Unsupported A7 shell protocol')
        return info

    def read(self):
        info = self.info()
        if not info[2]:
            raise RuntimeError('Device shell disconnected')
        count = min(4096, (info[6] - self.output) & 0xffffffff)
        if not count:
            return b''
        data = bytes(self.device.ctrl_transfer(0xc0, 0x46, self.output & 0xffff,
                    self.output >> 16, count, timeout=1000))
        self.output = (self.output + len(data)) & 0xffffffff
        self.device.ctrl_transfer(0x40, 0x47, self.output & 0xffff, self.output >> 16, b'', timeout=1000)
        return data

    def write(self, data):
        # OUT is sequence-addressed. A failed status stage can be retried.
        info = self.info()
        room = 65536 - ((info[4] - info[3]) & 0xffffffff)
        data = data[:min(4096, room)]
        if data:
            self.device.ctrl_transfer(0x40, 0x45, self.input & 0xffff, self.input >> 16, data, timeout=1000)
            self.input = (self.input + len(data)) & 0xffffffff
        return len(data)

    def execute(self, command, timeout):
        nonce = uuid.uuid4().hex.encode()
        begin = b'__N51_BEGIN_' + nonce + b'__'
        end = b'__N51_END_' + nonce + b'__'
        setup = b"stty -echo -onlcr; "
        script = (b"printf '\\n" + begin + b"\\n'; (\n" + command.encode()
                  + b"\n); n51_rc=$?; printf '\\n" + end + b"%d\\n' \"$n51_rc\"")
        pending = setup + script + b"\n"
        ready = None
        if len(pending) > PTY_INPUT_LIMIT:
            # Readline can duplicate input across PTY writes. Keep the interactive
            # shell's editing mode intact and send the batch to a separate reader.
            ready = b'__N51_READY_' + nonce + b'__'
            pending = (setup + b"printf '\\n" + ready + b"\\n'; "
                       + b"bash --noprofile --norc --noediting -s\n")
        received = bytearray()
        deadline = time.monotonic() + timeout
        expression = re.compile(rb'\n' + end + rb'(\d+)\r?\n')
        started = False
        while time.monotonic() < deadline:
            received.extend(self.read())
            if pending:
                pending = pending[self.write(pending):]
            if ready and b'\n' + ready + b'\n' in received:
                ready = None
                received.clear()
                pending = script + b"; exit\n"
            if not started:
                position = received.find(b'\n' + begin + b'\n')
                if position >= 0:
                    del received[:position + len(begin) + 2]
                    started = True
            if started:
                match = expression.search(received)
                if match:
                    sys.stdout.buffer.write(received[:match.start()])
                    return int(match[1])
            time.sleep(.005)
        if started:
            sys.stdout.buffer.write(received)
        raise TimeoutError('Device command did not finish before --timeout')

    def interactive(self):
        fd = sys.stdin.fileno()
        original = termios.tcgetattr(fd) if os.isatty(fd) else None
        pending = b''
        try:
            if original:
                tty.setraw(fd)
            while True:
                data = self.read()
                if data:
                    sys.stdout.buffer.write(data); sys.stdout.buffer.flush()
                if pending:
                    pending = pending[self.write(pending):]
                if select.select([fd], [], [], .005)[0]:
                    data = os.read(fd, 4096)
                    if not data:
                        return 0
                    # Ctrl-] detaches the host, leaving the device shell alive.
                    if b'\x1d' in data:
                        return 0
                    pending += data
        finally:
            if original:
                termios.tcsetattr(fd, termios.TCSADRAIN, original)

def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('-c', '--command', help='execute one shell command and return its status')
    parser.add_argument('--timeout', type=float, default=60)
    args = parser.parse_args(argv)
    console = Console()
    try:
        return console.execute(args.command, args.timeout) if args.command is not None else console.interactive()
    finally:
        console.close()

if __name__ == '__main__':
    raise SystemExit(main())
