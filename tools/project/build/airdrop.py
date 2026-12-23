"""Package the WirelessProximity service in N51's legacy Bluetooth daemon."""
import argparse
import json
from pathlib import Path
import shutil
import tarfile

from project import ROOT
from project.build import binary_patch
from project.build.context import BUILD, PATCH_DIR, SDK_SOURCE
from project.build.programs import build_programs
from project.build.signing import overlay_trustcache
from project.build.usb_ssh import add_trust


MANIFEST = ROOT / 'drivers/bluetooth/Build.json'
PROFILE = PATCH_DIR / 'bluetoothd-xpc-compat.json'
PROXIMITY_PROFILE = PATCH_DIR / 'bluetoothd-wireless-proximity.json'
HOST_PATH = 'usr/lib/libN51WirelessProximity.dylib'
DAEMON_PATH = 'usr/sbin/bluetoothd'


def link_proximity_host(daemon):
    binary_patch.apply_profile(daemon, daemon, PROXIMITY_PROFILE)


def build(directory, donor, sdk, base_manifest):
    root = directory / 'root'
    daemon = root / DAEMON_PATH
    host = root / HOST_PATH
    host.parent.mkdir(parents=True, exist_ok=True)
    built, _ = build_programs(MANIFEST, directory / 'built', sdk=sdk)
    shutil.copyfile(built['libN51WirelessProximity.dylib'], host)
    host.chmod(0o644)
    binary_patch.apply_profile(donor, daemon, PROFILE)
    link_proximity_host(daemon)

    overlay = directory / 'overlay.tar'
    with tarfile.open(overlay, 'w', format=tarfile.USTAR_FORMAT) as archive:
        for path in (daemon, host):
            entry = archive.gettarinfo(str(path), arcname=str(path.relative_to(root)))
            entry.uid = entry.gid = entry.mtime = 0
            entry.uname, entry.gname = 'root', 'wheel'
            with path.open('rb') as stream:
                archive.addfile(entry, stream)
    module, hashes = overlay_trustcache(overlay)
    (directory / 'overlay.trustcache').write_bytes(module)

    boot = json.loads(base_manifest.read_text())
    add_trust(boot, module, directory / 'boot.trustcache')
    boot['airdrop'] = dict(overlay=str(overlay), code_directories=hashes)
    manifest = directory / 'boot-manifest.json'
    manifest.write_text(json.dumps(boot, indent=2) + '\n')
    return manifest


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--base-manifest', type=Path, required=True)
    parser.add_argument('--bluetoothd', type=Path, default=ROOT / 'boards/apple/n51ap/resources/ios12/bluetoothd')
    parser.add_argument('--sdk', type=Path, default=SDK_SOURCE)
    parser.add_argument('--output-directory', type=Path, default=BUILD / 'airdrop')
    args = parser.parse_args(argv)
    directory = args.output_directory.resolve()
    if directory == args.base_manifest.resolve().parent:
        parser.error('use a separate output directory for the AirDrop package')
    print(build(directory, args.bluetoothd, args.sdk, args.base_manifest))
    return 0
