"""Pongo control/bulk transport; preserve configuration and pace idle reads."""
from __future__ import annotations

import struct
import time
from pathlib import Path

import usb.core
import usb.util


class Pongo:
    def __init__(self, *, device=None):
        self.device = device if device is not None else usb.core.find(idVendor=0x05AC, idProduct=0x4141)
        if self.device is None:
            raise RuntimeError('PongoOS USB device is absent')
        if self.device.get_active_configuration().bConfigurationValue != 1:
            self.device.set_configuration(1)
        usb.util.claim_interface(self.device, 0)
        self.device.ctrl_transfer(0x21, 4, 0xffff, 0, b'', timeout=2000)

    def close(self):
        usb.util.dispose_resources(self.device)

    def read(self) -> bytes:
        return bytes(self.device.ctrl_transfer(0xa1, 1, 0, 0, 4096, timeout=2000))

    def command(self, command: str, wait: float = .4, *, log=None) -> bytes:
        if log is not None:
            log.write(('\n[Pongo command] ' + command + '\n').encode())
            log.flush()
        self.device.ctrl_transfer(0x21, 3, 0, 0, (command + '\n').encode(), timeout=5000)
        end = time.monotonic() + wait
        result = bytearray()
        while time.monotonic() < end:
            block = self.read()
            result.extend(block)
            if log is not None and block:
                log.write(block)
                log.flush()
            time.sleep(.025)
        return bytes(result)

    def upload(self, path: Path):
        data = path.read_bytes()
        self.device.ctrl_transfer(0x21, 1, 0, 0, struct.pack('<I', len(data)), timeout=3000)
        # Pongo receives exactly the announced size (rounded to 512). A full
        # transfer needs no extra ZLP: no OUT receive is armed after completion.
        # Keep each libusb request below Linux usbfs's per-request memory
        # budget while preserving one continuous device-side upload.
        for offset in range(0, len(data), 1024 * 1024):
            self.device.write(2, data[offset:offset + 1024 * 1024], timeout=120000)
        time.sleep(.1)
