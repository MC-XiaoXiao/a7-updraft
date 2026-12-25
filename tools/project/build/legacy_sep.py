import json
from pathlib import Path

from project.analysis import armv8
from project.abi.core import ProviderImage
from project.analysis.kernel_anchors import locate, stock_regions
from project.analysis.legacy_sep import MARKER, PROFILE, audit, layout, need


def apply(path: Path, source: Path) -> dict:
    profile = json.loads(PROFILE.read_text())
    locate(profile['anchors'], stock_regions(ProviderImage(source)))
    data, kernel, images = armv8.context(path)
    need(MARKER not in data, 'image is already patched; audit instead')
    changes, cave, body = layout(data, kernel, images)
    result = bytearray(data)
    offset = kernel.offset(cave, len(body))
    need(not any(data[offset:offset + len(body)]), 'adapter padding is not zero')
    for patch in changes:
        off = patch['offset']
        need(data[off:off + len(patch['before'])] == patch['before'],
             f"unexpected original bytes at {patch['address']:#x}")
        result[off:off + len(patch['after'])] = patch['after']
    result[offset:offset + len(body)] = body
    report = audit(result, kernel, images, required=True)
    path.write_bytes(result)
    return report
