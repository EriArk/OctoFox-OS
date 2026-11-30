"""Validate desktop IPC and settings against isolated fakes, without touching a user's session."""

import os
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import Mock, patch

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "packaging/integrations"))
import desktop_devices as devices
import linux_settings
import sway_workspace as workspace


class DesktopSettingsTests(unittest.TestCase):
    def test_display_preview_persists_only_confirmed_keys(self):
        monitor = dict(name="DP-1", scale=2, x=-1920, y=0)
        guard = Mock()
        guard.poll.return_value = None
        guard.returncode = 0
        with (
            tempfile.TemporaryDirectory() as folder,
            patch.dict(os.environ, XDG_CONFIG_HOME=folder),
            patch.object(devices, "monitors", return_value=[monitor]),
            patch.object(devices, "run") as run,
            patch.object(subprocess, "Popen", return_value=guard),
        ):
            preview = devices.DisplayPreview()
            with self.assertRaises(ValueError):
                preview.apply("DP-1", {"scale": 80})
            run.assert_not_called()
            preview.apply("DP-1", {"scale": 1.5, "position": [0, -360]})
            self.assertFalse(list(Path(folder).rglob("*.conf")))
            preview.finish(True)
            self.assertEqual(
                {p.read_text().strip() for p in Path(folder).rglob("*.conf")},
                {'output "DP-1" scale 1.5', 'output "DP-1" pos 0 -360'},
            )

    def test_watchdog_restores_on_owner_eof(self):
        with tempfile.TemporaryDirectory() as folder:
            probe = Path(folder) / "swaymsg"
            log = Path(folder) / "calls"
            probe.write_text(
                '#!/bin/sh\necho "$*" >> "$TEST_CALLS"\necho \'[{"success":true}]\'\n'
            )
            probe.chmod(0o700)
            env = dict(
                os.environ,
                PATH=folder + os.pathsep + os.environ["PATH"],
                TEST_CALLS=str(log),
            )
            rollback = 'output "DP-1" scale 2'
            result = subprocess.run(
                [sys.executable, devices.__file__, "--revert", rollback],
                input=b"",
                env=env,
                timeout=3,
            )
            self.assertNotEqual(result.returncode, 0)
            self.assertIn(rollback, log.read_text())

    def test_mixer_rejects_stale_targets_and_out_of_range_volume(self):
        with (
            patch.object(
                linux_settings,
                "volume_rows",
                return_value=[{"id": "1", "device": "speakers"}],
            ),
            patch.object(linux_settings, "call") as call,
        ):
            for target, level in [("sink/4", "10"), ("sink/1", "400")]:
                with self.assertRaises(ValueError):
                    linux_settings.apply("sound-devices", "volume", target, level, None)
            call.assert_not_called()
            linux_settings.apply("sound-devices", "default", "sink/1", "", None)
            call.assert_called_once_with("pactl", "set-default-sink", "speakers")

    def test_workspace_names_are_literal(self):
        for invalid in ["a; exit", "$apps", 'name"', "one\ntwo"]:
            with self.assertRaises(ValueError):
                workspace.quoted(invalid)
        self.assertEqual(workspace.quoted("3:Студия"), '"3:Студия"')

    def test_mode_with_unknown_refresh(self):
        self.assertEqual(
            devices.mode_name(dict(width=1920, height=1080, refresh=0)), "1920x1080"
        )


if __name__ == "__main__":
    unittest.main()
