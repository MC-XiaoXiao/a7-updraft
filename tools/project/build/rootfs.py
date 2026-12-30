"""Open selected stock System files from a restore IPSW with their metadata."""
from contextlib import contextmanager
import json
import os
from pathlib import Path
import plistlib
import shutil
import subprocess
import tarfile
import tempfile
from zipfile import ZipFile

from project import ROOT
from project.build.releases import resolve_source


def reader() -> Path:
    override = os.environ.get('A7_ROOTFS_READER')
    if override:
        return Path(override).expanduser().resolve()
    source = ROOT / 'tools/rootfs'
    installed = ROOT / 'build/host/rootfs-extract'
    if installed.is_file() and installed.stat().st_mtime >= max(
            path.stat().st_mtime for path in source.rglob('*.go')):
        return installed
    go = ROOT / 'tools/prefix/libexec/go/bin/go'
    if not go.is_file():
        go = shutil.which('go')
    if not go:
        raise ValueError('Go is required for IPSW System sources. Supply a directory or tar with --source.')
    installed.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=installed.parent) as temporary:
        pending = Path(temporary) / installed.name
        subprocess.run([go, 'build', '-buildvcs=false', '-o', pending, '.'], cwd=source, check=True)
        pending.replace(installed)
    return installed


def _local_command(ipsw: Path, board: str, component: str):
    with ZipFile(ipsw) as archive:
        manifest = plistlib.loads(archive.read('BuildManifest.plist'))
        identity = next((item for item in manifest['BuildIdentities']
                         if item['Info']['DeviceClass'] == board), None)
        if identity is None:
            raise ValueError(f'{ipsw.name} has no build identity for {board}')
        image = identity['Manifest'][component]['Info']['Path']
        if component == 'OS':
            return [reader(), '-ipsw', ipsw, '-dmg', image]
        directory = ROOT / 'build/firmware' / manifest['ProductBuildVersion'] / f'{board}-{archive.getinfo(image).CRC:08x}'
    return [reader(), '-ipsw', ipsw, '-board', board, '-component', component,
            '-cache', directory / 'cryptex-cache']


def extract(ipsw: Path, board: str, roots: list[str], output: Path, component: str = 'OS') -> None:
    with output.open('wb') as target:
        subprocess.run([*_local_command(ipsw, board, component), '-tar', *roots], stdout=target, check=True)


def stream_command(ipsw: Path, dmg: str, mode: str, *, manifest: Path | None = None,
                   skip_compressed_hash: bool = False, roots: list[str] = (),
                   exclude_file: Path | None = None, board: str | None = None, component: str = 'OS'):
    command = ([reader(), '-ipsw', ipsw, '-dmg', dmg] if component == 'OS'
               else _local_command(ipsw, board, component))
    command.extend(['-stream-mode', mode])
    if manifest is not None:
        command.extend(['-manifest', manifest])
    if exclude_file is not None:
        command.extend(['-exclude-file', exclude_file])
    if skip_compressed_hash:
        command.append('-skip-compressed-hash')
    command.extend(roots)
    return command


def stream_stats(ipsw: Path, dmg: str, *, exclude_file: Path | None = None,
                 roots: list[str] = (), board: str | None = None, component: str = 'OS') -> dict[str, int]:
    command = stream_command(ipsw, dmg, 'stats', exclude_file=exclude_file, roots=roots,
                             board=board, component=component)
    out = subprocess.run(command, stdout=subprocess.PIPE, stderr=subprocess.PIPE, check=True).stdout
    return json.loads(out.decode())


def rootfs_stats(ipsw: Path, board: str, roots: list[str] = (), component: str = 'OS',
                 *, exclude_file: Path | None = None) -> dict[str, int]:
    command = [*_local_command(ipsw, board, component), '-stream-mode', 'stats']
    if exclude_file is not None:
        command.extend(['-exclude-file', exclude_file])
    return json.loads(subprocess.check_output([*command, *roots]))


@contextmanager
def stream(ipsw: Path, board: str, roots: list[str], component: str = 'OS'):
    command = [*_local_command(ipsw, board, component), '-tar', *roots]
    with subprocess.Popen(command, stdout=subprocess.PIPE) as process:
        with tarfile.open(fileobj=process.stdout, mode='r|') as archive:
            yield archive
            for _ in archive:
                pass
        if process.wait():
            raise subprocess.CalledProcessError(process.returncode, command)


def source_command(source, component: str = 'OS'):
    """Read auxiliary files locally or through the extractor's HTTP range cache."""
    if source['present']:
        location = source['ipsw']
        if component != 'OS':
            return _local_command(location, source['board'], component)
    else:
        from project.device.ipsw import lookup_online
        info = lookup_online(source['product'], source['version'], source['build'])
        location = info['url'].replace('http://', 'https://', 1)
    command = [reader(), '-ipsw', location, '-board', source['board'],
               '-cache', ROOT / 'build/rootfs/range-cache']
    if component != 'OS':
        command.extend(['-component', component])
    return command


def load_rootfs_manifest(profile, release) -> dict | None:
    if 'rootfs_manifest' not in profile:
        return None
    manifest = json.loads((ROOT / profile['rootfs_manifest']).read_text())
    manifest['donor'] = resolve_source(release, manifest['donor'], profile=profile)
    major = str(release['major'])
    for key in ('copy', 'exclude'):
        paths = manifest[key]
        manifest[key] = [path.format(launchd_cache=release['launchd_cache']).lstrip('/')
                         for path in paths['common'] + paths.get(major, [])]
    return manifest


def ensure_donor_tar(profile, release) -> Path:
    manifest = load_rootfs_manifest(profile, release)
    donor = manifest['donor']
    cache = ROOT / 'build/rootfs'
    build = release['build']
    target = cache / donor['board'] / build / 'System.tar'
    stamp = target.with_suffix('.tar.json')
    if target.is_file() and stamp.is_file():
        meta = json.loads(stamp.read_text())
        if meta.get('board') == donor['board'] and meta.get('build') == build and meta.get('copy') == manifest['copy']:
            return target
    target.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=target.parent) as temporary:
        pending = Path(temporary) / target.name
        with pending.open('wb') as output:
            subprocess.run([*source_command(donor), '-tar', *manifest['copy']],
                           stdout=output, check=True)
        os.replace(pending, target)
    stamp.write_text(json.dumps({'board': donor['board'], 'build': build, 'copy': manifest['copy']}, indent=2) + '\n')
    return target
