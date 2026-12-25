"""Shared Mach-O inspection and external n61/n56 reconstruction toolchain helpers."""
from __future__ import annotations

import hashlib
import json
import mmap
from pathlib import Path
import plistlib
import shutil
import struct
import subprocess
import sys
import tarfile
import uuid

from project import ROOT
from project.dyld.image import commands
from project.dyld.slide import slide_range

SOURCES = json.loads((ROOT / 'tools/source-origins.json').read_text())['dyld_sources']
REFERENCE = SOURCES['n61-patcher']
EXTRACTOR_URL = SOURCES['DyldExtractor']['repository']
EXTRACTOR_COMMIT = SOURCES['DyldExtractor']['commit']
REFERENCE_URL = REFERENCE['repository']
REFERENCE_COMMIT = REFERENCE['commit']
REFERENCE_ID = '/'.join(REFERENCE_URL.removesuffix('.git').split('/')[-2:]) + '@' + REFERENCE_COMMIT
EXTRACTOR_PYTHON = ROOT / 'tools/venv/dyldextractor/bin/python3'


def extractor_python():
    return EXTRACTOR_PYTHON if EXTRACTOR_PYTHON.is_file() else sys.executable


def sha256(path: Path) -> str:
    with path.open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def layout(data, header=0):
    result = []
    for at, kind, _ in commands(data, header):
        if kind != 0x19:
            continue
        vm, size, file, length = struct.unpack_from('<4Q', data, at + 24)
        segment = dict(name=data[at + 8:at + 24].rstrip(b'\0').decode(), vm=vm,
                       size=size, file=file, length=length, sections=[])
        for i in range(struct.unpack_from('<I', data, at + 64)[0]):
            section = at + 72 + 80 * i
            address, count, offset = struct.unpack_from('<QQI', data, section + 32)
            segment['sections'].append(dict(name=data[section:section + 16].rstrip(b'\0').decode(),
                                            vm=address, size=count, file=offset))
        result.append(segment)
    return result


def file_offset(segments, address):
    segment = next(s for s in segments if s['vm'] <= address < s['vm'] + s['length'])
    return segment['file'] + address - segment['vm']


def identity(data, header=0):
    result = dict(dependencies=[])
    for at, kind, size in commands(data, header):
        if kind == 0x1b:
            result['uuid'] = str(uuid.UUID(bytes=bytes(data[at + 8:at + 24])))
        elif kind in (0xd, 0xc, 0x80000018, 0x8000001f, 0x80000023, 0x20):
            start = at + struct.unpack_from('<I', data, at + 8)[0]
            name = data[start:data.find(b'\0', start, at + size)].decode()
            if kind == 0xd:
                result['install_name'] = name
            else:
                result['dependencies'].append(dict(path=name, kind=kind))
    return result


def required_libraries(data, offset=0) -> list[str]:
    count, = struct.unpack_from('<I', data, offset + 16)
    pos = offset + 32
    libraries = []
    for _ in range(count):
        command, size = struct.unpack_from('<II', data, pos)
        if command in (0xc, 0x8000001f, 0x80000023):
            name = pos + struct.unpack_from('<I', data, pos + 8)[0]
            libraries.append(data[name:data.find(b'\0', name, pos + size)].decode())
        pos += size
    return libraries


def overlay_requested_images(overlay_tar: Path) -> list[str]:
    """Discover cache libraries referenced by Mach-O binaries and bundles in an overlay tar."""
    disk_paths: set[str] = set()
    needed: set[str] = set()
    bundles: list[str] = []
    with tarfile.open(overlay_tar) as archive:
        for member in archive:
            if not member.isfile():
                continue
            name = '/' + member.name.lstrip('/')
            with archive.extractfile(member) as stream:
                magic = stream.read(4)
                if magic == b'\xcf\xfa\xed\xfe':
                    disk_paths.add(name)
                    needed.update(required_libraries(magic + stream.read()))
                elif name.endswith('/Info.plist'):
                    try:
                        info = plistlib.loads(magic + stream.read())
                    except Exception:
                        continue
                    if isinstance(info, dict) and (executable := info.get('CFBundleExecutable')):
                        bundles.append(name.removesuffix('/Info.plist') + '/' + executable)
    return sorted((needed | set(bundles)) - disk_paths)


class Donor:
    def __init__(self, path):
        self.stream = path.open('rb')
        self.data = mmap.mmap(self.stream.fileno(), 0, access=mmap.ACCESS_READ)
        maps, count, images, number = struct.unpack_from('<4I', self.data, 16)
        self.maps = [struct.unpack_from('<3Q', self.data, maps + 32 * i) for i in range(count)]
        self.images = {}
        for i in range(number):
            vm, _, _, name, _ = struct.unpack_from('<3Q2I', self.data, images + 32 * i)
            self.images[self.data[name:self.data.find(b'\0', name)].decode()] = vm
        self.uuid = str(uuid.UUID(bytes=self.data[88:104]))
        slide, _ = slide_range(self.data)
        self.mask, self.add = struct.unpack_from('<2Q', self.data, slide + 24)

    def close(self):
        self.data.close()
        self.stream.close()

    def offset(self, address):
        vm, _, file = next(s for s in self.maps if s[0] <= address < s[0] + s[1])
        return file + address - vm

    def word(self, address):
        return struct.unpack_from('<I', self.data, self.offset(address))[0]

    def pointer(self, address):
        value, = struct.unpack_from('<Q', self.data, self.offset(address))
        value &= ~self.mask
        return value + self.add if value else 0

    def string(self, address):
        offset = self.offset(address)
        return self.data[offset:self.data.find(b'\0', offset)].decode()


def _segment_file_offset(segments, address):
    segment = next(item for item in segments if item['vm'] <= address < item['vm'] + item['filesize'])
    return segment['file'] + address - segment['vm']


def restore_branches(data, image_address, resolver, stubs):
    # Adapted from n61-patcher's prepare_branch_repair.fix_library (GPL-3.0).
    segments, destinations = stubs.library_stubs(data)
    branches, _ = stubs.out_of_image_branches(data)
    for address, target in branches:
        symbol, addend = resolver.symbol(image_address + target)
        if addend or symbol not in destinations:
            raise ValueError(f'Unresolved cross-image branch at {address:#x}')
        delta = destinations[symbol] - address
        if delta % 4 or not -(1 << 27) <= delta < (1 << 27):
            raise ValueError(f'Branch displacement out of range at {address:#x}')
        struct.pack_into('<I', data, _segment_file_offset(segments, address),
                         0x94000000 | ((delta >> 2) & 0x03ffffff))
    return len(branches)


def prepare_tools(reference, work, *, reference_commit=REFERENCE_COMMIT,
                  toolchain_path='patches/impl/rootfs/health_toolchain'):
    toolchain = reference / toolchain_path
    repository = reference / 'tools/DyldExtractor'
    for source, revision in ((reference, reference_commit), (repository, EXTRACTOR_COMMIT)):
        if subprocess.check_output(['git', '-C', source, 'rev-parse', 'HEAD'], text=True).strip() != revision:
            raise ValueError(f'Expected {source} at {revision}')
    extractor = work / 'extractor'
    extractor.mkdir()
    archive = work / 'extractor.tar'
    subprocess.run(['git', '-C', repository, 'archive', '-o', archive, EXTRACTOR_COMMIT], check=True)
    with tarfile.open(archive) as stream:
        stream.extractall(extractor, filter='data')
    subprocess.run(['patch', '-s', '-p1', '-i', toolchain / 'dyldextractor.patch'], cwd=extractor, check=True)
    return toolchain, extractor


def prepare_runtime_toolchain(toolchain, work):
    """Share the optional-ObjC reconstruction support across tool adapters."""
    shutil.copyfile(toolchain / 'runtime_libraries.py', work / 'runtime_libraries.py')
    patch = ROOT / 'patches/host/n61-runtime-optional-objc.patch'
    subprocess.run(['patch', '-s', '--batch', '-p1', '-i', patch], cwd=work, check=True)
