"""Open selected stock System files from a restore IPSW with their metadata."""
from contextlib import contextmanager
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
            path.stat().st_mtime for path in source.iterdir() if path.is_file()):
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
