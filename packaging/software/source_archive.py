# SPDX-License-Identifier: GPL-3.0-or-later
"""Separate software source from avatar geometry with independent asset terms.

The original Git archive is retained. This does not clear runtime art rights or
claim complete corresponding source for separately distributed emulators.
"""
import argparse
import gzip
import hashlib
import io
import json
import os
from pathlib import Path, PurePosixPath
import re
import tarfile
import tempfile

RECORD = 'TRAINEROS-SOURCE-CONTENTS.json'
MODEL_SUFFIXES = {'.blend', '.blend1', '.fbx', '.glb', '.gltf', '.obj', '.bin'}

# Stop a mixed checkout from becoming a public source archive. Never silently
# remove source files from an otherwise publishable software release.
SEPARATE_SOURCES = (
    'experiences/ship-home', 'experiences/egregore-linux', 'services/egregore-sim',
    'services/backend/trainer_backend', 'services/backend/deploy', 'services/backend/tests',
    'services/backend/.dockerignore', 'services/backend/.gitattributes', 'services/backend/.gitignore',
    'services/backend/dockerfile', 'services/backend/pyproject.toml',
    'services/backend/runtime-lock.txt', 'services/backend/test-lock.txt',
    'docs/ship_flight_controls_and_docking_ru.md', 'docs/elite_dangerous_research_ru.md',
    'sdk/fauna.md', 'sdk/godot/comms', 'sdk/godot/fauna', 'sdk/godot/lumi', 'sdk/tools/fauna',
    'sdk/godot/character_combat.gd', 'sdk/godot/air_seal.gd', 'sdk/godot/tests/fauna.gd',
    'sdk/godot/tests/lumi.gd', 'sdk/godot/items/pressure_outfit.gd', 'sdk/godot/items/pressure_suit.gd',
    'sdk/godot/items/prism.tres', 'sdk/godot/items/prism.tscn', 'sdk/godot/items/repair_wand.tres',
    'sdk/godot/items/repair_wand.tscn', 'sdk/godot/items/spell_elements.gd', 'sdk/godot/items/spell_motion.gd',
    'sdk/godot/items/tide_fx', 'sdk/godot/items/tide_wand.gd', 'sdk/godot/items/tide_wand.tres',
    'sdk/godot/items/tide_wand.tscn', 'tools/art/build-ship-exterior.py', 'tools/avatar/build_collection18.py',
    'tools/avatar/expedition_outfits.py', 'tools/avatar/finish_ship_cloth.py', 'tools/avatar/make_separates.py',
    'tools/avatar/package_ship_garments.py', 'tools/avatar/tailor_wardrobe.py', 'ship-home.pck', 'egregore.pck',
)


def excluded(name):
    return name.startswith('assets/avatar/') and PurePosixPath(name).suffix.lower() in MODEL_SUFFIXES


def safe_name(name, directory=False):
    if not name or name.startswith('/') or '\\' in name or any(p in ('', '.', '..') for p in name.split('/')):
        raise ValueError('Unsafe source archive path')
    path = '/' + name.casefold() + '/'
    filename = path.rstrip('/').split('/')[-1]
    if (any('/' + root + '/' in path for root in SEPARATE_SOURCES) or
            re.search(r'/docs/(?:egregore_|ship_home_egregore_|evidence/(?:egregore-|[^/]*-daily[0-9]))', path) or
            ('/docs/evidence/2026-12-13-park-flight/' in path and filename.endswith(('.gd','.gd.uid'))) or
            (filename.startswith('egregore-') and filename.endswith(('.exe', '.tar.gz', '.zip'))) or
            path.endswith(('/ship-home/launch.py/', '/ship-home/ship-home/'))):
        raise ValueError('Separate project in OS source archive: ' + name)
    return name


def check(archive, revision):
    """Reject wrong revisions and loose third-party geometry before publication."""
    if not re.fullmatch('[0-9a-f]{40}', revision): raise ValueError('Exact source revision required')
    with (tarfile.open(fileobj=archive) if hasattr(archive, 'read') else tarfile.open(archive)) as source:
        if source.pax_headers.get('comment') != revision: raise ValueError('Source archive revision differs from Software')
        seen = set()
        for member in source:
            name = safe_name(member.name.rstrip('/') if member.isdir() else member.name, member.isdir())
            if name in seen or excluded(name): raise ValueError('Duplicate source or separate avatar geometry in source archive: ' + name)
            if not (member.isfile() or member.isdir() or member.issym()): raise ValueError('Unsafe source archive type')
            if member.issym():
                if member.linkname.startswith('/') or '\\' in member.linkname: raise ValueError('External source symlink')
                parts = list(PurePosixPath(name).parent.parts)
                for part in member.linkname.split('/'):
                    if part == '..':
                        if not parts: raise ValueError('External source symlink')
                        parts.pop()
                    elif part not in ('', '.'): parts.append(part)
            seen.add(name)
        if not {'LICENSE', 'CMakeLists.txt', 'LICENSING.md'} <= seen: raise ValueError('Missing software source/build/licence material')
    return {'source': revision, 'entries': len(seen), 'separateAvatarGeometry': False}


def build(original, output):
    original, output = Path(original), Path(output)
    if original.is_symlink() or output.exists() or output.is_symlink(): raise ValueError('Original and output must be separate regular archive paths')
    output.parent.mkdir(parents=True, exist_ok=True)
    with tarfile.open(original) as source:
        revision = source.pax_headers.get('comment', '')
        if not re.fullmatch('[0-9a-f]{40}', revision): raise ValueError('Original Git archive must identify an exact revision')
        record = {'schema': 1, 'source': revision, 'included': [], 'omitted': [],
                  'omissionReason': 'Avatar geometry has separate asset terms; this is software source, not a standalone model library.',
                  'runtimeArtRedistributionReviewed': False}
        with tempfile.NamedTemporaryFile(dir=output.parent, prefix='.source-', delete=False) as f: temporary = Path(f.name)
        try:
            with temporary.open('wb') as raw, gzip.GzipFile(fileobj=raw, mode='wb', filename='', mtime=0) as gz:
                with tarfile.open(fileobj=gz, mode='w|', format=tarfile.PAX_FORMAT, pax_headers={'comment': revision}) as target:
                    seen = set()
                    for member in source:
                        name = safe_name(member.name.rstrip('/') if member.isdir() else member.name, member.isdir())
                        if name in seen or name == RECORD: raise ValueError('Duplicate source archive entry')
                        if not (member.isfile() or member.isdir() or member.issym()): raise ValueError('Unsupported source archive entry')
                        seen.add(name)
                        if excluded(name):
                            if not member.isfile(): raise ValueError('Avatar source geometry is not a regular file')
                            digest = hashlib.file_digest(source.extractfile(member), 'sha256').hexdigest()
                            record['omitted'].append({'path': name, 'bytes': member.size, 'sha256': digest})
                            continue
                        # Stream unmodified code/build/notices. A complete input-file
                        # digest is retained independently of gzip/tar metadata.
                        if member.isfile():
                            digest = hashlib.sha256()
                            class Reader:
                                def read(self, size=-1):
                                    block = incoming.read(size); digest.update(block); return block
                            with source.extractfile(member) as incoming:
                                target.addfile(member, Reader())
                            record['included'].append({'path': name, 'bytes': member.size, 'sha256': digest.hexdigest()})
                        else: target.addfile(member)
                    blob = (json.dumps(record, indent=2) + '\n').encode()
                    entry = tarfile.TarInfo(RECORD); entry.size = len(blob); entry.mode = 0o644
                    target.addfile(entry, io.BytesIO(blob))
            check(temporary, revision)
            os.link(temporary, output)
        finally: temporary.unlink(missing_ok=True)
    with output.open('rb') as stream: digest = hashlib.file_digest(stream, 'sha256').hexdigest()
    return {'source': revision, 'file': output.name, 'bytes': output.stat().st_size,
            'sha256': digest,
            'includedFiles': len(record['included']), 'omittedGeometryFiles': len(record['omitted']),
            'runtimeArtRedistributionReviewed': False}


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__); p.add_argument('original'); p.add_argument('output')
    args = p.parse_args(); print(json.dumps(build(args.original, args.output)))
