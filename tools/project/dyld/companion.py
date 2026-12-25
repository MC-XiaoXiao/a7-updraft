"""Adapt n56's companion reconstruction to the shared cache port workflow.

Reconstruction: CelestialSayuki/n56-patcher, companion14 VERSION 6.
Original source/provenance remain in that checkout; this is an orchestration adapter.
"""
import hashlib
import json
import os
import subprocess
import sys
from pathlib import Path

from project import ROOT
from project.dyld.toolchain import EXTRACTOR_COMMIT, extractor_python, prepare_tools, prepare_runtime_toolchain


REFERENCE = json.loads((ROOT / 'tools/source-origins.json').read_text())['dyld_sources']['n56-patcher']
REFERENCE_URL = REFERENCE['repository']
REFERENCE_COMMIT = REFERENCE['commit']
REFERENCE_ID = '/'.join(REFERENCE_URL.removesuffix('.git').split('/')[-2:]) + '@' + REFERENCE_COMMIT


def rebuild(base, donor, paths, destination, reference):
    if subprocess.check_output(['git', '-C', reference, 'rev-parse', 'HEAD'], text=True).strip() != REFERENCE_COMMIT:
        raise ValueError(f'Expected {reference} at {REFERENCE_COMMIT}')
    request = destination / 'request.json'
    result = destination / 'result.json'
    request.write_text(json.dumps(dict(base=str(base.resolve()), donor=str(donor.resolve()), paths=paths,
                                      destination=str(destination.resolve()), reference=str(reference.resolve()),
                                      result=str(result.resolve()))))
    subprocess.run([extractor_python(), '-c',
                    'import sys; from project.dyld.companion import worker; worker(sys.argv[1])', request],
                   env=dict(os.environ, PYTHONPATH=os.pathsep.join(
                       [str(Path(__file__).resolve().parents[2]), os.environ.get('PYTHONPATH', '')])),
                   check=True)
    return json.loads(result.read_text())


def worker(request):
    from project.dyld.toolchain import identity
    request = json.loads(Path(request).read_text())
    reference, output = Path(request['reference']), Path(request['destination'])
    sys.path.insert(0, str(reference))
    from patches.ios14.impl.rootfs.companion import derive
    derive.setup()
    toolchain, extractor = prepare_tools(reference, output, reference_commit=REFERENCE_COMMIT,
                                         toolchain_path='patches/ios13/impl/rootfs/health_toolchain')
    prepare_runtime_toolchain(toolchain, output)
    sys.path.insert(0, str(output))
    sys.path.insert(0, str(extractor / 'src'))
    from runtime_libraries import CacheIndex
    from branch_stubs import Resolver
    derive.LIBRARIES = tuple(request['paths'])
    derive._extract(Path(request['donor']), extractor, output / 'extracted')
    source, target = CacheIndex(Path(request['donor'])), CacheIndex(Path(request['base']))
    resolver = Resolver(source)
    # Cached inputs receive one signature after placement, not individual signatures.
    derive.sign = derive.check_layout
    results = {}
    for path in request['paths']:
        entry = derive.build_one(path, output / 'extracted', output / 'images', output, source, target, resolver)
        file = output / 'images' / path.lstrip('/')
        data = file.read_bytes()
        original = source.images[path]
        results[path] = dict(**entry, output=str(file), size=len(data), **identity(data),
                             donor_header=original.address, donor_header_file=original.offset)
    from project.dyld.port import catalog
    report = dict(reference=REFERENCE_ID, extractor_commit=EXTRACTOR_COMMIT, reconstruction_version=derive.VERSION,
                  destination=str(output), donor_cache=dict(path=request['donor'], uuid=catalog(Path(request['donor'])).uuid,
                  sha256=hashlib.file_digest(Path(request['donor']).open('rb'), 'sha256').hexdigest()), images=results)
    Path(request['result']).write_text(json.dumps(report, indent=2) + '\n')
