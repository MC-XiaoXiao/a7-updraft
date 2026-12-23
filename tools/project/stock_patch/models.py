"""Values shared by discovery, patching, linking and independent audits."""
from dataclasses import asdict, dataclass, is_dataclass
import json
from pathlib import Path


@dataclass(frozen=True)
class MotherKernelInfo:
    mother_id: str
    banner: str
    xnu_version: tuple[int, ...]
    soc: str
    granule: int
    tcr: int
    entry: int
    low_reset_vector_base: int
    text_vmaddr: int
    vm_span: int
    kpi_count: int
    bundles: tuple[str, ...]
    classes: dict


@dataclass(frozen=True)
class BinaryEdit:
    offset: int
    address: int
    before: bytes
    after: bytes


@dataclass(frozen=True)
class PatchApplication:
    name: str
    edits: tuple[BinaryEdit, ...]
    target: str = 'xnu'


@dataclass(frozen=True)
class CustomPatchRecipe:
    name: str
    segment: str
    pattern: bytes
    mask: bytes
    replacement: bytes
    bundle: str | None = None
    count: int = 1
    alignment: int = 1


@dataclass(frozen=True)
class DriverPlan:
    board: str
    rebuilt: tuple[str, ...]
    native: tuple[str, ...]
    additions: tuple[Path, ...]
    excluded: tuple[str, ...]
    kext_patches: tuple


@dataclass(frozen=True)
class BuiltKext:
    bundle: str
    path: Path
    source: str


@dataclass(frozen=True)
class AssemblyResult:
    output: Path
    manifest: Path
    rebuilt: tuple[str, ...]
    injected: tuple[str, ...]
    kept: tuple[str, ...]


@dataclass(frozen=True)
class VerificationCheck:
    name: str
    passed: bool
    detail: str


@dataclass(frozen=True)
class VerificationReport:
    passed: bool
    checks: tuple[VerificationCheck, ...]


def _json(value):
    if is_dataclass(value):
        return asdict(value)
    if isinstance(value, bytes):
        return value.hex()
    if isinstance(value, Path):
        return str(value)
    raise TypeError(type(value).__name__)


def dumps(value):
    return json.dumps(value, default=_json, indent=2, sort_keys=True)


def write_json(path, value):
    path.write_text(dumps(value) + '\n')
