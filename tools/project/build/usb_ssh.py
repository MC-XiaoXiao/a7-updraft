"""Package a root USB SSH service and the existing N51 command environment."""
import argparse
import hashlib
import json
from pathlib import Path
import plistlib
import shutil
import struct
import tarfile

from project import ROOT
from project.build.context import BUILD, DEPS, RELEASE
from project.build.ios13 import trust_container
from project.build.signing import overlay_trustcache, sign_cache


JOB = 'System/Library/LaunchDaemons/org.n51.usb-ssh.plist'
MRM = RELEASE['launchd_cache'].lstrip('/')
PREFIX = 'usr/local/n51'
START = """#!/usr/local/n51/bin/bash
set -e
umask 077
mkdir -p /var/root/.ssh
key=$(cat /usr/local/n51/etc/usb-ssh/authorized_key)
public_key=$(cat /usr/local/n51/etc/usb-ssh/client_key.pub)
: >> /var/root/.ssh/authorized_keys
grep -Fv "$public_key" /var/root/.ssh/authorized_keys > /var/root/.ssh/authorized_keys.n51 ||
    [ "$?" -eq 1 ]
grep -Fqx "$key" /var/root/.ssh/authorized_keys.n51 ||
    printf '%s\\n' "$key" >> /var/root/.ssh/authorized_keys.n51
mv /var/root/.ssh/authorized_keys.n51 /var/root/.ssh/authorized_keys
profile='export PATH=/usr/local/n51/bin:/usr/local/n51/libexec:$PATH'
grep -Fqx "$profile" /var/root/.profile 2>/dev/null ||
    printf '%s\\n' "$profile" >> /var/root/.profile
host=/var/db/n51-usb-ssh-host-key
[ -s "$host" ] || /usr/local/n51/bin/dropbearkey -t ecdsa -s 256 -f "$host"
exec /usr/local/n51/bin/dropbear -F -E -s -p 127.0.0.1:22 \\
    -r "$host" -P /var/run/n51-usb-ssh.pid
"""
SESSION = """#!/usr/local/n51/bin/bash
export PATH=/usr/local/n51/bin:/usr/local/n51/libexec:/usr/bin:/bin:/usr/sbin:/sbin
export DYLD_LIBRARY_PATH=/usr/local/n51/lib
if [ -n "$SSH_ORIGINAL_COMMAND" ]; then
    exec /usr/local/n51/bin/bash -c "$SSH_ORIGINAL_COMMAND"
fi
exec /usr/local/n51/bin/bash -l
"""


def add_trust(boot, module, trust):
    previous = Path(boot['trustcache']).read_bytes()
    count, = struct.unpack_from('<I', previous)
    offsets = [*struct.unpack_from(f'<{count}I', previous, 4), len(previous)]
    modules = [previous[start:end] for start, end in zip(offsets, offsets[1:])]
    if module not in modules:
        modules.append(module)
    data = trust_container(modules)
    trust.write_bytes(data)
    boot['trustcache'] = str(trust)
    boot['assets']['boot.trustcache'] = hashlib.sha256(data).hexdigest()
    boot['full_system_boot_verified'] = False


def stage(directory, commands, archive, public_key):
    root = directory / 'root'
    prefix = root / PREFIX
    if commands is not None:
        for link in commands.rglob('*'):
            if link.is_symlink():
                (prefix / link.relative_to(commands)).unlink(missing_ok=True)
        shutil.copytree(commands, prefix, symlinks=True, dirs_exist_ok=True)
    extra = {
        'usr/local/bin/dropbear.orig': 'bin/dropbear',
        'usr/local/bin/dropbearkey': 'bin/dropbearkey',
        'usr/local/bin/dropbearconvert': 'bin/dropbearconvert',
        'usr/bin/scp': 'bin/scp',
        'usr/bin/ldid': 'bin/ldid',
        'usr/lib/libiosexec.1.dylib': 'lib/libiosexec.1.dylib',
        'usr/lib/libcrypto.3.dylib': 'lib/libcrypto.3.dylib',
        'usr/bin/which': 'bin/which',
        'usr/sbin/netstat': 'bin/netstat',
        'usr/libexec/sftp-server': 'libexec/sftp-server',
    }
    with tarfile.open(archive) as source:
        for name, relative in extra.items():
            target = prefix / relative
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_bytes(source.extractfile(name).read())
            target.chmod(0o755)
    config = prefix / 'etc/usb-ssh'
    config.mkdir(parents=True, exist_ok=True)
    key = public_key.read_bytes()
    (config / 'client_key.pub').write_bytes(key)
    (config / 'authorized_key').write_bytes(
        b'command="/usr/local/n51/bin/bash /usr/local/n51/sbin/usb-ssh-session" ' + key)
    start = prefix / 'sbin/usb-ssh-start'
    start.parent.mkdir(parents=True, exist_ok=True)
    start.write_text(START)
    start.chmod(0o755)
    session = start.with_name('usb-ssh-session')
    session.write_text(SESSION)
    session.chmod(0o755)
    # Dropbear runs even a forced command through root's login shell.
    shell = root / 'bin/sh'
    shell.parent.mkdir(exist_ok=True)
    shell.unlink(missing_ok=True)
    shell.symlink_to('../usr/local/n51/bin/bash')
    daemon = dict(
        Label='org.n51.usb-ssh',
        ProgramArguments=['/usr/local/n51/bin/bash', '/usr/local/n51/sbin/usb-ssh-start'],
        RunAtLoad=True, KeepAlive=True, UserName='root', POSIXSpawnType='Interactive',
        EnvironmentVariables=dict(
            PATH='/usr/local/n51/bin:/usr/local/n51/libexec:/usr/bin:/bin:/usr/sbin:/sbin',
            DYLD_LIBRARY_PATH='/usr/local/n51/lib', TERM='vt100'),
        StandardOutPath='/var/log/n51-usb-ssh.log',
        StandardErrorPath='/var/log/n51-usb-ssh.log')
    job = root / JOB
    job.parent.mkdir(parents=True, exist_ok=True)
    job.write_bytes(plistlib.dumps(daemon, sort_keys=False))
    return daemon


def build(directory, base_manifest, recovery_manifest, commands, archive, public_key, cache_path, signature_path):
    daemon = stage(directory, commands, archive, public_key)
    root = directory / 'root'
    cache = plistlib.loads(cache_path.read_bytes())
    cache['LaunchDaemons']['/' + JOB] = daemon
    data = plistlib.dumps(cache, fmt=plistlib.FMT_BINARY, sort_keys=False)
    target = root / MRM
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_bytes(data)
    target.with_suffix('.plist.sig').write_bytes(sign_cache(data, signature_path.read_bytes()))
    packed = directory / 'overlay.tar'
    files = {}
    with tarfile.open(packed, 'w', format=tarfile.USTAR_FORMAT) as output:
        for path in sorted(root.rglob('*')):
            name = str(path.relative_to(root))
            info = output.gettarinfo(str(path), arcname=name)
            info.uid = info.gid = 0
            info.uname, info.gname, info.mtime = 'root', 'wheel', 0
            if path.is_symlink():
                files[name] = dict(symlink=info.linkname)
                output.addfile(info)
            elif path.is_file():
                files[name] = dict(sha256=hashlib.sha256(path.read_bytes()).hexdigest(), mode=oct(info.mode))
                with path.open('rb') as stream:
                    output.addfile(info, stream)
            else:
                output.addfile(info)
    module, hashes = overlay_trustcache(packed)
    (directory / 'overlay.trustcache').write_bytes(module)
    boot = json.loads(base_manifest.read_text())
    recovery = json.loads(recovery_manifest.read_text())
    add_trust(boot, module, directory / 'boot.trustcache')
    add_trust(recovery, module, directory / 'recovery.trustcache')
    fallback = directory / 'recovery-boot-manifest.json'
    fallback.write_text(json.dumps(recovery, indent=2) + '\n')
    boot['fallback_manifest'] = str(fallback)
    boot['usb_ssh'] = dict(manifest=str(directory / 'manifest.json'), address='127.0.0.1:22')
    (directory / 'boot-manifest.json').write_text(json.dumps(boot, indent=2) + '\n')
    record = dict(overlay=str(packed), overlay_sha256=hashlib.sha256(packed.read_bytes()).hexdigest(),
                  source_archive=str(archive), source_sha256=hashlib.sha256(archive.read_bytes()).hexdigest(),
                  files=files, code_directories=hashes,
                  mrm_source_sha256=hashlib.sha256(cache_path.read_bytes()).hexdigest(),
                  mrm_signature_source_sha256=hashlib.sha256(signature_path.read_bytes()).hexdigest(),
                  public_key=str(public_key), installed=False, runtime_verified=False)
    (directory / 'manifest.json').write_text(json.dumps(record, indent=2) + '\n')
    return record


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--base-manifest', type=Path, required=True)
    parser.add_argument('--recovery-manifest', type=Path, required=True)
    parser.add_argument('--authorized-key', type=Path, required=True)
    parser.add_argument('--mrm-cache', type=Path, required=True)
    parser.add_argument('--mrm-signature', type=Path, required=True)
    parser.add_argument('--commands-root', type=Path,
                        default=BUILD / 'debug-shell/root/usr/local/n51')
    parser.add_argument('--ssh-tar', type=Path, default=DEPS / 'sshtars/ssh.tar.gz')
    parser.add_argument('--output-directory', type=Path, default=BUILD / 'usb-ssh')
    args = parser.parse_args(argv)
    directory = args.output_directory.resolve()
    if directory in (args.base_manifest.resolve().parent, args.recovery_manifest.resolve().parent):
        parser.error('use a separate output directory for the USB SSH package')
    record = build(directory, args.base_manifest, args.recovery_manifest, args.commands_root,
                   args.ssh_tar, args.authorized_key, args.mrm_cache, args.mrm_signature)
    print(record['overlay'])
    return 0
