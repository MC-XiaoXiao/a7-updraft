"""Reconstruct the A7 camera plug-ins from Apple's J96 19H422 split cache."""
import argparse
import hashlib
import json
from pathlib import Path
import struct
import subprocess
import tempfile

from project.abi.core import adrp_target
from project.dyld.image import stub_symbols
from project.dyld.toolchain import EXTRACTOR_PYTHON
from project.gpu.cache_plugins import _branches, _selectors, _slide_slots, export_lookup, resolve_export
from project.gpu.dyld_abi import Cache
from project.gpu.package_user import sign_image
from project.gpu.standalone_abi import StandaloneImage
from project.gpu.standalone_macho import Binding, align, standalone

IMAGES = (
    '/System/Library/MediaCapture/H6ISP.mediacapture',
    '/System/Library/PrivateFrameworks/H6ISPServices.framework/H6ISPServices',
    '/System/Library/VideoProcessors/HDR.videoprocessor',
    '/System/Library/VideoProcessors/SIS.videoprocessor',
    '/System/Library/VideoDecoders/H264H6.videodecoder',
    '/System/Library/VideoDecoders/MP4VH6.videodecoder',
)
KEYS = ('_kFigCaptureSensorIDDictionaryKey_VideoStabilizationUseOpenGLES3',
        '_kFigSampleBufferProcessorMetadata_Property1', '_kFigSampleBufferProcessorMetadata_Property2')
KEY_LIBRARY = '/usr/lib/A7CaptureKeys.dylib'


def overlay_images(board, images):
    # J71s has the H6 capture pair and HDR. J71b retains only HDR.
    for name in images:
        if board == 'j71bap':
            if not name.endswith('/HDR.videoprocessor'):
                yield name
        elif board == 'd20ap' or name.endswith(('.videodecoder', '/SIS.videoprocessor')):
            yield name


def vendor_manifest(manifest, directory):
    """Adapt the vendor initializer used by 21H16 sharedCaptureDeviceVendor."""
    spec = json.loads(manifest.read_text())
    sources = manifest.parent / spec['source_dir']
    spec['source_dir'] = str(sources)
    vendor = spec['programs']['N51H6Vendor.dylib']
    unit = next(item for item in vendor['sources'] if item['source'] == 'N51H6Vendor.m')
    source = (sources / unit['source']).read_text()
    # The shared vendor calls the three-argument initializer directly.
    # Replace x2 only. CMIO's factory and discovery session are x3 and x4.
    source = source.replace('initWithDeviceCreateFunction:',
                            'initWithDefaultDeviceCreateFunction:cmioExtensionDeviceCreateFunction:cmioDiscoverySession:')
    source = source.replace('(id, SEL, DeviceCreate)', '(id, SEL, DeviceCreate, DeviceCreate, id)')
    source = source.replace('DeviceCreate create)', 'DeviceCreate create, DeviceCreate cmio, id session)')
    source = source.replace('selector, N51H6CaptureDeviceCreate)', 'selector, N51H6CaptureDeviceCreate, cmio, session)')
    directory.mkdir(parents=True, exist_ok=True)
    generated = directory.resolve() / unit['source']
    generated.write_text(source)
    unit['source'] = str(generated)
    target = directory / 'Build.json'
    target.write_text(json.dumps(spec, indent=2) + '\n')
    return target


def pack(source, donor, output):
    image = StandaloneImage(source)
    data = bytearray(image.data)
    _selectors(image, data)
    lookup = export_lookup(donor)
    exports = {}
    for name, symbol in image.symbols().items():
        if symbol['type'] != 1:
            continue
        ordinal = symbol['descriptor'] >> 8
        library = image.libraries[ordinal - 1]['path']
        address = resolve_export(lookup, library, name).address
        # Itanium RTTI points to the address point after the two vtable header words.
        addend = 16 if name.startswith('__ZTVN10__cxxabiv1') else 0
        exports[address + addend] = name, ordinal, int(bool(symbol['descriptor'] & 0x40)), addend
    # memcpy and memmove have the same cache address. The indirect symbol
    # table retains their distinct identities on the two H6 stubs.
    got = {}
    for pc, name in stub_symbols(image.data).items():
        page, load = struct.unpack('<II', image.read(pc, 8))
        got[adrp_target(pc, page) + ((load >> 10) & 4095) * 8] = name
    binds, rebases = [], []
    dependencies = [KEY_LIBRARY] if source.name == 'SIS.videoprocessor' else []
    for site, target in _slide_slots(image, donor):
        if target in exports:
            name, ordinal, weak, addend = exports[target]
            name = got.get(site, name)
            if name in KEYS:
                ordinal = len(image.libraries) + 1
            binds.append(Binding(site, name, ordinal, weak, 1, addend))
            struct.pack_into('<Q', data, image.offset(site), 0)
        else:
            value = image.pointer(site)
            assert any(s['name'] != '__LINKEDIT' and s['vmaddr'] <= value < s['vmaddr'] + s['vmsize']
                       for s in image.segments), (hex(site), hex(value))
            rebases.append(site)
    link = next(s for s in image.segments if s['name'] == '__LINKEDIT')
    end = max(s['vmaddr'] + s['vmsize'] for s in image.segments if s is not link)
    link['vmaddr'] = image.base + align(end - image.base)
    packed, layout = standalone(image, data, extra_bindings=binds, extra_rebases=rebases,
                                dependencies=dependencies, move_imageinfo=True)
    target = output / source.name
    target.write_bytes(packed)
    sign_image(target, 'com.apple.' + source.name)
    final = StandaloneImage(target)
    assert not list(_branches(final, final.read)) and final.exports() == image.exports()
    return dict(sha256=hashlib.sha256(final.data).hexdigest(), bindings=layout['eager_bindings'],
                rebases=layout['rebases'], exports=len(final.exports()), bytes=len(final.data))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('cache', type=Path)
    parser.add_argument('ipad_cache', type=Path)
    parser.add_argument('phone_cache', type=Path)
    parser.add_argument('output', type=Path)
    args = parser.parse_args()
    donor = Cache(args.cache, rebase=False)
    args.output.mkdir(parents=True, exist_ok=True)
    files = {}
    with tempfile.TemporaryDirectory() as temp:
        for name in IMAGES:
            source = Path(temp) / Path(name).name
            subprocess.run([EXTRACTOR_PYTHON.with_name('dyldex'), '-v', '0', '-e', name,
                            '-o', source, args.cache], check=True)
            files[name] = pack(source, donor, args.output)
    manifest = dict(author='Apple Inc.', build='20H392', reference='j71sap', system='d20ap',
                    reference_uuid=Cache(args.ipad_cache, rebase=False).data[88:104].hex(),
                    system_uuid=Cache(args.phone_cache, rebase=False).data[88:104].hex(),
                    donor=dict(board='j96ap', build='19H422', cache_uuid=donor.data[88:104].hex()),
                    images=files)
    (args.output / 'Source.json').write_text(json.dumps(manifest, indent=2) + '\n')


if __name__ == '__main__':
    main()
