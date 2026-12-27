"""Build a board camera overlay and optionally merge it into a boot manifest."""
import argparse
import hashlib
import io
import json
from pathlib import Path
import plistlib
import struct
import tarfile

from project import ROOT
from project.abi.macho import MachO
from project.build import firmware, rootfs
from project.build.binary_patch import sign
from project.build.context import BUILD, DEFAULT_BOARD, RELEASE, board_profile, board_profiles, firmware_input
from project.build.ios13 import trust_container
from project.build.programs import build_programs
from project.build.signing import overlay_trustcache

MANIFEST = ROOT / 'drivers/camera/Build.json'
DONOR = firmware_input(Path(RELEASE['build'] or RELEASE['version']) / RELEASE['mother_board'] / 'camera')


def input_digest(board: str, release: dict | None = None) -> str:
    """Hash camera userspace sources, profile plist, and build logic for cache invalidation."""
    rel = release or RELEASE
    profile = board_profile(board, rel['version'])
    cam_profile = profile['camera_profile']
    hasher = hashlib.sha256()
    hasher.update(json.dumps({
        'board': profile['board'],
        'board_code': profile['board_code'],
        'camera_profile': cam_profile,
        'build': rel['build'],
        'version': rel['version'],
        'sdk': rel['sdk'],
        'camera_framework': rel['camera_framework'],
        'camera_h264h4_encoder': bool(rel.get('camera_h264h4_encoder')),
    }, sort_keys=True).encode())
    paths = [
        MANIFEST,
        Path(__file__),
        MANIFEST.parent / 'resources' / cam_profile / 'AVCaptureSession.plist',
        ROOT / 'boards/apple' / profile['board'] / 'resources/ios12/System.tar.gz',
        *sorted((MANIFEST.parent / 'userspace').rglob('*')),
    ]
    if rel.get('camera_h264h4_encoder'):
        paths.append(ENCODER_SOURCE)
    for path in paths:
        if path.is_file():
            hasher.update(str(path.relative_to(ROOT)).encode() + b'\0')
            with path.open('rb') as stream:
                hasher.update(hashlib.file_digest(stream, 'sha256').digest())
    return hasher.hexdigest()


def _inject_dylib(source: Path, target: Path, dependency: str) -> None:
    original = MachO(source)
    data = bytearray(original.data)
    commands, command_bytes = struct.unpack_from('<2I', data, 16)
    end = 32 + command_bytes
    name = dependency.encode() + b'\0'
    size = (24 + len(name) + 7) & ~7
    first_section = min(section['offset'] for section in original.sections if section['offset'])
    assert end + size <= first_section
    command = struct.pack('<6I', 0xc, size, 24, 0, 0, 0) + name
    data[end:end + size] = command + bytes(size - len(command))
    struct.pack_into('<2I', data, 16, commands + 1, command_bytes + size)
    target.write_bytes(data)
    sign(target)
    target.chmod(0o755)


MEDIA = 'System/Library/Frameworks/MediaToolbox.framework'
SERVER = 'usr/sbin/mediaserverd'
JOB = 'System/Library/LaunchDaemons/com.apple.mediaserverd.plist'
ENCODER = 'System/Library/VideoEncoders/H264H4.videoencoder'
ENCODER_SOURCE = firmware.MANIFEST.parent / json.loads(firmware.MANIFEST.read_text())['components']['H264H4']['file']


def build_encoder(directory):
    """Repack the unmodified A7 encoder for the 16 KB dyld loader."""
    from project.gpu.package_user import sign_image
    from project.gpu.standalone_macho import standalone

    image = MachO(ENCODER_SOURCE)
    packed, _ = standalone(image, bytearray(image.data))
    output = directory / Path(ENCODER).name
    output.write_bytes(packed)
    sign_image(output, 'com.apple.H264H4.videoencoder')
    return output


def _stock_files(directory, mediaserverd, launchd_plist):
    paths = {}
    missing = {}
    for name, supplied, cached in [(SERVER, mediaserverd, 'mediaserverd'),
                                   (JOB, launchd_plist, 'launchd.plist')]:
        source = supplied or DONOR / cached
        if supplied is None and not source.exists():
            source = directory / cached
            missing[name] = source
        paths[name] = source
    if missing:
        with rootfs.stream(Path(RELEASE['ipsw']), RELEASE['mother_board'], list(missing)) as archive:
            for member in archive:
                if member.name in missing:
                    missing[member.name].write_bytes(archive.extractfile(member).read())
    return paths[SERVER], paths[JOB]


def _camera_setup(board, code, output):
    name = f'{MEDIA}/{code}/CameraSetup.plist'
    donor = ROOT / 'boards/apple' / board / 'resources/ios12/System.tar.gz'
    if donor.exists():
        with tarfile.open(donor) as archive:
            if name in archive.getnames():
                output.write_bytes(archive.extractfile(name).read())
                return output


def build(directory, boot, mediaserverd, launchd_plist, board=DEFAULT_BOARD):
    directory.mkdir(parents=True, exist_ok=True)
    vendor_dir = directory / 'h6-vendor'
    built, _ = build_programs(MANIFEST, vendor_dir, ios_version=RELEASE['version'], ios_sdk=RELEASE['sdk'])
    mediaserverd, launchd_plist = _stock_files(vendor_dir, mediaserverd, launchd_plist)
    vendor = built['N51H6Vendor.dylib']
    vendor_hash = hashlib.sha256(vendor.read_bytes()).hexdigest()[:12]
    dependency = f'/usr/lib/N51H6Vendor-{vendor_hash}.dylib'
    server = vendor_dir / 'mediaserverd-camera'
    _inject_dylib(mediaserverd, server, dependency)

    job = plistlib.loads(launchd_plist.read_bytes())
    profile = board_profile(board)
    code = profile['board_code']
    config = MANIFEST.parent / 'resources' / profile['camera_profile'] / 'AVCaptureSession.plist'
    framework = RELEASE['camera_framework']
    target = f'{framework}/{code}'
    paths = [
        (config, f'{target}/AVCaptureSession.plist', 0o644),
        (vendor, dependency.lstrip('/'), 0o755),
        (server, job['ProgramArguments'][0].lstrip('/'), 0o755),
        (built['camera-source-cache'], 'usr/local/bin/camera-source-cache', 0o755),
    ]
    # CoreMedia no longer exports three H4 capture metadata keys on 14/15.
    if RELEASE.get('camera_h264h4_encoder'):
        paths.append((build_encoder(directory), ENCODER, 0o755))
    setup = _camera_setup(board, code, vendor_dir / 'CameraSetup.plist')
    if setup:
        paths.append((setup, f'{target}/CameraSetup.plist', 0o644))
    archive = directory / 'camera-system-overlay.tar'
    files = {}
    with tarfile.open(archive, 'w', format=tarfile.USTAR_FORMAT) as tar:
        for source, name, mode in paths:
            data = source.read_bytes()
            entry = tarfile.TarInfo(name)
            entry.mode, entry.size = mode, len(data)
            tar.addfile(entry, io.BytesIO(data))
            files[name] = hashlib.sha256(data).hexdigest()

    module, signatures = overlay_trustcache(archive)
    standalone = archive.with_suffix('.trustcache')
    standalone.write_bytes(module)
    package = {'board': board, 'build': RELEASE['build'], 'input_sha256': input_digest(board),
               'archive': str(archive),
               'archive_sha256': hashlib.sha256(archive.read_bytes()).hexdigest(),
               'trustcache': str(standalone), 'trustcache_sha256': hashlib.sha256(module).hexdigest(),
               'files': files, 'code_directories': signatures}
    (directory / 'camera-overlay.json').write_text(json.dumps(package, indent=2) + '\n')
    if boot is None:
        return package

    previous = Path(boot['trustcache']).read_bytes()
    count, = struct.unpack_from('<I', previous)
    offsets = [*struct.unpack_from(f'<{count}I', previous, 4), len(previous)]
    modules = [previous[a:b] for a, b in zip(offsets, offsets[1:])]
    if module not in modules:
        modules.append(module)
    combined = trust_container(modules)
    trust = directory / 'boot.trustcache'
    trust.write_bytes(combined)
    boot['trustcache'] = str(trust)
    boot['assets']['boot.trustcache'] = hashlib.sha256(combined).hexdigest()
    boot['camera_system_overlay'] = package
    boot['full_system_boot_verified'] = False
    (directory / 'boot-manifest.json').write_text(json.dumps(boot, indent=2) + '\n')
    return package


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    boards = [name for name, profile in board_profiles().items() if 'camera_profile' in profile]
    parser.add_argument('--board', choices=boards)
    parser.add_argument('--base-manifest', type=Path)
    parser.add_argument('--mediaserverd', type=Path)
    parser.add_argument('--launchd-plist', type=Path)
    parser.add_argument('--output-directory', type=Path, default=BUILD / 'camera-firmware')
    args = parser.parse_args(argv)
    directory = args.output_directory.resolve()
    boot = None
    if args.base_manifest:
        if args.base_manifest.resolve().parent == directory:
            parser.error('use a separate output directory for the camera firmware')
        boot = json.loads(args.base_manifest.read_text())
        boot['base_manifest'] = str(args.base_manifest.resolve())
    manifest_board = boot.get('board') if boot else None
    if args.board and manifest_board and args.board != manifest_board:
        parser.error(f'--board {args.board} conflicts with base manifest board {manifest_board}')
    board = args.board or manifest_board or DEFAULT_BOARD
    if board not in boards or 'camera_profile' not in board_profile(board):
        parser.error(f'unsupported camera board {board!r}')
    package = build(directory, boot, args.mediaserverd, args.launchd_plist, board)
    print(json.dumps(package, indent=2))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
