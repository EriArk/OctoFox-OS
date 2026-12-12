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
    def test_fit_is_per_display_and_reversible(self):
        monitor = dict(name="DP-1", scale=1, height=720)
        self.assertEqual(devices.fit_scale(monitor), 0.875)
        self.assertEqual(devices.fit_scale(dict(monitor, height=768)), 0.9375)
        with self.assertRaises(ValueError):
            devices.fit_scale(dict(monitor, height=540))
        guard = Mock()
        guard.poll.return_value = None
        with (
            patch.object(devices, "monitors", return_value=[monitor]),
            patch.object(devices, "run") as run,
            patch.object(subprocess, "Popen", return_value=guard) as launch,
            patch.object(devices, "persist_command") as persist,
        ):
            preview = devices.DisplayPreview()
            preview.apply("DP-1", {"fit": True})
            run.assert_called_once_with('output "DP-1" scale 0.875')
            self.assertIn('output "DP-1" scale 1.0', launch.call_args.args[0])
            preview.finish(False)
            persist.assert_not_called()

    def test_single_focus_and_restore_are_atomic(self):
        wm = self.desktop_windows()
        del wm.request
        wm.single = True
        wm.all = Mock(
            return_value={2: dict(app_id="editor", marks=["_octofox_tile_2"])}
        )
        with patch.object(workspace, "run") as run:
            wm.request(2, "focus")
            run.assert_called_once_with(
                "[con_id=2] focus, mark --add _octofox_single_2, fullscreen enable"
            )
            wm.request(2, "scratchpad show")
            run.assert_called_with(
                "[con_id=2] scratchpad show, floating disable, unmark _octofox_tile_2, focus, mark --add _octofox_single_2, fullscreen enable"
            )

    def test_profile_overrides_without_rewriting_desktop_preferences(self):
        for desktop in ("overlay", "workspace"):
            wm = self.desktop_windows()
            wm.mode = desktop
            wm.preferences = {"mode": desktop, "rules": {"editor": "tile"}}
            windows = {
                1: dict(app_id="editor", focused=True, type="con"),
                2: dict(app_id="video", fullscreen_mode=1),
                3: dict(
                    app_id="dialog",
                    focused=True,
                    window_properties={"transient_for": 1},
                ),
                4: dict(app_id="hidden", focused=True),
            }
            wm.locations[4] = ("__i3_scratch", "")
            wm.all = Mock(return_value=windows)
            wm.perform("profile", value="handheld")
            wm.arrange_new_windows(windows)
            wm.request.assert_called_once_with(
                1, "mark --add _octofox_single_1, fullscreen enable"
            )
            windows[1].update(fullscreen_mode=1, marks=["_octofox_single_1"])
            wm.perform("profile", value="tv")
            wm.perform(
                "mode", value="overlay" if desktop == "workspace" else "workspace"
            )
            wm.arrange_new_windows(windows)
            self.assertEqual(wm.request.call_count, 1)
            wm.perform("profile", value="desktop")
            wm.arrange_single(windows)
            wm.request.assert_called_with(
                1, "fullscreen disable, unmark _octofox_single_1"
            )
            self.assertEqual(wm.request.call_count, 2)
            self.assertEqual(wm.mode, desktop)
            wm.save.assert_not_called()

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

    def test_hdr_vrr_require_support_and_actual_readback(self):
        monitor = dict(name="HDMI-A-1", hdr=False, vrr=False)
        guard = Mock()
        guard.poll.return_value = None
        with (
            patch.object(devices, "monitors") as outputs,
            patch.object(devices, "run") as run,
            patch.object(subprocess, "Popen", return_value=guard),
        ):
            preview = devices.DisplayPreview()
            outputs.return_value = [dict(monitor, hdr=None)]
            with self.assertRaises(ValueError):
                preview.apply(monitor["name"], {"hdr": True})
            run.assert_not_called()
            outputs.return_value = [monitor]
            with self.assertRaisesRegex(ValueError, "renderer"):
                preview.apply(monitor["name"], {"hdr": True})
            guard.communicate.assert_called_with(b"revert\n", timeout=6)
            outputs.side_effect = [[monitor], [dict(monitor, vrr=True)]]
            preview.apply(monitor["name"], {"vrr": True})
            run.assert_called_with('output "HDMI-A-1" adaptive_sync on')
            preview.finish(False)

    def test_accounts_validate_target_authorization_and_readback(self):
        from gi.repository import Gio, GLib

        account = dict(
            id="/org/freedesktop/Accounts/User1001",
            name="Guest",
            login="guest",
            locked=False,
            automatic=False,
        )
        with (
            patch.object(
                linux_settings, "linux_users", return_value=[account]
            ) as users,
            patch.object(linux_settings, "account_call") as call,
        ):
            change = lambda target, value: linux_settings.apply(
                "linux-users", "automatic", target, value, Gio
            )
            with self.assertRaisesRegex(ValueError, "available"):
                change("/unrelated", "1")
            users.return_value = [account, dict(account, id="second", automatic=True)]
            with self.assertRaisesRegex(ValueError, "other account"):
                change(account["id"], "1")
            call.assert_not_called()
            users.return_value = [account]
            call.side_effect = GLib.Error("Permission denied")
            with self.assertRaises(GLib.Error):
                change(account["id"], "1")
            call.side_effect = None
            with self.assertRaisesRegex(ValueError, "confirm"):
                change(account["id"], "1")
            users.side_effect = [[account], [dict(account, automatic=True)]]
            change(account["id"], "1")
            self.assertTrue(call.call_args.kwargs["interactive"])
            self.assertEqual(call.call_args.args[3], "SetAutomaticLogin")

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

    def desktop_windows(self):
        wm = workspace.SwayWorkspace.__new__(workspace.SwayWorkspace)
        wm.preferences = {}
        wm.mode = "workspace"
        wm.hidden = {}
        wm.known_windows = set()
        wm.overlay_rects = {}
        wm.awaiting_area = {}
        wm.pending_layout = set()
        wm.outputs = ["DP-2"]
        area = {"x": -1576, "y": 86, "width": 1552, "height": 759}
        wm.rooms = {workspace.DEFAULT: {"rect": area}}
        wm.locations = {i: (workspace.DEFAULT, "DP-2") for i in range(1, 10)}
        wm.save = Mock()
        wm.request = Mock()
        return wm

    def test_free_layout_batch_returns_only_owned_windows_to_tiles(self):
        wm = self.desktop_windows()
        windows = {
            1: {"type": "con", "app_id": "editor"},
            2: {"type": "con", "app_id": "viewer"},
            3: {"type": "floating_con", "app_id": "manual"},
        }
        wm.all = Mock(return_value=windows)
        with patch.object(workspace, "run") as run:
            wm.arrange_new_windows(windows)
            run.assert_not_called()
            wm.change_mode("overlay")
            run.assert_called_once()
            command = run.call_args.args[0]
            self.assertIn("[con_id=1] floating enable", command)
            self.assertIn("[con_id=2] floating enable", command)
            self.assertNotIn("con_id=3", command)
            windows[1].update(
                type="floating_con",
                marks=["_octofox_overlay_1"],
                rect={"x": -1111, "y": 171, "width": 605, "height": 475},
            )
            del windows[2]
            wm.change_mode("workspace")
            run.assert_called_with(
                "[con_id=1] floating disable, unmark _octofox_overlay_1"
            )
            windows[1].update(type="con", marks=[])
            wm.change_mode("overlay")
            command = run.call_args.args[0]
            self.assertIn("width 605 px height 475 px", command)
            self.assertIn("position -1111 px 171 px", command)
            self.assertEqual(run.call_count, 3)
            wm.arrange_new_windows(windows)
            self.assertEqual(run.call_count, 3)

    def test_overlay_defers_fullscreen_and_scratchpad_and_respects_rules(self):
        wm = self.desktop_windows()
        wm.mode = "overlay"
        wm.preferences = {"rules": {"editor": "tile"}}
        wm.locations[6] = ("__i3_scratch", "__i3")
        windows = {
            1: {"type": "con", "app_id": "editor"},
            2: {"type": "con", "app_id": "xdg-desktop-portal-gtk"},
            3: {"type": "con", "window_properties": {"transient_for": 1}},
            4: {"type": "con", "app_id": "game", "fullscreen_mode": 1},
            5: {"type": "con", "app_id": workspace.SHELL_APP},
            6: {"type": "floating_con", "app_id": "viewer"},
            7: {
                "type": "con",
                "app_id": "music",
                "marks": ["_octofox_zoom_tile_1_1_600_500"],
            },
        }
        with patch.object(workspace, "run") as run:
            wm.arrange_new_windows(windows)
            wm.request.assert_called_once_with(1, "floating disable")
            run.assert_not_called()
            self.assertEqual(wm.pending_layout, {4, 6, 7})
            wm.locations[6] = (workspace.DEFAULT, "DP-2")
            windows[6]["type"] = "con"
            windows[4]["fullscreen_mode"] = 0
            del windows[7]
            wm.arrange_new_windows(windows)
            self.assertFalse(wm.pending_layout)
            self.assertEqual(run.call_args.args[0].count("floating enable"), 2)

    def test_overlay_position_restored_once_after_toolbar_releases_space(self):
        wm = self.desktop_windows()
        wm.overlay_rects[1] = {
            "x": 50,
            "y": 20,
            "width": 600,
            "height": 400,
            "area_size": (1552, 759),
        }
        area = wm.rooms[workspace.DEFAULT]["rect"]
        area.update(y=136, height=709)
        wm.overlay_command(1, workspace.DEFAULT, 0, {})
        view = {
            "type": "floating_con",
            "visible": True,
            "rect": {"x": -1444, "y": 170, "width": 600, "height": 400},
        }
        wm.fit_windows({1: view})
        wm.request.assert_not_called()
        area.update(y=86, height=759)
        wm.fit_windows({1: view})
        self.assertIn("position -1526 px 106 px", wm.request.call_args.args[1])
        wm.fit_windows({1: view})
        wm.request.assert_called_once()

    def test_late_tiled_size_only_corrected_at_first_overlay_snapshot(self):
        wm = self.desktop_windows()
        wm.overlay_command(2, workspace.DEFAULT, 1, {"width": 700, "height": 520})
        window = {
            "type": "floating_con",
            "visible": True,
            "rect": {"x": -1572, "y": 90, "width": 1548, "height": 755},
        }
        wm.fit_windows({2: window})
        self.assertIn("width 700 px height 520 px", wm.request.call_args.args[1])
        window["rect"].update(x=-1300, width=830)
        wm.fit_windows({2: window})
        wm.request.assert_called_once()

    def test_native_title_bar_only_for_auto_floated_server_decorations(self):
        wm = self.desktop_windows()
        rect = {"x": -1400, "y": 125, "width": 700, "height": 520}
        for border, marks, fullscreen in [
            ("csd", ["_octofox_overlay_1"], False),
            ("none", ["_octofox_overlay_1"], False),
            ("pixel", [], False),
            ("pixel", ["_octofox_overlay_1"], True),
            ("normal", ["_octofox_overlay_1"], False),
            ("pixel", ["_octofox_overlay_1"], False),
        ]:
            view = {
                "type": "floating_con",
                "visible": True,
                "border": border,
                "shell": "xdg_shell",
                "marks": marks,
                "fullscreen_mode": fullscreen,
                "rect": rect,
            }
            wm.request.assert_not_called()
            wm.fit_windows({1: view})
        wm.request.assert_not_called()
        wm.fit_windows({1: {**view, "border": "csd"}})
        self.assertFalse(wm.border_probes)
        wm.request.assert_not_called()
        wm.fit_windows({1: view})
        with patch.object(
            workspace.time, "monotonic", return_value=wm.border_probes[1] + 1
        ):
            wm.fit_windows({1: view})
        wm.request.assert_called_once_with(1, "border normal 2")
        view.update(border="normal")
        wm.mode = "overlay"
        wm.all = Mock(return_value={1: view})
        with patch.object(workspace, "run") as run:
            wm.change_mode("workspace")
            run.assert_called_once_with(
                "[con_id=1] border pixel 2, floating disable, unmark _octofox_overlay_1"
            )

    def test_overlay_mode_save_failure_does_not_move_windows(self):
        wm = self.desktop_windows()
        wm.save.side_effect = OSError("read only")
        with self.assertRaises(OSError):
            wm.change_mode("overlay")
        self.assertEqual(wm.mode, "workspace")
        wm.request.assert_not_called()

    def test_workspace_layer_focus_and_nested_splits(self):
        # No client has keyboard focus while the shell's overlay is up.
        tile = {"id": 6, "app_id": "editor", "type": "con"}
        pair = {
            "id": 7,
            "layout": "splitv",
            "focus": [9, 8],
            "nodes": [
                {"id": 8, "window": 401, "type": "con"},
                {"id": 9, "app_id": "notes", "type": "con"},
            ],
        }
        room = {
            "name": "2:Apps",
            "id": 5,
            "type": "workspace",
            "layout": "splith",
            "nodes": [tile, pair],
            "focus": [7, 6],
        }
        tree = {
            "nodes": [
                {
                    "name": "DP-1",
                    "id": 3,
                    "current_workspace": "2:Apps",
                    "nodes": [room],
                }
            ],
            "focus": [3],
        }
        wm = workspace.SwayWorkspace.__new__(workspace.SwayWorkspace)
        wm.snapshot = None
        wm.events = Mock()
        wm.names = {"10:Ten", "3:Notes"}
        wm.mode, wm.preferences, wm.hidden = "workspace", {}, {}
        with (
            patch.object(workspace.select, "select", return_value=([], [], [])),
            patch.object(workspace, "ipc", return_value=tree),
        ):
            state = wm.state()
        self.assertEqual(state["rooms"], ["2:Apps", "3:Notes", "10:Ten"])
        self.assertEqual(state["activeRoom"], "2:Apps")
        self.assertEqual(state["roomOutputs"], {"2:Apps": "DP-1"})
        self.assertEqual([w["id"] for w in state["windows"] if w["lastFocused"]], ["9"])
        self.assertEqual(
            [w["split"] for w in state["windows"]],
            ["horizontal", "vertical", "vertical"],
        )

    def test_workspace_swaps_and_monitor_targets(self):
        wm = workspace.SwayWorkspace.__new__(workspace.SwayWorkspace)
        wm.snapshot = {i: {"type": "con"} for i in range(1, 6)}
        wm.snapshot[4]["type"] = "floating_con"
        wm.snapshot[5]["fullscreen_mode"] = 1
        wm.locations = {
            i: ("3:Test" if i == 3 else "2:Apps", "DP-1") for i in wm.snapshot
        }
        wm.all = Mock(return_value=wm.snapshot)
        wm.request, wm.show_room = Mock(), Mock()
        wm.outputs, wm.room_outputs = ["DP-1", "DP-2"], {"2:Apps": "DP-1"}
        for other in ("1", "3", "4", "5", "6", "2; exit"):
            with self.assertRaises(ValueError):
                wm.perform("swap", "1", other)
        wm.request.assert_not_called()
        wm.perform("swap", "1", "2")
        wm.request.assert_called_once_with(1, "swap container with con_id 2")
        with patch.object(workspace, "run") as run:
            for name, out in [("1:Home", "DP-2"), ("2:Apps", "gone")]:
                with self.assertRaises(ValueError):
                    wm.perform("room-output", name, out)
            run.assert_not_called()
            wm.show_room.assert_not_called()
            wm.perform("room-output", "2:Apps", "DP-2")
            run.assert_called_once_with('move workspace to output "DP-2"')

    def test_floating_respects_chassis_and_scaled_output_origins(self):
        area = {"x": -1576, "y": 136, "width": 1552, "height": 709}
        normal = {"x": -1200, "y": 155, "width": 390, "height": 500}
        self.assertEqual(workspace.fit_floating(normal, area), "")
        self.assertEqual(
            workspace.fit_floating(dict(normal, x=-111, y=-99), area),
            "move absolute position -414 px 136 px",
        )
        match = "resize set width 1552 px height 709 px, move absolute position -1576 px 136 px"
        self.assertEqual(workspace.fit_floating(normal, area, True), match)
        self.assertEqual(
            workspace.fit_floating(dict(normal, width=1800, height=1100), area), match
        )
        self.assertEqual(workspace.fit_floating(area, area, True), "")

    def test_restore_tiling_without_converting_floating_clients(self):
        wm = workspace.SwayWorkspace.__new__(workspace.SwayWorkspace)
        view = {"type": "con"}
        wm.all = Mock(return_value={12: view})
        with patch.object(workspace, "run") as run:
            wm.request(12, "move scratchpad")
            run.assert_called_with(
                "[con_id=12] mark --add _octofox_tile_12, move scratchpad"
            )
            view.update(type="floating_con", marks=["_octofox_tile_12"])
            wm.request(12, "scratchpad show")
            run.assert_called_with(
                "[con_id=12] scratchpad show, floating disable, unmark _octofox_tile_12, focus"
            )
            view.update(marks=[])
            wm.request(12, "scratchpad show")
            run.assert_called_with("[con_id=12] scratchpad show")

    def test_oversized_client_falls_back_to_tile_without_reparenting_dialogs(self):
        wm = workspace.SwayWorkspace.__new__(workspace.SwayWorkspace)
        wm.mode = "workspace"
        area = {"x": 24, "y": 136, "width": 1232, "height": 529}
        wm.rooms = {"2:Apps": {"rect": area}}
        wm.locations = {5: ("2:Apps", "DP-1")}
        wm.request = Mock()
        view = {
            "type": "floating_con",
            "visible": True,
            "rect": area,
            "geometry": {"width": 360, "height": 616},
        }
        wm.fit_windows({5: view})
        wm.request.assert_called_once_with(5, "floating disable")
        wm.fit_windows({5: view})
        wm.request.assert_called_once()
        wm.fit_windows({})
        wm.request.reset_mock()
        wm.mode = "overlay"
        wm.fit_windows({5: view})
        wm.request.assert_not_called()
        wm.fit_windows({})
        wm.mode = "workspace"
        view["window_properties"] = {"transient_for": 6}
        wm.fit_windows({5: view})
        wm.request.assert_not_called()

    def test_workspace_names_are_literal(self):
        for invalid in ["a; exit", "$apps", 'name"', "one\ntwo"]:
            with self.assertRaises(ValueError):
                workspace.quoted(invalid)
        self.assertEqual(workspace.quoted("3:Студия"), '"3:Студия"')

    def test_mode_with_unknown_refresh(self):
        self.assertEqual(
            devices.mode_name({"width": 1920, "height": 1080, "refresh": 0}),
            "1920x1080",
        )


if __name__ == "__main__":
    unittest.main()
