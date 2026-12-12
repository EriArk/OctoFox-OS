"""Regression coverage for local settings; run against disposable XDG directories."""

import json
import os
import subprocess
from pathlib import Path
import sys
import tempfile
import unittest
from unittest.mock import patch

sys.path.insert(
    0, str(Path(__file__).resolve().parents[1] / "packaging" / "integrations")
)
import desktop_system as desktop
import sway_workspace as workspace


class DesktopPolicyTests(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.root = Path(tmp.name)
        env = patch.dict(os.environ, XDG_CONFIG_HOME=tmp.name, XDG_CACHE_HOME=tmp.name)
        env.start()
        self.addCleanup(env.stop)

    @unittest.skipUnless(sys.platform.startswith("linux"), "Wayland session")
    def test_session_header_theme_respects_desktop_and_accessibility_overrides(self):
        session = Path(__file__).resolve().parents[1] / "packaging/desktop/session"
        for tool in (
            "sway",
            "swaymsg",
            "swayidle",
            "swaylock",
            "dbus-update-activation-environment",
            "gsettings",
        ):
            path = self.root / tool
            body = (
                'echo "${GTK_THEME:-native}"' if tool == "sway" else 'echo "$CONTRAST"'
            )
            path.write_text("#!/bin/sh\n" + body + "\n")
            path.chmod(0o700)
        for extra, expected in [
            ({}, "OctoFox"),
            ({"OCTOFOX_NATIVE_STYLE": "1"}, "native"),
            ({"GTK_THEME": "Adwaita:dark"}, "Adwaita:dark"),
            ({"CONTRAST": "true"}, "native"),
        ]:
            env = {
                "PATH": f"{self.root}:/usr/bin:/bin",
                "HOME": str(self.root),
                "DBUS_SESSION_BUS_ADDRESS": "test",
                **extra,
            }
            result = subprocess.check_output(["sh", str(session)], env=env, text=True)
            self.assertEqual(result.strip(), expected)
        self.assertFalse(list(self.root.rglob("gtk.css")))

    def test_explicit_cache_confirmation_and_changed_cache(self):
        folder = self.root / "thumbnails" / "normal"
        folder.mkdir(parents=True)
        thumb = folder / ("a" * 32 + ".png")
        thumb.write_bytes(b"preview")
        photo = self.root / "photo.png"
        photo.write_bytes(b"original")
        (folder / ("c" * 32 + ".png")).symlink_to(photo)
        (folder / "original.png").write_bytes(b"other")
        state = desktop.scan_cache()
        self.assertEqual((state["count"], state["size"]), (1, 7))
        thumb.write_bytes(b"new preview")
        with self.assertRaises(ValueError):
            desktop.scan_cache(state["token"])
        desktop.scan_cache(desktop.scan_cache()["token"])
        self.assertFalse(thumb.exists())
        self.assertEqual(photo.read_bytes(), b"original")
        self.assertTrue((folder / "original.png").exists())

    def test_policy_preserves_independent_settings(self):
        desktop.set_policy("lock", "0")
        desktop.set_policy("blank", "30")
        desktop.set_policy("automount", "true")
        self.assertEqual(
            desktop.policy(), dict(lock=0, blank=30, automount=True, lid="system")
        )
        with self.assertRaises(ValueError):
            desktop.set_policy("lock", "true")
        desktop.policy_path().write_text('{"lid":"unknown","lock":30}')
        self.assertEqual(desktop.policy()["lid"], "system")
        self.assertEqual(desktop.policy()["lock"], 30)

    def test_proxy_validation_and_readback(self):
        try:
            from gi.repository import Gio
        except ImportError:
            self.skipTest("Requires PyGObject")
        with patch.dict(os.environ, GSETTINGS_BACKEND="memory"):
            # Use a private backend even if Gio cached the process backend earlier.
            backend = Gio.memory_settings_backend_new()
            settings = Gio.Settings.new_with_backend("org.gnome.system.proxy", backend)
            with patch.object(desktop, "proxy_settings", return_value=settings):
                value = dict(
                    mode="manual",
                    http="localhost",
                    httpPort=8080,
                    https="",
                    httpsPort=0,
                )
                desktop.proxy_apply(Gio, json.dumps(value))
                self.assertEqual(desktop.proxy_read(Gio)["httpPort"], 8080)
                with self.assertRaises(ValueError):
                    desktop.proxy_apply(Gio, json.dumps(dict(value, httpPort=65536)))
                with self.assertRaises(ValueError):
                    desktop.proxy_apply(
                        Gio, json.dumps(dict(mode="auto", url="file:///tmp/private"))
                    )
                self.assertEqual(settings.get_string("mode"), "manual")
                desktop.proxy_apply(Gio, '{"mode":"none"}')
                self.assertEqual(settings.get_string("mode"), "none")

    def test_shortcut_rejects_sway_commands(self):
        self.assertEqual(workspace.shortcut_key("Shift+Mod4+Home"), "Mod4+Shift+Home")
        self.assertEqual(
            workspace.shortcut_key("Control+bracketleft"), "Control+bracketleft"
        )
        for value in ("Mod4+a;exec", "Mod4+nosuchkey", "Shift+e", "Mod4+Mod4+d"):
            with self.assertRaises(ValueError):
                workspace.shortcut_key(value)


if __name__ == "__main__":
    unittest.main()
