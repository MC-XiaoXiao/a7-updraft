"""Post-link driver adapters for packaged and stock kernelcaches."""
from collections.abc import Callable
from dataclasses import dataclass
from pathlib import Path

from project.analysis import clpc, legacy_sep, smartio
from project.build import clpc as build_clpc, firmware, legacy_sep as build_sep, smartio as build_smartio
from project.stock_patch import legacy_mesa, legacy_sep as stock_sep


@dataclass(frozen=True)
class Adapter:
    report_key: str
    stock: Callable
    build: Callable | None = None
    native_choices: tuple[str, ...] = ()
    required_local: tuple[str, ...] = ()
    board_flag: str | None = None
    firmware_component: str | None = None
    manifest_key: str | None = None
    audit: Callable | None = None
    audit_label: str | None = None

    def matches_native(self, members):
        return not self.native_choices or not members.isdisjoint(self.native_choices)


ADAPTERS = {
    'legacy-sep': Adapter('legacy_sep', lambda path, source, directory: stock_sep.apply(path, source),
                          build_sep.apply, native_choices=(stock_sep.KEYSTORE,),
                          audit=legacy_sep.audit,
                          audit_label="legacy SEP/APFS patches and relocated RPC adapters regenerated"),
    'legacy-mesa': Adapter('legacy_mesa', legacy_mesa.apply, legacy_mesa.apply,
                           required_local=(legacy_mesa.BUNDLE,), audit=legacy_mesa.audit,
                           audit_label="Legacy Mesa hooks, context, dispatch and GOT imports verified"),
    'clpc': Adapter('a7_clpc', lambda path, source, directory: build_clpc.apply(path, source),
                    build_clpc.apply, native_choices=clpc.BUNDLES, required_local=(clpc.PERSONALITY,),
                    audit=clpc.audit,
                    audit_label="N51 CLPC event profile and relocated normal/analysis AMC adapters regenerated"),
    'smartio': Adapter('a7_smartio', lambda path, source, directory: build_smartio.apply(path, source),
                       build_smartio.apply, native_choices=tuple(smartio.HOSTS), board_flag='smartio',
                       firmware_component=smartio.COMPONENT, manifest_key='a7_smartio_firmware',
                       audit=smartio.audit,
                       audit_label="SmartIO embedded N51 firmware, loader length and pointer verified"),
}


def manifest_metadata(members: set[str], profile: dict) -> dict:
    metadata = {}
    for adapter in ADAPTERS.values():
        if adapter.firmware_component and adapter.manifest_key:
            receipt = None
            if profile.get(adapter.board_flag) and adapter.matches_native(members):
                _, receipt = firmware.load(adapter.firmware_component)
            metadata[adapter.manifest_key] = receipt
    return metadata


def select_build_adapters(record: dict) -> list[str]:
    members = {member['bundle'] for member in record['members']}
    names = [name for name, adapter in ADAPTERS.items()
             if adapter.manifest_key and record.get(adapter.manifest_key)]
    names.extend(name for name, adapter in ADAPTERS.items()
                 if adapter.build and adapter.required_local and members.issuperset(adapter.required_local))
    return names


def apply_build_adapters(names, path: Path, source: Path, directory=None) -> dict:
    reports = {}
    for name in names:
        adapter = ADAPTERS[name]
        args = (directory,) if name == 'legacy-mesa' else ()
        reports[adapter.report_key] = adapter.build(path, source, *args)
    return reports


def audit_build_adapters(data, kernel, images, source, local_kexts, before_adapters) -> tuple[dict[str, dict], list[str]]:
    reports = {}
    labels = []
    for adapter in ADAPTERS.values():
        if adapter.audit is None:
            continue
        if adapter.audit is legacy_mesa.audit:
            report = {'applied': False}
            if legacy_mesa.BUNDLE in images:
                directory = Path(dict(local_kexts)[legacy_mesa.BUNDLE]).parent.parent
                report = adapter.audit(legacy_mesa.MachO(data), source, directory,
                                       before_adapters=before_adapters)
        else:
            report = adapter.audit(data, kernel, images, source)
        reports[adapter.report_key] = report
        if report['applied']:
            labels.append(adapter.audit_label)
    return reports, labels


def apply_stock_adapters(path: Path, source: Path, drivers: dict) -> dict:
    members = set(drivers['kept'])
    local = {item.bundle for item in drivers['built']}
    selected = set(drivers['plan'].kext_patches)
    return {name: adapter.stock(path, source, drivers['directory'])
            for name, adapter in ADAPTERS.items()
            if name in selected and adapter.matches_native(members)
            and local.issuperset(adapter.required_local)}
