#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
"""Test the launcher against disposable signed data without a network or real keys."""
import base64
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest
from unittest.mock import patch

INTEGRATIONS = Path(__file__).resolve().parents[1]/'packaging/integrations'
sys.path.insert(0, str(INTEGRATIONS))
import optional_app as app


class Downloads(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.base = Path(tmp.name)
        self.private, self.key = self.base/'test.key', self.base/'test.pem'
        subprocess.run(['openssl', 'genpkey', '-algorithm', 'ED25519', '-out', self.private], check=True)
        subprocess.run(['openssl', 'pkey', '-in', self.private, '-pubout', '-out', self.key], check=True)
        self.requests = []
        self.server = {}
        self.store = app.Store(self.base/'owned', key=self.key, download=self.get)
        self.files = {'ship-home': b'example executable', 'ship-home.pck': b'a'*app.CHUNK + b'b'*105,
                      'licenses/Example.txt': b'license'}
        self.publish(1)

    def publish(self, build):
        doc = dict(app=app.APP, target=app.PLATFORM, build=build, files=[], format='octofox-binary-v1')
        for name, raw in self.files.items():
            pieces = []
            for pos in range(0, len(raw), app.CHUNK):
                data = raw[pos:pos+app.CHUNK]
                h = hashlib.sha256(data).hexdigest()
                pieces.append(h)
                self.server['objects/'+h] = data
            doc['files'].append(dict(name=name, bytes=len(raw), sha256=app.digest(raw), chunks=pieces))
        self.doc = doc
        self.sign()

    def sign(self):
        raw = json.dumps(self.doc, separators=(',', ':')).encode()
        payload = self.base/'payload'
        payload.write_bytes(raw)
        sign = subprocess.check_output(['openssl', 'pkeyutl', '-sign', '-rawin', '-inkey', self.private, '-in', payload])
        self.server['index.json'] = json.dumps(dict(payload=base64.b64encode(raw).decode(),
                                                     signature=base64.b64encode(sign).decode())).encode()

    def get(self, path, size):
        self.requests.append(path)
        return self.server[path]

    def fresh(self):
        self.requests.clear()
        return self.store.prepare()

    def test_download_and_repair_and_offline(self):
        p = self.fresh()
        self.assertEqual(len(self.requests), 5)
        self.assertEqual(self.fresh(), p)
        self.assertEqual(self.requests, ['index.json'])
        self.assertTrue(os.access(p/'ship-home', os.X_OK))
        self.assertFalse(os.access(p/'ship-home.pck', os.X_OK))
        with (p/'ship-home.pck').open('r+b') as out:
            out.seek(app.CHUNK)
            out.write(b'?')
        p = self.fresh()
        self.assertEqual(len(self.requests), 2)
        self.assertEqual((p/'ship-home.pck').read_bytes(), self.files['ship-home.pck'])
        self.store.download = lambda *_: (_ for _ in ()).throw(OSError('offline'))
        self.assertEqual(self.fresh(), p)

    def test_resume_then_delta_then_old_or_tampered_index(self):
        original = self.server['index.json']
        def broken(path, size):
            if len(self.requests) == 3:
                raise OSError('offline')
            return self.get(path, size)
        self.store.download = broken
        with self.assertRaises(app.Invalid):
            self.fresh()
        self.assertIsNone(self.store.current())
        cached = self.requests[1:]
        self.store.download = self.get
        p = self.fresh()
        self.assertEqual(len(self.requests), 3)
        self.assertFalse(set(cached).intersection(self.requests))
        self.files['ship-home.pck'] = b'a'*app.CHUNK + b'new'
        self.publish(2)
        original_piece = self.server['objects/'+app.digest(b'new')]
        self.server['objects/'+app.digest(b'new')] = b'bad'
        self.assertEqual(self.fresh(), p)
        self.assertEqual(len(self.requests), 2)
        self.server['objects/'+app.digest(b'new')] = original_piece
        q = self.fresh()
        self.assertEqual(len(self.requests), 2)
        self.assertNotEqual(p,q)
        self.assertTrue((p/'ship-home').is_file())
        self.server['index.json'] = original
        self.assertEqual(self.fresh(), q)
        self.assertEqual(self.requests,['index.json'])
        self.server['index.json'] = b'{'
        self.assertEqual(self.fresh(), q)
        (q/'ship-home').unlink()
        self.assertEqual(self.fresh(), p)

    def test_reject_modified_signed_manifest_and_wrong_key(self):
        signed = json.loads(self.server['index.json'])
        signed['payload'] = base64.b64encode(b'{}').decode()
        self.server['index.json'] = json.dumps(signed).encode()
        with self.assertRaises(app.Invalid):
            self.fresh()
        self.sign()
        self.store.key = app.KEY
        with self.assertRaises(app.Invalid):
            self.fresh()
        self.assertIsNone(self.store.current())

    def test_wrong_platform_paths_and_wrong_expected_sizes(self):
        edits = [lambda d:d.update(target='other'), lambda d:d.update(app='another'),
                 lambda d:d.update(build=False), lambda d:d['files'][0].update(name='../escaped'),
                 lambda d:d['files'][2].update(name='licenses/../../escape.md'),
                 lambda d:d['files'][0].update(bytes=app.LIMIT+1),
                 lambda d:d['files'][0].update(chunks=['https://other.example/']),
                 lambda d:d['files'][0].update(name='ship-home.pck')]
        for edit in edits:
            self.publish(1)
            edit(self.doc)
            self.sign()
            with self.assertRaises(app.Invalid):
                self.fresh()
            self.assertEqual(self.requests,['index.json'])
        self.assertFalse((self.base/'escaped').exists())

    def test_no_clobber_of_unrelated_files(self):
        stranger = self.store.root/'v-untouched'
        stranger.mkdir()
        save = stranger/'player'
        save.write_text('keep me')
        with patch.object(app.shutil, 'disk_usage', return_value=type('Space', (), {'free':0})):
            with self.assertRaises(app.Invalid):
                self.fresh()
        self.assertEqual(self.requests,['index.json'])
        self.assertEqual(save.read_text(), 'keep me')
        self.fresh()
        self.assertEqual(save.read_text(), 'keep me')

    def test_no_redirects(self):
        with self.assertRaises(app.Invalid):
            app.NoRedirects().redirect_request(None,None,302,'',{},'https://example.com')


class Catalogue(unittest.TestCase):
    def test_fresh_install_existing_developer_and_packaged(self):
        try:
            from gi.repository import Gio
        except ImportError:
            self.skipTest('Requires the GIO runtime')
        from types import SimpleNamespace
        spec = importlib.util.spec_from_file_location('apps_service', INTEGRATIONS/'apps-service.py')
        service = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(service)
        with tempfile.TemporaryDirectory() as root:
            root = Path(root)
            entries = []
            api = SimpleNamespace(AppInfo=SimpleNamespace(get_all=lambda: entries), DesktopAppInfo=Gio.DesktopAppInfo,
                                  ThemedIcon=Gio.ThemedIcon, FileIcon=Gio.FileIcon)
            key = app.APP+'.desktop'
            service.__file__ = str(root/'integrations/apps-service.py')
            (root/'integrations').mkdir()
            (root/'integrations/optional_app.py').touch()
            row = service.catalogue(api)[key]
            self.assertTrue(row[1]['downloadable'])
            self.assertIn('optional_app.py', row[0].get_commandline())
            self.assertIn('launch', row[0].get_commandline())
            desktop = root/key
            desktop.write_text('[Desktop Entry]\nType=Application\nName=Installed\nExec=/usr/bin/true\n')
            entries.append(Gio.DesktopAppInfo.new_from_filename(str(desktop)))
            self.assertEqual(service.catalogue(api)[key][1]['name'], 'Installed')
            (root/'ship-home').mkdir()
            for name in ('ship-home','launch.py'):
                (root/'ship-home'/name).touch()
            self.assertFalse(service.catalogue(api)[key][1]['downloadable'])
            desktop.write_text(desktop.read_text()+'X-OctoFox-Ship-Development=true\n')
            entries[:] = [Gio.DesktopAppInfo.new_from_filename(str(desktop))]
            self.assertEqual(service.catalogue(api)[key][1]['name'], 'Installed')


if __name__ == '__main__':
    unittest.main()
