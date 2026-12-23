"""Build native BGRA snapshots and the PrideWeave draw adapter for A7."""
import argparse
import hashlib
import json
import mmap
from pathlib import Path
import shutil
import struct
import subprocess
import sys
import tempfile

from project import ROOT
from project.build.context import PATCH_DIR
from project.dyld.edit_image import image_location
from project.dyld.fixups import ExportImage, resolve_export
from project.dyld.image import export_data
from project.dyld.recover import _function_starts, _stub_symbols, layout
from project.build.releases import RELEASES, build_ios_major, ios_profile
from project.build.signing import code_directory_hashes, sign_entitlement
from project.build.shared_cache_patch import cache_offset, rehash

FORMAT_PROFILE = PATCH_DIR / 'watch-gallery-bgra.json'
PRIDE_PROFILE = PATCH_DIR / 'pride-weave-draw.json'
PRIDE_BUNDLE = 'System/Library/NanoTimeKit/FaceBundles/NTKPrideWeaveFaceBundleCompanion.bundle'
PRIDE_EXECUTABLE = PRIDE_BUNDLE + '/NTKPrideWeaveFaceBundleCompanion'
PRIDE_HELPER = PRIDE_BUNDLE + '/NTKPrideWeaveA7Compat.dylib'


def build_pride_weave(source: Path, output: Path, cache: Path, build: str | None = None, *,
                      ios: str | None = None, profile_path: Path = PRIDE_PROFILE) -> dict:
    from project.build.binary_patch import apply_profile
    from project.gpu import metal_link

    # Older callers passed the Apple build to select the compiler's deployment target.
    if ios is None and build is not None:
        ios = next((version for version, item in RELEASES.items()
                    if item.get('build') == build), None)
        if ios is None:
            major = build_ios_major(build)
            if major is not None:
                ios = str(major)
    release = ios_profile(ios)
    output.mkdir(parents=True, exist_ok=True)
    metal_link.FRAMEWORKS = tuple('System/Library/Frameworks/'+name+'.framework/'+name
                                  for name in ('Foundation', 'Metal'))
    metal_link.LIBRARIES = (('libobjc', '/usr/lib/libobjc.A.dylib'),
                            ('libSystem', '/usr/lib/libSystem.B.dylib'))
    flags, _ = metal_link.native_link_stubs(cache, output / 'link')
    helper = output / 'NTKPrideWeaveA7Compat.dylib'
    subprocess.run([
        str(ROOT/'tools/prefix/bin/clang-arm64'), '-isysroot', str(ROOT/'tools/sdk'/release['sdk_source']['directory']),
        '-O2', '-fobjc-arc', '-dynamiclib', '-Wno-fuse-ld-path', '-fuse-ld='+shutil.which('ld64.lld'),
        f"-Wl,-platform_version,ios,{release['version']},{release['sdk']},-adhoc_codesign",
        '-Wl,-install_name,@loader_path/NTKPrideWeaveA7Compat.dylib',
        *flags, '-lobjc', '-lSystem', '-framework', 'Foundation', '-framework', 'Metal',
        str(ROOT/'drivers/gpu/user/NTKPrideWeaveA7Compat.m'), '-o', str(helper)
    ], check=True)
    sign_entitlement(helper, {})
    helper.chmod(0o755)
    result = apply_profile(source, output/'NTKPrideWeaveFaceBundleCompanion', profile_path)
    data = helper.read_bytes()
    result['helper'] = dict(path=str(helper.resolve()), bytes=len(data),
                            sha256=hashlib.sha256(data).hexdigest(),
                            cdhashes=[entry[:20].hex() for entry in code_directory_hashes(data)])
    return result


def format_instruction(data, rule: dict) -> tuple[int, int, bytes]:
    _, _, header = image_location(data, rule['image'])
    segments, sections = layout(data, header)
    text = next(item for item in sections if item['segment'] == '__TEXT' and item['name'] == '__text')
    base = next(item['vm'] for item in segments if item['file'] == header and item['length'])
    exports = ExportImage(base, export_data(data, header), [], [])
    function = resolve_export(lambda _: exports, rule['image'], rule['function']).address
    end = next((address for address in _function_starts(data, header) if address > function),
               text['vm'] + text['size'])
    stubs = _stub_symbols(data, header)
    before, after = bytes.fromhex(rule['before']), bytes.fromhex(rule['after'])
    start, stop = cache_offset(data, function), cache_offset(data, end - 4) + 4
    offsets = []
    for call in range(start, stop, 4):
        word, = struct.unpack_from('<I', data, call)
        if word >> 26 != 0b100101:
            continue
        displacement = ((word & 0x1ffffff) - (word & 0x2000000)) * 4
        if stubs.get(function + call - start + displacement) != rule['call']:
            continue
        first = max(start, call - 4 * rule['argument_instructions'])
        offsets.extend(at for at in range(first, call, 4) if data[at:at+4] in (before, after))
    if len(offsets) != 1:
        raise ValueError(f"{rule['function']} has {len(offsets)} snapshot format arguments")
    offset, = offsets
    return function + offset - start, offset, data[offset:offset+4]


def patch_cache(source: Path, output: Path, build: str | None = None, *,
                profile_path: Path = FORMAT_PROFILE) -> dict:
    rule = json.loads(profile_path.read_text())
    wanted = bytes.fromhex(rule['after'])
    with source.open('rb') as stream, mmap.mmap(stream.fileno(), 0, access=mmap.ACCESS_READ) as data:
        address, offset, before = format_instruction(data, rule)
        report = dict(description=rule['description'], source_size=len(data),
                      source_sha256=hashlib.sha256(data).hexdigest(),
                      cache_uuid=data[88:104].hex(),
                      patches=[] if before == wanted else [dict(
                          address=hex(address), offset=offset, before=before.hex(), after=wanted.hex(),
                          function=rule['function'], operation=rule['description'])])
    if build is not None:
        report['source_build'] = build
    output.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=output.parent) as temporary:
        pending = Path(temporary) / output.name
        shutil.copyfile(source, pending)
        with pending.open('r+b') as stream, mmap.mmap(stream.fileno(), 0) as data:
            start, capacity = struct.unpack_from('<QQ', data, 40)
            signature = data[start:start+capacity]
            if before != wanted:
                data[offset:offset+4] = wanted
                signature = rehash(data, signature)
                data[start:start+capacity] = signature + bytes(capacity-len(signature))
                data.flush()
            report.update(output=str(output.resolve()), output_sha256=hashlib.sha256(data).hexdigest(),
                          cdhashes=[entry[:20].hex() for entry in code_directory_hashes(signature)],
                          already_present=before == wanted)
        pending.replace(output)
    return report


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--input', type=Path, required=True)
    parser.add_argument('--output', type=Path, required=True)
    parser.add_argument('--rules', type=Path, default=FORMAT_PROFILE)
    parser.add_argument('--profile', type=Path, help='write a report of the resolved patch')
    args = parser.parse_args(argv)
    report = patch_cache(args.input, args.output, profile_path=args.rules)
    if args.profile:
        args.profile.write_text(json.dumps({key: value for key, value in report.items()
                                          if key != 'output'}, indent=2)+'\n')
    print(json.dumps(report, indent=2))
    return 0
