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


def _extract_command(ipsw: Path, board: str, roots: list[str]):
    with ZipFile(ipsw) as archive:
        manifest = plistlib.loads(archive.read('BuildManifest.plist'))
        identity = next((item for item in manifest['BuildIdentities']
                         if item['Info']['DeviceClass'] == board), None)
        if identity is None:
            raise ValueError(f'{ipsw.name} has no build identity for {board}')
        image = identity['Manifest']['OS']['Info']['Path']
    return [reader(), '-ipsw', ipsw, '-dmg', image, '-tar', *roots]


def extract(ipsw: Path, board: str, roots: list[str], output: Path) -> None:
    with output.open('wb') as target:
        subprocess.run(_extract_command(ipsw, board, roots), stdout=target, check=True)


def stream_command(ipsw: Path, dmg: str, mode: str, *, manifest: Path | None = None,
                   skip_compressed_hash: bool = False, roots: list[str] = (),
                   exclude_file: Path | None = None):
    command = [reader(), '-ipsw', ipsw, '-dmg', dmg, '-stream-mode', mode]
    if manifest is not None:
        command.extend(['-manifest', manifest])
    if exclude_file is not None:
        command.extend(['-exclude-file', exclude_file])
    if skip_compressed_hash:
        command.append('-skip-compressed-hash')
    command.extend(roots)
    return command


def stream_stats(ipsw: Path, dmg: str, *, exclude_file: Path | None = None,
                 roots: list[str] = ()) -> dict[str, int]:
    command = stream_command(ipsw, dmg, 'stats', exclude_file=exclude_file, roots=roots)
    out = subprocess.run(command, stdout=subprocess.PIPE, stderr=subprocess.PIPE, check=True).stdout
    return json.loads(out.decode())


@contextmanager
def stream(ipsw: Path, board: str, roots: list[str]):
    command = _extract_command(ipsw, board, roots)
    with subprocess.Popen(command, stdout=subprocess.PIPE) as process:
        with tarfile.open(fileobj=process.stdout, mode='r|') as archive:
            yield archive
            for _ in archive:
                pass
        if process.wait():
            raise subprocess.CalledProcessError(process.returncode, command)


def load_rootfs_manifest(profile, release) -> dict | None:
    if 'rootfs_manifest' not in profile:
        return None
    manifest = json.loads((ROOT / profile['rootfs_manifest']).read_text())
    major = str(release['major'])
    for key in ('copy', 'exclude'):
        paths = manifest[key]
        manifest[key] = [path.format(launchd_cache=release['launchd_cache']).lstrip('/')
                         for path in paths['common'] + paths.get(major, [])]
    return manifest


def ensure_donor_tar(profile, release) -> Path:
    from project.device import ipsw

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
    source = ipsw._find_fairplay_ipsw(dict(release, build_pinned=True), donor['board'])
    if source is None:
        url = ipsw.lookup_online(donor['product'], release['version'], build)['url']
        source = url.replace('http://', 'https://', 1)
    target.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=target.parent) as temporary:
        pending = Path(temporary) / target.name
        with pending.open('wb') as output:
            subprocess.run([reader(), '-ipsw', source, '-board', donor['board'],
                            '-cache', cache / 'range-cache', '-tar', *manifest['copy']],
                           stdout=output, check=True)
        os.replace(pending, target)
    stamp.write_text(json.dumps({'board': donor['board'], 'build': build, 'copy': manifest['copy']}, indent=2) + '\n')
    return target
