#!/usr/bin/python3
# SPDX-License-Identifier: GPL-3.0-or-later
"""Fetch a signed optional application outside the OS install, before starting GIO."""
import base64
import fcntl
import hashlib
import http.client
import json
import os
from pathlib import Path
import platform
import re
import shutil
import stat
import subprocess
import sys
import tempfile
import urllib.error
import urllib.request

APP = 'art.abysstail.octofox.ship-home'
PROGRAM = 'ship-home'
ORIGIN = 'https://traineros-api.abysstail.art/v1/downloads/ship-home/'
KEY = Path(__file__).with_name('optional-content.pem')
CHUNK = 4 * 1024 * 1024
MAX_INDEX = 1024 * 1024
LIMIT = 4 * 1024 ** 3
DIGEST = re.compile('[a-f0-9]{64}')
SAFE = re.compile('[a-zA-Z0-9][a-zA-Z0-9._ -]{0,127}')
DIRECTORY = re.compile('v-[a-z0-9_]{6,30}')
PLATFORM = 'linux-' + {'arm64': 'aarch64', 'amd64': 'x86_64'}.get(platform.machine().lower(), platform.machine().lower())


class Invalid(ValueError):
    pass


def require(condition):
    if not condition:
        raise Invalid('Could not verify the game files. Try the download again.')


def digest(data):
    return hashlib.sha256(data).hexdigest()


def read_limit(path, maximum):
    require(not path.is_symlink() and path.is_file())
    with path.open('rb') as stream:
        data = stream.read(maximum + 1)
    require(0 < len(data) <= maximum)
    return data


class NoRedirects(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        raise Invalid('Unexpected download redirect. Check the network and try again.')


def fetch(suffix, size):
    # Only constant paths or verified hex digests are ever requested. No auth,
    # player identifier, launch ticket or repository access leaves the device.
    require(suffix == 'index.json' or re.fullmatch('objects/[a-f0-9]{64}', suffix))
    url = ORIGIN + PLATFORM + '/' + suffix
    with urllib.request.build_opener(NoRedirects).open(url, timeout=5 if suffix == 'index.json' else 30) as response:
        require(response.status == 200 and response.url == url)
        data = response.read(size + 1)
        require(0 < len(data) <= size)
        return data


def check_index(envelope, key):
    require(0 < len(envelope) <= MAX_INDEX)
    message = json.loads(envelope)
    require(isinstance(message, dict) and set(message) == {'payload', 'signature'})
    raw = base64.b64decode(message['payload'], validate=True)
    sig = base64.b64decode(message['signature'], validate=True)
    require(len(sig) == 64)
    with tempfile.TemporaryDirectory() as tmp:
        payload, signature = Path(tmp)/'index', Path(tmp)/'signature'
        payload.write_bytes(raw)
        signature.write_bytes(sig)
        result = subprocess.run(['/usr/bin/openssl', 'pkeyutl', '-verify', '-pubin', '-inkey', key,
                                 '-rawin', '-in', payload, '-sigfile', signature],
                                capture_output=True, timeout=10)
        require(result.returncode == 0)
    doc = json.loads(raw)
    require(isinstance(doc, dict) and set(doc) == {'format', 'app', 'target', 'build', 'files'})
    require(doc['format'] == 'octofox-binary-v1' and doc['app'] == APP and doc['target'] == PLATFORM)
    require(type(doc['build']) is int and 0 < doc['build'] < 2**63)
    require(isinstance(doc['files'], list) and 2 <= len(doc['files']) <= 256)
    paths = set()
    total = 0
    for file in doc['files']:
        require(isinstance(file, dict) and set(file) == {'name', 'bytes', 'sha256', 'chunks'})
        name = file['name']
        require(isinstance(name, str) and name.casefold() not in paths)
        parts = name.split('/')
        require(name in (PROGRAM, PROGRAM+'.pck') or
                (len(parts) == 2 and parts[0] == 'licenses' and SAFE.fullmatch(parts[1])
                 and name.lower().endswith(('.md', '.txt'))))
        paths.add(name.casefold())
        size = file['bytes']
        require(type(size) is int and 0 < size <= LIMIT)
        total += size
        require(total <= LIMIT and isinstance(file['sha256'], str) and DIGEST.fullmatch(file['sha256']))
        chunks = file['chunks']
        require(isinstance(chunks, list) and len(chunks) == (size + CHUNK - 1) // CHUNK)
        require(all(isinstance(h, str) and DIGEST.fullmatch(h) for h in chunks))
    require({PROGRAM, PROGRAM+'.pck'} <= paths)
    return doc


def atomic(path, data):
    tmp = path.with_name('.' + path.name + '.new')
    tmp.unlink(missing_ok=True)
    with tmp.open('xb') as stream:
        stream.write(data)
        stream.flush()
        os.fsync(stream.fileno())
    os.replace(tmp, path)


def safe_dir(folder):
    require(not folder.is_symlink())
    folder.mkdir(parents=True, exist_ok=True, mode=0o700)
    info = folder.stat()
    require(stat.S_ISDIR(info.st_mode) and info.st_uid == os.getuid() and not info.st_mode & 0o022)


def pieces(doc):
    for file in doc['files']:
        for i, sha in enumerate(file['chunks']):
            offset = i * CHUNK
            yield file['name'], offset, min(CHUNK, file['bytes'] - offset), sha


class Store:
    def __init__(self, root, key=KEY, download=fetch, report=lambda text: None):
        self.root = root
        self.key = key
        self.download = download
        self.report = report
        safe_dir(root)
        self.parts = root/'parts'
        safe_dir(self.parts)

    def read_version(self, name):
        version = read_limit(self.root/name, 48).decode('ascii')
        require(DIRECTORY.fullmatch(version))
        folder = self.root/version
        require(not folder.is_symlink() and folder.is_dir())
        return folder, check_index(read_limit(folder/'index.json', MAX_INDEX), self.key)

    def complete(self, folder, doc):
        try:
            for file in doc['files']:
                path = folder/file['name']
                if path.is_symlink() or path.parent.is_symlink() or not path.is_file():
                    return False
                if path.stat().st_size != file['bytes']:
                    return False
                if path.name == PROGRAM and not os.access(path, os.X_OK):
                    return False
                sha = hashlib.sha256()
                with path.open('rb') as stream:
                    for block in iter(lambda: stream.read(CHUNK), b''):
                        sha.update(block)
                if sha.hexdigest() != file['sha256']:
                    return False
            return True
        except OSError:
            return False

    def current(self):
        for name in ('current', 'previous'):
            try:
                folder, doc = self.read_version(name)
                if self.complete(folder, doc):
                    return folder, doc
            except (OSError, ValueError, TypeError, subprocess.SubprocessError):
                pass
        return None

    def prepare(self):
        self.report('Checking game files…')
        active = self.current()
        candidates = []
        for name in ('current', 'previous'):
            try:
                candidates.append(self.read_version(name))
            except (OSError, ValueError, TypeError, subprocess.SubprocessError):
                pass
        self.clean({folder.name for folder, doc in candidates}, None)
        if active and active != (candidates[0] if candidates else None):
            self.report('Recovering the last verified version…')
        try:
            data = self.download('index.json', MAX_INDEX)
            doc = check_index(data, self.key)
            for _, old in candidates:
                require(doc['build'] > old['build'] or doc == old)
            if active and doc == active[1]:
                self.clean({folder.name for folder, _ in candidates}, set())
                return active[0]
            return self.install(data, doc, active, candidates)
        except (OSError, ValueError, TypeError, http.client.HTTPException, subprocess.SubprocessError) as exc:
            if active:
                self.report('Opening the installed version…')
                return active[0]
            if isinstance(exc, Invalid):
                raise
            raise Invalid('No working copy yet. Check your connection and free space, then open Ship Home again.') from exc

    def clean(self, keep, chunks):
        # The store owns only its version directories and hash-named chunks.
        # Never visit profiles, settings, saves or neighbouring applications.
        for folder in self.root.iterdir():
            if DIRECTORY.fullmatch(folder.name) and folder.name not in keep and not folder.is_symlink() and folder.is_dir():
                marker = folder/'.octofox'
                if marker.is_file() and not marker.is_symlink() and marker.stat().st_size == len(APP) and marker.read_bytes() == APP.encode():
                    shutil.rmtree(folder)
        if chunks is not None:
            for path in self.parts.iterdir():
                if (DIGEST.fullmatch(path.name) or re.fullmatch(r'\.[a-f0-9]{64}\.new', path.name)) and path.name not in chunks:
                    path.unlink()

    def install(self, envelope, doc, active, candidates):
        inventory = {}
        total = sum(f['bytes'] for f in doc['files'])
        for folder, previous in candidates:
            for name, offset, size, sha in pieces(previous):
                inventory.setdefault(sha, []).append((folder/name, offset))
        needed = {sha for _, _, _, sha in pieces(doc)}
        self.clean({folder.name for folder, _ in candidates}, needed)
        # Files are assembled in an inactive version. A killed process retains
        # committed chunks for the next request. The current version stays live.
        if shutil.disk_usage(self.root).free < total + 2 * CHUNK:
            raise Invalid('Free some storage and open Ship Home again.')
        folder = Path(tempfile.mkdtemp(prefix='v-', dir=self.root))
        require(DIRECTORY.fullmatch(folder.name))
        done = 0
        try:
            atomic(folder/'.octofox', APP.encode())
            for file in doc['files']:
                target = folder/file['name']
                target.parent.mkdir(exist_ok=True)
                full = hashlib.sha256()
                with target.open('xb') as out:
                    for i, sha in enumerate(file['chunks']):
                        size = min(CHUNK, file['bytes'] - i * CHUNK)
                        block = self.get_piece(sha, size, inventory.get(sha, []))
                        out.write(block)
                        full.update(block)
                        done += len(block)
                        self.report('Preparing game files · ' + str(100 * done // total) + '%')
                    out.flush()
                    os.fsync(out.fileno())
                require(full.hexdigest() == file['sha256'])
                target.chmod(0o700 if file['name'] == PROGRAM else 0o600)
            atomic(folder/'index.json', envelope)
            if active:
                atomic(self.root/'previous', active[0].name.encode('ascii'))
            atomic(self.root/'current', folder.name.encode('ascii'))
        except BaseException:
            shutil.rmtree(folder, ignore_errors=True)
            raise
        keep = {folder.name}
        if active:
            keep.add(active[0].name)
        try:
            self.clean(keep, set())
        except OSError:
            pass
        return folder

    def get_piece(self, sha, size, local):
        chunk = self.parts/sha
        if chunk.is_file() and not chunk.is_symlink() and chunk.stat().st_size == size:
            block = read_limit(chunk, size)
            if digest(block) == sha:
                return block
        for path, offset in local:
            if path.is_symlink() or path.parent.is_symlink() or not path.is_file():
                continue
            try:
                with path.open('rb') as stream:
                    stream.seek(offset)
                    block = stream.read(size)
                if len(block) == size and digest(block) == sha:
                    return block
            except OSError:
                continue
        if shutil.disk_usage(self.root).free < size * 2 + CHUNK:
            raise Invalid('Free some storage and open Ship Home again.')
        block = self.download('objects/' + sha, size)
        require(len(block) == size and digest(block) == sha)
        atomic(chunk, block)
        return block


def main(mode):
    require(mode in ('prepare', 'launch') and PLATFORM in ('linux-aarch64', 'linux-x86_64'))
    os.umask(0o077)
    base = Path(os.environ.get('XDG_DATA_HOME') or Path.home()/'.local/share')
    require(base.is_absolute())
    data = base/'octofox-ship-home'
    safe_dir(data)
    lock = os.open(data/'session.lock', os.O_CREAT | os.O_RDWR | os.O_NOFOLLOW, 0o600)
    try:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
    except BlockingIOError:
        raise Invalid('Ship Home is already open. Return through Quick Apps.')
    for part in (base/'octofox', base/'octofox/components', base/'octofox/components'/APP):
        safe_dir(part)
    store = Store(base/'octofox/components'/APP/PLATFORM, report=lambda text: print(text, flush=True))
    if mode == 'prepare':
        store.prepare()
        return
    active = store.current()
    require(active)
    engine = str(active[0]/PROGRAM)
    os.set_inheritable(lock, True)
    os.execv(engine, [engine])


if __name__ == '__main__':
    try:
        main(sys.argv[1] if len(sys.argv) == 2 else '')
    except Invalid as exc:
        print(exc, file=sys.stderr)
        sys.exit(1)
    except (OSError, TypeError, ValueError, subprocess.SubprocessError):
        print('Could not prepare Ship Home. Check storage and try again.', file=sys.stderr)
        sys.exit(1)
