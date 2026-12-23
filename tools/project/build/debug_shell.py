"""Build the USB shell bridge and a small SSHRD-derived command overlay."""
from __future__ import annotations
import argparse
import hashlib
import json
from pathlib import Path
import plistlib
import shutil
import struct
import subprocess
import sys
import tarfile
from project import ROOT
from project.build.context import BUILD, DEPS, RELEASE, SDK_SOURCE
from project.build.ios13 import trust_container
from project.build.signing import overlay_trustcache, sign_cache, sign_entitlement


def build(directory: Path, archive: Path, boot_assets: Path | None,
          mrm_cache: Path | None = None, mrm_signature: Path | None = None):
    directory.mkdir(parents=True, exist_ok=True)
    overlay = directory / 'root'
    binaries = overlay / 'usr/local/n51/bin'
    libraries = overlay / 'usr/local/n51/lib'
    binaries.mkdir(parents=True, exist_ok=True)
    libraries.mkdir(parents=True, exist_ok=True)
    commands = ('bin/bash bin/sh bin/cat bin/ls bin/cp bin/chmod bin/stty bin/date bin/dd bin/kill '
                'bin/launchctl usr/bin/grep usr/bin/sed usr/bin/head usr/bin/tail usr/bin/find '
                'usr/bin/stat usr/bin/wc usr/bin/du usr/bin/id usr/bin/uname usr/bin/xxd '
                'usr/bin/hexdump usr/bin/plconvert usr/bin/tar usr/bin/gzip usr/bin/gunzip '
                'usr/bin/killall usr/bin/sqlite3 usr/bin/binbag usr/sbin/sysctl usr/sbin/ioreg '
                'usr/sbin/kextstat').split()
    with tarfile.open(archive) as source:
        for name in [*commands, 'usr/lib/libncurses.5.4.dylib', 'usr/lib/libplist-2.0.3.dylib']:
            target = (libraries if name.startswith('usr/lib/') else binaries) / Path(name).name
            target.write_bytes(source.extractfile(name).read())
            target.chmod(0o755)
    for name in 'ps mkdir mv rm ln sort tr mount df dmesg readlink reboot stackshot'.split():
        target = binaries / name
        if not target.exists(): target.symlink_to('binbag')
    linker = shutil.which('ld64.lld')
    if not linker: raise RuntimeError('ld64.lld is required for iOS SDK stub libraries')
    compiler = ROOT / 'tools/prefix/bin/clang-arm64'
    sdk = SDK_SOURCE
    source = ROOT / 'tools/a7-boot/shell'
    version = RELEASE['version']
    common = [str(compiler), '-isysroot', str(sdk), '-O2', '-Wall', '-Wextra', '-Werror',
              '-Wno-fuse-ld-path', '-fuse-ld=' + linker,
              f'-Wl,-platform_version,ios,{version},{version},-adhoc_codesign', '-framework', 'CoreFoundation']
    subprocess.run([*common, '-I', str(source / 'include'),
        '-I', str(ROOT / 'drivers/usb/A7DebugUSB'), '-framework', 'IOKit', '-lutil',
        str(source / 'n51-usb-shell.c'), '-o', str(binaries / 'n51-usb-shell')], check=True)
    subprocess.run([*common, str(source / 'n51-dm-status.c'), '-o', str(binaries / 'n51-dm-status')], check=True)
    subprocess.run([*common, str(source / 'n51-activation-status.c'), '-o', str(binaries / 'n51-activation-status')], check=True)
    subprocess.run([*common, '-I', str(source / 'include'),
        '-framework', 'IOKit', '-lIOAccessoryManager', str(source / 'n51-usb-power.c'),
        '-o', str(binaries / 'n51-usb-power')], check=True)
    for name, client in [('n51-usb-shell', 'A7DebugUSBUserClient'),
                         ('n51-usb-power', 'IOAccessoryManagerUserClient')]:
        sign_entitlement(binaries / name, {
            'com.apple.security.iokit-user-client-class': [client]},
            der=int(RELEASE['version'].split('.')[0]) >= 15)
    daemon = overlay / 'System/Library/LaunchDaemons/org.n51.usb-shell.plist'
    daemon.parent.mkdir(parents=True, exist_ok=True)
    daemon.write_bytes(plistlib.dumps(dict(Label='org.n51.usb-shell',
        ProgramArguments=['/usr/local/n51/bin/n51-usb-shell'], RunAtLoad=True, KeepAlive=True,
        POSIXSpawnType='Interactive',
        StandardOutPath='/var/log/n51-usb-shell.log', StandardErrorPath='/var/log/n51-usb-shell.log')))
    power_daemon = daemon.with_name('org.n51.usb-power.plist')
    power_daemon.write_bytes(plistlib.dumps(dict(Label='org.n51.usb-power',
        ProgramArguments=['/usr/local/n51/bin/n51-usb-power'], RunAtLoad=True, KeepAlive=True,
        StandardOutPath='/var/log/n51-usb-power.log', StandardErrorPath='/var/log/n51-usb-power.log')))
    packed_paths = ['usr/local/n51', 'System/Library/LaunchDaemons/org.n51.usb-shell.plist',
                    'System/Library/LaunchDaemons/org.n51.usb-power.plist']
    if mrm_cache:
        cache = plistlib.loads(mrm_cache.read_bytes())
        cache['LaunchDaemons']['/System/Library/LaunchDaemons/org.n51.usb-shell.plist'] = plistlib.loads(daemon.read_bytes())
        cache['LaunchDaemons']['/System/Library/LaunchDaemons/org.n51.usb-power.plist'] = plistlib.loads(power_daemon.read_bytes())
        data = plistlib.dumps(cache, fmt=plistlib.FMT_BINARY, sort_keys=False)
        name = RELEASE['launchd_cache'].lstrip('/')
        target = overlay / name
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(data)
        target.with_suffix('.plist.sig').write_bytes(sign_cache(data, mrm_signature.read_bytes()))
        packed_paths.extend((name, name + '.sig'))
    packed = directory / 'overlay.tar'
    with tarfile.open(packed, 'w') as target:
        def ownership(info):
            info.uid = info.gid = 0; info.uname = 'root'; info.gname = 'wheel'
            return info
        for name in packed_paths:
            target.add(overlay / name, arcname=name, filter=ownership)
    module, files = overlay_trustcache(packed)
    trust = directory / 'overlay.trustcache'; trust.write_bytes(module)
    report = dict(archive=str(archive), source_sha256=hashlib.sha256(archive.read_bytes()).hexdigest(),
                  overlay=str(packed), trustcache=str(trust), code_directories=files,
                  launchd_cache_prepared=mrm_cache is not None,
                  installed=False, runtime_verified=False)
    if mrm_cache:
        report['mrm_source'] = str(mrm_cache)
        report['mrm_source_sha256'] = hashlib.sha256(mrm_cache.read_bytes()).hexdigest()
        report['mrm_signature_source_sha256'] = hashlib.sha256(mrm_signature.read_bytes()).hexdigest()
    if boot_assets:
        manifest_path = boot_assets / 'boot-manifest.json'
        manifest = json.loads(manifest_path.read_text())
        original = (boot_assets / 'boot.trustcache').read_bytes()
        count, = struct.unpack_from('<I', original)
        offsets = list(struct.unpack_from('<' + 'I' * count, original, 4)) + [len(original)]
        modules = [original[offsets[i]:offsets[i+1]] for i in range(count)]
        modules = [m for m in modules if m[4:20] != module[4:20]] + [module]
        combined = trust_container(modules)
        (boot_assets / 'boot.trustcache').write_bytes(combined)
        manifest['assets']['boot.trustcache'] = hashlib.sha256(combined).hexdigest()
        manifest['debug_shell_overlay'] = str(packed)
        manifest_path.write_text(json.dumps(manifest, indent=2) + '\n')
        report['boot_assets'] = str(boot_assets)
    (directory / 'manifest.json').write_text(json.dumps(report, indent=2) + '\n')
    print(json.dumps(report, indent=2))

def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output-directory', type=Path, default=BUILD / 'debug-shell')
    parser.add_argument('--sshrd-overlay', type=Path, default=DEPS / 'sshtars/ssh.tar.gz')
    parser.add_argument('--boot-assets', type=Path, help='add the overlay trust module to an existing USB boot bundle')
    parser.add_argument('--mrm-cache', type=Path, help='merge the job into a readback of the target launchd MRM cache')
    parser.add_argument('--mrm-signature', type=Path, help='matching detached signature from the target System volume')
    args = parser.parse_args(argv)
    if bool(args.mrm_cache) != bool(args.mrm_signature):
        parser.error('--mrm-cache and --mrm-signature must be supplied together')
    build(args.output_directory.resolve(), args.sshrd_overlay.resolve(),
          args.boot_assets.resolve() if args.boot_assets else None,
          args.mrm_cache, args.mrm_signature)
    return 0
