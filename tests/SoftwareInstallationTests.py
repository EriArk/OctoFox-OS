# SPDX-License-Identifier: GPL-3.0-or-later
"""Disposable filesystem/keys only. No host session install, device or publication."""
import copy
from contextlib import closing
import hashlib
import importlib.util
import io
import json
import os
from pathlib import Path
import sqlite3
import struct
import subprocess
import sys
import tarfile
import tempfile
import time
from types import SimpleNamespace
import unittest
from unittest.mock import patch
import SoftwareChannelTests as channel_tests
from SoftwareChannelTests import ch
from SoftwareChannelTests import Response, SOURCE
import releases as sw
import installation as install
import installer
import host
import publisher

spec = importlib.util.spec_from_file_location('session_ownership', SOURCE / 'packaging/session/ownership.py')
ownership = importlib.util.module_from_spec(spec); spec.loader.exec_module(ownership)


class InstallationTests(unittest.TestCase):
    setUpClass = classmethod(channel_tests.SoftwareChannelTests.setUpClass.__func__)
    tearDownClass = classmethod(channel_tests.SoftwareChannelTests.tearDownClass.__func__)

    def setUp(self):
        channel_tests.SoftwareChannelTests.setUp(self)
        self.home = self.root / 'home'; self.home.mkdir()
        self.personal = self.home / 'personal'; self.personal.mkdir()
        self.database = self.personal / 'traineros.sqlite3'
        with closing(sqlite3.connect(self.database)) as db, db:
            db.execute('PRAGMA user_version=16'); db.execute('CREATE TABLE saves(value TEXT)')
            db.execute("INSERT INTO saves VALUES ('private progress')")
        (self.personal / 'first-run.json').write_text('{"version":2,"stage":"accounts"}')
        self.installation = install.initialize(self.root / 'owned', {name: self.feed_url for name in ch.CHANNELS}, self.public, self.personal)
        self.prepared = sw.prepare(self.manifest, self.public, self.cache, progress=lambda *args: None,
                                  opener=lambda req, timeout: Response(self.archive.read_bytes(), url=req.full_url))

    def install(self): return install.install_prepared(self.installation, self.prepared)

    def test_first_integration_selects_default_once_and_retries_authorization(self):
        sw.atomic(self.installation/'bootstrap-files.json', {})
        with patch.object(installer.subprocess, 'run', side_effect=RuntimeError('cancelled')):
            with self.assertRaises(RuntimeError): installer.integrate(self.installation)
        self.assertFalse(install.read(self.installation/'integration.json', {}).get('bootDefaultConfigured', False))
        with patch.object(installer.subprocess, 'run') as run:
            installer.integrate(self.installation)
            self.assertIn('--default', run.call_args.args[0])
            installer.integrate(self.installation)
            self.assertNotIn('--default', run.call_args.args[0])
            installer.integrate(self.installation, remove=True)
            self.assertIn('--uninstall', run.call_args.args[0])
            self.assertNotIn('--default', run.call_args.args[0])
        self.assertFalse(install.read(self.installation/'integration.json')['systemInstalled'])

    def test_setup_finalization_retries_authorization_without_downloading(self):
        self.install()
        with patch.object(installer,'shortcuts'),patch.object(installer,'integrate',side_effect=RuntimeError('cancelled authorization')):
            with self.assertRaisesRegex(RuntimeError,'authorization'):installer.finish_setup(self.installation,'install')
        self.assertTrue((self.installation/'setup-pending.json').exists())
        with patch.object(installer,'shortcuts'),patch.object(installer,'integrate') as integrate,patch.object(sw,'download',side_effect=AssertionError('No new download')):
            self.assertEqual(installer.finish_setup(self.installation,'install')['status'],'installed')
            integrate.assert_called_once()
        self.assertFalse((self.installation/'setup-pending.json').exists())

    def test_setup_recovers_interruption_before_software_receipt(self):
        release=sw.verified(self.prepared/'release.json',self.public)['signed']
        sw.atomic(self.installation/'setup-pending.json',{'action':'install','prepared':str(self.prepared),
                  'expected':hashlib.sha256(sw.canonical(release)).hexdigest(),'channel':'beta'})
        with patch.object(installer,'shortcuts'),patch.object(installer,'integrate'),patch.object(installer,'payload_dependencies'):
            installer.finish_setup(self.installation,'install')
        self.assertEqual(install.audit(self.installation)['status'],'ready')
        self.assertEqual(install.selected_channel(self.installation),'beta')
        self.assertFalse((self.installation/'setup-pending.json').exists())

    def test_gui_installs_then_switches_after_releasing_transaction_locks(self):
        def switched(result):
            self.assertEqual(result['status'], 'installed')
            self.assertEqual(install.audit(self.installation)['status'], 'ready')
            self.assertFalse((self.installation/'setup-pending.json').exists())
            with sw.cache_lock(self.installation/'runtime'), sw.cache_lock(self.installation/'transaction'):
                return 0
        report = {'supported': True, 'system': 'fixture Armada', 'freeBytes': 10*1024**3,
                  'osStorage': {'location': 'internal', 'disk': 'fixture'}}
        with patch.object(installer.shutil, 'which', return_value='fixture'), \
             patch.object(install.host, 'probe', return_value=report), \
             patch.object(installer, 'bootstrap', return_value=True), \
             patch.object(installer, 'prerequisites'), patch.object(installer, 'shortcuts'), \
             patch.object(installer, 'integrate'), patch.object(installer, 'payload_dependencies'), \
             patch.object(installer, 'Progress'), \
             patch.object(installer, 'dialog', return_value=subprocess.CompletedProcess([], 0, 'alpha')) as dialog, \
             patch.object(installer, 'complete_gui', side_effect=switched) as complete:
            self.assertEqual(installer.gui(self.installation, self.root/'unused.json', offline=self.manifest.parent), 0)
        complete.assert_called_once_with({'status': 'installed'})
        self.assertFalse(any('Start OctoFox OS now' in str(c) for c in dialog.call_args_list))

    def test_gui_resumes_finalization_then_uses_the_same_completion(self):
        self.install()
        sw.atomic(self.installation/'setup-pending.json', {'action': 'install'})
        with patch.object(installer.shutil, 'which', return_value='fixture'), \
             patch.object(install.host, 'probe', return_value={'supported': True}), \
             patch.object(installer, 'bootstrap', return_value=True), \
             patch.object(installer, 'shortcuts'), patch.object(installer, 'integrate'), \
             patch.object(installer.runtimes, 'idle'), \
             patch.object(installer, 'dialog', return_value=subprocess.CompletedProcess([], 0, '')), \
             patch.object(installer, 'complete_gui', return_value=0) as complete:
            self.assertEqual(installer.gui(self.installation, self.root/'unused.json'), 0)
        complete.assert_called_once_with({'status': 'installed'})
        self.assertFalse((self.installation/'setup-pending.json').exists())

    def test_offline_candidate_prepares_and_refuses_implicit_downgrade(self):
        with patch.object(sw, 'download', side_effect=AssertionError('Offline installer cannot download')):
            candidate = installer.resolve_offline(self.installation, self.manifest.parent, prepare=True, progress=lambda *args: None)
        self.assertEqual(candidate['status'], 'prepared')
        self.assertEqual(candidate['downloadBytes'], 0)
        install.install_prepared(self.installation, candidate['prepared'])
        with self.assertRaisesRegex(ValueError, 'not newer'):
            installer.resolve_offline(self.installation, self.manifest.parent)

    def new_version(self, sequence=8, maximum=16):
        payload = self.root / ('payload-' + str(sequence)); (payload / 'bin').mkdir(parents=True)
        (payload / 'bin/traineros').write_bytes(b'fixture-new-' + str(sequence).encode())
        out = self.root / ('out-' + str(sequence))
        manifest = sw.build(payload, out, self.key, 'fixture-' + str(sequence), sequence, 'b' * 40, self.archive_url,
                            {'sqlite': {'min': 0, 'max': maximum}, 'firstRun': {'min': 0, 'max': 2}})
        return sw.prepare(manifest, self.public, self.cache, progress=lambda *args: None,
                          opener=lambda req, timeout: Response((out / 'traineros.tar.gz').read_bytes(), url=req.full_url))

    def test_install_idempotence_and_personal_data_preservation(self):
        before = self.database.read_bytes(); result = self.install(); again = self.install()
        self.assertEqual(result, again); self.assertEqual(install.audit(self.installation)['status'], 'ready')
        self.assertEqual(self.database.read_bytes(), before)
        self.assertEqual(install.context(self.installation, False)['installedSequence'], 7)

    def test_installed_channel_is_validated_and_retained(self):
        self.assertEqual(install.selected_channel(self.installation), 'alpha')
        install.select_channel(self.installation, 'beta'); self.install()
        self.assertEqual(install.selected_channel(self.installation), 'beta')
        with self.assertRaises(ValueError): install.select_channel(self.installation, 'unknown')
        self.assertEqual(install.selected_channel(self.installation), 'beta')

    @unittest.skipIf(os.name == 'nt', 'POSIX umask')
    def test_trusted_key_stays_private_with_group_writable_umask(self):
        root = self.root / 'group-umask'
        previous = os.umask(0o002)
        try:
            install.initialize(root, {name: self.feed_url for name in ch.CHANNELS}, self.public, self.personal)
        finally: os.umask(previous)
        self.assertEqual((root / 'trusted-key.pem').stat().st_mode & 0o777, 0o600)
        self.assertEqual((root / 'trusted-key.pem').read_bytes(), self.public.read_bytes())
        self.assertEqual(install.configuration(root)['feeds']['alpha'], self.feed_url)

    def test_legacy_feed_contract_is_rejected_before_bootstrap_replacement(self):
        config = install.configuration(self.installation)
        config['feeds'] = {'beta': self.feed_url, 'preview': self.feed_url}
        sw.atomic(self.installation / 'config.json', config)
        before = (self.installation / 'config.json').read_bytes()
        with patch.object(installer.shutil, 'which', return_value='fixture-kdialog'), \
             patch.object(install.host, 'probe', return_value={'supported': True}), \
             patch.object(installer, 'bootstrap') as replacement:
            with self.assertRaisesRegex(ValueError, 'Alpha, Beta and Stable'):
                installer.gui(self.installation, self.root / 'unused-bootstrap.json')
            replacement.assert_not_called()
        self.assertEqual((self.installation / 'config.json').read_bytes(), before)

    def test_alpha_context_and_unreleased_channels_do_not_fetch(self):
        self.install()
        context = install.context(self.installation, False)
        self.assertEqual(context['availableChannels'], ['alpha'])
        for name in ch.CHANNELS:
            self.assertEqual(context[name + 'Url'], self.feed_url)
        with patch.object(ch, 'resolve') as fetch:
            for channel in ('beta', 'stable', 'preview'):
                with self.assertRaisesRegex(ValueError, 'not available'):
                    install.resolve(self.installation, channel)
            fetch.assert_not_called()

    def test_rollback_checks_current_schemas_and_never_reverts_data(self):
        self.install(); install.install_prepared(self.installation, self.new_version(maximum=17))
        with closing(sqlite3.connect(self.database)) as db, db: db.execute('PRAGMA user_version=17')
        with self.assertRaisesRegex(ValueError, 'incompatible'): install.rollback(self.installation)
        self.assertEqual(install.context(self.installation, False)['installedSequence'], 8)
        with closing(sqlite3.connect(self.database)) as db, db: db.execute('PRAGMA user_version=16')
        self.assertEqual(install.rollback(self.installation)['sequence'], 7)
        with closing(sqlite3.connect(self.database)) as db, db: self.assertEqual(db.execute('SELECT value FROM saves').fetchone()[0], 'private progress')

    def test_interruption_before_receipt_keeps_previous_version_and_retry_finishes(self):
        old = self.install(); prepared = self.new_version()
        def crash(phase):
            if phase == 'version-published': raise RuntimeError('simulated power loss')
        with self.assertRaisesRegex(RuntimeError, 'power loss'): install.install_prepared(self.installation, prepared, checkpoint=crash)
        self.assertEqual(install.receipt(self.installation)['active'], old['identity'])
        self.assertEqual(install.install_prepared(self.installation, prepared)['sequence'], 8)
        self.assertEqual(install.rollback(self.installation)['sequence'], 7)

    def test_interruption_after_receipt_is_an_installed_unconfirmed_version(self):
        self.install(); prepared = self.new_version()
        def crash(phase):
            if phase == 'receipt-published': raise RuntimeError('interrupted')
        with self.assertRaises(RuntimeError): install.install_prepared(self.installation, prepared, checkpoint=crash)
        result = install.context(self.installation, False)
        self.assertEqual(result['installedSequence'], 8); self.assertEqual(result['health'], 'awaiting-first-frame')
        self.assertTrue(result['rollbackAvailable'])

    def test_changed_payload_cannot_be_installed(self):
        (self.prepared / 'payload/bin/traineros').write_bytes(b'damaged')
        with self.assertRaises(ValueError): self.install()
        self.assertFalse(install.receipt(self.installation)['active'])

    def test_repair_restores_only_signed_files_and_survives_retry(self):
        installed = self.install(); active = self.installation / 'versions' / installed['identity']
        (active / 'payload/bin/traineros').write_bytes(b'damaged')
        self.assertEqual(install.audit(self.installation)['status'], 'repairable-drift')
        original = sw.download
        def fetch(archive, part, progress=sw.event, opener=None):
            return original(archive, part, lambda *args: None, lambda req, timeout: Response(self.archive.read_bytes(), url=req.full_url))
        with patch.object(sw, 'download', fetch):
            install.repair(self.installation)
            cached = self.installation / 'repair-cache' / installed['identity'] / 'payload/bin/traineros'
            cached.write_bytes(b'broken cache')
            (active / 'payload/bin/traineros').write_bytes(b'broken again')
            install.repair(self.installation)
        self.assertEqual(install.audit(self.installation)['status'], 'ready')

    def test_uninstall_preserves_data_and_rejects_unowned_paths(self):
        self.install(); installer.shortcuts(self.installation, self.home)
        unrelated = self.home / 'keep.txt'; unrelated.write_bytes(b'keep')
        records = install.read(self.installation / 'shortcuts.json')
        sw.atomic(self.installation / 'shortcuts.json', records + [{'path': str(unrelated), 'sha256': sw.sha256(unrelated)}])
        with self.assertRaisesRegex(ValueError, 'Unexpected launcher'): install.uninstall(self.installation, self.home)
        self.assertTrue(unrelated.exists()); self.assertTrue(install.receipt(self.installation)['active'])
        sw.atomic(self.installation / 'shortcuts.json', records)
        self.assertEqual(install.uninstall(self.installation, self.home)['status'], 'uninstalled')
        self.assertTrue(self.database.exists()); self.assertEqual(unrelated.read_bytes(), b'keep')
        self.assertFalse((self.home / '.local/bin/traineros').exists())

    def test_modified_launcher_and_system_integration_block_uninstall(self):
        self.install(); installer.shortcuts(self.installation, self.home)
        path = self.home / '.local/bin/traineros'; path.write_text('user customization')
        with self.assertRaisesRegex(ValueError, 'changed'): install.uninstall(self.installation, self.home)
        sw.atomic(self.installation / 'integration.json', {'systemInstalled': True})
        with self.assertRaisesRegex(ValueError, 'changed'): install.uninstall(self.installation, self.home, preflight=True)
        self.assertTrue(install.read(self.installation / 'integration.json')['systemInstalled'])
        with self.assertRaisesRegex(ValueError, 'system session'): install.uninstall(self.installation, self.home)

    def test_runtime_lock_rejects_real_maintenance_subprocess(self):
        self.install()
        with sw.cache_lock(self.installation / 'runtime'):
            result = subprocess.run([sys.executable, str(SOURCE / 'packaging/software/installation.py'), '--root', str(self.installation), 'uninstall'], capture_output=True, text=True)
        self.assertEqual(result.returncode, 1); self.assertIn('Another release preparation', result.stdout)
        self.assertTrue(install.receipt(self.installation)['active'])

    def test_orphan_marker_is_fail_closed_until_a_new_boot(self):
        sw.atomic(self.installation / 'runtime-session.json', {'boot': 'a', 'pid': 123})
        with patch.object(install, 'boot_id', return_value='a'):
            with self.assertRaisesRegex(RuntimeError, 'games'): install.ensure_no_orphans(self.installation)
        with patch.object(install, 'boot_id', return_value='b'): install.ensure_no_orphans(self.installation)
        self.assertFalse((self.installation / 'runtime-session.json').exists())

    def test_stale_request_never_replays_on_later_launch(self):
        self.install()
        sw.atomic(self.installation / 'request.json', {'operation': 'rollback', 'active': install.receipt(self.installation)['active'], 'created': 0})
        with self.assertRaisesRegex(ValueError, 'stale'): install.apply_request(self.installation)
        self.assertFalse((self.installation / 'request.json').exists())

    def test_cleanup_does_not_remove_installed_versions_or_unknown_files(self):
        installed = self.install(); cache = self.installation / 'cache'; cache.mkdir()
        (cache / ('a' * 64 + '.part')).write_bytes(b'partial')
        (cache / 'personal.txt').write_bytes(b'keep')
        abandoned = cache / '.extract-abandoned'; abandoned.mkdir(); (abandoned / 'x').write_bytes(b'x')
        result = install.clean_cache(self.installation)
        self.assertEqual(result['bytes'], 8); self.assertTrue((cache / 'personal.txt').exists())
        self.assertTrue((self.installation / 'versions' / installed['identity']).exists())

    def test_bootstrap_and_shortcuts_are_repeatable_but_do_not_adopt_other_files(self):
        installer.bootstrap(self.installation, SOURCE / 'packaging')
        installer.bootstrap(self.installation, SOURCE / 'packaging')
        installer.shortcuts(self.installation, self.home); installer.shortcuts(self.installation, self.home)
        helper = self.installation / 'bootstrap/packaging/software/launcher.py'; helper.write_text('changed')
        with self.assertRaisesRegex(ValueError, 'modified'): installer.bootstrap(self.installation, SOURCE / 'packaging')

    def test_owned_legacy_shortcuts_rename_in_place_without_moving_user_data(self):
        records = []
        before = self.database.read_bytes()
        for path, (data, mode) in installer.shortcut_contents(self.installation, self.home).items():
            legacy = data.replace(b'OctoFox OS', b'TrainerOS')
            installer.atomic_file(path, legacy, mode)
            records.append({'path': str(path), 'sha256': hashlib.sha256(legacy).hexdigest()})
        sw.atomic(self.installation / 'shortcuts.json', records)
        installer.shortcuts(self.installation, self.home)
        installer.shortcuts(self.installation, self.home)
        desktop = self.home / '.local/share/applications/org.traineros.TrainerOS.desktop'
        self.assertIn(b'Name=OctoFox OS\n', desktop.read_bytes())
        self.assertEqual(self.database.read_bytes(), before)
        self.assertEqual({str(path) for path in installer.shortcut_contents(self.installation, self.home)},
                         {row['path'] for row in records})

    def test_manual_installation_is_rejected_before_trust_or_bootstrap_writes(self):
        fresh = self.root / 'fresh'
        launcher = self.home / '.local/bin/traineros'
        launcher.parent.mkdir(parents=True); launcher.write_bytes(b'previous working application')
        before = launcher.read_bytes()
        with patch.object(installer.shutil, 'which', return_value='/usr/bin/kdialog'), \
             patch.object(installer.install.host, 'probe', return_value={'supported': True}), \
             patch.object(installer.Path, 'home', return_value=self.home), \
             patch.object(installer.install, 'initialize') as initialize, \
             patch.object(installer, 'bootstrap') as bootstrap:
            with self.assertRaisesRegex(ValueError, 'unmanaged launcher'):
                installer.gui(fresh, self.root / 'bootstrap.json')
            initialize.assert_not_called(); bootstrap.assert_not_called()
        self.assertFalse(fresh.exists())
        self.assertEqual(launcher.read_bytes(), before)

    def test_incomplete_session_source_is_rejected_before_bootstrap_is_created(self):
        installer.bootstrap(self.installation, SOURCE / 'packaging')
        packaging = self.installation / 'bootstrap/packaging'
        destination = self.root / 'incomplete-source-install'
        destination.mkdir()
        for name in installer.SESSION_FILES:
            with self.subTest(name=name):
                path = packaging / 'session' / name
                content = path.read_bytes()
                path.unlink()
                try:
                    with self.assertRaisesRegex(ValueError, 'Incomplete Setup: missing session/'):
                        installer.bootstrap(destination, packaging)
                    self.assertFalse((destination / 'bootstrap').exists())
                    self.assertFalse((destination / 'bootstrap-files.json').exists())
                finally:
                    path.write_bytes(content)

    def executable_release(self, sequence, script, module=None):
        payload = self.root / ('executable-' + str(sequence)); (payload / 'bin').mkdir(parents=True)
        executable = payload / 'bin/traineros'; executable.write_bytes(b'#!/usr/bin/python3\n' + script.encode()); executable.chmod(0o755)
        if module is not None:
            (payload/'bin/helper.py').write_text(module)
        out = self.root / ('executable-out-' + str(sequence))
        manifest = sw.build(payload, out, self.key, 'fixture-' + str(sequence), sequence, 'c' * 40, self.archive_url,
                            {'sqlite': {'min': 0, 'max': 16}, 'firstRun': {'min': 0, 'max': 2}})
        return sw.prepare(manifest, self.public, self.cache, progress=lambda *args: None,
                          opener=lambda req, timeout: Response((out / 'traineros.tar.gz').read_bytes(), url=req.full_url))

    @unittest.skipUnless(sys.platform == 'linux', 'Requires the real managed launcher')
    def test_import_keeps_installed_tree_valid_on_next_boot(self):
        program = "import helper, os\nos.write(int(os.environ['TRAINEROS_READY_FD']), helper.ready)\n"
        prepared = self.executable_release(7, program, module="ready = b'R'\n")
        install.install_prepared(self.installation, prepared)
        env = os.environ.copy()
        for setting in ('PYTHONDONTWRITEBYTECODE', 'PYTHONPYCACHEPREFIX'):
            env.pop(setting, None)
        for _ in range(2):
            result = subprocess.run([sys.executable, str(SOURCE/'packaging/software/launcher.py'),
                                     '--root', str(self.installation)], env=env, capture_output=True, timeout=20)
            self.assertEqual(result.returncode, 0, result.stderr.decode())
            self.assertEqual(install.receipt(self.installation)['health'], 'first-frame-confirmed')

    @unittest.skipUnless(sys.platform == 'linux', 'Requires Linux child adoption')
    def test_managed_launcher_reaps_game_while_shell_stays_open(self):
        probe = (SOURCE / 'tests/fixtures/adopted_game_exit.py').read_text()
        install.install_prepared(self.installation, self.executable_release(7, probe))
        launched = subprocess.run([sys.executable, str(SOURCE / 'packaging/software/launcher.py'),
                                   '--root', str(self.installation)], capture_output=True, timeout=15)
        self.assertEqual(launched.returncode, 0, launched.stderr)

    @unittest.skipUnless(sys.platform == 'linux', 'Requires real Linux subreaper and flock; never substitute Windows proof')
    def test_launcher_retains_runtime_lease_until_orphaned_game_exits(self):
        child_ready, release_child = self.root / 'child-ready', self.root / 'release-child'
        child_script = f"from pathlib import Path; import time; Path({str(child_ready)!r}).touch()\nwhile not Path({str(release_child)!r}).exists(): time.sleep(.02)\n"
        script = f"import os,subprocess\nos.write(int(os.environ['TRAINEROS_READY_FD']),b'R')\nsubprocess.Popen(['/usr/bin/python3','-c',{child_script!r}],close_fds=True)\n"
        install.install_prepared(self.installation, self.executable_release(7, script))
        launcher = subprocess.Popen([sys.executable, str(SOURCE / 'packaging/software/launcher.py'), '--root', str(self.installation)], stdout=subprocess.PIPE, stderr=subprocess.PIPE)
        try:
            limit = time.monotonic() + 15
            while not child_ready.exists() and time.monotonic() < limit and launcher.poll() is None: time.sleep(.02)
            self.assertTrue(child_ready.exists()); self.assertIsNone(launcher.poll())
            blocked = subprocess.run([sys.executable, str(SOURCE / 'packaging/software/installation.py'), '--root', str(self.installation), 'uninstall'], capture_output=True)
            self.assertEqual(blocked.returncode, 1); self.assertTrue(install.receipt(self.installation)['active'])
        finally:
            release_child.touch(); stdout, stderr = launcher.communicate(timeout=15)
        self.assertEqual(launcher.returncode, 0, stderr.decode()); self.assertFalse((self.installation / 'runtime-session.json').exists())
        self.assertEqual(install.receipt(self.installation)['health'], 'first-frame-confirmed')

    @unittest.skipUnless(sys.platform == 'linux', 'Requires real Linux launcher; no device is contacted')
    def test_launcher_applies_only_explicit_maintenance_exit(self):
        install.select_channel(self.installation, 'beta')
        ready = "import os\nassert os.environ['TRAINEROS_SOFTWARE_CHANNEL']=='beta'\nos.write(int(os.environ['TRAINEROS_READY_FD']),b'R')\n"
        install.install_prepared(self.installation, self.executable_release(7, ready))
        install.install_prepared(self.installation, self.executable_release(8, ready + "raise SystemExit(75)\n"))
        install.request(self.installation, 'rollback')
        launched = subprocess.run([sys.executable, str(SOURCE / 'packaging/software/launcher.py'), '--root', str(self.installation)], capture_output=True, timeout=20)
        self.assertEqual(launched.returncode, 0, launched.stderr.decode())
        self.assertEqual(install.context(self.installation, False)['installedSequence'], 7)
        install.request(self.installation, 'rollback')  # An ordinary exit must discard this request.
        launched = subprocess.run([sys.executable, str(SOURCE / 'packaging/software/launcher.py'), '--root', str(self.installation)], capture_output=True, timeout=20)
        self.assertEqual(launched.returncode, 0, launched.stderr.decode())
        self.assertEqual(install.context(self.installation, False)['installedSequence'], 7)
        self.assertFalse((self.installation / 'request.json').exists())

    def test_initialization_validates_before_persisting_identity(self):
        root = self.root / 'invalid'
        with self.assertRaisesRegex(ValueError, 'outside'):
            install.initialize(root, {name: self.feed_url for name in ch.CHANNELS}, self.public, root / 'personal')
        self.assertFalse((root / 'config.json').exists()); self.assertFalse((root / 'trusted-key.pem').exists())
        with self.assertRaisesRegex(ValueError, 'Alpha, Beta and Stable'):
            install.initialize(root, {'alpha': self.feed_url}, self.public, self.personal)
        self.assertFalse((root / 'config.json').exists())

    def test_same_sequence_cannot_replace_different_signed_content(self):
        self.install()
        with self.assertRaisesRegex(ValueError, 'different installed content'):
            install.install_prepared(self.installation, self.new_version(sequence=7))

    def test_explicit_request_revalidates_release_before_switching_receipt(self):
        self.install(); newer = self.new_version()
        available = {'status': 'available', 'version': 'fixture-8', 'sequence': 8}
        with patch.object(install, 'resolve', return_value=available):
            install.request(self.installation, 'apply', sequence=8)
        with patch.object(install, 'resolve', return_value={'status': 'blocked'}):
            with self.assertRaisesRegex(ValueError, 'no longer'): install.apply_request(self.installation)
        self.assertEqual(install.context(self.installation, False)['installedSequence'], 7)
        self.assertFalse((self.installation / 'request.json').exists())
        with patch.object(install, 'resolve', return_value=available):
            install.request(self.installation, 'apply', sequence=8)
        with patch.object(install, 'resolve', return_value={'status': 'prepared', 'prepared': str(newer)}), patch.object(installer, 'payload_dependencies'):
            self.assertEqual(install.apply_request(self.installation)['sequence'], 8)
        self.assertFalse((self.installation / 'request.json').exists())

    def test_publisher_packages_only_public_trust_and_requires_real_provenance(self):
        payload = self.root / 'arm64'; (payload / 'bin').mkdir(parents=True)
        header = bytearray(64); header[:6] = b'\x7fELF\x02\x01'; struct.pack_into('<H', header, 18, 183)
        (payload / 'bin/traineros').write_bytes(header); (payload / 'bin/traineros').chmod(0o755)
        source = self.root / 'source.tar.gz'
        with tarfile.open(source, 'w:gz', format=tarfile.PAX_FORMAT, pax_headers={'comment': 'a' * 40}) as archive:
            for name in ('LICENSE', 'LICENSING.md', 'CMakeLists.txt'):
                data = b'fixture source, not a distributable release'
                member = tarfile.TarInfo(name); member.size = len(data)
                archive.addfile(member, io.BytesIO(data))
        notices = self.root / 'notices.txt'; notices.write_text('Fixture licence record')
        provenance = self.root / 'provenance.json'
        record = {'source': 'a' * 40, 'target': 'linux-aarch64', 'buildCommand': 'fixture only',
                  'dependencies': {'fixture': '1'}, 'sourceArchive': str(source), 'notices': str(notices), 'redistributionReviewed': False}
        sw.atomic(provenance, record)
        output = self.root / 'publication'
        def build(channel='alpha'):
            return publisher.build(payload, output, self.key, self.public, 'fixture', 7, 'a' * 40, 'fixture/repo',
                'fixture-7', channel, 7, '2026-10-24T00:00:00Z', '2026-10-31T00:00:00Z',
                {'sqlite': {'min': 0, 'max': 16}, 'firstRun': {'min': 0, 'max': 2}}, None, provenance)
        with self.assertRaisesRegex(ValueError, 'review'): build()
        self.assertFalse(output.exists())
        record['redistributionReviewed'] = True; sw.atomic(provenance, record)
        with self.assertRaisesRegex(ValueError, 'ScreenScraper'): build()
        self.assertFalse(output.exists())
        client = payload / 'share/traineros/integrations/screenscraper-client.json'
        client.parent.mkdir(parents=True)
        sw.atomic(client, {'version': 1, 'developerId': 'fixture', 'developerPassword': 'fixture-only'})
        result = build(); self.assertFalse(result['published'])
        plan = sw.decode((output / 'publication.json').read_bytes()); self.assertFalse(plan['published'])
        for name, digest in plan['files'].items(): self.assertEqual(sw.sha256(output / name), digest)
        with tarfile.open(output / 'OctoFox-OS-Setup.tar.gz') as archive:
            launch = archive.getmember('OctoFox-OS-Setup/Install OctoFox OS.sh')
            self.assertEqual(launch.mode, 0o755); self.assertNotIn(b'\r', archive.extractfile(launch).read())
            for member in archive.getmembers():
                if member.isfile(): self.assertNotIn(self.key.read_bytes(), archive.extractfile(member).read())
            self.assertEqual(archive.extractfile('OctoFox-OS-Setup/trusted-key.pem').read(), self.public.read_bytes())
            unpacked = self.root / 'unpacked'
            archive.extractall(unpacked, filter='data')
        # Exercise the actual session helper inventory from the shipped archive,
        # without importing absent files from the development checkout or writing
        # privileged paths. Ownership must accept every planned install target.
        packaging = unpacked / 'OctoFox-OS-Setup/packaging'
        spec = importlib.util.spec_from_file_location('packed_support', packaging / 'integrations/emulator_support.py')
        support = importlib.util.module_from_spec(spec); spec.loader.exec_module(support)
        planned = []
        with patch.object(support, 'prerequisites'):
            support.install_support(SimpleNamespace(pw_name='fixture'),
                lambda path, data, mode: planned.append((path, data, mode)), activate=False)
        self.assertIn('/var/opt/traineros/pc/launch.py', [p for p, _, _ in planned])
        self.assertIn('/var/opt/traineros/crates/catalogue-key.pem', [p for p, _, _ in planned])
        # Run the packaged Crates modules in a fresh interpreter, so a checkout
        # module already imported by this suite cannot hide a missing dependency.
        subprocess.run([sys.executable, '-I', '-c',
            'import sys; from pathlib import Path; sys.path.insert(0,sys.argv[1]); '
            'import installer, catalogue; installer.read_registry(Path(sys.argv[1])/"packages.json"); '
            'assert catalogue.PUBLIC_KEY.is_file()', str(packaging / 'crates')], check=True)
        spec = importlib.util.spec_from_file_location('packed_radio', packaging / 'integrations/install-radio-control.py')
        radio = importlib.util.module_from_spec(spec); spec.loader.exec_module(radio)
        with patch.object(radio.os, 'geteuid', return_value=0), \
             patch.object(radio.pwd, 'getpwnam', return_value=SimpleNamespace(pw_uid=1000)):
            radio.install('fixture', writer=lambda path, data, mode: planned.append((path, data, mode)))
        policy = next(data for path, data, _ in planned if path == '/etc/sudoers.d/traineros-radio')
        self.assertIn(b'network-control.py ""', policy)
        self.assertNotIn(b'*', policy)
        owner = ownership.Ownership(self.root / 'session-journal.json', 'fixture', self.root / 'system')
        for path, data, mode in planned:
            owner.preparing(path, data)
            destination = owner.target(path)
            destination.parent.mkdir(parents=True, exist_ok=True)
            destination.write_bytes(data)
        personal_network = self.root / 'system/etc/NetworkManager/system-connections/personal.nmconnection'
        personal_network.parent.mkdir(parents=True)
        personal_network.write_bytes(b'preserve saved network')
        owner.uninstall()
        self.assertTrue(personal_network.is_file())
        self.assertTrue(all(not owner.target(path).exists() for path, _, _ in planned))
        target = self.root / 'new-install'; target.mkdir()
        installer.bootstrap(target, packaging)
        with self.assertRaisesRegex(ValueError, 'Unexpected owned'):
            owner.preparing('/var/opt/traineros/pc/unrelated.py', b'not an owned helper')
        with self.assertRaisesRegex(ValueError, 'Unexpected owned'):
            owner.preparing('/var/opt/traineros/crates/unrelated.py', b'not an owned helper')
        key = packaging / 'crates/catalogue-key.pem'
        key_bytes = key.read_bytes(); key.unlink()
        with self.assertRaisesRegex(ValueError, 'Incomplete Setup'):
            installer.bootstrap(target, packaging)
        key.write_bytes(key_bytes)
        (packaging / 'pc/launch.py').unlink()
        with self.assertRaisesRegex(ValueError, 'Incomplete Setup'):
            installer.bootstrap(target, packaging)
        self.assertEqual(sw.verified(output / 'release.json', self.public)['signed']['sequence'], 7)
        for future in ('beta', 'stable'):
            with self.assertRaisesRegex(ValueError, 'Only Alpha'):
                build(future)
        with tarfile.open(output / 'OctoFox-OS-Setup.tar.gz') as archive:
            config = sw.decode(archive.extractfile('OctoFox-OS-Setup/bootstrap.json').read())
            self.assertEqual(config['defaultChannel'], 'alpha')
            self.assertEqual(set(config['feeds']), set(ch.CHANNELS))

    def test_progress_closing_or_cancelling_aborts_download(self):
        with patch.object(installer.shutil, 'which', return_value='fixture-qdbus'), patch.object(installer, 'dialog', return_value=subprocess.CompletedProcess([], 0, 'service /path')):
            with patch.object(installer.Progress, 'call', return_value=subprocess.CompletedProcess([], 0, 'false')):
                with installer.Progress() as progress:
                    with patch.object(progress, 'call', return_value=subprocess.CompletedProcess([], 1, '')):
                        with self.assertRaises(installer.Cancelled): progress.update('download', 1, 10)



class HostAndOwnershipTests(unittest.TestCase):
    def test_os_storage_is_derived_from_system_mount_not_game_disk(self):
        mount = {'filesystems': [{'source': '/dev/sda3[/ostree/deploy]', 'fstype': 'btrfs'}]}
        for removable, expected in ((False, 'internal'), (True, 'removable')):
            blocks = {'blockdevices': [{'path': '/dev/sda3', 'type': 'part', 'children': [{'path': '/dev/sda', 'type': 'disk', 'rm': removable}]}]}
            self.assertEqual(host.storage(mount, blocks)['location'], expected)
        with self.assertRaisesRegex(ValueError, 'ambiguous'): host.storage(mount, {'blockdevices': []})

    def test_armada_probe_distinguishes_sd_from_emmc_even_when_rm_is_false(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            for name in ('usr/libexec/armada/device-env', 'usr/libexec/armada/session-control', 'usr/bin/gamescope'):
                path = root / name; path.parent.mkdir(parents=True, exist_ok=True); path.touch(); path.chmod(0o755)
            card = root / 'sys/class/block/mmcblk0/device/type'; card.parent.mkdir(parents=True)
            def run(args):
                if args[0] == 'findmnt': return json.dumps({'filesystems': [{'source': '/dev/mmcblk0p2', 'fstype': 'btrfs'}]})
                return json.dumps({'blockdevices': [{'path': '/dev/mmcblk0p2', 'type': 'part', 'children': [{'path': '/dev/mmcblk0', 'type': 'disk', 'rm': False}]}]})
            for kind, location in (('SD', 'removable'), ('MMC', 'internal')):
                card.write_text(kind)
                report = host.probe(root, run=run, system='Linux', machine='aarch64', filesystem=root)
                self.assertTrue(report['supported'], report['errors']); self.assertEqual(report['osStorage']['location'], location)

    def test_schema_probe_reads_wal_without_migration(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            db = sqlite3.connect(root / 'traineros.sqlite3')
            try:
                db.execute('PRAGMA journal_mode=WAL'); db.execute('PRAGMA user_version=17'); db.commit()
                self.assertEqual(host.schemas(root), {'sqlite': 17, 'firstRun': 0})
            finally: db.close()

    def test_composefs_uses_exact_sysroot_mount_not_game_or_home_storage(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            for name in ('usr/libexec/armada/device-env', 'usr/libexec/armada/session-control', 'usr/bin/gamescope'):
                path = root / name; path.parent.mkdir(parents=True, exist_ok=True); path.touch(); path.chmod(0o755)
            calls = []
            def run(args):
                calls.append(args)
                if args == ['findmnt', '--json', '--target', '/usr', '--output', 'SOURCE,FSTYPE']:
                    return json.dumps({'filesystems': [{'source': 'composefs', 'fstype': 'overlay'}]})
                if args == ['findmnt', '--json', '--mountpoint', '/sysroot', '--output', 'SOURCE,FSTYPE']:
                    return json.dumps({'filesystems': [{'source': '/dev/sda26[/root]', 'fstype': 'btrfs'}]})
                self.assertEqual(args, ['lsblk', '--json', '--inverse', '--paths', '--output', 'PATH,TYPE,RM', '/dev/sda26'])
                return json.dumps({'blockdevices': [{'path': '/dev/sda26', 'type': 'part', 'children': [{'path': '/dev/sda', 'type': 'disk', 'rm': False}]}]})
            report = host.probe(root / 'external-games', run=run, system='Linux', machine='aarch64', filesystem=root)
            self.assertTrue(report['supported'], report['errors'])
            self.assertEqual(report['osStorage']['disk'], '/dev/sda')
            self.assertEqual(report['osStorage']['source'], '/dev/sda26')
            self.assertEqual(report['osStorage']['location'], 'internal')
            self.assertEqual(len(calls), 3)

    def test_composefs_refuses_missing_or_non_block_sysroot_without_guessing(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            for name in ('usr/libexec/armada/device-env', 'usr/libexec/armada/session-control', 'usr/bin/gamescope'):
                path = root / name; path.parent.mkdir(parents=True, exist_ok=True); path.touch(); path.chmod(0o755)
            for reply in ({'filesystems': []}, {'filesystems': [{'source': 'tmpfs', 'fstype': 'tmpfs'}]}):
                calls = []
                def run(args):
                    calls.append(args)
                    self.assertEqual(args[0], 'findmnt')
                    return json.dumps({'filesystems': [{'source': 'composefs', 'fstype': 'overlay'}]} if '/usr' in args else reply)
                report = host.probe(root, run=run, system='Linux', machine='aarch64', filesystem=root)
                self.assertFalse(report['supported']); self.assertEqual(report['osStorage'], {})
                self.assertEqual(len(calls), 2)

    def test_session_journal_handles_interrupted_upgrade_and_preserves_drift(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp); journal = root / 'ledger.json'; name = '/etc/sddm.conf.d/90-traineros.conf'
            owned = ownership.Ownership(journal, 'fixture', root)
            target = owned.target(name); target.parent.mkdir(parents=True)
            owned.preparing(name, b'first'); target.write_bytes(b'first')
            owned.preparing(name, b'second')  # interrupted before replace
            ownership.Ownership(journal, 'fixture', root).check(name)
            target.write_bytes(b'second'); owned.check(name)
            target.write_bytes(b'user change')
            with self.assertRaisesRegex(ValueError, 'changed'): owned.uninstall()
            self.assertEqual(target.read_bytes(), b'user change')
            target.write_bytes(b'second'); owned.uninstall(); self.assertFalse(target.exists())
            with self.assertRaises(ValueError): owned.preparing('/etc/passwd', b'bad')


if __name__ == '__main__': unittest.main()
