"""Unified userspace program compiler driven by per-driver Build.json manifests."""
from __future__ import annotations

import json
from pathlib import Path
import plistlib
import shutil
import subprocess

from project import ROOT
from project.build.context import BIN, RELEASE, SDK_SOURCE
from project.build.signing import sign_entitlement

COMMON_FLAGS = ['-march=armv8-a', '-O2', '-Wall', '-Wextra', '-Werror', '-Wno-fuse-ld-path']


def _expand(flags, fields):
    return [flag.format_map(fields) for flag in flags]


def build_programs(manifest_path: Path, output: Path, *, capabilities: dict | None = None,
                   extra_ldflags: list[str] | tuple[str, ...] = (),
                   sdk: Path | None = None, ios_version: str | None = None,
                   ios_sdk: str | None = None) -> tuple[dict[str, Path], list[Path]]:
    """Compile all userspace programs declared in a driver Build.json manifest."""
    manifest = json.loads(manifest_path.read_text())
    base_dir = manifest_path.parent
    source_dir = base_dir / manifest.get('source_dir', 'user')
    sdk_path = sdk or SDK_SOURCE
    version = ios_version or RELEASE['version']
    sdk_ver = ios_sdk or RELEASE['sdk']
    major = int(version.split('.')[0])
    caps = capabilities or {}
    linker = shutil.which('ld64.lld')
    if not linker:
        raise RuntimeError('ld64.lld is required to link userspace driver programs')
    output.mkdir(parents=True, exist_ok=True)
    fields = {'ios': version, 'sdk': sdk_ver, 'sdk_root': str(sdk_path),
              'source_dir': str(source_dir), 'root': str(ROOT)}
    built: dict[str, Path] = {}
    files: list[Path] = []
    for name, program in manifest.get('programs', {}).items():
        extra_sources = (caps.get(program['extra_sources_capability'], [])
                         if 'extra_sources_capability' in program
                         else program.get('sources_by_build', {}).get(RELEASE['build'], []))
        entries = list(program['sources']) + list(extra_sources)
        includes = ['-I' + str(p) for p in _expand(program.get('include_dirs', []), fields)]
        cflags = _expand(program.get('cflags', []), fields)
        ldflags = _expand(program.get('ldflags', []), fields)
        binary = output / name
        inputs: list[Path] = []
        if any(isinstance(item, dict) for item in entries):
            objects: list[Path] = []
            for item in entries:
                src_name = item['source'] if isinstance(item, dict) else item
                unit_flags = _expand(item.get('cflags', []), fields) if isinstance(item, dict) else []
                src = source_dir / src_name
                obj = output / (src.stem + '.o')
                subprocess.run([BIN / 'clang-arm64', *COMMON_FLAGS, '-isysroot', sdk_path,
                                *includes, *cflags, *unit_flags, '-c', src, '-o', obj], check=True)
                inputs.append(src)
                objects.append(obj)
            subprocess.run([BIN / 'clang-arm64', *COMMON_FLAGS, '--ld-path=' + linker,
                            '-isysroot', sdk_path, *cflags, *objects, *extra_ldflags, *ldflags,
                            '-o', binary], check=True)
        else:
            inputs = [source_dir / item for item in entries]
            subprocess.run([BIN / 'clang-arm64', *COMMON_FLAGS, '--ld-path=' + linker,
                            '-isysroot', sdk_path, *includes, *cflags, *inputs,
                            *extra_ldflags, *ldflags, '-o', binary], check=True)
        if 'entitlements_capability' in program:
            permissions = caps.get(program['entitlements_capability'])
        elif isinstance(program.get('entitlements'), dict) and RELEASE['build'] in program['entitlements']:
            permissions = program['entitlements'][RELEASE['build']]
        else:
            permissions = program.get('entitlements')
        if isinstance(permissions, str):
            entitlements = source_dir / permissions
            sign_entitlement(binary, plistlib.loads(entitlements.read_bytes()),
                             der=major >= 15, modern=major >= 16)
            files.append(entitlements)
        elif isinstance(permissions, dict):
            sign_entitlement(binary, permissions, der=major >= 15, modern=major >= 16)
        binary.chmod(0o755)
        built[name] = binary
        files.extend([*inputs, binary])
    return built, files
