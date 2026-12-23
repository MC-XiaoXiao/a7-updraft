"""Build the N51 camera overlay from drivers/camera/Build.json and merge trustcache."""
import argparse
import hashlib
import io
import json
from pathlib import Path
import plistlib
import struct
import tarfile

from project import ROOT
from project.build.binary_patch import sign
from project.build.context import BUILD, RELEASE, firmware_input
from project.build.ios13 import trust_container
from project.build.programs import build_programs
from project.build.signing import overlay_trustcache
from project.gpu.kernel_abi import MachO

MANIFEST = ROOT / 'drivers/camera/Build.json'
DONOR = firmware_input(Path(RELEASE['build'] or RELEASE['version']) / RELEASE['mother_board'] / 'camera')


def _inject_dylib(source: Path, target: Path, dependency: str) -> None:
    original = MachO(source)
    data = bytearray(original.data)
    commands, command_bytes = struct.unpack_from('<2I', data, 16)
    end = 32 + command_bytes
    name = dependency.encode() + b'\0'
    size = (24 + len(name) + 7) & ~7
    first_section = min(section['offset'] for section in original.sections if section['offset'])
    assert end + size <= first_section
    command = struct.pack('<6I', 0xc, size, 24, 0, 0, 0) + name
    data[end:end + size] = command + bytes(size - len(command))
    struct.pack_into('<2I', data, 16, commands + 1, command_bytes + size)
    target.write_bytes(data)
    sign(target)
    target.chmod(0o755)


def build(directory, boot, mediaserverd, launchd_plist):
    directory.mkdir(parents=True, exist_ok=True)
    vendor_dir = directory / 'h6-vendor'
    built, _ = build_programs(MANIFEST, vendor_dir)
    vendor = built['N51H6Vendor.dylib']
    vendor_hash = hashlib.sha256(vendor.read_bytes()).hexdigest()[:12]
    dependency = f'/usr/lib/N51H6Vendor-{vendor_hash}.dylib'
    server = vendor_dir / 'mediaserverd-camera'
    _inject_dylib(mediaserverd, server, dependency)

    server_hash = hashlib.sha256(server.read_bytes()).hexdigest()[:12]
    job = plistlib.loads(launchd_plist.read_bytes())
    job['ProgramArguments'][0] = f'/usr/local/n51/bin/mediaserverd-camera-{server_hash}'
    (vendor_dir / 'com.apple.mediaserverd.camera.plist').write_bytes(plistlib.dumps(job))

    overlay = json.loads(MANIFEST.read_text())['overlay']
    config = MANIFEST.parent / overlay['config']
    paths = [
        (config, overlay['config_target'], 0o644),
        (vendor, dependency.lstrip('/'), 0o755),
        (server, 'usr/sbin/mediaserverd', 0o755),
    ]
    archive = directory / 'camera-system-overlay.tar'
    files = {}
    with tarfile.open(archive, 'w', format=tarfile.USTAR_FORMAT) as tar:
        for source, name, mode in paths:
            data = source.read_bytes()
            entry = tarfile.TarInfo(name)
            entry.mode, entry.size = mode, len(data)
            tar.addfile(entry, io.BytesIO(data))
            files[name] = hashlib.sha256(data).hexdigest()

    module, signatures = overlay_trustcache(archive)
    previous = Path(boot['trustcache']).read_bytes()
    count, = struct.unpack_from('<I', previous)
    offsets = [*struct.unpack_from(f'<{count}I', previous, 4), len(previous)]
    modules = [previous[a:b] for a, b in zip(offsets, offsets[1:])]
    if module not in modules:
        modules.append(module)
    combined = trust_container(modules)
    trust = directory / 'boot.trustcache'
    trust.write_bytes(combined)
    package = {'archive': str(archive), 'archive_sha256': hashlib.sha256(archive.read_bytes()).hexdigest(),
               'files': files, 'code_directories': signatures}
    boot['trustcache'] = str(trust)
    boot['assets']['boot.trustcache'] = hashlib.sha256(combined).hexdigest()
    boot['camera_system_overlay'] = package
    boot['full_system_boot_verified'] = False
    (directory / 'boot-manifest.json').write_text(json.dumps(boot, indent=2) + '\n')
    return package


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--base-manifest', type=Path, required=True)
    parser.add_argument('--mediaserverd', type=Path, default=DONOR / 'mediaserverd')
    parser.add_argument('--launchd-plist', type=Path, default=DONOR / 'launchd.plist')
    parser.add_argument('--output-directory', type=Path, default=BUILD / 'camera-firmware')
    args = parser.parse_args(argv)
    directory = args.output_directory.resolve()
    if args.base_manifest.resolve().parent == directory:
        parser.error('use a separate output directory for the camera firmware')
    boot = json.loads(args.base_manifest.read_text())
    boot['base_manifest'] = str(args.base_manifest.resolve())
    package = build(directory, boot, args.mediaserverd, args.launchd_plist)
    print(json.dumps(package, indent=2))
    return 0
