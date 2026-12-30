"""Translate resource records passed by the retained A7 GPU plugins."""
import json
import struct

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
from capstone.arm64 import ARM64_OP_IMM, ARM64_OP_MEM, ARM64_OP_REG, ARM64_REG_W2, ARM64_REG_X0
from project.abi.macho import MachO
from project.gpu.gl_native import imported_stub, resolve_site
from project import ROOT
from project.abi.core import match_text
from project.dyld.image import stub_symbols
from project.gpu.standalone_macho import align


DONOR_RESOURCE_SIZE = 112
EXTENDED_RESOURCE_SIZE = 120
PIPELINE_PROFILE = ROOT / 'patches/platforms/apple/s5l8960x/agx-metal-render-pipeline.json'
RESOURCE_PROFILE = ROOT / 'patches/platforms/apple/s5l8960x/metal-resource-native.json'


def native_pipeline_reference(target_cache, layouts):
    for rule in layouts:
        reference, vertex = rule['reference'], rule['vertex_stage_reference']
        native = target_cache.image(reference['image'])
        matches = match_text(native, bytes.fromhex(reference['bytes']))
        vertex_matches = match_text(native, bytes.fromhex(vertex['bytes']))
        if len(matches) == len(vertex_matches) == 1:
            reference['address'] = hex(matches[0])
            address = vertex_matches[0]
            vertex.update(address=hex(address), function_start=hex(address + vertex['function_start_offset']),
                          vertex_stage_entry=hex(address + vertex['vertex_stage_entry_offset']))
            return rule
    raise ValueError('Unsupported native Metal render-pipeline ABI')


def metal_render_pipeline_layout(image, data, target_cache, pipeline_reference=None):
    if target_cache is None:
        return None
    if not pipeline_reference:
        metal = target_cache.image('/System/Library/Frameworks/Metal.framework/Metal')
        descriptor = metal.classes()['MTLRenderPipelineDescriptorInternal']
        if any(m['selector'] == 'isVertexEnabled' for m in descriptor['methods']):
            return None
    profile = json.loads(PIPELINE_PROFILE.read_text())
    rule = pipeline_reference or native_pipeline_reference(target_cache, profile['layouts'])
    for patch in profile['patches']:
        before, after = (bytes.fromhex(patch[key]) for key in ('before', 'after'))
        matches = match_text(image, before)
        if len(matches) != 1:
            raise ValueError('Unsupported A7 Metal render-pipeline descriptor call')
        patch['address'] = hex(matches[0])
        offset = image.offset(matches[0])
        if data[offset:offset + len(before)] != before:
            raise ValueError('Unsupported A7 Metal render-pipeline descriptor call')
        data[offset:offset + len(before)] = after
    return dict(profile=str(PIPELINE_PROFILE), target_build=rule['target_build'],
        reference=rule['reference'], vertex_stage_reference=rule['vertex_stage_reference'],
        patches=profile['patches'], framework_methods_changed=False)


def _branch_target(site, word):
    displacement = word & 0x3ffffff
    return site + ((displacement ^ 0x2000000) - 0x2000000) * 4


def native_resource_descriptor_size(path):
    """Read the fixed descriptor length loaded by the native GL resource caller."""
    image = MachO(path)
    stubs = {address for address, symbol in stub_symbols(image.data).items()
             if symbol == '_IOAccelResourceCreate'}
    section = next(s for s in image.sections if s['name'] == '__text')
    base = section['address']
    code = image.read(base, section['size'])
    decoder = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    decoder.detail = True
    sizes = set()
    for index, (word,) in enumerate(struct.iter_unpack('<I', code)):
        offset = index * 4
        if not offset or word & 0xfc000000 != 0x94000000:
            continue
        if _branch_target(base + offset, word) not in stubs:
            continue
        argument = next(decoder.disasm(code[offset - 4:offset], base + offset - 4))
        if argument.mnemonic != 'mov':
            continue
        destination, value = argument.operands
        if destination.type == ARM64_OP_REG and destination.reg == ARM64_REG_W2 and value.type == ARM64_OP_IMM:
            sizes.add(value.imm)
    size, = sizes
    if size not in (DONOR_RESOURCE_SIZE, EXTENDED_RESOURCE_SIZE):
        raise ValueError(f'Unsupported native GPU resource descriptor size {size}')
    return size


def iogpu_resource_descriptor_size(cache):
    """Read argsSize from the A10 primary and suballocated buffer initializers."""
    driver = '/System/Library/Extensions/AGXMetalA10.bundle/AGXMetalA10'
    if driver not in cache.images:
        return 104  # 20H392 A9/A11
    image = cache.image(driver)
    sizes = set()
    for prefix in ('480340f9ff0f00f9', 'e45bc079e51340f9'):
        site, = match_text(image, bytes.fromhex(prefix))
        mov, = struct.unpack('<I', image.read(site + 8, 4))
        sizes.add((mov >> 5) & 0xffff)
    size, = sizes
    return size


def resource_create_adapter(start, native, *, descriptor_size=DONOR_RESOURCE_SIZE,
                            initialize_backing=True):
    """Prepare the native request on the stack and preserve the caller's record."""
    if descriptor_size == DONOR_RESOURCE_SIZE:
        code = bytearray.fromhex(
            '5fc001f101020054fd7bb8a9fd030091200440ade08700ad200441ade08701ad'
            '200442ade08702ad2018c03de01f803d')
        arguments, epilogue = bytes.fromhex('e1430091'), bytes.fromhex('fd7bc8a8c0035fd6')
    elif descriptor_size == EXTENDED_RESOURCE_SIZE:
        # 18H17 IOAccelSharedUserClient2 moves the union from +0x38 to +0x40.
        # The added +0x38 backing length is zero for the donor's requests.
        code = bytearray.fromhex(
            '5fc001f1c1020054fd7bb7a9fd030091200440ade08700ad2008c03de00f803d'
            '281840f9e87f04a92080c33c2180c43ce08702ad2080c53ce01f803d283440f9'
            'e84300f9')
        arguments, epilogue = bytes.fromhex('e1430091020f8052'), bytes.fromhex('fd7bc9a8c0035fd6')
    else:
        raise ValueError(f'Unsupported native GPU resource descriptor size {descriptor_size}')
    if initialize_backing:
        code += bytes.fromhex('ff1f00f9')  # str xzr, [sp, #0x38]
    code += arguments
    call = len(code)
    code += bytes(4) + epilogue

    # Preserve the native path for lengths other than the donor record's.
    delta = native - (start + 4)
    if delta & 3 or not -(1 << 20) <= delta < (1 << 20):
        raise ValueError('Resource adapter conditional branch out of range')
    struct.pack_into('<I', code, 4, 0x54000001 | (((delta >> 2) & 0x7ffff) << 5))
    delta = native - (start + call)
    if delta & 3 or not -(1 << 27) <= delta < (1 << 27):
        raise ValueError('Resource adapter import branch out of range')
    struct.pack_into('<I', code, call, 0x94000000 | ((delta >> 2) & 0x3ffffff))
    return bytes(code)


def adapt_resource_create_calls(image, data, additions, native, descriptor_size, *,
                                initialize_backing=True):
    text = next(s for s in image.segments if s['name'] == '__TEXT')
    base = image.segments[0]['vmaddr']
    free = max([text['vmaddr'] + text['vmsize']] +
               [segment['vmaddr'] + segment['vmsize'] for segment in additions])
    start = base + align(free - base)
    code = resource_create_adapter(start, native, descriptor_size=descriptor_size,
        initialize_backing=initialize_backing)
    sites = []
    for section in image.sections:
        if section['name'] != '__text':
            continue
        position = image.offset(section['address'])
        for offset in range(0, section['size'] - 3, 4):
            word, = struct.unpack_from('<I', data, position + offset)
            site = section['address'] + offset
            if word & 0x7c000000 != 0x14000000 or _branch_target(site, word) != native:
                continue
            delta = start - site
            if delta & 3 or not -(1 << 27) <= delta < (1 << 27):
                raise ValueError('Resource adapter call out of range')
            struct.pack_into('<I', data, position + offset,
                (word & 0xfc000000) | ((delta >> 2) & 0x3ffffff))
            sites.append(hex(site))
    if not sites:
        raise ValueError('No A7 resource creation calls were adapted')
    section = struct.pack('<16s16sQQIIIIIIII', b'__a7_res_create', b'__TEXT_EXEC',
        start, len(code), 0, 2, 0, 0, 0x80000400, 0, 0, 0)
    additions = [*additions, dict(name='__TEXT_EXEC', vmaddr=start,
        vmsize=align(len(code)), prot=5, blob=code, sections=[section])]
    record = dict(sites=sites, adapter=hex(start), descriptor_bytes=descriptor_size,
        input_preserved=True)
    if initialize_backing:
        record.update(initialized_offset=40, bytes=8)
    if descriptor_size == EXTENDED_RESOURCE_SIZE:
        record.update(inserted_offset=56, inserted_bytes=8)
    return additions, record


def metal_resource_create_adapter(image, data, additions, descriptor_size):
    rules = json.loads(RESOURCE_PROFILE.read_text())
    site = resolve_site(image, rules['allocation'])
    native = imported_stub(image, '_IOAccelResourceCreate')
    if _branch_target(site, struct.unpack('<I', image.read(site, 4))[0]) != native:
        raise ValueError('Unsupported A7 Metal resource allocation call')
    return adapt_resource_create_calls(image, data, additions, native, descriptor_size,
        initialize_backing=False)


def metal_resource_layout(image, data, target_cache=None, *, iogpu=False):
    # The installed 17H35 delta uses the recorded getter. For a target
    # root, read the field returned in x0 by its own IOAccelerator image.
    client_shared = 0x48
    evidence = {'native_build': '17H35'}
    if iogpu:
        from project.gpu.iogpu import IOGPU
        # -[IOGPUMetalResource initWithDevice:options:args:argsSize:] copies
        # the 32-bit IOGPUResource handle directly into _res.info.resourceID.
        framework = target_cache.image(IOGPU)
        handle, = match_text(framework, bytes.fromhex('083040b9083300b9'))
        evidence = dict(native_handle_load=hex(handle), native_cache_uuid=target_cache.data[88:104].hex())
    elif target_cache is not None:
        provider = next(path for path in target_cache.images if path.endswith('/IOAccelerator'))
        framework = target_cache.image(provider)
        getter = framework.exports()['_IOAccelResourceGetClientShared']
        offsets = set()
        for insn in framework.insns(getter, 256):
            if insn.mnemonic == 'ret':
                break
            if (insn.mnemonic == 'ldr' and insn.operands[0].reg == ARM64_REG_X0
                    and insn.operands[1].type == ARM64_OP_MEM):
                offsets.add(insn.operands[1].mem.disp)
        client_shared, = offsets
        evidence = dict(native_getter=hex(getter), native_cache_uuid=target_cache.data[88:104].hex())
    # This site receives the actual IOAccelResourceCreate result through the
    # dispatch block's byref cell. The following +0x28 load is unchanged
    # (IOGPUResourceGetResidentDataSize on 20H392).
    rules = json.loads(RESOURCE_PROFILE.read_text())
    address = resolve_site(image, rules['suballocator'])
    original = bytes.fromhex('092140f9290141b9891200b9081540f9')
    offset = image.offset(address)
    if data[offset:offset+len(original)] != original:
        raise ValueError('Unsupported AGXMetalA7 resource suballocator instructions')
    if iogpu:
        replacement = bytes.fromhex('093140b91f2003d5')  # ldr w9, [x8, #0x30]; nop
    else:
        word, = struct.unpack_from('<I', data, offset)
        replacement = struct.pack('<I', (word & ~(0xfff << 10)) | ((client_shared // 8) << 10))
    data[offset:offset + len(replacement)] = replacement
    # The 16H88 texture constructor uses IOSurfaceAllocSize alignment as its
    # GPU tile unit. On 17H35 that property is CPU-aligned to 16 KiB, while
    # normal A7 GPU mappings still use 4 KiB pages. Restore that GPU unit at
    # this constructor call alone; IOSurface allocation alignment stays native.
    tile_address = resolve_site(image, rules['tile_page'])
    tile_offset = image.offset(tile_address)
    tile_original = image.read(tile_address, 4)  # bl IOSurfaceAlignProperty
    if _branch_target(tile_address, struct.unpack('<I', tile_original)[0]) != imported_stub(image, '_IOSurfaceAlignProperty'):
        raise ValueError('Unsupported AGXMetalA7 texture page-unit import')
    tile_replacement = bytes.fromhex('00008252')  # mov w0, #4096
    if data[tile_offset:tile_offset + 4] != tile_original:
        raise ValueError('Unsupported AGXMetalA7 texture page-unit instructions')
    data[tile_offset:tile_offset + 4] = tile_replacement
    record = dict(build='16H88', **evidence, sites=[dict(
        address=hex(address), field='IOGPUResource.handle' if iogpu else 'IOAccelResource.clientShared',
        old_offset=0x40, native_offset=0x30 if iogpu else client_shared,
        original=original[:len(replacement)].hex(), replacement=replacement.hex()), dict(
        address=hex(tile_address), field='AGX::Texture GPU tile page unit',
        gpu_page_bytes=4096, original=tile_original.hex(),
        replacement=tile_replacement.hex())])
    return record
