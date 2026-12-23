"""Build the entitled native bindfs helper for runtime System directory mounts."""
import argparse
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import sys
import tarfile

from project import ROOT
from project.build.context import BUILD, SDK_SOURCE
from project.build.signing import overlay_trustcache, sign_entitlement
from project.build.releases import ios_profile


def build(directory):
    directory.mkdir(parents=True, exist_ok=True)
    root = directory / 'root'
    binary = root / 'usr/local/a7/bin/a7-system'
    binary.parent.mkdir(parents=True, exist_ok=True)
    version = ios_profile()['version']
    subprocess.run([
        str(ROOT / 'tools/prefix/bin/clang-arm64'), '-isysroot', str(SDK_SOURCE),
        '-O2', '-Wall', '-Wextra', '-Werror', '-Wno-fuse-ld-path',
        '-fuse-ld=' + shutil.which('ld64.lld'),
        f'-Wl,-platform_version,ios,{version},{version},-adhoc_codesign',
        str(ROOT / 'tools/a7-boot/runtime_system.c'), '-o', str(binary)
    ], check=True)
    permissions = {'com.apple.private.bindfs-allow': True}
    sign_entitlement(binary, permissions, der=int(version.split('.')[0]) >= 15)
    archive = directory / 'overlay.tar'
    with tarfile.open(archive, 'w') as output:
        info = output.gettarinfo(str(binary), arcname=str(binary.relative_to(root)))
        info.uid = info.gid = 0
        info.uname, info.gname = 'root', 'wheel'
        with binary.open('rb') as source:
            output.addfile(info, source)
    module, hashes = overlay_trustcache(archive)
    (directory / 'overlay.trustcache').write_bytes(module)
    report = dict(binary=str(binary), sha256=hashlib.sha256(binary.read_bytes()).hexdigest(),
                  entitlements=permissions, code_directories=hashes, archive=str(archive))
    (directory / 'manifest.json').write_text(json.dumps(report, indent=2) + '\n')
    return report


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output-directory', type=Path, default=BUILD / 'runtime-system')
    args = parser.parse_args(argv)
    print(json.dumps(build(args.output_directory.resolve()), indent=2))
    return 0
