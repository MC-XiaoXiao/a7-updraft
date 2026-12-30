"""Relocate the retained G3 plugin onto the native Metal and IOGPU providers."""

import struct

from project.abi.core import match_text
from project.dyld.image import dependencies

IOGPU = '/System/Library/PrivateFrameworks/IOGPU.framework/IOGPU'
IOACCEL = '/System/Library/PrivateFrameworks/IOAccelerator.framework/IOAccelerator'
RENDERER = '/System/Library/Extensions/AppleMetalGLRenderer.bundle/AppleMetalGLRenderer'


def bindings(image, data, helper):
    # Reuse the IOAccelerator ordinal. The device owns both resource and queue
    # namespaces now. The donor's sharedRef and deviceRef must agree.
    libraries = dependencies(image.data)
    ordinal = libraries.index(IOACCEL) + 1
    old = IOACCEL.encode() + b'\0'
    start = data.index(old)
    data[start:start + len(old)] = IOGPU.encode().ljust(len(old), b'\0')
    for name, replacement in [('sharedRef', 'deviceRef'), ('ioAccelResourceList', 'ioGPUResourceList')]:
        data[:] = data.replace(name.encode() + b'\0', replacement.encode().ljust(len(name) + 1, b'\0'))

    helpers = {
        '_IOAccelResourceCreate': '_AGXA7CreateResource',
        '_IOConnectCallStructMethod': '_AGXA7DeviceQuery',
        '_IOConnectCallAsyncScalarMethod': '_AGXA7RegisterCounters',
    }
    result = {}
    for name, symbol in image.symbols().items():
        if symbol['type'] != 1:
            continue
        key = (symbol['descriptor'] >> 8, name)
        if name in helpers:
            result[key] = (helper, helpers[name])
        elif name == '___globalCommPage':
            result[key] = (ordinal, '___globalGPUCommPage')
        elif 'MTLIOAccelFragmentRenderCommandEncoder' in name:
            result[key] = (helper, name.replace('MTLIOAccelFragmentRenderCommandEncoder',
                                                'AGXA7FragmentRenderCommandEncoderBase'))
        elif 'MTLIOAccel' in name:
            result[key] = (ordinal, name.replace('MTLIOAccel', 'IOGPUMetal'))
        elif name.startswith('_IOAccel'):
            result[key] = (ordinal, name.replace('IOAccelShared', 'IOGPUDevice').replace('IOAccel', 'IOGPU'))
    return result


def resource_loads(image, data):
    # 20H392 IOGPUMetalResource._res lost clientSharedRW and both allocation
    # objects. Non-fragile ObjC ivars relocate _res, but not fields inside it.
    # Each fingerprint starts at a load through the donor's _res ivar.
    sites = []
    for field, old, new, shift, patterns in (
        ('virtualAddress', 0x88, 0x80, 10,
         ('884640f9880a00f9', '024540f9032540f9', 'c04640f9e10317aa', 'c24640f9c32640f9')),
        ('storageMode/cpuCacheMode', 0x98, 0x90, 15,
         ('09a149a9e8a707a9', '0aa149a9e82b07a9', '2aa549a9e9ab08a9',
          '2aa549a9e92b06a9', '05a149a9eb030032', '05a149a9ea030032')),
        ('heap', 0xd0, 0xb8, 10, ('136940f9033140f9',)),
    ):
        for pattern in patterns:
            for address in match_text(image, bytes.fromhex(pattern)):
                offset = image.offset(address)
                word, = struct.unpack_from('<I', data, offset)
                struct.pack_into('<I', data, offset, word - (((old - new) // 8) << shift))
                sites.append(dict(address=hex(address), field=field, old_offset=old, native_offset=new))
    return sites


def threaded_segments(image, data):
    # AGXA7ThreadedRenderPass traverses native segments itself in the merge
    # and copy paths. IOGPUResourceListMerge reads +0x1c and walks 64-byte
    # groups at +0x20. The outer list header is still 16 bytes.
    sites = []
    for old, new in (
        # Second segment after outer header + first segment + groups.
        ('092540b90a0b805228210a9b01a10091', '092d40b90a08805228210a9b01c10091'),
        # Copy loop group stride and segment lengths (main and final 3D).
        ('1a0b8052f52300f9e81340f9', '1a088052f52300f9e81340f9'),
        ('a91640b91a0b8052ea077db238291a9b', 'a91e40b91a0880520a0480d238291a9b'),
        ('a91640b9ea077db233291a9b', 'a91e40b90a0480d233291a9b'),
        # Advance source and destination after each memcpy.
        ('091540b928211a9b08610091a88319f8a81640b908551a9b15610091',
         '091d40b928211a9b08810091a88319f8a81e40b908551a9b15810091'),
        ('091540b928211a9b08610091a88319f8e0031caa', '091d40b928211a9b08810091a88319f8e0031caa'),
    ):
        address, = match_text(image, bytes.fromhex(old))
        offset = image.offset(address)
        data[offset:offset + len(old) // 2] = bytes.fromhex(new)
        sites.append(dict(address=hex(address), before=old, after=new))
    return sites


def pipeline_reference(cache):
    # Both 20H392 drivers read vertexFunction and enter createVertexStageAndLinkPipeline.
    # The 16H88 isVertexEnabled query has no corresponding descriptor selector.
    name = next(path for path in cache.images if path.endswith(('/AGXMetalA9', '/AGXMetalA10', '/AGXMetalA11')))
    driver = cache.image(name)
    a9 = name.endswith('/AGXMetalA9')

    def reference(pattern):
        address, = match_text(driver, bytes.fromhex(pattern))
        return dict(image=name, bytes=pattern, address=hex(address))

    if name.endswith('/AGXMetalA10'):
        # 21H16 createRenderPipeline +0x144 calls vertexFunction.
        # +0x760 calls G9 createVertexStageAndLinkPipeline at 0x21c8015ac.
        return dict(target_build='21H16',
                    reference=reference('e08700f9e00316aa89ea0494f70300aa'),
                    vertex_stage_reference=reference('e6031baae78f40f9c5020094e0830891'))
    return dict(target_build='20H392',
                reference=reference('e05700f9e00314aabc010594e05300f9' if a9 else 'e05700f9e00314aab9a10694e05300f9'),
                vertex_stage_reference=reference('f64340f9e70316aa0c020094ec000014' if a9 else 'f64340f9e70316aa10850194ec000014'))
