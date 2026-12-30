"""APFS container inspection, volume creation, and role/group management over SSH.

Block reader, Fletcher-64 checksum, and role/group superblock layout adapted
from CelestialSayuki/n56-patcher (GPL-3.0).
"""
from __future__ import annotations

import gzip
import json
from pathlib import Path
import shlex
import struct
import uuid

BS = 4096
RDEV = '/dev/rdisk0s1'
ROLE_OFF = 0x3C4
NAME_OFF = 0x2C0
FS_FLAGS_OFF = 0x108
APFS_FS_UNENCRYPTED = 0x1
ALLOC_COUNT_OFF = 0x58

ROLES = {
    0: 'None',
    0x1: 'System',
    0x2: 'User',
    0x4: 'Recovery',
    0x8: 'VM',
    0x10: 'Preboot',
    0x20: 'Installer',
    0x40: 'Data',
    0x80: 'Baseband',
    0xC0: 'Update',
    0x100: 'xART',
    0x140: 'Hardware',
}


def human_bytes(n: int) -> str:
    value = float(n)
    for unit in ('B', 'KiB', 'MiB', 'GiB', 'TiB'):
        if value < 1024 or unit == 'TiB':
            return f'{value:.0f}{unit}' if unit == 'B' else f'{value:.2f}{unit}'
        value /= 1024
    return f'{n}B'


def disk_node(slot: int) -> str:
    return f'/dev/disk0s1s{slot}'


class Apfs:
    """Raw 4 KiB block APFS reader/writer running against a live SSHRD shell."""

    def __init__(self, sh):
        self.sh = sh
        self.blocks: dict[int, bytes] = {}

    def read_block(self, n: int) -> bytes:
        if n not in self.blocks:
            block = self.sh(f'/bin/dd if={RDEV} bs={BS} skip={n} count=1 2>/dev/null')
            if len(block) != BS:
                raise RuntimeError(f'Short read on APFS block {n}: {len(block)} bytes')
            self.blocks[n] = block
        return self.blocks[n]

    def write_block(self, n: int, data: bytes) -> None:
        if len(data) != BS:
            raise ValueError(f'Expected {BS}-byte APFS block, got {len(data)}')
        try:
            self.sh(f'/bin/dd of={RDEV} bs={BS} seek={n} count=1 conv=notrunc 2>/dev/null && /bin/sync',
                    data=data)
        finally:
            self.blocks.pop(n, None)

    @staticmethod
    def fletcher64(block: bytes | bytearray) -> int:
        s1 = s2 = 0
        for (word,) in struct.iter_unpack('<I', block[8:]):
            s1 = (s1 + word) % 0xFFFFFFFF
            s2 = (s2 + s1) % 0xFFFFFFFF
        lo = 0xFFFFFFFF - ((s1 + s2) % 0xFFFFFFFF)
        hi = 0xFFFFFFFF - ((s1 + lo) % 0xFFFFFFFF)
        return (hi << 32) | lo

    def checksum_ok(self, block: bytes) -> bool:
        return struct.unpack_from('<Q', block, 0)[0] == self.fletcher64(block)

    def with_checksum(self, block: bytes | bytearray) -> bytes:
        buf = bytearray(block)
        struct.pack_into('<Q', buf, 0, self.fletcher64(buf))
        return bytes(buf)

    def _read_compressed(self, dd_cmd: str, expected_len: int) -> bytes:
        cmd = f'if [ -x /usr/bin/gzip ]; then ({dd_cmd}) | /usr/bin/gzip -1 -c; else {dd_cmd}; fi'
        raw = self.sh(cmd)
        if len(raw) != expected_len and raw[:2] == b'\x1f\x8b':
            return gzip.decompress(raw)
        return raw

    def read_blocks(self, block_nums: list[int]) -> None:
        missing = [n for n in dict.fromkeys(block_nums) if n not in self.blocks]
        if not missing:
            return
        if len(missing) == 1:
            self.read_block(missing[0])
            return
        dd_cmd = '; '.join(f'/bin/dd if={RDEV} bs={BS} skip={n} count=1 2>/dev/null' for n in missing)
        raw = self._read_compressed(dd_cmd, len(missing) * BS)
        if len(raw) != len(missing) * BS:
            raise RuntimeError(f'Short batch read on APFS blocks {missing}: {len(raw)}/{len(missing) * BS}')
        for i, n in enumerate(missing):
            self.blocks[n] = raw[i * BS:(i + 1) * BS]

    def _latest_nxsb(self) -> bytes:
        nx = self.read_block(0)
        if nx[32:36] != b'NXSB':
            raise RuntimeError('Block 0 is not an APFS container superblock')
        count = struct.unpack_from('<I', nx, 0x68)[0] & 0x7FFFFFFF
        base = struct.unpack_from('<Q', nx, 0x70)[0]
        if count and not all((base + i) in self.blocks for i in range(count)):
            raw = self._read_compressed(
                f'/bin/dd if={RDEV} bs={BS} skip={base} count={count} 2>/dev/null',
                count * BS,
            )
            if len(raw) != count * BS:
                raise RuntimeError(f'Incomplete APFS checkpoint read: {len(raw)}/{count * BS}')
            for i in range(count):
                self.blocks[base + i] = raw[i * BS:(i + 1) * BS]
        best = nx
        for i in range(count):
            blk = self.blocks[base + i]
            if (blk[32:36] == b'NXSB' and self.checksum_ok(blk)
                    and struct.unpack_from('<Q', blk, 16)[0] > struct.unpack_from('<Q', best, 16)[0]):
                best = blk
        return best

    def volumes(self) -> list[tuple[int, int, bytes]]:
        """Return [(slice_index, paddr, superblock)] in fs-slot order."""
        nx = self._latest_nxsb()
        omap_oid = struct.unpack_from('<Q', nx, 0xA0)[0]
        max_fs = struct.unpack_from('<I', nx, 0xB4)[0]
        fs_oids = struct.unpack_from(f'<{max_fs}Q', nx, 0xB8)
        om = self.read_block(omap_oid)
        tree = self.read_block(struct.unpack_from('<Q', om, 0x30)[0])
        flags, level, nkeys = struct.unpack_from('<HHI', tree, 32)
        if level != 0:
            raise RuntimeError('Multi-level APFS omap tree is not supported')
        toff, tlen = struct.unpack_from('<HH', tree, 40)
        keystart = 56 + toff + tlen
        valend = BS - (40 if flags & 1 else 0)
        mapping: dict[int, tuple[int, int]] = {}
        for i in range(nkeys):
            ko, vo = struct.unpack_from('<HH', tree, 56 + toff + i * 4)
            oid, xid = struct.unpack_from('<QQ', tree, keystart + ko)
            _, _, paddr = struct.unpack_from('<IIQ', tree, valend - vo)
            if oid not in mapping or xid > mapping[oid][0]:
                mapping[oid] = (xid, paddr)
        targets = [(idx, mapping[oid][1]) for idx, oid in enumerate(fs_oids, 1) if oid]
        self.read_blocks([paddr for _, paddr in targets])
        out = []
        for idx, paddr in targets:
            sb = self.blocks[paddr]
            if sb[32:36] != b'APSB':
                raise RuntimeError(f's{idx}: block {paddr} is not an APFS volume superblock')
            out.append((idx, paddr, sb))
        return out

    @staticmethod
    def fs_flags(sb: bytes) -> int:
        return struct.unpack_from('<Q', sb, FS_FLAGS_OFF)[0]

    def enc_state(self, sb: bytes) -> str:
        return 'UNENCRYPTED' if self.fs_flags(sb) & APFS_FS_UNENCRYPTED else 'encrypted'

    @staticmethod
    def used_bytes(sb: bytes) -> int:
        return struct.unpack_from('<Q', sb, ALLOC_COUNT_OFF)[0] * BS

    def inventory(self) -> dict:
        vols = self.volumes()
        nx = self._latest_nxsb()
        blk = struct.unpack_from('<I', nx, 0x24)[0] or BS
        total = struct.unpack_from('<Q', nx, 0x28)[0] * blk
        entries = []
        for idx, paddr, sb in vols:
            role = struct.unpack_from('<H', sb, ROLE_OFF)[0]
            name = sb[NAME_OFF:NAME_OFF + 256].split(b'\0')[0].decode(errors='replace')
            entries.append({
                'slice': idx,
                'device': disk_node(idx),
                'name': name,
                'role': role,
                'role_name': ROLES.get(role, f'0x{role:x}'),
                'encrypted': self.enc_state(sb),
                'used_bytes': self.used_bytes(sb),
                'paddr': paddr,
                'checksum_ok': self.checksum_ok(sb),
            })
        return {
            'container_bytes': total,
            'used_bytes': sum(e['used_bytes'] for e in entries),
            'volumes': entries,
        }

    def capture(self, session: Path, label: str) -> dict:
        report = self.inventory()
        out = session / label
        out.mkdir(parents=True, exist_ok=True)
        for num, blk in self.blocks.items():
            (out / f'block-{num}.bin').write_bytes(blk)
        (out / 'inventory.json').write_text(json.dumps(report, indent=2) + '\n')
        return report

    def volume_capacity(self) -> int:
        return struct.unpack_from('<I', self._latest_nxsb(), 0xB4)[0]

    def append_volume(self, name: str, *, encrypted: bool = False,
                      slot: int | None = None,
                      reserved_slots: tuple[int, ...] | set[int] = ()) -> tuple[int, int, bytes]:
        self.blocks.clear()
        vols = self.volumes()
        used = {v[0] for v in vols}
        cap = self.volume_capacity()
        if slot is not None:
            if slot <= 2 or slot > cap:
                raise ValueError(f'Invalid APFS volume slot s{slot} (allowed: 3..{cap})')
            if slot in used:
                raise RuntimeError(f'Target APFS volume slot {disk_node(slot)} is already occupied')
            index = slot
        else:
            blocked = used | set(reserved_slots)
            index = max(used, default=0) + 1
            while index <= cap and index in blocked:
                index += 1
            if index > cap:
                index = next((s for s in range(3, cap + 1) if s not in blocked), None)
                if index is None:
                    raise RuntimeError('No free APFS volume slot in container')
        protection = ' -P' if encrypted else ''
        # Explicit zero-based fsindex places the volume at the requested/appended slot.
        self.sh(f'/sbin/newfs_apfs -A{protection} -o fsindex={index - 1} '
                f'-v {shlex.quote(name)} /dev/disk0s1', timeout=180)
        self.blocks.clear()
        volume = next(
            (v for v in self.volumes()
             if v[2][NAME_OFF:NAME_OFF + 256].split(b'\0')[0].decode(errors='replace') == name),
            None,
        )
        if volume is None or volume[0] != index:
            raise RuntimeError(f'Created volume {name!r} did not land at expected slot s{index}')
        return volume

    def apply_group(self, slots: tuple[int, int], names: tuple[str, str]) -> str:
        """Assign System (1) / Data (0x40) roles and shared volume group UUID."""
        blocks = {slot: (addr, sb) for slot, addr, sb in self.volumes() if slot in slots}
        parts = [name + ':' + blocks[slot][1][0xf0:0x100].hex() for slot, name in zip(slots, names)]
        group = uuid.uuid5(uuid.NAMESPACE_URL, '5s_13:' + ':'.join(parts))
        for slot, role in zip(slots, (1, 0x40)):
            addr, sb = blocks[slot]
            new = bytearray(sb)
            new[0x28] |= 0x10
            struct.pack_into('<H', new, ROLE_OFF, role)
            new[0x3f0:0x400] = group.bytes
            new = self.with_checksum(new)
            self.write_block(addr, new)
            if self.read_block(addr) != new:
                raise RuntimeError(f'APFS volume-group readback failed at block {addr}')
        return str(group)

    def delete_volume(self, slot: int) -> dict:
        """Delete a non-primary APFS volume (refuses native slices 1 and 2)."""
        if slot <= 2:
            raise ValueError('Refusing to delete native primary APFS slice (1 or 2)')
        mounts = self.sh('/sbin/mount').decode(errors='replace')
        node = disk_node(slot)
        if node + ' ' in mounts:
            raise RuntimeError(f'{node} is mounted; unmount it before deleting')
        before = self.inventory()
        target = next((v for v in before['volumes'] if v['slice'] == slot), None)
        if target is None:
            raise ValueError(f'{node} does not exist')
        self.sh(f'/sbin/apfs_deletefs {shlex.quote(node)} && /bin/sync', timeout=180)
        self.blocks.clear()
        after = self.inventory()
        if any(v['slice'] == slot for v in after['volumes']):
            raise RuntimeError(f'apfs_deletefs did not remove {node}')
        return {'deleted': target, 'after': after}


def verify_preserved(session: Path, before: list[dict], after: list[dict]) -> None:
    current = {v['slice']: v for v in after}
    for old in before:
        slot = old['slice']
        first = session / 'apfs-before' / f"block-{old['paddr']}.bin"
        last = session / 'apfs-after' / f"block-{current[slot]['paddr']}.bin"
        if first.read_bytes() != last.read_bytes():
            raise RuntimeError(f'Preexisting superblock changed: {disk_node(slot)}')
