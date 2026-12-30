"""Compile on-device SSHRD install helpers and patch MobileKeyBag preserve-BAG1."""
from __future__ import annotations

from pathlib import Path
import plistlib
import shutil
import subprocess

from project import ROOT
from project.build import binary_patch, context, signing

SOURCES = ROOT / 'tools/a7-boot/flash'
MOBILEKEYBAG_REMOTE = '/System/Library/PrivateFrameworks/MobileKeyBag.framework/MobileKeyBag'
# KBSaveSystemBagHandle 5th argument: mov w4, #0 -> mov w4, #1 to preserve global BAG1.
PRESERVE_BAG1 = (0x8d20, bytes.fromhex('04008052'), bytes.fromhex('24008052'))


def _needs_build(output: Path, inputs: list[Path]) -> bool:
    if not output.is_file():
        return True
    mtime = output.stat().st_mtime
    return any(path.stat().st_mtime > mtime for path in inputs)


def build_helpers(output_dir: Path | None = None, *, rebuild: bool = False) -> dict[str, Path]:
    """Compile fscheck, a7-decmpfs, and create_systembag for the iOS 12 SSHRD."""
    directory = (output_dir or ROOT / 'build/apple/s5l8960x/flash-helpers').resolve()
    directory.mkdir(parents=True, exist_ok=True)
    linker = shutil.which('ld64.lld')
    if not linker:
        raise RuntimeError('ld64.lld is required to compile ARM64 flash helpers')
    clang = ROOT / 'tools/prefix/bin/clang-arm64'
    sdk = context.SDK_SOURCE
    if not clang.exists() or not sdk.is_dir():
        raise RuntimeError('Missing clang-arm64 or iOS SDK; run ./project.sh bootstrap first')

    specs = [
        ('fscheck', SOURCES / 'fscheck.c', None),
        ('a7-decmpfs', SOURCES / 'a7-decmpfs.c', None),
        ('a7-cache-patch', SOURCES / 'a7-cache-patch.c', None),
        ('create_systembag', SOURCES / 'create_systembag.c', SOURCES / 'create_systembag.entitlements'),
        ('locker', SOURCES / 'locker.c', SOURCES / 'create_systembag.entitlements'),
    ]
    built: dict[str, Path] = {}
    for name, src, ent_path in specs:
        out = directory / name
        deps = [src, *([ent_path] if ent_path else [])]
        if rebuild or _needs_build(out, deps):
            subprocess.run([
                str(clang), '--target=arm64-apple-ios12.0', '-isysroot', str(sdk),
                '-O2', '-Wno-fuse-ld-path', '-fuse-ld=' + linker,
                '-Wl,-platform_version,ios,12.0,12.0,-adhoc_codesign',
                str(src), '-o', str(out),
            ], check=True)
            if ent_path is not None:
                entitlements = plistlib.loads(ent_path.read_bytes())
                signing.sign_entitlement(out, entitlements)
            signing.verify(out)
        built[name] = out
    return built


def patch_mobilekeybag(native_data: bytes, output: Path) -> Path:
    """Apply the verified 16H81/16H88 preserve-BAG1 single-instruction patch and re-sign."""
    offset, before, after = PRESERVE_BAG1
    if len(native_data) < offset + 4 or native_data[offset:offset + 4] != before:
        raise ValueError(f'Unexpected MobileKeyBag bytes at {offset:#x}; refusing to patch')
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_bytes(native_data[:offset] + after + native_data[offset + 4:])
    binary_patch.sign(output)
    signing.verify(output)
    return output
