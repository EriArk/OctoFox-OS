"""Desktop layout and window identity from the active Sway instance."""

import hashlib
import json
import os
import re
import select
import subprocess
import tempfile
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
    "float": ("floating toggle", ("Mod4+Shift+space", "Mod4+F7", "Mod4+F8")),
    "close": ("kill", ("Mod1+F4", "Mod4+F9", "Mod4+F10")),
}


class SwayWorkspace:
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
        self.mode = self.preferences.get("mode", "workspace")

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
                        "nop octofox-next-window": "next-window",
                        "nop octofox-request-logout": "logout",
                    }.get(binding.get("command"))
                    if action:
                        self.hotkeys.append(action)
            self.snapshot = None
        if self.snapshot is None:
            tree = ipc("-t", "get_tree")
            self.snapshot = {}
            self.locations = {}
            self.rooms = {}
            self.outputs = []
            for output in tree["nodes"]:
                output_name = output["name"]
                if output_name != "__i3":
                    self.outputs.append(output_name)
                for room in output.get("nodes", []):
                    if room.get("type") != "workspace":
                        continue
                    name = room["name"]
                    self.rooms[name] = room
                    for view in views(room):
                        if (
                            view.get("app_id") == "at.yrlf.wl_mirror"
                            and view.get("name") == "OctoFox Display Mirror"
                        ):
                            continue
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

    def arrange_new_windows(self, windows):
        previous = getattr(self, "known_windows", None)
        self.known_windows = set(windows)
        if previous is None:
            return
        rules = self.preferences.get("rules", {})
        for wid in self.known_windows - previous:
            view = windows[wid]
            app = self.application(view)
            props = view.get("window_properties") or {}
            rule = rules.get(app)
            if (
                rule not in ("tile", "float")
                or view.get("fullscreen_mode")
                or props.get("transient_for")
                or props.get("window_role") in ("dialog", "pop-up")
            ):
                continue
            if (view.get("type") == "floating_con") != (rule == "float"):
                try:
                    self.request(
                        wid, "floating " + ("enable" if rule == "float" else "disable")
                    )
                except (ValueError, subprocess.SubprocessError):
                    pass  # Short-lived window disappeared before the request.

    def request(self, window, action):
        if window not in self.all():
            raise ValueError("That window has closed.")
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
                (name for name, r in self.rooms.items() if r.get("focused")), ""
            )
        shortcuts = self.preferences.get("shortcuts", {})
        return dict(
            mode=self.mode,
            hidden=bool(self.hidden),
            activeRoom=active_room,
            systemDialog=any(visible_system_dialog(v) for v in windows.values()),
            outputs=self.outputs,
            shortcuts=[
                dict(id=k, value=shortcuts.get(k, keys[0]), choices=keys)
                for k, (_, keys) in BINDINGS.items()
            ],
            gap=self.preferences.get("gap", 0),
            rooms=sorted(self.places()),
            windows=[
                dict(
                    id=str(wid),
                    title=v.get("name") or v.get("app_id") or "Window",
                    application=self.application(v),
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
            focus = next(
                (wid for wid, v in self.snapshot.items() if v.get("focused")), 0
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
            if focus in self.snapshot:
                self.request(focus, "focus")
            self.hidden = {}
            save_file(self.session, {})
        self.snapshot = None

    def perform(self, op, target="", value=""):
        self.all()
        if op in ("hide", "restore", "toggle"):
            if op == "toggle":
                active = any(
                    r["visible"] and self.is_room(r["name"])
                    for r in ipc("-t", "get_workspaces")
                )
                self.group(not active)
            else:
                self.group(op == "restore")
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
            run("gaps inner all set " + value)
            persist_command("gaps", "gaps inner " + value)
            self.preferences["gap"] = int(value)
            self.save()
        elif op == "shortcut" and target in BINDINGS:
            command, keys = BINDINGS[target]
            if value not in keys:
                raise ValueError("Choose an available shortcut.")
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
            self.mode = value
            self.save()
        elif op == "show":
            self.show_room(target)
            self.hidden = {}
            save_file(self.session, {})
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
        elif op in ("rename", "remove"):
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
            if op == "rule":
                app = self.application(self.snapshot[wid])
                if not app or value not in ("default", "tile", "float"):
                    raise ValueError("Unknown window rule.")
                rules = self.preferences.setdefault("rules", {})
                if value == "default":
                    rules.pop(app, None)
                else:
                    self.request(
                        wid, "floating " + ("enable" if value == "float" else "disable")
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
