"""Build a mother-device SSH root image from its restore ramdisk and SSHRD overlay."""
from __future__ import annotations

import argparse
import gzip
import hashlib
import json
from pathlib import Path
import plistlib
import struct
import subprocess
import tarfile
import zipfile

from project import ROOT
from project.build.context import BUILD, DEPS, RELEASE
from project.build.signing import code_directory_hashes, overlay_trustcache


def main(argv=None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--ipsw', type=Path, required=True)
    parser.add_argument('--device-class', default=RELEASE['mother_board'])
    parser.add_argument('--ssh-tar', type=Path,
                        default=DEPS / 'sshtars/ssh.tar.gz')
    parser.add_argument('--tools-directory', type=Path,
                        default=DEPS / 'sshrd/Linux')
    parser.add_argument('--output-directory', type=Path,
                        default=BUILD / 'sshrd')
    args = parser.parse_args(argv)
    output = args.output_directory.resolve()
    output.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(args.ipsw) as archive:
        manifest = plistlib.loads(archive.read('BuildManifest.plist'))
        identity = next(item for item in manifest['BuildIdentities']
                        if item['Info']['DeviceClass'] == args.device_class
                        and item['Info']['RestoreBehavior'] == 'Erase')
        components = {key: identity['Manifest'][key]['Info']['Path']
                      for key in ('RestoreRamDisk', 'RestoreTrustCache')}
        for key, name in components.items():
            packed = output / (key + '.im4p')
            packed.write_bytes(archive.read(name))
            unpacked = output / ('ramdisk.dmg' if key == 'RestoreRamDisk' else 'restore.trustcache')
            subprocess.run([str(args.tools_directory / 'img4'), '-i', str(packed),
                            '-o', str(unpacked)], check=True)
    overlay = output / 'ssh.tar'
    overlay.write_bytes(gzip.decompress(args.ssh_tar.read_bytes())
                        if args.ssh_tar.suffix == '.gz' else args.ssh_tar.read_bytes())
    # Keep the stock restore cache and add the exact overlay CodeDirectories.
    stock = (output / 'restore.trustcache').read_bytes()
    extra, trusted_files = overlay_trustcache(overlay)
    second = (12 + len(stock) + 3) & ~3
    trustcache = output / 'boot.trustcache'
    trustcache.write_bytes(struct.pack('<III', 2, 12, second) + stock
                           + bytes(second - 12 - len(stock)) + extra)
    image = output / 'ramdisk.dmg'
    with (output / 'ramdisk-build.log').open('w') as log:
        # Pongo's USB upload buffer accepts at most 128 MiB.
        for operation in (['grow', '133169152'], ['untar', str(overlay)]):
            subprocess.run([str(args.tools_directory / 'hfsplus'), str(image), *operation],
                           stdout=log, stderr=subprocess.STDOUT, check=True)
    record = {'ipsw': str(args.ipsw), 'device_class': args.device_class,
              'build': manifest['ProductBuildVersion'], 'components': components,
              'overlay': str(args.ssh_tar),
              'overlay_sha256': hashlib.sha256(args.ssh_tar.read_bytes()).hexdigest(),
              'image': str(image), 'image_sha256': hashlib.sha256(image.read_bytes()).hexdigest(),
              'boot_trustcache': str(trustcache),
              'boot_trustcache_sha256': hashlib.sha256(trustcache.read_bytes()).hexdigest(),
              'overlay_trusted_files': trusted_files, 'userland_verified': False}
    (output / 'ramdisk-manifest.json').write_text(json.dumps(record, indent=2) + '\n')
    print(json.dumps(record, indent=2))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
