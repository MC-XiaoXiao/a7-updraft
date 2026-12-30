from pathlib import Path

from project.analysis import armv8
from project.analysis.clpc import BUNDLES, MARKER, audit, layout, native_profile, need


def apply(path: Path, source: Path | None) -> dict:
    data, kernel, images = armv8.context(path)
    need(not images.keys().isdisjoint(BUNDLES) and MARKER not in data, 'driver missing or already patched')
    profile = native_profile(source, optional=True) if source is not None else None
    profile = profile or native_profile(path)
    changes, cave, body = layout(kernel, images, profile)
    result = bytearray(data)
    off = kernel.offset(cave, len(body))
    need(not any(data[off:off + len(body)]), 'adapter padding is occupied')
    for change in changes:
        off = change['offset']
        need(data[off:off + len(change['before'])] == change['before'],
             f"unexpected native bytes at {change['address']:#x}")
        result[off:off + len(change['after'])] = change['after']
    off = kernel.offset(cave, len(body))
    result[off:off + len(body)] = body
    report = audit(result, kernel, images, required=True, profile=profile)
    path.write_bytes(result)
    return report
