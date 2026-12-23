#!/usr/bin/env python3
"""SSH over native usbmux; supports restore devices without lockdownd."""
import argparse
import os
from pathlib import Path
import plistlib
import select
import shlex
import socket
import struct
import subprocess
import sys


def receive(sock, size):
    data = bytearray()
    while len(data) < size:
        part = sock.recv(size - len(data))
        if not part:
            raise EOFError('usbmux connection closed')
        data.extend(part)
    return bytes(data)


def request(sock, message):
    payload = plistlib.dumps(dict(ProgName='A7-USB-SSH', **message))
    sock.sendall(struct.pack('<IIII', len(payload) + 16, 1, 8, 1) + payload)
    length, _, _, _ = struct.unpack('<IIII', receive(sock, 16))
    return plistlib.loads(receive(sock, length - 16))


def connect_mux():
    sock = socket.socket(socket.AF_UNIX)
    sock.connect(os.environ.get('A7_USBMUX_SOCKET', '/var/run/usbmuxd'))
    return sock


def proxy(device_id, port):
    with connect_mux() as sock:
        reply = request(sock, dict(MessageType='Connect', DeviceID=device_id,
                                   PortNumber=socket.htons(port)))
        if reply['Number']:
            raise RuntimeError(f'usbmux Connect failed: {reply}')
        inputs = [sock, sys.stdin.buffer]
        while True:
            ready, _, _ = select.select(inputs, [], [])
            if sock in ready:
                data = sock.recv(65536)
                if not data:
                    return
                sys.stdout.buffer.write(data)
                sys.stdout.buffer.flush()
            if sys.stdin.buffer in ready:
                data = os.read(sys.stdin.fileno(), 65536)
                if data:
                    sock.sendall(data)
                else:
                    sock.shutdown(socket.SHUT_WR)
                    inputs.remove(sys.stdin.buffer)


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    target = parser.add_mutually_exclusive_group(required=True)
    target.add_argument('--device-id', type=int, help='current usbmux DeviceID (also works in SSHRD)')
    target.add_argument('--udid', help='native USB device serial/UDID')
    target.add_argument('--list', action='store_true', help='list devices published by usbmuxd')
    parser.add_argument('--port', type=int, default=22, help='device TCP port')
    parser.add_argument('-i', '--identity', type=Path)
    parser.add_argument('--known-hosts', type=Path)
    parser.add_argument('--host-key-alias', default='a7-usb')
    parser.add_argument('-c', '--command', help='remote shell command; omit for an interactive terminal')
    parser.add_argument('--proxy', action='store_true', help=argparse.SUPPRESS)
    args = parser.parse_args(argv)
    if args.list or args.udid:
        with connect_mux() as sock:
            devices = request(sock, dict(MessageType='ListDevices'))['DeviceList']
        if args.list:
            for device in devices:
                print(device['DeviceID'], device['Properties']['SerialNumber'])
            return 0
        args.device_id = next(device['DeviceID'] for device in devices
                              if device['Properties']['SerialNumber'] == args.udid)
    if args.proxy:
        proxy(args.device_id, args.port)
        return 0
    proxy_command = [sys.executable, str(Path(__file__).resolve()), '--proxy',
                     '--device-id', str(args.device_id), '--port', str(args.port)]
    command = ['ssh', '-o', 'ProxyCommand=' + shlex.join(proxy_command),
               '-o', 'HostKeyAlias=' + args.host_key_alias]
    if args.identity:
        command.extend(['-i', str(args.identity)])
    if args.known_hosts:
        command.extend(['-o', 'UserKnownHostsFile=' + str(args.known_hosts)])
    command.extend(['-T' if args.command else '-t', 'root@' + args.host_key_alias])
    if args.command:
        command.append(args.command)
    return subprocess.call(command)


if __name__ == '__main__':
    sys.exit(main())
