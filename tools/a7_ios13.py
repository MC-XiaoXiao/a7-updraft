#!/usr/bin/env python3
"""Offline iOS 13 assembly, SSHRD installation and USB boot for registered A7 boards."""
import argparse
import contextlib
import hashlib
import io
import json
from pathlib import Path
import plistlib
import re
import shlex
import shutil
import socket
import struct
import subprocess
import sys
import tarfile
import tempfile
import time
import uuid
from zipfile import ZipFile

from project import ROOT
from project.build import context, ios13, releases, rootfs, signing

BOOT = ROOT / 'tools/a7-boot'
LOCAL = ROOT / 'local'
LEGACY = LOCAL / 'ipad4-7-ios15'
IMG4 = context.DEPS / 'sshrd/Linux/img4'
sys.path.insert(0, str(BOOT))
import boot as transport
import usb_ssh as mux

REGISTRY = json.loads((ROOT / 'boards/apple/A7.json').read_text())
BOARDS = REGISTRY['boards']
CHIP = int(REGISTRY['defaults']['chip_id'], 16)
BOOT_USB = ('1227', '4141')
NATIVE = ('12a8', '12ab')
DAEMONS = '/System/Library/LaunchDaemons/'


def load(path):
    return json.loads(path.read_text())


def save(path, obj):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(obj, indent=2, default=str) + '\n')


def sha(path):
    with path.open('rb') as src:
        return hashlib.file_digest(src, 'sha256').hexdigest()


def asset(path):
    return dict(path=str(path.resolve()), sha256=sha(path))


def checked(entry, base=ROOT):
    return base / entry['path']


def board_for(model):
    return next((b for b in BOARDS if b == model.strip().lower()), None)


def ecid(value):
    return f'{int(value, 16):016X}'


def identify(device):
    fields = dict(re.findall(r'\b(CPID|BDID|ECID):(?:0X)?([0-9A-F]+)', device['serial'].upper()))
    board = None
    if int(fields.get('CPID', '0'), 16) == CHIP and 'BDID' in fields:
        board = next((b for b, p in BOARDS.items() if int(p['board_id'], 16) == int(fields['BDID'], 16)), None)
    return dict(device, cpid=fields.get('CPID'), bdid=fields.get('BDID'),
                ecid=ecid(fields['ECID']) if 'ECID' in fields else None, board=board)


def devices():
    return [identify(d) for d in transport.devices()]


def mux_devices():
    with mux.connect_mux() as sock:
        return mux.request(sock, dict(MessageType='ListDevices'))['DeviceList']


def one(items):
    if len(items) != 1:
        raise ValueError(f'Expected one matching A7 device, found {len(items)}. '
                         'Select with --board, --port, --ecid or --device-id.')
    return items[0]


def matches(args, d):
    return all(not getattr(args, k, None) or getattr(args, k) == d[k] for k in ('board', 'port', 'ecid'))


def boot_device(args):
    return one([d for d in devices() if d['pid'] in BOOT_USB and d['board'] and matches(args, d)])


def workspace(args, board):
    return (args.workspace or ROOT / context.board_profile(board, args.ios)['workspace'] / 'ios13-tool').resolve()


def status(args):
    usb = devices()
    try:
        listed = mux_devices()
    except (OSError, EOFError):
        listed = None
    boards = {d['board'] for d in usb if d['board'] and matches(args, d)}
    paths = [args.workspace.resolve()] if args.workspace else [
        workspace(args, b) for b in ([args.board] if args.board else sorted(boards or BOARDS))]
    records = {}
    for path in paths:
        records[str(path)] = {name: (load(path / name).get('board') if (path / name).exists() else None)
                              for name in ('prepared-manifest.json', 'latest-install-dual.json',
                                           'latest-install-triple.json')}
    return dict(usb=usb, usbmux=listed, workspaces=records)


def stock(ipsw, board, names):
    with rootfs.stream(ipsw, board, [n.lstrip('/') for n in names]) as archive:
        return {'/' + m.name.lstrip('/'): archive.extractfile(m).read() for m in archive if m.isfile()}


def identity(archive, release, board):
    manifest = plistlib.loads(archive.read('BuildManifest.plist'))
    if (manifest['ProductVersion'], manifest['ProductBuildVersion']) != (release['version'], release['build']):
        raise ValueError(f'Wrong release in {archive.filename}')
    return next(i['Manifest'] for i in manifest['BuildIdentities'] if i['Info']['DeviceClass'] == board)


def fairplay_job(names):
    job, = (n for n in names if n.startswith(DAEMONS + 'com.apple.fairplayd.') and n.endswith('.plist'))
    return job


def fairplay_source(release, override, binary, job):
    board = release['donors']['phone']['board']
    names = [binary, job, release['launchd_cache']]
    paths = [override] if override else sorted((ROOT / 'firmware').glob(
        f"iPhone_*_{release['version']}_*_Restore.ipsw"))
    for path in paths:
        try:
            with ZipFile(path) as archive:
                identity(archive, release, board)
            data = stock(path, board, names)
        except (ValueError, StopIteration, subprocess.CalledProcessError):
            continue
        if all(n in data for n in names):
            return path, data
    raise ValueError(f'No matching {binary} donor found. Supply --fairplay-ipsw.')


def bluetooth_source(board, override):
    names = ['/usr/sbin/bluetoothd', '/usr/sbin/BlueTool']
    paths = [override] if override else sorted((ROOT / 'firmware').glob('*.ipsw'))
    for path in paths:
        try:
            with ZipFile(path) as archive:
                manifest = plistlib.loads(archive.read('BuildManifest.plist'))
                if not str(manifest.get('ProductVersion', '')).startswith('12.'):
                    continue
                if not any(i['Info'].get('DeviceClass') == board for i in manifest['BuildIdentities']):
                    continue
            data = stock(path, board, [*names, DAEMONS.rstrip('/')])
        except (ValueError, KeyError, StopIteration, subprocess.CalledProcessError):
            continue
        if all(n in data for n in names):
            return path, data
    raise ValueError(f'No matching iOS 12 Bluetooth donor for {board}. Supply --bluetooth-ipsw.')


def valid_pipeline_cache(path):
    data = path.read_bytes()
    if len(data) < 40:
        return False
    magic, flags, length = struct.unpack_from('<3Q', data, 0)
    return magic == 0x14d50504c and (flags & 0xffffffff) == 1 and length == len(data)


def pipeline_cache_source(board, version, override):
    profile = context.board_profile(board, version)
    candidates = [override.resolve()] if override else [
        ROOT / profile['workspace'] / 'gpu/pipeline-cache/root',
        context.BUILD / 'gpu/pipeline-cache/root',
        context.BUILD / 'gpu/coreanimation-cache-package/root',
    ]
    for root in candidates:
        if not root.is_dir():
            continue
        libs = sorted({p.parent.relative_to(root) for p in root.rglob('pipelines.A7')
                       if p.is_file() and p.parent.name.endswith('.pipelinelib')})
        if not libs:
            continue
        files = []
        for lib in libs:
            for name in ('pipelines.A7', 'functions'):
                target = root / lib / name
                if target.is_file():
                    if not valid_pipeline_cache(target):
                        raise ValueError(f'Invalid Metal pipeline cache header: {target}')
                    files.append(lib / name)
        return root, libs, files
    raise ValueError('No precompiled A7 shader pipeline cache found. Supply --pipeline-cache-dir.')


def put(path, data, mode=0o644):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.unlink(missing_ok=True)
    path.write_bytes(data)
    path.chmod(mode)


def stage_fairplay(root, release, override, target, entries):
    mother = fairplay_job(entries)
    if target == mother:
        return
    binary = '/usr/sbin/' + Path(target).stem.removeprefix('com.apple.')
    donor, phone = fairplay_source(release, override, binary, target)
    put(root / binary.lstrip('/'), phone[binary], 0o555)
    put(root / target.lstrip('/'), phone[target])
    del entries[mother]
    entries[target] = plistlib.loads(phone[release['launchd_cache']])['LaunchDaemons'][target]
    return donor


def merged_cache(cache, signature, jobs):
    entries = cache['LaunchDaemons']
    entries.update(jobs)
    data = plistlib.dumps(cache, fmt=plistlib.FMT_BINARY, sort_keys=False)
    return data, signing.sign_cache(data, signature)


def pack(root, output):
    files = {}
    with tarfile.open(output, 'w') as tar:
        for path in sorted(root.rglob('*')):
            name = path.relative_to(root).as_posix()
            info = tar.gettarinfo(str(path), name)
            info.uid = info.gid = info.mtime = 0
            info.uname, info.gname = 'root', 'wheel'
            if info.isfile():
                files[name] = sha(path)
                with path.open('rb') as src:
                    tar.addfile(info, src)
            else:
                tar.addfile(info)
    save(output.parent / 'system-files.json', files)
    return files


def build_assets(args, board, layers, release):
    from project.build.drivers import driver_plan
    build = ROOT / context.board_profile(board, args.ios)['workspace']

    def project(action, what, *options):
        subprocess.run([ROOT / 'project.sh', '--ios', args.ios, action, what, '--board', board, *options],
                       cwd=ROOT, check=True)

    kernel = context.BUILD / 'output' / (context.KERNEL_FILE + '.unstripped')
    if args.rebuild or not kernel.exists():
        for action in ('build', 'verify'):
            subprocess.run([ROOT / 'project.sh', '--ios', args.ios, action, 'kernel'], cwd=ROOT, check=True)
    kernel_sha = sha(kernel)
    loader = context.BUILD / 'loader/a7-loader'
    image = load(BOOT / 'payloads/Pongo-a7stock1.json')
    paths = dict(pongo=ROOT / image['image'], loader=loader)
    for kind in ('native', 'debug'):
        debug = kind == 'debug'
        if debug and args.skip_debug_kc:
            continue
        out = build / 'debug-kc' if debug else build
        kc = out / 'output' / ('kernelcache.' + board)
        report = kc.with_name(kc.name + '.verification.json')

        def verified():
            if not kc.exists() or not report.exists():
                return False
            result = load(report)
            return (result['status'] == 'passed' and result['sha256'] == sha(kc)
                    and result.get('local_kernel_sha256') == kernel_sha
                    and 'com.apple.driver.ProvInfoIOKit' in result['bundle_ids']
                    and ('org.n51.driver.A7DebugUSB' in result['bundle_ids']) == debug
                    and ('com.apple.driver.AppleSynopsysOTGDevice' in result['bundle_ids']) == (not debug))

        if args.rebuild or not verified():
            options, driver_args = [], []
            if debug:
                directory = build / 'drivers-debug'
                options = ['--workspace', out, '--drivers-directory', directory]
                driver_args = ['--output-directory', directory, '--usb-debug-peripheral']
                plan = driver_plan(board, ios=args.ios)
                for name in dict.fromkeys([*plan['default']['rebuilt'], 'A7DebugUSB']):
                    driver_args.extend(['--driver', name])
            project('build', 'drivers', *driver_args)
            for action in ('build', 'verify'):
                project(action, 'kernelcache', *options)
            if not verified():
                raise ValueError(f'Unverified {kind} kernelcache: {kc}')
        paths[kind] = kc
    loader_sources = list((ROOT / 'boot/a7-loader').glob('*.[ch]'))
    if (args.rebuild or not loader.exists()
            or max(p.stat().st_mtime for p in loader_sources) > loader.stat().st_mtime):
        subprocess.run([sys.executable, BOOT / 'build_loader.py', '--secondary-reset', '--output', loader], check=True)
    system = layers / 'board-system'
    resources = system / 'system-files.json'
    if (args.rebuild or not resources.exists() or not (system / 'system-overlay.tar').exists()
            or load(resources)['board'] != board or load(resources)['build'] != release['build']):
        project('build', 'system', '--output-directory', system)
    gpu = build / 'gpu/userspace/overlay.tar'
    report = gpu.with_name('manifest.json')
    if args.rebuild or not gpu.exists() or not report.exists() or load(report)['target'] != release['build']:
        project('build', 'gpu')
        project('build', 'gpu-userspace')
    return paths, [system / 'system-overlay.tar', gpu]


def shell_layers(ws, layers, version):
    from project.build import debug_shell, runtime_system, usb_ssh
    archive = context.DEPS / 'sshtars/ssh.tar.gz'
    shell = layers / 'debug-shell'
    with (shell.parent / 'debug-shell.log').open('w') as log, contextlib.redirect_stdout(log):
        debug_shell.build(shell, archive, None)
    runtime_system.build(layers / 'runtime-system')
    binary = layers / 'runtime-system/root/usr/local/n51/bin/a7-runtime-trust'
    binary.parent.mkdir(parents=True, exist_ok=True)
    subprocess.run([ROOT / 'tools/prefix/bin/clang-arm64', '-isysroot', context.SDK_SOURCE,
                    '-O2', '-Wno-fuse-ld-path', '-fuse-ld=' + shutil.which('ld64.lld'),
                    f'-Wl,-platform_version,ios,{version},{version},-adhoc_codesign',
                    BOOT / 'runtime_trust.c', '-o', binary], check=True)
    signing.verify(binary)
    key = ws / 'ssh-keys/id_ed25519'
    key.parent.mkdir(exist_ok=True, mode=0o700)
    if not key.exists():
        subprocess.run(['ssh-keygen', '-q', '-t', 'ed25519', '-N', '', '-C', 'a7-usb', '-f', key], check=True)
    usb_ssh.stage(layers / 'ssh-service', None, archive, key.with_suffix('.pub'))
    return [shell / 'root', layers / 'runtime-system/root', layers / 'ssh-service/root']


def prepare(args):
    from project.analysis.wifi import stage_userspace
    from project.build import binary_patch, fstab_spec, system
    board = args.board or boot_device(args)['board']
    ws = workspace(args, board)
    layers, out = ws / 'layers', ws / 'userland'
    layers.mkdir(parents=True, exist_ok=True)
    out.mkdir(exist_ok=True)
    release = releases.ios_profile(args.ios)
    ipsw, mother = Path(release['ipsw']), release['mother_board']
    with ZipFile(ipsw) as archive:
        manifest = identity(archive, release, mother)
        for name in ('DeviceTree', 'StaticTrustCache'):
            packed = out / (name + '.im4p')
            packed.write_bytes(archive.read(manifest[name]['Info']['Path']))
            subprocess.run([IMG4, '-i', packed, '-o', out / (name + '.raw')], check=True, capture_output=True)
    paths, archives = build_assets(args, board, layers, release)
    fstab = layers / 'fstab-spec'
    fstab_spec.build_fstab_spec_overlay(ipsw, fstab, board=mother)
    archives.append(fstab / 'overlay.tar')
    roots = shell_layers(ws, layers, release['version'])
    wifi = layers / 'wifi-firmware'
    sources = system.system_configuration(board, args.ios)['sources']
    stage_userspace(system.source_path(sources['wifi-userspace']), wifi)
    roots.append(wifi / 'system-overlay')
    bt_donor, bt_files = bluetooth_source(board, args.bluetooth_ipsw)
    bt_dir = layers / 'bluetooth'
    put(bt_dir / 'stock/bluetoothd', bt_files['/usr/sbin/bluetoothd'], 0o755)
    binary_patch.apply_profile(bt_dir / 'stock/bluetoothd', bt_dir / 'root/usr/sbin/bluetoothd',
                               context.PATCH_DIR / 'bluetoothd-xpc-compat.json')
    put(bt_dir / 'root/usr/sbin/BlueTool', bt_files['/usr/sbin/BlueTool'], 0o755)
    roots.append(bt_dir / 'root')
    shader_root, shader_libs, shader_files = pipeline_cache_source(board, args.ios, args.pipeline_cache_dir)
    shader_stage = layers / 'pipeline-cache/root'
    if shader_stage.exists():
        shutil.rmtree(shader_stage)
    for rel in shader_files:
        put(shader_stage / rel, (shader_root / rel).read_bytes(), 0o644)
    roots.append(shader_stage)
    cache = release['launchd_cache']
    descs = ['/' + (lib / 'pipelines.desc').as_posix() for lib in shader_libs]
    original = stock(ipsw, mother, [cache, cache + '.sig', *descs])
    missing_libs = [d for d in descs if d not in original]
    if missing_libs:
        raise ValueError(f'Pipeline cache libraries absent from target IPSW: {missing_libs}')
    overlay = out / 'system-overlay.tar'
    with tempfile.TemporaryDirectory(dir=ws) as tmp:
        root = Path(tmp)
        for path in archives:
            with tarfile.open(path) as tar:
                tar.extractall(root, filter='data')
        for layer in roots:
            shutil.copytree(layer, root, dirs_exist_ok=True, symlinks=True)
        names = [release['wifi_loader_job'], *(DAEMONS + 'org.n51.usb-' + s + '.plist'
                                               for s in ('shell', 'power', 'ssh'))]
        jobs = {n: plistlib.loads((root / n.lstrip('/')).read_bytes()) for n in names}
        mrm = plistlib.loads(original[cache])
        target = fairplay_job(bt_files)
        donor = stage_fairplay(root, release, args.fairplay_ipsw, target, mrm['LaunchDaemons'])
        if donor:
            paths['fairplay_ipsw'] = donor
        data, sig = merged_cache(mrm, original[cache + '.sig'], jobs)
        for suffix, content in [('', data), ('.sig', sig)]:
            put(root / (cache + suffix).lstrip('/'), content)
            put(out / ('mrm.plist' + suffix), content)
        pack(root, overlay)
    module, hashes = signing.overlay_trustcache(overlay)
    (out / 'userland.trustcache').write_bytes(module)
    (out / 'boot.trustcache').write_bytes(ios13.trust_container([(out / 'StaticTrustCache.raw').read_bytes(), module]))
    verify_package(out, cache, jobs, target)
    paths.update(ipsw=ipsw, bluetooth_ipsw=bt_donor, overlay=overlay,
                 trustcache=out / 'boot.trustcache',
                 **{n: out / n for n in ('StaticTrustCache.im4p', 'DeviceTree.im4p', 'system-files.json', 'userland.trustcache', 'StaticTrustCache.raw',
                                         'DeviceTree.raw', 'mrm.plist', 'mrm.plist.sig')})
    record = dict(board=board, ios=release['version'], build=release['build'], mother_board=mother,
                  os_dmg=manifest['OS']['Info']['Path'], signed_files=len(hashes),
                  assets={k: asset(p) for k, p in paths.items()})
    save(ws / 'prepared-manifest.json', record)
    for mode in ('dual', 'triple'):
        latest = ws / f'latest-install-{mode}.json'
        if latest.exists():
            installed = load(latest)
            if installed.get('board') == board and installed.get('ios') == record['ios']:
                write_boot(ws, record, installed, mode, installed['system_device'],
                           installed['data_device'], installed['session'])
    return record


def verify_package(out, cache, jobs, target):
    data = (out / 'mrm.plist').read_bytes()
    sig = (out / 'mrm.plist.sig').read_bytes()
    entries = plistlib.loads(data)['LaunchDaemons']
    if fairplay_job(entries) != target or any(entries.get(k) != v for k, v in jobs.items()):
        raise ValueError('Merged launchd jobs differ from staged jobs')
    # Independently check every CodeDirectory page, without signing the cache again.
    directories = signing.code_directory_hashes(sig)
    if not directories:
        raise ValueError('Missing detached CodeDirectory')
    for i in range(struct.unpack_from('>I', sig, 8)[0]):
        pos = struct.unpack_from('>I', sig, 16 + i * 8)[0]
        magic, length = struct.unpack_from('>II', sig, pos)
        if magic != 0xfade0c02:
            continue
        cd = sig[pos:pos + length]
        start = struct.unpack_from('>I', cd, 16)[0]
        size, alg, _, exponent = cd[36:40]
        page = 1 << exponent
        algorithm = {1: 'sha1', 2: 'sha256', 3: 'sha256', 4: 'sha384'}[alg]
        expected = b''.join(hashlib.new(algorithm, data[n:n + page]).digest()[:size]
                            for n in range(0, len(data), page))
        if cd[start:] != expected:
            raise ValueError('Invalid launchd cache signature')
    files = load(out / 'system-files.json')
    with tarfile.open(out / 'system-overlay.tar') as tar:
        actual = {}
        for m in tar:
            if m.uid or m.gid:
                raise ValueError(f'Unexpected owner: {m.name}')
            if m.isfile():
                actual[m.name] = hashlib.file_digest(tar.extractfile(m), 'sha256').hexdigest()
    if actual != files or any(files[(cache + suffix).lstrip('/')] != sha(out / ('mrm.plist' + suffix))
                              for suffix in ('', '.sig')):
        raise ValueError('Overlay contents differ from system-files.json or signed cache')
    module = (out / 'userland.trustcache').read_bytes()
    if any(entry not in module[24:] for entry in directories):
        raise ValueError('Launchd cache missing from userland trustcache')
    if (out / 'boot.trustcache').read_bytes() != ios13.trust_container(
            [(out / 'StaticTrustCache.raw').read_bytes(), module]):
        raise ValueError('Boot trustcache mismatch')


def parser():
    cli = argparse.ArgumentParser(description=__doc__)
    commands = cli.add_subparsers(dest='command', required=True)
    for name in ('status', 'prepare', 'sshrd', 'flash', 'boot', 'verify-boot'):
        p = commands.add_parser(name)
        p.add_argument('--board', type=str.lower, choices=BOARDS)
        p.add_argument('--ios', default='13.7')
        p.add_argument('--workspace', type=Path)
        p.add_argument('--port')
        p.add_argument('--ecid', type=ecid)
        if name in ('sshrd', 'flash', 'verify-boot', 'status'):
            p.add_argument('--device-id', type=int)
        if name in ('flash', 'boot'):
            p.add_argument('--mode', choices=('dual', 'triple'), default='dual')
        if name in ('boot', 'sshrd'):
            p.add_argument('--timeout', type=float, default=120 if name == 'boot' else 60)
        if name == 'prepare':
            p.add_argument('--rebuild', action='store_true')
            p.add_argument('--skip-debug-kc', action='store_true')
            p.add_argument('--fairplay-ipsw', type=Path)
            p.add_argument('--bluetooth-ipsw', type=Path)
            p.add_argument('--pipeline-cache-dir', type=Path)
        elif name == 'sshrd':
            p.add_argument('--sshrd-manifest', type=Path)
            p.add_argument('--sshrd-dir', type=Path)
        elif name == 'flash':
            p.add_argument('--system-name')
            p.add_argument('--data-name')
            p.add_argument('--skip-readback-verify', action='store_true')
        elif name == 'boot':
            p.add_argument('--usb-mode', choices=('native', 'debug'), default='native')
            p.add_argument('--manifest', type=Path)
            p.add_argument('--system-device')
            p.add_argument('--data-device')
            p.add_argument('--cpus', type=int, choices=(1, 2))
            p.add_argument('--wfi', type=int, choices=(0, 1))
            p.add_argument('--wdt', type=int)
            p.add_argument('--no-monitor', action='store_true')
        elif name == 'verify-boot':
            p.add_argument('--usb-mode', choices=('auto', 'native', 'debug'), default='auto')
    return cli


def main():
    cli = parser()
    args = cli.parse_args()
    context.activate(args.ios)
    try:
        handlers = {'status': status, 'prepare': prepare, 'flash': flash, 'boot': boot,
                    'sshrd': sshrd, 'verify-boot': verify_boot}
        result = handlers[args.command](args)
        print(json.dumps(result, indent=2, default=str))
    except (ValueError, RuntimeError, OSError, subprocess.CalledProcessError) as error:
        cli.error(str(error))


def session_dir(ws, name):
    path = ws / 'sessions' / f'{name}-{time.time_ns()}'
    path.mkdir(parents=True)
    return path


def ssh_command(device_id, key=None):
    proxy = shlex.join([sys.executable, str(BOOT / 'usb_ssh.py'), '--proxy', '--device-id', str(device_id),
                        '--port', '22'])
    auth = (['ssh', '-i', str(key), '-o', 'IdentitiesOnly=yes', '-o', 'BatchMode=yes'] if key else
            [str(LOCAL / 'sshrd/upstream/Linux/sshpass'), '-p', 'alpine', 'ssh'])
    return auth + ['-o', 'ProxyCommand=' + proxy, '-o', 'StrictHostKeyChecking=no',
                   '-o', 'UserKnownHostsFile=/dev/null', '-o', 'LogLevel=ERROR',
                   '-o', 'ConnectTimeout=5', 'root@a7-usb']


def remote(device_id, key=None):
    command = ssh_command(device_id, key)

    def sh(code, data=None, timeout=60):
        if not key:
            code = 'export PATH=/usr/bin:/bin:/usr/sbin:/sbin\nset -e\nset -o pipefail\n' + code
        return subprocess.run([*command, code], input=data, stdout=subprocess.PIPE,
                              timeout=timeout, check=True).stdout
    return sh


IDENTITY = 'sysctl -n hw.model\nioreg -p IODeviceTree -n chosen -r -l | grep unique-chip-id'


def live_identity(raw):
    model = raw.splitlines()[0].decode().strip()
    value = re.search(rb'"unique-chip-id"\s*=\s*(?:\x1b\[[0-9;]*m)*<([\da-fA-F]+)>', raw)
    if not value:
        raise ValueError('Missing live unique-chip-id')
    return dict(board=board_for(model), ecid=bytes.fromhex(value[1].decode())[::-1].hex().upper())


def mux_probe(device_id, tcp_port=22):
    try:
        with mux.connect_mux() as sock:
            reply = mux.request(sock, dict(MessageType='Connect', DeviceID=device_id,
                                           PortNumber=socket.htons(tcp_port)))
            return reply.get('Number') == 0
    except (OSError, EOFError):
        return False


def endpoints(args, port=None):
    target_port = port or args.port
    native = [d for d in devices() if d['pid'] in NATIVE and target_port in (None, d['port'])]
    seen_ids, matched_ports = set(), set()
    for item in mux_devices():
        props = item['Properties']
        if props.get('ConnectionType', 'USB') != 'USB' or args.device_id not in (None, item['DeviceID']):
            continue
        # Linux usbmuxd encodes bus and device address as the two halves of LocationID.
        location = props.get('LocationID')
        candidates = [d for d in native if (int(d['busnum']) << 16 | int(d['devnum'])) == location]
        if not candidates and props.get('SerialNumber'):
            candidates = [d for d in native if d['serial'] == props['SerialNumber']]
        if not candidates and len(native) == 1 and location is None:
            candidates = native
        if len(candidates) == 1:
            seen_ids.add(item['DeviceID'])
            matched_ports.add(candidates[0]['port'])
            yield item['DeviceID'], candidates[0]['port']
    # Restore/SSHRD devices lack lockdownd, so Linux usbmuxd hides them from ListDevices
    # while still accepting direct Connect requests by numeric DeviceID.
    unmatched = [d for d in native if d['port'] not in matched_ports]
    if not unmatched:
        return
    inferred_port = unmatched[0]['port'] if len(unmatched) == 1 else None
    probe_ids = [args.device_id] if args.device_id is not None else [i for i in range(1, 33) if i not in seen_ids]
    for candidate_id in probe_ids:
        if candidate_id not in seen_ids and mux_probe(candidate_id):
            yield candidate_id, inferred_port


def recovery(args, port=None, expected=None):
    found = []
    for number, actual_port in endpoints(args, port):
        sh = remote(number)
        try:
            live = live_identity(sh(IDENTITY, timeout=10))
        except (subprocess.SubprocessError, ValueError):
            continue
        live.update(device_id=number, port=actual_port)
        if live['board'] and matches(args, live) and (not expected or live['ecid'] == expected):
            found.append((live, sh))
    return one(found)


def volume_names(volumes, mode, system=None, data=None):
    suffix = 'B' if mode == 'dual' else 'C'
    names = system or 'System' + suffix, data or 'Data' + suffix
    conflict = set(names).intersection(v['name'] for v in volumes)
    if mode == 'dual' and (conflict or any(v['role'] in (1, 0x40) for v in volumes)):
        raise ValueError('Existing target names or System/Data roles. Use --mode triple.')
    if conflict or names[0] == names[1]:
        raise ValueError('Choose two unused, distinct volume names')
    return names


SEP = 'usr/standalone/firmware/sep-firmware.img4'
TICKET = 'System/Library/Caches/apticket.der'
VERSION = 'System/Library/CoreServices/SystemVersion.plist'
TOOLS = '/mnt6/.a7-install-tools'


def package_native(folder, chip):
    ticket = (folder / 'apticket.der').read_bytes()
    if (folder / 'sep-ticket.der').read_bytes() != ticket:
        raise ValueError('SEP ticket differs from native apticket')
    preboot = 'private/preboot/' + hashlib.sha1(ticket).hexdigest().upper()
    archive = folder / 'native-personalization.tar'
    with tempfile.TemporaryDirectory(dir=folder) as tmp:
        for name in (TICKET, SEP):
            for prefix in ('', preboot):
                put(Path(tmp) / prefix / name, (folder / Path(name).name).read_bytes())
        pack(Path(tmp), archive)
    save(archive.with_suffix('.json'), dict(ecid=chip, archive=asset(archive),
                                            manifest=asset(folder / 'system-files.json')))
    return archive


def disk(slot):
    return f'/dev/disk0s1s{slot}'


def native_resources(ws, chip, volumes, sh):
    relative = Path('device-resources') / chip
    for base in (ws, LEGACY / 'install'):
        archive = base / relative / 'native-personalization.tar'
        if archive.exists():
            record = load(archive.with_suffix('.json'))
            if ecid(record['ecid']) != chip:
                raise ValueError(f'Native resource identity mismatch: {archive}')
            return archive
    folder = ws / relative
    folder.mkdir(parents=True, exist_ok=True)
    candidates = [v for v in volumes if v['role'] == 0 and v['encrypted'] == 'UNENCRYPTED']
    for volume in sorted(candidates, key=lambda v: v['name'] != 'System'):
        sh(f"mkdir -p /mnt6\nmount_apfs -o ro {disk(volume['slice'])} /mnt6")
        try:
            if not sh(f'if test -f /mnt6/{VERSION}; then echo yes; fi'):
                continue
            for name in (VERSION, SEP, TICKET):
                (folder / Path(name).name).write_bytes(sh('cat /mnt6/' + name))
            break
        finally:
            sh('umount /mnt6')
    else:
        raise ValueError('No unencrypted native System found')
    subprocess.run([IMG4, '-i', 'sep-firmware.img4', '-m', 'sep-ticket.der'], cwd=folder, check=True)
    return package_native(folder, chip)


def apply_group(apfs, slots, names):
    # Layout and uuid5 convention from local/ipad4-7-ios15/install/finalize_volumes.py.
    blocks = {slot: (addr, sb) for slot, addr, sb in apfs.volumes() if slot in slots}
    parts = [name + ':' + blocks[slot][1][0xf0:0x100].hex() for slot, name in zip(slots, names)]
    group = uuid.uuid5(uuid.NAMESPACE_URL, '5s_13:' + ':'.join(parts))
    for slot, role in zip(slots, (1, 0x40)):
        addr, sb = blocks[slot]
        new = bytearray(sb)
        new[0x28] |= 0x10
        struct.pack_into('<H', new, 0x3c4, role)
        new[0x3f0:0x400] = group.bytes
        new = apfs.with_checksum(new)
        apfs.write_block(addr, new)
        if apfs.read_block(addr) != new:
            raise RuntimeError(f'Group readback failed at {addr}')
    return str(group)


def preserved(session, before, after):
    current = {v['slice']: v for v in after}
    for old in before:
        slot = old['slice']
        first = session / 'apfs-before' / f"block-{old['paddr']}.bin"
        last = session / 'apfs-after' / f"block-{current[slot]['paddr']}.bin"
        if first.read_bytes() != last.read_bytes():
            raise RuntimeError(f'Preexisting superblock changed: {disk(slot)}')


def boot_args(system, usb, cpus=2, wdt=-1, wfi=None):
    if cpus == 1:
        if wfi == 1:
            raise ValueError('wfi=1 requires cpus=2')
        cpu = 'cpus=1 wfi=0 jtag=1'
    else:
        wfi_value = 1 if wfi is None else wfi
        cpu = f'wfi={wfi_value} jtag=0 a7.secondary-reset=1'
    return (f'rd={system} -v keepsyms=1 debug=0x2014e serial=0 a7.usb={int(usb == "debug")} '
            f'a7.boot-stop=0 radar_20804515=0 a7.handoff-ns=1 a7.no-monitor=1 {cpu} '
            'a7.ios13=1 a7.debug-enabled=1 a7_runtime_trust=1 '
            f'amfi_get_out_of_my_way=1 cs_enforcement_disable=1 wdt={wdt}')


def fragment(path, tree, mode, system, data):
    put(path, ios13.installation_fragment(checked(tree).read_bytes(), system, data, mode == 'triple'))
    return asset(path)


def write_boot(ws, prepared, live, mode, system, data, session):
    out = ws / 'boot' / mode
    assets = prepared['assets']
    dt = fragment(out / 'ios13-dt-fragment.bin', assets['DeviceTree.raw'], mode, system, data)
    install = dict(board=live['board'], ecid=live['ecid'], mode=mode, ios=prepared['ios'],
                   build=prepared['build'], system_device=system, data_device=data, session=str(session))
    for kind in ('native', 'debug'):
        path = out / f'boot-manifest-{kind}.json'
        if kind not in assets:
            path.unlink(missing_ok=True)
            continue
        files = {key: assets[key] for key in ('pongo', 'loader', 'trustcache')}
        files.update(kernelcache=assets[kind], dt_fragment=dt)
        save(path, dict(install, usb_mode=kind, boot_args=boot_args(system, kind),
                        assets=files, raw_tree=assets['DeviceTree.raw'], system=system, data=data,
                        device_tree=dt['path'], kernelcache=assets[kind]['path'],
                        loader=assets['loader']['path'], trustcache=assets['trustcache']['path']))
    shutil.copyfile(out / 'boot-manifest-native.json', out / 'boot-manifest.json')
    save(ws / f'latest-install-{mode}.json', install)
    return install


def verify_files(sh, archives, session):
    wanted = {}
    for path in archives:
        with tarfile.open(path) as tar:
            for member in tar:
                if member.isfile():
                    wanted[member.name] = hashlib.file_digest(tar.extractfile(member), 'sha256').hexdigest()
    raw = sh('cd /mnt6\nwhile IFS= read -r p; do ./.a7-install-tools/fscheck digest "$p"; done',
             ('\n'.join(wanted) + '\n').encode(), timeout=600)
    (session / 'installed-digests.jsonl').write_bytes(raw)
    actual = {r['path']: r['sha256'] for r in map(json.loads, raw.splitlines())}
    if actual != wanted:
        raise RuntimeError(f'Installed file mismatch: {set(wanted.items()) - set(actual.items())}')


def flash(args):
    sys.path.insert(0, str(LOCAL / 'fs-install'))
    import inventory_device as inventory
    live, sh = recovery(args)
    ws = workspace(args, live['board'])
    prepared = load(ws / 'prepared-manifest.json')
    if prepared['board'] != live['board'] or prepared['ios'] != args.ios:
        raise ValueError('Prepared package does not match live board or requested iOS')
    files = {k: checked(v) for k, v in prepared['assets'].items() if k not in ('fairplay_ipsw', 'bluetooth_ipsw')}
    session = session_dir(ws, 'flash')
    inventory.device.OUT, inventory.device.sh = session, sh
    apfs = inventory.CachedApfs
    if b'rd=md0' not in sh('sysctl -n kern.bootargs').split():
        raise RuntimeError('Flash requires a running SSH ramdisk')
    if b'/dev/disk0s1s' in sh('mount'):
        raise RuntimeError('Unmount existing APFS volumes before installing')
    before = apfs().capture('apfs-before')['volumes']
    names = volume_names(before, args.mode, args.system_name, args.data_name)
    native = native_resources(ws, live['ecid'], before, sh)
    helpers = LEGACY / 'install/helpers'
    tools = ('fscheck', 'n53-decmpfs-next', 'create_systembag', 'MobileKeyBag.preserve-BAG1')
    source = str(files['ipsw']) + '#' + prepared['os_dmg']
    sys_slot, _, _ = apfs().append_volume(names[0], encrypted=False)
    system = disk(sys_slot)
    sh(f'mkdir -p /mnt6 /mnt7\nmount_apfs {system} /mnt6\nmkdir {TOOLS}')
    for name in tools:
        sh(f'cat > {TOOLS}/{name}\nchmod 755 {TOOLS}/{name}', (helpers / name).read_bytes())

    def stream(stage, *options):
        subprocess.run([sys.executable, LEGACY / 'install/write_base.py', stage, '--source', source,
                        '--device-id', str(live['device_id']), '--system-device', system,
                        '--system-mount', '/mnt6', '--receipt-directory', session, *options], check=True)

    stream('plain')
    stream('compressed', '--writer', TOOLS + '/n53-decmpfs-next')
    archives = [files['overlay'], native]
    for path in archives:
        sh('tar --numeric-owner -xpf - -C /mnt6', path.read_bytes(), timeout=600)
    if not args.skip_readback_verify:
        verify_files(sh, archives, session)
    sep = (f'if ! /usr/libexec/seputil --ping; then /usr/libexec/seputil --load /mnt6/{SEP}; '
           'for _ in 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15; do /usr/libexec/seputil --ping && break; sleep 1; done; '
           '/usr/libexec/seputil --ping; fi')
    (session / 'sep.log').write_bytes(sh(sep, timeout=120))
    data_apfs = apfs()
    data_slot, _, data_sb = data_apfs.append_volume(names[1], encrypted=True)
    if data_apfs.enc_state(data_sb) != 'encrypted':
        raise RuntimeError('New Data volume is not encrypted')
    data = disk(data_slot)
    bag = '/mnt7/keybags/systembag.kb'
    sh(f'mount_apfs -o protect {data} /mnt7\nmkdir -p /mnt7/keybags\nchmod 700 /mnt7/keybags\n'
       f'{TOOLS}/create_systembag --create /mnt7 {TOOLS}/MobileKeyBag.preserve-BAG1\n'
       f'test -s {bag}', timeout=120)
    digest = f'{TOOLS}/fscheck digest {bag}'
    initial = json.loads(sh(digest))['sha256']
    stream('seed-data', '--data-device', data, '--data-mount', '/mnt7')
    if json.loads(sh(digest))['sha256'] != initial:
        raise RuntimeError('Data seed changed systembag.kb')
    mounts = sh(f'rm -rf {TOOLS}\nsync\numount /mnt7\numount /mnt6\nmount', timeout=180)
    if b'/dev/disk0s1s' in mounts:
        raise RuntimeError('APFS mounts remain')
    slots = sys_slot, data_slot
    if args.mode == 'dual':
        group = apfs()
        group.capture('apfs-before-group')
        apply_group(group, slots, names)
    after = apfs().capture('apfs-after')['volumes']
    preserved(session, before, after)
    roles = {v['slice']: v['role'] for v in after}
    if tuple(roles[s] for s in slots) != ((1, 0x40) if args.mode == 'dual' else (0, 0)):
        raise RuntimeError('Unexpected final APFS roles')
    save(session / 'result.json', dict(live, system_device=system, data_device=data,
                                       systembag_sha256=initial, readback_verified=not args.skip_readback_verify,
                                       preserved_slices=[v['slice'] for v in before]))
    return write_boot(ws, prepared, live, args.mode, Path(system).name, Path(data).name, session)


def selected_usb(d):
    import usb.core
    dev = usb.core.find(idVendor=0x05ac, idProduct=int(d['pid'], 16),
                        bus=int(d['busnum']), address=int(d['devnum']))
    if dev is None:
        raise RuntimeError(f"USB target disconnected from {d['port']}")
    return dev


def sshrd_manifest(args, board):
    if args.sshrd_manifest:
        path = args.sshrd_manifest
    elif args.sshrd_dir:
        path = args.sshrd_dir / 'preflight.pongo.json'
    else:
        candidates = [p for p in sorted(LOCAL.glob('*/pongo/preflight.pongo.json')) if load(p)['board'] == board]
        if len(candidates) != 1:
            raise ValueError(f'Specify --sshrd-manifest for {board}')
        path = candidates[0]
    record = load(path)
    if record['board'] != board:
        raise ValueError('SSHRD manifest board does not match USB')
    record.pop('ecid', None)
    record.pop('usb_port', None)
    for entry in record['assets'].values():
        target = Path(entry['path'])
        if args.sshrd_dir and (args.sshrd_dir / target.name).exists():
            target = args.sshrd_dir.resolve() / target.name
        entry['path'] = str((path.parent / target).resolve())
    return record


def boot_manifest(args, ws, live, session):
    path = args.manifest or ws / 'boot' / args.mode / f'boot-manifest-{args.usb_mode}.json'
    record = load(path)
    if record['board'] != live['board'] or ecid(record['ecid']) != live['ecid']:
        raise ValueError('Installed board or ECID does not match USB')
    for entry in record['assets'].values():
        entry['path'] = str((path.parent / entry['path']).resolve())
    if not args.manifest and (record['mode'], record['usb_mode']) != (args.mode, args.usb_mode):
        raise ValueError('Boot manifest mode mismatch')
    if args.system_device or args.data_device:
        for key in ('system_device', 'data_device'):
            record[key] = (getattr(args, key) or record[key]).removeprefix('/dev/')
        tree = record['raw_tree']
        tree['path'] = str((path.parent / tree['path']).resolve())
        record['assets']['dt_fragment'] = fragment(session / 'ios13-dt-fragment.bin', tree,
                                                  record['mode'], record['system_device'], record['data_device'])
        record.update(system=record['system_device'], data=record['data_device'],
                      device_tree=record['assets']['dt_fragment']['path'])
    if args.cpus or args.wfi is not None or args.wdt is not None or args.system_device or args.data_device:
        values = dict(t.split('=', 1) for t in record['boot_args'].split() if '=' in t)
        prev_cpus = int(values.get('cpus', '2'))
        cpus = args.cpus or prev_cpus
        if args.wfi is not None:
            wfi = args.wfi
        elif args.cpus == 1:
            wfi = 0
        elif args.cpus == 2 and prev_cpus == 1:
            wfi = 1
        else:
            wfi = int(values['wfi'])
        record['boot_args'] = boot_args(record['system_device'], record['usb_mode'],
                                        cpus, args.wdt if args.wdt is not None else int(values['wdt']), wfi)
    return record


def verified_assets(record, recovery_mode):
    required = ('pongo', 'loader', 'trustcache', 'kernelcache', 'ramdisk' if recovery_mode else 'dt_fragment')
    missing = set(required) - record['assets'].keys()
    if missing:
        raise ValueError(f'Missing boot assets: {sorted(missing)}')
    return {key: checked(entry) for key, entry in record['assets'].items()}


def fields(raw):
    return {key.decode(): int(value, 16) for key, value in re.findall(rb'([\w.-]+)=0x([\da-fA-F]+)', raw)}


def upload(pongo, log, paths, record, session, report):
    sys.path.insert(0, str(LEGACY / 'pongo'))
    from readmem import readmem
    recovery_mode = 'ramdisk' in paths

    def command(name, file=None):
        if file:
            pongo.upload(paths[file])
        return pongo.command(name, 2, log=log)

    def memory(address, size):
        # Pongo md8 uses the A7 linear alias, loader reports physical addresses.
        return readmem(pongo, log, address - 0x400000000, size)

    if b'Loaded module a7_xnu_loader' not in command('modload', 'loader'):
        raise RuntimeError('Pongo loader failed')
    report['info'] = fields(command('a7info'))
    if not recovery_mode:
        if report['info'].get('handoff.abi') != 2:
            raise RuntimeError('Expected handoff ABI 2')
        dt = fields(command('a7dtpatch', 'dt_fragment'))
        if dt.get('ios13.dt-fragment-bytes') != paths['dt_fragment'].stat().st_size:
            raise RuntimeError('DeviceTree fragment length mismatch')
    address = fields(command('a7trustcache', 'trustcache'))['image.address']
    expected = paths['trustcache'].read_bytes()
    if recovery_mode:
        expected = expected[:32]
    actual = memory(address, len(expected))
    (session / 'trustcache-readback.bin').write_bytes(actual)
    if actual != expected:
        raise RuntimeError('Trustcache USB readback mismatch')
    report['trustcache_verified_bytes'] = len(actual)
    args = record['boot_args']
    raw = command('a7load ' + args, 'kernelcache')
    new = fields(raw)
    report['loaded'] = new
    if b'A7 image prepared' not in raw or not new.get('new.entry'):
        raise RuntimeError('No prepared kernel entry')
    tokens = args.split()
    if 'a7.secondary-reset=1' in tokens:
        if new.get('secondary_reset.status') != 0:
            raise RuntimeError('Secondary CPU reset vector setup failed')
        if 'wfi=1' in tokens and (new.get('secondary_reset.boot_status') != 0
                                  or not new.get('secondary_reset.ready_offset')):
            raise RuntimeError('Boot CPU WFI reset vector setup failed')
    if not recovery_mode and (b'ios13.filesystems:' not in raw or
                              ('ios13.root-device: ' + record['system_device'] + ' ').encode() not in raw):
        raise RuntimeError('Missing filesystem handoff')
    if (not recovery_mode or record.get('sepfw_relocation_required')) and not new.get('new.SEPFW.address'):
        raise RuntimeError('Missing SEPFW address')
    if recovery_mode and not fields(command('a7ramdisk', 'ramdisk')).get('image.address'):
        raise RuntimeError('Missing ramdisk address')
    block = memory(new['new.boot_args'], 0x180 if recovery_mode else 0x6c + 608)
    (session / 'boot_args.bin').write_bytes(block)
    if block[0x6c:].split(b'\0')[0] != args.encode():
        raise RuntimeError('boot_args USB readback mismatch')
    report['boot_args_verified'] = True


def launch(args, recovery_mode):
    import kernel_debug
    import usb.core
    from usb_transport import Pongo
    live = boot_device(args)
    ws = workspace(args, live['board'])
    session = session_dir(ws, args.command)
    record = (sshrd_manifest(args, live['board']) if recovery_mode else boot_manifest(args, ws, live, session))
    paths = verified_assets(record, recovery_mode)
    if not live['ecid']:
        raise ValueError('Missing USB ECID')
    report = dict(session=session, usb=live, boot_args=record['boot_args'], assets=record['assets'])
    try:
        if live['pid'] == '1227':
            options = argparse.Namespace(version='0.1337.2', image=paths['pongo'], timeout=args.timeout,
                                         target_port=live['port'], target_serial=live['serial'])
            with (session / 'dfu.log').open('w') as log, contextlib.redirect_stdout(log):
                if transport.boot(options):
                    raise RuntimeError('Pongo did not enumerate')
            live = one([d for d in devices() if d['pid'] == '4141' and d['port'] == live['port']
                        and d['board'] == live['board'] and d['ecid'] == live['ecid']])
        with contextlib.closing(Pongo(device=selected_usb(live))) as pongo, (session / 'pongo.log').open('wb') as log:
            upload(pongo, log, paths, record, session, report)
            report['boot_requested'] = True
            save(session / 'result.json', report)
            try:
                pongo.device.ctrl_transfer(0x21, 3, 0, 0, b'bootx\n', timeout=2000)
            except usb.core.USBError as exc:
                report['handoff_usb_error'] = str(exc)
        if recovery_mode:
            deadline = time.monotonic() + args.timeout
            while time.monotonic() < deadline:
                try:
                    target, sh = recovery(args, live['port'], live['ecid'])
                except (ValueError, OSError, EOFError):
                    time.sleep(.5)
                    continue
                if target['board'] != live['board']:
                    raise ValueError('SSHRD hw.model mismatch')
                report['sshrd'] = dict(target, summary=sh('uname -a\nsysctl hw.model kern.bootargs\nmount').decode())
                break
            else:
                raise RuntimeError('Timed out waiting for matching SSHRD')
        elif not args.no_monitor:
            if record['usb_mode'] == 'debug':
                report['monitor'] = kernel_debug.monitor(args.timeout, session, port=live['port'])
            else:
                report['monitor'] = kernel_debug.monitor_native(args.timeout, live['port'])
        return report
    except Exception as error:
        report['error'] = str(error)
        raise
    finally:
        save(session / 'result.json', report)


def boot(args):
    return launch(args, False)


def sshrd(args):
    return launch(args, True)


def evidence(run, identity):
    commands = dict(uname='uname -a',
                    sysctl='sysctl hw.model hw.ncpu hw.activecpu kern.boottime kern.bootargs kern.osversion '
                           'kern.a7_wfi_cpu0_reset kern.a7_wfi_cpu1_reset '
                           'kern.a7_wfi_cpu0_inplace kern.a7_wfi_cpu1_inplace',
                    mount='mount', kextstat='kextstat',
                    ioreg="ioreg -l -w0 | grep -Ei 'PMU|DPTX|DisplayPipe|AGX|Multitouch|AppleBCMWLANCore|ProvInfoIOKit|FirmwareLoaded'",
                    processes="ps ax | grep -E '[b]ackboardd|[S]pringBoard'",
                    crashes='ls -lt /Library/Logs/CrashReporter | head -30')
    result = {k: run(v + ' 2>&1 || true').decode(errors='replace') for k, v in commands.items()}
    result['checks'] = {name: name.lower() in result['ioreg'].lower()
                        for name in ('PMU', 'DPTX', 'DisplayPipe', 'AGX', 'Multitouch', 'AppleBCMWLANCore', 'ProvInfoIOKit')}
    result['checks'].update({n: n in result['processes'] for n in ('backboardd', 'SpringBoard')})
    result['checks']['build'] = releases.ios_profile('13.7')['build'] in result['sysctl']
    return dict(identity, **result)


def verify_boot(args):
    debug = [d for d in devices() if d['pid'] == '4142' and args.port in (None, d['port'])]
    if args.usb_mode == 'debug' or (args.usb_mode == 'auto' and debug and args.device_id is None):
        from console import Console

        def run(cmd):
            with io.TextIOWrapper(io.BytesIO()) as output, contextlib.redirect_stdout(output):
                code = console.execute(cmd, 45)
                if code:
                    raise RuntimeError(f'Console command failed: {cmd}')
                return output.buffer.getvalue()

        found = []
        for device in debug:
            with contextlib.closing(Console(device=selected_usb(device))) as console:
                live = dict(live_identity(run(IDENTITY)), port=device['port'], usb_mode='debug')
                if live['board'] and matches(args, live):
                    found.append((live, device))
        live, device = one(found)
        with contextlib.closing(Console(device=selected_usb(device))) as console:
            return evidence(run, live)
    workspaces = [args.workspace] if args.workspace else [
        workspace(args, b) for b in ([args.board] if args.board else BOARDS)]
    found = []
    for number, port in endpoints(args):
        for ws in workspaces:
            key = ws / 'ssh-keys/id_ed25519'
            if not key.exists():
                continue
            run = remote(number, key)
            try:
                live = dict(live_identity(run(IDENTITY)), port=port, device_id=number, usb_mode='native')
            except (subprocess.CalledProcessError, ValueError):
                continue
            if live['board'] and matches(args, live):
                found.append((live, run))
                break
    live, run = one(found)
    return evidence(run, live)


if __name__ == '__main__':
    main()
