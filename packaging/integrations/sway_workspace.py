"""Desktop layout and window identity from the active Sway instance."""

import hashlib
import json
import os
import re
import select
import subprocess
import tempfile
import time
from pathlib import Path

SHELL_APP = "org.traineros.TrainerOS"
HOME = "1:Home"
DEFAULT = "2:Apps"


SYSTEM_DIALOGS = {
    "xdg-desktop-portal-gtk",
    "xdg-desktop-portal-gnome",
    "xdg-desktop-portal-kde",
    "polkit-gnome-authentication-agent-1",
    "lxqt-policykit-agent",
    "polkit-kde-authentication-agent-1",
    "mate-polkit",
}


def visible_system_dialog(view):
    if not view.get("visible") or not view.get("pid"):
        return False
    try:
        executable = Path("/proc") / str(int(view["pid"])) / "exe"
        installed = executable.resolve(strict=True)
        # In a nested user namespace distribution files can have the overflow
        # UID. Compare the running image with the actual installed executable.
        return (
            installed.name in SYSTEM_DIALOGS
            and any(
                installed.is_relative_to(root)
                for root in ("/usr/libexec", "/usr/lib", "/usr/bin")
            )
            and executable.samefile(installed)
        )
    except (OSError, ValueError):
        return False


def views(node):
    if node.get("app_id") or node.get("window"):
        yield node
    for child in node.get("nodes", []) + node.get("floating_nodes", []):
        yield from views(child)


def layout_info(node, split="", active=True):
    # A layer-shell surface can take keyboard focus. The compositor still
    # records the last focused child at each level of the container tree.
    if node.get("app_id") or node.get("window"):
        yield node["id"], (split, active)
    order = node.get("focus") or []
    for child in node.get("nodes", []) + node.get("floating_nodes", []):
        direction = {"splith": "horizontal", "splitv": "vertical"}.get(
            node.get("layout"), ""
        )
        yield from layout_info(
            child, direction, active and bool(order) and order[0] == child["id"]
        )


def fit_floating(rect, area, maximized=False):
    """Constrain to Sway's usable rectangle, including nonzero output origins."""
    if not all(box.get("width") and box.get("height") for box in (rect, area)):
        return ""
    commands = []
    width = area["width"] if maximized else min(rect["width"], area["width"])
    height = area["height"] if maximized else min(rect["height"], area["height"])
    x = max(area["x"], min(rect["x"], area["x"] + area["width"] - width))
    y = max(area["y"], min(rect["y"], area["y"] + area["height"] - height))
    if (width, height) != (rect["width"], rect["height"]):
        commands.append(f"resize set width {width} px height {height} px")
    if commands or (x, y) != (rect["x"], rect["y"]):
        commands.append(f"move absolute position {x} px {y} px")
    return ", ".join(commands)


def ipc(*args):
    data = subprocess.check_output(["swaymsg", "-r", *args], timeout=4)
    return json.loads(data)


def run(command):
    result = ipc("--", command)
    if not result or not all(row.get("success") for row in result):
        raise ValueError("The compositor could not apply this change.")


def quoted(name):
    # Sway command strings interpret separators and substitutions even inside
    # some quoted arguments. Only accept plain names for window-management IPC.
    if not isinstance(name, str) or not re.fullmatch(r"[\w .:+-]{1,72}", name):
        raise ValueError("Use letters, numbers, spaces or a dash in the name.")
    return '"' + name + '"'


def load_file(path):
    try:
        value = json.loads(path.read_text())
        return value if isinstance(value, dict) else {}
    except (FileNotFoundError, ValueError):
        return {}


def save_file(path, data):
    path.parent.mkdir(mode=0o700, parents=True, exist_ok=True)
    with tempfile.NamedTemporaryFile(mode="w", dir=path.parent, delete=False) as stream:
        try:
            json.dump(data, stream)
            stream.flush()
            os.replace(stream.name, path)
        finally:
            Path(stream.name).unlink(missing_ok=True)


def persist_command(key, command):
    """Only pass commands assembled from validated compositor values."""
    directory = (
        Path(os.environ.get("XDG_CONFIG_HOME") or Path.home() / ".config")
        / "octofox/sway.d"
    )
    directory.mkdir(mode=0o700, parents=True, exist_ok=True)
    filename = hashlib.sha256(key.encode()).hexdigest() + ".conf"
    with tempfile.NamedTemporaryFile(mode="w", dir=directory, delete=False) as stream:
        try:
            stream.write(command + "\n")
            stream.flush()
            os.replace(stream.name, directory / filename)
        finally:
            Path(stream.name).unlink(missing_ok=True)


# Presets never overlap compositor lock, session exit, text or game shortcuts.
BINDINGS = {
    "showDesktop": ("nop octofox-toggle-windows", ("Mod4+d", "Mod4+F1", "Mod4+F2")),
    "switchRoom": ("workspace back_and_forth", ("Mod4+Tab", "Mod4+F3", "Mod4+F4")),
    "fullscreen": ("fullscreen toggle", ("Mod4+f", "Mod4+F5", "Mod4+F6")),
    "nextWindow": ("nop octofox-next-window", ("Mod1+Tab",)),
    "maximize": ("nop octofox-maximize", ("Mod4+m",)),
    "splitHorizontal": ("split h", ("Mod4+h",)),
    "splitVertical": ("split v", ("Mod4+v",)),
    "float": ("floating toggle", ("Mod4+Shift+space", "Mod4+F7", "Mod4+F8")),
    "close": ("kill", ("Mod1+F4", "Mod4+F9", "Mod4+F10")),
}


RESERVED = {
    "Mod4+l",
    "Mod4+Home",
    "Mod4+Shift+e",
    "Mod4+Left",
    "Mod4+Right",
    "Mod4+Up",
    "Mod4+Down",
    "Mod4+1",
    "Mod4+2",
    "Mod4+3",
    "Mod4+Shift+2",
    "Mod4+Shift+3",
}


def shortcut_key(value):
    parts = value.split("+")
    modifiers, key = parts[:-1], parts[-1]
    order = ("Mod4", "Control", "Mod1", "Shift")
    if (
        not modifiers
        or len(set(modifiers)) != len(modifiers)
        or set(modifiers) - set(order)
    ):
        raise ValueError("Use Super, Ctrl or Alt together with a key.")
    if not set(modifiers).intersection(order[:3]) or not re.fullmatch(
        r"[A-Za-z0-9_]{1,64}", key
    ):
        raise ValueError("Unsupported global shortcut.")
    import ctypes

    xkb = ctypes.CDLL("libxkbcommon.so.0")
    symbol = xkb.xkb_keysym_from_name(key.encode(), 0)
    name = ctypes.create_string_buffer(80)
    if not symbol or xkb.xkb_keysym_get_name(symbol, name, len(name)) <= 0:
        raise ValueError("Unsupported global shortcut.")
    key = name.value.decode("ascii")
    key = {"Prior": "Page_Up", "Next": "Page_Down", "ISO_Left_Tab": "Tab"}.get(key, key)
    if not re.fullmatch(r"[A-Za-z0-9_]+", key):
        raise ValueError("Unsupported global shortcut.")
    return "+".join([m for m in order if m in modifiers] + [key])


class SwayWorkspace:
    # The shell owns the display profile. Never save it over a desktop layout.
    single = False

    def set_profile(self, profile):
        single = profile in ("handheld", "tv")
        if single == self.single:
            return
        self.single = single
        self.snapshot = None
        if not single:
            self.pending_layout.update(self.all())

    @staticmethod
    def single_command(wid):
        return f"mark --add _octofox_single_{int(wid)}, fullscreen enable"

    def arrange_single(self, windows):
        restored = False
        # A compositor mark survives apps-service reconnects. Leave fullscreen
        # requested by the app itself untouched when returning to Desktop.
        for wid, view in windows.items():
            mark = f"_octofox_single_{int(wid)}"
            marked = mark in view.get("marks", [])
            full = bool(view.get("fullscreen_mode"))
            if not self.single:
                if marked:
                    restored = True
                    restore = "fullscreen disable, " if full else ""
                    self.request(wid, f"{restore}unmark {mark}")
                continue
            if full or not view.get("focused") or not self.ordinary(view):
                continue
            if self.is_room(self.locations[wid][0]):
                self.request(wid, self.single_command(wid))
        return restored

    def __init__(self):
        self.hotkeys = []
        self.event_buffer = b""
        self.events = subprocess.Popen(
            [
                "swaymsg",
                "-m",
                "-r",
                "-t",
                "subscribe",
                '["window","workspace","output","input","binding"]',
            ],
            stdout=subprocess.PIPE,
        )
        self.snapshot = None
        self.outputs = []
        self.locations = {}
        self.rooms = {}
        self.config = (
            Path(os.environ.get("XDG_CONFIG_HOME") or Path.home() / ".config")
            / "octofox/desktop.json"
        )
        self.session = Path(os.environ["XDG_RUNTIME_DIR"]) / (
            "octofox-" + Path(os.environ["SWAYSOCK"]).name + ".json"
        )
        self.preferences = load_file(self.config)
        self.hidden = load_file(self.session)
        self.names = set(self.preferences.get("workspaces", [])) | {DEFAULT}
        self.mode = (
            "overlay" if self.preferences.get("mode") == "overlay" else "workspace"
        )
        self.overlay_rects = {}
        self.awaiting_area = {}
        self.pending_layout = set()

    def save(self):
        self.preferences.update(workspaces=sorted(self.names), mode=self.mode)
        save_file(self.config, self.preferences)

    def all(self):
        if select.select([self.events.stdout], [], [], 0)[0]:
            chunk = os.read(self.events.stdout.fileno(), 65536)
            if not chunk:
                raise RuntimeError("Desktop window connection closed.")
            self.event_buffer += chunk
            while b"\n" in self.event_buffer:
                line, self.event_buffer = self.event_buffer.split(b"\n", 1)
                if line:
                    packet = json.loads(line)
                    binding = (
                        packet.get("binding", {}) if isinstance(packet, dict) else {}
                    )
                    action = {
                        "nop octofox-toggle-windows": "toggle",
                        "nop octofox-maximize": "maximize-focused",
                        "nop octofox-next-window": "next-window",
                        "nop octofox-request-logout": "logout",
                    }.get(binding.get("command"))
                    if action:
                        self.hotkeys.append(action)
            self.snapshot = None
        # Moving a floating client within one workspace does not always
        # generate a Sway window event. Check only while a float is visible.
        now = time.monotonic()
        check_at = getattr(self, "geometry_check_at", None)
        if self.snapshot is None or (check_at is not None and now >= check_at):
            tree = ipc("-t", "get_tree")
            if (
                self.snapshot is not None
                and tree == self.previous_tree
                and not getattr(self, "border_probes", None)
            ):
                self.geometry_check_at = now + 0.6
                return self.snapshot
            self.previous_tree = tree
            self.geometry_check_at = None
            self.snapshot = {}
            self.locations = {}
            self.rooms = {}
            self.outputs = []
            self.layout_info = {}
            self.room_outputs = {}
            self.active_room = ""
            order = tree.get("focus") or []
            for output in tree["nodes"]:
                output_name = output["name"]
                if output_name != "__i3":
                    self.outputs.append(output_name)
                    if not self.active_room or (order and output["id"] == order[0]):
                        self.active_room = output.get("current_workspace") or ""
                for room in output.get("nodes", []):
                    if room.get("type") != "workspace":
                        continue
                    name = room["name"]
                    self.rooms[name] = room
                    if self.is_room(name):
                        self.room_outputs[name] = output_name
                    self.layout_info.update(layout_info(room))
                    for view in views(room):
                        if (
                            view.get("app_id") == "at.yrlf.wl_mirror"
                            and view.get("name") == "OctoFox Display Mirror"
                        ):
                            continue
                        if (
                            view.get("type") == "floating_con"
                            and view.get("visible")
                            and not view.get("fullscreen_mode")
                            and self.is_room(name)
                        ):
                            self.geometry_check_at = now + 0.6
                        self.snapshot[view["id"]] = view
                        self.locations[view["id"]] = (name, output_name)
        return self.snapshot

    @staticmethod
    def application(view):
        return (
            view.get("app_id")
            or (view.get("window_properties") or {}).get("class")
            or ""
        )

    def fit_windows(self, windows):
        # Exclusive zones constrain tiled clients, but not floating ones.
        # React to changed Sway snapshots only. Do not loop on a client
        # whose minimum size is larger than the available work area.
        pending = {}
        probes = {}
        now = time.monotonic()
        for wid, view in windows.items():
            if (
                view.get("type") != "floating_con"
                or not view.get("visible")
                or view.get("fullscreen_mode")
                or view.get("app_id") == SHELL_APP
            ):
                continue
            room = self.locations[wid][0]
            if not self.is_room(room):
                continue
            rect = view.get("rect", {})
            area = self.rooms[room].get("rect", {})
            zoom = any(m.startswith("_octofox_zoom_") for m in view.get("marks", []))
            command = fit_floating(rect, area, zoom)
            # The Workspace strip is removed after the shell receives the mode
            # change. Sway repositions floating clients during that resize.
            # Restore the saved position once the old usable area returns.
            wait = getattr(self, "awaiting_area", {}).get(wid)
            if wait:
                saved = self.overlay_rects[wid]
                size = (area.get("width"), area.get("height"))
                if zoom or time.monotonic() >= wait:
                    del self.awaiting_area[wid]
                elif size == saved["area_size"]:
                    del self.awaiting_area[wid]
                    # A late tiled configure can also override the first float.
                    # Check one settled snapshot and never fight later user drags.
                    if (
                        rect["x"] - area["x"],
                        rect["y"] - area["y"],
                        rect["width"],
                        rect["height"],
                    ) != (saved["x"], saved["y"], saved["width"], saved["height"]):
                        command = self.overlay_command(wid, room, 0, {}, restore=True)
            # Some Wayland clients keep drawing at their original size even
            # when Sway reports the requested smaller floating rectangle.
            # A tiled container clips them to the workspace on small displays.
            natural = view.get("geometry") or {}
            oversized = any(
                area.get(axis, 0) > 0
                and rect.get(axis, 0) >= area[axis]
                and natural.get(axis, 0) > area[axis]
                for axis in ("width", "height")
            )
            # A newly floated GTK client can still report the tiled pixel
            # border until its first Wayland configure has been acknowledged.
            # Recheck on the next geometry poll before adding a server title.
            if (
                view.get("border") == "pixel"
                and view.get("shell") == "xdg_shell"
                and f"_octofox_overlay_{wid}" in view.get("marks", [])
                and not zoom
                and not oversized
            ):
                deadline = getattr(self, "border_probes", {}).get(wid, now + 0.5)
                if now < deadline:
                    probes[wid] = deadline
                else:
                    command = ", ".join(filter(None, ("border normal 2", command)))
            if not command and not oversized:
                continue
            pending[wid] = (rect, area, zoom)
            if getattr(self, "last_fit", {}).get(wid) == pending[wid]:
                continue
            props = view.get("window_properties") or {}
            if (
                oversized
                and self.mode == "workspace"
                and not props.get("transient_for")
                and props.get("window_role") not in ("dialog", "pop-up")
                and not visible_system_dialog(view)
            ):
                command = "floating disable"
                for mark in view.get("marks", []):
                    if re.fullmatch(
                        r"_octofox_zoom_(tile|float)_-?\d+_-?\d+_\d+_\d+", mark
                    ):
                        command += ", unmark " + mark
            if not command:
                continue
            try:
                self.request(wid, command)
            except (OSError, ValueError, subprocess.SubprocessError):
                continue  # Closed or moved to a different output meanwhile.
        self.border_probes = probes
        self.last_fit = pending

    @staticmethod
    def ordinary(view):
        props = view.get("window_properties") or {}
        return (
            view.get("app_id") not in SYSTEM_DIALOGS | {SHELL_APP}
            and not props.get("transient_for")
            and props.get("window_role") not in ("dialog", "pop-up")
            and props.get("window_type") not in ("dialog", "utility", "splash")
            and not visible_system_dialog(view)
        )

    def overlay_command(self, wid, room, slot, natural, restore=False):
        # A unique mark follows the native container through focus changes,
        # scratchpad and service restarts. Only undo floats we created.
        area = self.rooms[room].get("rect", {})
        commands = (
            [] if restore else [f"floating enable, mark --add _octofox_overlay_{wid}"]
        )
        if area.get("width") and area.get("height"):
            width, height = area["width"], area["height"]
            rect = self.overlay_rects.get(wid)
            if rect:
                w, h = min(width, rect["width"]), min(height, rect["height"])
                x = min(max(0, rect["x"]), width - w)
                y = min(max(0, rect["y"]), height - h)
            else:
                # Stagger title bars. Keep a usable part of the shell visible.
                w = min(width, max(480, min(860, round(width * 0.48))))
                h = min(height, max(400, min(660, round(height * 0.76))))
                if natural.get("width", 0) >= 260:
                    w = min(w, natural["width"])
                if natural.get("height", 0) >= 240:
                    h = min(h, natural["height"])
                x = round((width - w) * (0.08, 0.78, 0.95, 0.32, 0.56)[slot % 5])
                y = round((height - h) * (0.22, 0.78, 0.08, 0.64, 0.36)[slot % 5])
                self.overlay_rects[wid] = {
                    "x": x,
                    "y": y,
                    "width": w,
                    "height": h,
                    "area_size": (width, height),
                }
            if not restore:
                self.awaiting_area[wid] = time.monotonic() + 2
            commands.append(
                f"resize set width {w} px height {h} px"
                f", move absolute position {area['x'] + x} px {area['y'] + y} px"
            )
        return ", ".join(commands)

    def arrange_new_windows(self, windows):
        previous = getattr(self, "known_windows", None)
        self.known_windows = set(windows)
        if self.arrange_single(windows):
            windows = self.all()
        if self.single:
            return
        self.fit_windows(windows)
        for wid in self.overlay_rects.keys() - self.known_windows:
            del self.overlay_rects[wid]
            self.awaiting_area.pop(wid, None)
        self.pending_layout.intersection_update(windows)
        # Never replay saved launch rules on an apps-service restart.
        new = self.known_windows - previous if previous is not None else set()
        wanted = new | self.pending_layout
        if not wanted:
            return
        placement = []
        slots = {}
        for wid, view in windows.items():
            if wid not in wanted and view.get("type") == "floating_con":
                room = self.locations[wid][0]
                slots[room] = slots.get(room, 0) + 1
        for wid, view in windows.items():
            if wid not in wanted:
                continue
            self.pending_layout.discard(wid)
            if not self.ordinary(view):
                continue
            app = self.application(view)
            rule = self.preferences.get("rules", {}).get(app)
            output = self.preferences.get("appOutputs", {}).get(app)
            room, monitor = self.locations[wid]
            marks = view.get("marks", [])
            mark = f"_octofox_overlay_{wid}"
            try:
                if wid in new and output in self.outputs and monitor != output:
                    self.request(wid, "move container to output " + quoted(output))
                    if wid not in self.all():
                        continue
                    room = self.locations[wid][0]
                if rule:
                    if wid in new and rule == "fullscreen":
                        self.request(wid, "fullscreen enable")
                    elif (
                        wid in new
                        and rule in ("tile", "float")
                        and not view.get("fullscreen_mode")
                    ):
                        self.request(
                            wid,
                            "floating " + ("enable" if rule == "float" else "disable"),
                        )
                    continue
                if (
                    room == "__i3_scratch"
                    or view.get("fullscreen_mode")
                    or any(m.startswith("_octofox_zoom_") for m in marks)
                ):
                    self.pending_layout.add(wid)
                    continue
                if not self.is_room(room):
                    continue
                if self.mode == "overlay" and view.get("type") == "con":
                    slot = slots.get(room, 0)
                    cmd = self.overlay_command(
                        wid, room, slot, view.get("geometry") or {}
                    )
                    placement.append(f"[con_id={int(wid)}] {cmd}")
                    slots[room] = slot + 1
                elif self.mode == "workspace" and mark in marks:
                    area = self.rooms[room]["rect"]
                    rect = view["rect"]
                    self.overlay_rects[wid] = dict(
                        rect,
                        x=rect["x"] - area["x"],
                        y=rect["y"] - area["y"],
                        area_size=(area["width"], area["height"]),
                    )
                    border = (
                        "border pixel 2, " if view.get("border") == "normal" else ""
                    )
                    placement.append(
                        f"[con_id={int(wid)}] {border}floating disable, unmark {mark}"
                    )
            except (OSError, ValueError, subprocess.SubprocessError):
                continue  # May close or disconnect during placement.

        if placement:
            # A single compositor transaction avoids sending intermediate
            # tiled dimensions back to clients while they become floating.
            self.snapshot = None
            try:
                run("; ".join(placement))
            except (OSError, ValueError, subprocess.SubprocessError):
                # A client can close between the snapshot and the batch.
                if all(wid in self.all() for wid in wanted):
                    raise

    def change_mode(self, mode):
        if mode == self.mode:
            return
        old = self.mode
        self.mode = mode
        try:
            self.save()
        except OSError:
            self.mode = old
            raise
        self.awaiting_area.clear()
        if mode == "overlay" and self.hidden:
            self.group(True)
        windows = self.all()
        self.pending_layout.update(windows)
        self.arrange_new_windows(windows)
        self.snapshot = None

    def maximize(self, wid):
        view = self.snapshot[wid]
        mark = next(
            (m for m in view.get("marks", []) if m.startswith("_octofox_zoom_")), ""
        )
        if mark:
            parts = re.fullmatch(
                r"_octofox_zoom_(tile|float)_(-?\d+)_(-?\d+)_(\d+)_(\d+)", mark
            )
            if not parts:
                raise ValueError("Invalid saved window geometry.")
            kind, x, y, width, height = parts.groups()
            if kind == "tile":
                self.request(wid, "floating disable")
            else:
                self.request(wid, f"resize set width {width} px height {height} px")
                self.request(wid, f"move absolute position {x} px {y} px")
            self.request(wid, "unmark " + mark)
            return
        room = self.rooms.get(self.locations[wid][0], {})
        area = room.get("rect", {})
        if (
            view.get("fullscreen_mode")
            or not view.get("visible")
            or not area.get("width")
        ):
            raise ValueError("Show the window on its desktop before maximizing it.")
        rect = view["rect"]
        kind = "float" if view["type"] == "floating_con" else "tile"
        mark = "_octofox_zoom_{}_{}_{}_{}_{}".format(
            kind, rect["x"], rect["y"], rect["width"], rect["height"]
        )
        # One transaction: an intervening floating configure can otherwise
        # restore the client's preferred size after the resize command.
        self.request(
            wid,
            f"mark --add {mark}, floating enable, "
            "resize set width {width} px height {height} px, "
            "move absolute position {x} px {y} px".format(**area),
        )

    def request(self, window, action):
        view = self.all().get(window)
        if view is None:
            raise ValueError("That window has closed.")
        # Sway makes scratchpad clients floating. Remember the tiled state
        # on the real container, including when Quick Apps initiates the move.
        switching = action in ("focus", "scratchpad show")
        tile_mark = f"_octofox_tile_{int(window)}"
        if action == "move scratchpad" and view.get("type") == "con":
            action = f"mark --add {tile_mark}, move scratchpad"
        elif action == "scratchpad show" and tile_mark in view.get("marks", []):
            action = f"scratchpad show, floating disable, unmark {tile_mark}, focus"
        # Switch and expand in the same transaction. A later focus event
        # covers app-initiated focus changes outside Quick Apps / Alt+Tab.
        if (
            self.single
            and switching
            and self.ordinary(view)
            and not view.get("fullscreen_mode")
        ):
            action += ", " + self.single_command(window)
        run(f"[con_id={int(window)}] {action}")
        self.snapshot = None

    def places(self):
        return self.names | {name for name in self.rooms if self.is_room(name)}

    @staticmethod
    def is_room(name):
        return name != HOME and not name.startswith(("__", "OctoFox Home "))

    def state(self):
        windows = self.all()
        active_room = next(
            (
                self.locations[wid][0]
                for wid, view in windows.items()
                if view.get("focused")
            ),
            "",
        )
        if not active_room:
            active_room = next(
                (name for name, r in self.rooms.items() if r.get("focused")),
                self.active_room,
            )
        shortcuts = self.preferences.get("shortcuts", {})
        return dict(
            mode="single" if self.single else self.mode,
            hidden=bool(self.hidden),
            activeRoom=active_room,
            roomOutputs=self.room_outputs,
            systemDialog=any(visible_system_dialog(v) for v in windows.values()),
            outputs=self.outputs,
            shortcuts=[
                dict(id=k, value=shortcuts.get(k, keys[0]), choices=keys)
                for k, (_, keys) in BINDINGS.items()
            ],
            gap=self.preferences.get("gap", 8),
            rooms=sorted(
                self.places(),
                key=lambda name: (
                    int(name.partition(":")[0])
                    if name.partition(":")[0].isdecimal()
                    else 100000,
                    name,
                ),
            ),
            windows=[
                dict(
                    id=str(wid),
                    title=v.get("name") or v.get("app_id") or "Window",
                    application=self.application(v),
                    focused=bool(v.get("focused")),
                    lastFocused=self.layout_info[wid][1],
                    split=self.layout_info[wid][0]
                    if v.get("type") != "floating_con"
                    else "",
                    rect=v.get("rect", {}),
                    naturalHeight=(v.get("geometry") or {}).get("height", 0),
                    area=self.rooms[self.locations[wid][0]].get("rect", {}),
                    zoom=any(
                        m.startswith("_octofox_zoom_") for m in v.get("marks", [])
                    ),
                    preferredOutput=self.preferences.get("appOutputs", {}).get(
                        self.application(v), ""
                    ),
                    rule=self.preferences.get("rules", {}).get(
                        self.application(v), "default"
                    ),
                    room=self.locations[wid][0],
                    output=self.locations[wid][1],
                    floating=v.get("type") == "floating_con",
                    fullscreen=bool(v.get("fullscreen_mode")),
                )
                for wid, v in windows.items()
                if v.get("app_id") != SHELL_APP
            ],
        )

    def show_room(self, name):
        if name not in self.places():
            raise ValueError("Workspace is no longer available.")
        run("workspace --no-auto-back-and-forth " + quoted(name))
        self.snapshot = None

    def group(self, show):
        self.all()
        if not show:
            active = [
                r
                for r in ipc("-t", "get_workspaces")
                if r["visible"] and self.is_room(r["name"])
            ]
            if not active:
                return
            # Quick Apps takes keyboard focus while the drawer is open.
            focus = next(
                (wid for wid, v in self.snapshot.items() if v.get("focused")), 0
            ) or next(
                (
                    wid
                    for wid, (room, _) in self.locations.items()
                    if room == self.active_room and self.layout_info[wid][1]
                ),
                0,
            )
            rooms = dict(self.hidden.get("rooms", {}))
            rooms.update({r["output"]: r["name"] for r in active})
            self.hidden = dict(rooms=rooms, focus=focus or self.hidden.get("focus", 0))
            save_file(self.session, self.hidden)
            # Keep entire container trees intact on their original workspaces.
            for r in sorted(active, key=lambda r: r["focused"]):
                out = r["output"]
                parking = HOME if len(self.outputs) == 1 else "OctoFox Home " + out
                run("focus output " + quoted(out))
                run("workspace --no-auto-back-and-forth " + quoted(parking))
        else:
            if not self.hidden:
                if not any(
                    r["focused"] and self.is_room(r["name"])
                    for r in ipc("-t", "get_workspaces")
                ):
                    self.show_room(DEFAULT)
                return
            for output, name in self.hidden.get("rooms", {}).items():
                if output in self.outputs and (
                    name in self.rooms or name in self.names
                ):
                    run("focus output " + quoted(output))
                    run("workspace --no-auto-back-and-forth " + quoted(name))
            focus = self.hidden.get("focus")
            if (
                focus in self.snapshot
                and self.locations[focus][0] in self.hidden.get("rooms", {}).values()
            ):
                self.request(focus, "focus")
            self.hidden = {}
            save_file(self.session, {})
        self.snapshot = None

    def perform(self, op, target="", value=""):
        self.all()
        if op == "profile" and value in ("handheld", "tv", "desktop"):
            self.set_profile(value)
        elif self.single and op in (
            "mode",
            "gap",
            "maximize-focused",
            "horizontal",
            "vertical",
            "float",
            "maximize",
            "rule",
        ):
            return
        elif op in ("hide", "restore", "toggle"):
            if op == "toggle":
                active = any(
                    r["visible"] and self.is_room(r["name"])
                    for r in ipc("-t", "get_workspaces")
                )
                self.group(not active)
            else:
                self.group(op == "restore")
        elif op == "maximize-focused":
            for wid, view in self.snapshot.items():
                if view.get("focused") and view.get("app_id") != SHELL_APP:
                    self.maximize(wid)
                    break
        elif op == "next-window":
            current = next(
                (wid for wid, view in self.snapshot.items() if view.get("focused")),
                None,
            )
            visible = {r["name"] for r in ipc("-t", "get_workspaces") if r["visible"]}
            ordered = sorted(
                wid
                for wid, loc in self.locations.items()
                if loc[0] in visible and self.snapshot[wid].get("app_id") != SHELL_APP
            )
            if ordered:
                index = ordered.index(current) + 1 if current in ordered else 0
                self.request(ordered[index % len(ordered)], "focus")
        elif op == "lock":
            subprocess.run(
                ["swaylock", "-f", "-c", "123737"],
                check=True,
                timeout=5,
                stdin=subprocess.DEVNULL,
                stdout=subprocess.DEVNULL,
            )
        elif op == "gap" and value in ("0", "4", "8", "12", "16"):
            run(f"gaps inner all set {value}; gaps outer all set -{value}")
            persist_command("gaps", f"gaps inner {value}\ngaps outer -{value}")
            self.preferences["gap"] = int(value)
            self.save()
        elif op == "shortcut" and target in BINDINGS:
            command, keys = BINDINGS[target]
            value = shortcut_key(value)
            if value in RESERVED:
                raise ValueError("This shortcut is reserved by the desktop.")
            for other, (_, defaults) in BINDINGS.items():
                if other != target and value in (
                    defaults[0],
                    self.preferences.get("shortcuts", {}).get(other, defaults[0]),
                ):
                    raise ValueError("Shortcut belongs to " + other + ".")
            shortcuts = self.preferences.setdefault("shortcuts", {})
            old = shortcuts.get(target, keys[0])
            if value == old:
                return
            run("bindsym " + value + " " + command)
            try:
                run("unbindsym " + old)
            except (ValueError, subprocess.SubprocessError):
                run("unbindsym " + value)
                raise
            saved = (
                "unbindsym " + keys[0] + "\nbindsym " + value + " " + command
                if value != keys[0]
                else "# Using session default"
            )
            persist_command("shortcut-" + target, saved)
            shortcuts[target] = value
            self.save()
        elif op == "mode" and value in ("overlay", "workspace"):
            self.change_mode(value)
        elif op == "show":
            self.show_room(target)
            self.hidden = {}
            save_file(self.session, {})
        elif op == "room-output":
            if target not in self.room_outputs or value not in self.outputs:
                raise ValueError("Choose an open workspace and a connected monitor.")
            monitor = quoted(value)
            self.show_room(target)
            run("move workspace to output " + monitor)
            self.snapshot = None
        elif op == "create":
            value = value.strip()
            quoted(value)
            number = 2
            while any(
                n == str(number) or n.startswith(str(number) + ":")
                for n in self.places()
            ):
                number += 1
            name = str(number) + ":" + value.strip()
            self.names.add(name)
            self.save()
            self.show_room(name)
        elif op in ("rename", "remove", "move-and-remove"):
            if target not in self.places() or target == DEFAULT:
                raise ValueError("Choose a personal workspace.")
            if op == "rename":
                quoted(value)
                prefix = re.match(r"^\d+:", target)
                name = (prefix.group() if prefix else "") + value.strip()
                if name == target:
                    return
                if name in self.places():
                    raise ValueError("That workspace already exists.")
                if target in self.rooms:
                    run("rename workspace " + quoted(target) + " to " + quoted(name))
                self.names.add(name)
            elif op == "move-and-remove":
                if value == target or value not in self.places():
                    raise ValueError("Choose another workspace.")
                moved = []
                try:
                    for wid, (room, _) in list(self.locations.items()):
                        if room == target:
                            self.request(
                                wid, "move container to workspace " + quoted(value)
                            )
                            moved.append(wid)
                    self.snapshot = None
                    self.all()
                    if any(room == target for room, _ in self.locations.values()):
                        raise ValueError("Workspace still has open windows.")
                    self.show_room(value)
                except (ValueError, OSError, subprocess.SubprocessError):
                    for wid in moved:
                        if wid in self.all() and self.locations[wid][0] == value:
                            self.request(
                                wid, "move container to workspace " + quoted(target)
                            )
                    raise
            elif any(loc[0] == target for loc in self.locations.values()):
                raise ValueError("Move the windows before removing this workspace.")
            elif target in self.rooms:
                self.show_room(DEFAULT)
            self.names.discard(target)
            self.save()
        else:
            if not str(target).isdigit():
                raise ValueError("Choose an open window.")
            wid = int(target)
            if (
                wid not in self.snapshot
                or self.snapshot[wid].get("app_id") == SHELL_APP
            ):
                raise ValueError("That window has closed.")
            if op == "swap":
                other = (
                    int(value) if isinstance(value, str) and value.isdecimal() else 0
                )
                room = self.locations[wid][0]
                if (
                    other == wid
                    or other not in self.snapshot
                    or not self.is_room(room)
                    or self.locations[other][0] != room
                    or any(
                        self.snapshot[k].get("app_id") == SHELL_APP
                        or self.snapshot[k].get("type") != "con"
                        or self.snapshot[k].get("fullscreen_mode")
                        for k in (wid, other)
                    )
                ):
                    raise ValueError("Choose two tiled windows in the same workspace.")
                self.request(wid, f"swap container with con_id {other}")
                return
            if op == "maximize":
                self.maximize(wid)
                return
            if op == "output-rule":
                app = self.application(self.snapshot[wid])
                if not app or (value and value not in self.outputs):
                    raise ValueError("Choose a connected monitor.")
                rules = self.preferences.setdefault("appOutputs", {})
                if value:
                    self.request(wid, "move container to output " + quoted(value))
                    rules[app] = value
                else:
                    rules.pop(app, None)
                self.save()
                self.snapshot = None
                return
            if op == "rule":
                app = self.application(self.snapshot[wid])
                if not app or value not in ("default", "tile", "float", "fullscreen"):
                    raise ValueError("Unknown window rule.")
                rules = self.preferences.setdefault("rules", {})
                if value == "default":
                    rules.pop(app, None)
                else:
                    self.request(
                        wid,
                        "fullscreen enable"
                        if value == "fullscreen"
                        else "floating "
                        + ("enable" if value == "float" else "disable"),
                    )
                    rules[app] = value
                self.save()
                self.snapshot = None
                return
            actions = {
                "focus": "focus",
                "float": "floating toggle",
                "fullscreen": "fullscreen toggle",
                "close": "kill",
                "minimize": "move scratchpad",
                "horizontal": "split h",
                "vertical": "split v",
                "left": "move left",
                "right": "move right",
                "up": "move up",
                "down": "move down",
            }
            if op == "move" and value in self.places():
                action = "move container to workspace " + quoted(value)
            elif op == "output" and value in self.outputs:
                action = "move container to output " + quoted(value)
            elif op == "focus" and self.locations[wid][0] == "__i3_scratch":
                action = "scratchpad show"
            elif op in actions:
                action = actions[op]
            else:
                raise ValueError("Unsupported window action.")
            self.request(wid, action)
        self.snapshot = None

    def disconnect(self):
        self.events.terminate()
        self.events.wait(timeout=3)
