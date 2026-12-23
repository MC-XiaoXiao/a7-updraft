"""Apply a System file manifest to offline, mounted System and Data volumes."""
import argparse
import json
import os
from pathlib import Path
import shutil
import tarfile


def install(manifest: Path, system_root: Path, data_root: Path | None = None,
            *, plan_only=False) -> dict:
    record = json.loads(manifest.read_text())
    archive = Path(record['archive'])
    if not archive.is_absolute():
        archive = manifest.parent / archive
    roots = {'system': system_root, 'data': data_root}
    entries = []
    for entry in record['files']:
        path = entry['path'].lstrip('/')
        volume = entry.get('volume', 'data' if path == 'private/var' or path.startswith('private/var/') else 'system')
        relative = entry.get('volume_path', path[len('private/var'):].lstrip('/') if volume == 'data' else path)
        root = roots[volume]
        if root is None:
            raise ValueError('This package contains Data files; supply --data-root')
        entries.append((path, root / relative, volume))
    if not plan_only:
        directories = []
        with tarfile.open(archive) as package:
            for path, destination, _ in entries:
                member = package.getmember(path)
                destination.parent.mkdir(parents=True, exist_ok=True)
                if member.isdir():
                    destination.mkdir(exist_ok=True)
                    directories.append((destination, member))
                    continue
                if destination.is_symlink() or member.issym() or member.islnk():
                    destination.unlink(missing_ok=True)
                if member.issym():
                    destination.symlink_to(member.linkname)
                elif member.islnk():
                    link = next(target for name, target, _ in entries if name == member.linkname)
                    os.link(link, destination)
                else:
                    with package.extractfile(member) as source, destination.open('wb') as target:
                        shutil.copyfileobj(source, target)
                os.chown(destination, member.uid, member.gid, follow_symlinks=False)
                if not member.issym():
                    destination.chmod(member.mode)
                    os.utime(destination, (member.mtime, member.mtime))
        for destination, member in reversed(directories):
            os.chown(destination, member.uid, member.gid)
            destination.chmod(member.mode)
            os.utime(destination, (member.mtime, member.mtime))
    return {'manifest': str(manifest), 'archive': str(archive), 'plan_only': plan_only,
            'files': [dict(path=path, destination=str(destination), volume=volume)
                      for path, destination, volume in entries]}


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--manifest', type=Path, required=True, help='build system system-files.json')
    parser.add_argument('--system-root', type=Path, required=True, help='mounted, writable System volume')
    parser.add_argument('--data-root', type=Path, help='mounted, writable Data volume')
    parser.add_argument('--plan-only', action='store_true')
    args = parser.parse_args(argv)
    print(json.dumps(install(args.manifest, args.system_root, args.data_root,
                             plan_only=args.plan_only), indent=2))
    return 0
