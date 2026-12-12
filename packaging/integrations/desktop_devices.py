"""Read Sway devices and preview active-output changes with a separate watchdog."""

import os
import re
import shutil
import select
import subprocess
import sys
import time
from pathlib import Path

from sway_workspace import (
    ipc,
    load_file,
    persist_command,
    quoted,
    run,
    save_file,
    views,
)

TRANSFORMS = (
    "normal",
    "90",
    "180",
    "270",
    "flipped",
    "flipped-90",
    "flipped-180",
    "flipped-270",
)


def mode_name(mode):
    size = f"{int(mode['width'])}x{int(mode['height'])}"
    return size + (f"@{int(mode['refresh']) / 1000:g}Hz" if mode.get("refresh") else "")


SCALES = (0.75, 0.875, 0.9375, 1, 1.125, 1.25, 1.5, 1.75, 2, 2.5, 3, 4)


def fit_scale(monitor):
    # Leave ~624 logical pixels for an app below the standard Workspace chrome.
    limit = monitor["height"] * monitor["scale"] / 816
    choices = [s for s in SCALES if s < monitor["scale"] and s <= limit]
    if not choices:
        raise ValueError("Use Fullscreen from the window menu for more space.")
    return max(choices)


def monitors():
    return [
        dict(
            name=o["name"],
            label=o.get("model") or o["name"],
            mode=mode_name(o["current_mode"]),
            modes=[mode_name(m) for m in o.get("modes", [])],
            hdr=o["hdr"]
            if type(o.get("hdr")) is bool and o.get("features", {}).get("hdr")
            else None,
            vrr=(o["adaptive_sync_status"] == "enabled")
            if o.get("features", {}).get("adaptive_sync")
            and o.get("adaptive_sync_status") in ("enabled", "disabled")
            else None,
            scale=o["scale"],
            transform=o["transform"],
            x=o["rect"]["x"],
            y=o["rect"]["y"],
            width=o["rect"]["width"],
            height=o["rect"]["height"],
        )
        for o in ipc("-t", "get_outputs")
        if o.get("active") and o.get("current_mode")
    ]


def devices():
    return [
        dict(
            id=d["identifier"],
            name=d["name"],
            type=d["type"],
            layout=d.get("xkb_active_layout_name", ""),
            layouts=d.get("xkb_layout_names", []),
            rate=d.get("repeat_rate"),
            delay=d.get("repeat_delay"),
            libinput=d.get("libinput") or {},
        )
        for d in ipc("-t", "get_inputs")
        if d["type"] in ("pointer", "touchpad", "keyboard")
    ]


class DisplayPreview:
    def __init__(self):
        self.guard = None

    def active(self):
        if self.guard and self.guard.poll() is not None:
            self.guard.stdin.close()
            self.guard = None
        return self.guard is not None

    def apply(self, name, settings):
        if self.active():
            raise ValueError("Confirm or revert the current display preview first.")
        monitor = next((o for o in monitors() if o["name"] == name), None)
        if not monitor:
            raise ValueError("This monitor is disconnected.")
        if not isinstance(settings, dict):
            raise ValueError("Invalid monitor settings.")
        if settings == {"fit": True}:
            settings = {"scale": fit_scale(monitor)}
        old = []
        new = []
        self.confirmed = {}
        for key, value in settings.items():
            if key == "scale" and float(value) in SCALES:
                new += ["scale", str(float(value))]
                old += ["scale", str(float(monitor[key]))]
            elif (
                key in ("hdr", "vrr")
                and type(value) is bool
                and type(monitor.get(key)) is bool
            ):
                option = "hdr" if key == "hdr" else "adaptive_sync"
                new += [option, "on" if value else "off"]
                old += [option, "on" if monitor[key] else "off"]
            elif key == "transform" and value in TRANSFORMS:
                new += ["transform", value]
                old += ["transform", monitor[key]]
            elif (
                key == "mode"
                and value in monitor["modes"]
                and monitor["mode"] in monitor["modes"]
            ):
                new += ["mode", value]
                old += ["mode", monitor[key]]
            elif (
                key == "position"
                and len(value) == 2
                and all(type(n) is int and abs(n) <= 32768 for n in value)
            ):
                new += ["pos", *map(str, value)]
                old += ["pos", str(monitor["x"]), str(monitor["y"])]
            else:
                raise ValueError("Unsupported display setting.")
            self.confirmed[key] = new[-3:] if key == "position" else new[-2:]
        if not new:
            raise ValueError("Choose a display setting.")
        self.output = name
        prefix = "output " + quoted(name) + " "
        self.guard = subprocess.Popen(
            [
                sys.executable,
                str(Path(__file__).resolve()),
                "--revert",
                prefix + " ".join(old),
            ],
            stdin=subprocess.PIPE,
            stdout=subprocess.DEVNULL,
            start_new_session=True,
        )
        try:
            run(prefix + " ".join(new))
            flags = settings.keys() & {"hdr", "vrr"}
            if flags:
                current = next((o for o in monitors() if o["name"] == name), {})
                if any(current.get(key) is not settings[key] for key in flags):
                    raise ValueError(
                        "The output or renderer could not enable this display setting."
                    )
        except BaseException:
            self.finish(False)
            raise

    def finish(self, keep):
        if self.active():
            self.guard.communicate(b"keep\n" if keep else b"revert\n", timeout=6)
            if keep and self.guard.returncode == 0:
                for key, parts in self.confirmed.items():
                    persist_command(
                        "output-" + self.output + "-" + key,
                        "output " + quoted(self.output) + " " + " ".join(parts),
                    )
            self.guard = None


MIRROR_TITLE = "OctoFox Display Mirror"


def supervise_mirror(source, target):
    # The parent owns the pipe. Even a confirmed mirror stops on EOF.
    client = subprocess.Popen(
        ["wl-mirror", "--title", MIRROR_TITLE, "--fullscreen-output", target, source],
        stdin=subprocess.DEVNULL,
        stdout=subprocess.DEVNULL,
    )
    try:
        ready = kept = False
        started = time.monotonic()
        while client.poll() is None:
            if not ready:
                outputs = ipc("-t", "get_tree")["nodes"]
                ready = any(
                    view.get("pid") == client.pid and view.get("fullscreen_mode")
                    for output in outputs
                    if output["name"] == target
                    for view in views(output)
                )
                if ready:
                    print("ready", flush=True)
                    started = time.monotonic()
                elif time.monotonic() - started >= 5:
                    return 1
            if not kept and time.monotonic() - started >= 15:
                return 2
            if select.select([sys.stdin], [], [], 0.25)[0]:
                if sys.stdin.readline() != "keep\n" or not ready:
                    return 0
                kept = True
                print("kept", flush=True)
        return 1
    finally:
        if client.poll() is None:
            client.terminate()
            try:
                client.wait(timeout=2)
            except subprocess.TimeoutExpired:
                client.kill()
                client.wait()


class DisplayMirror:
    def __init__(self):
        self.config = (
            Path(os.environ.get("XDG_CONFIG_HOME") or Path.home() / ".config")
            / "octofox/mirror.json"
        )
        self.process = None
        self.topology = None
        self.pair = {}
        self.ready = self.kept = False
        self.error = ""

    def start(self, source, target, outputs):
        if source == target or source not in outputs or target not in outputs:
            raise ValueError("Choose two different connected outputs.")
        if not shutil.which("wl-mirror"):
            raise ValueError("Display mirroring requires wl-mirror.")
        if self.process:
            raise ValueError("Return to extended displays before changing the mirror.")
        self.process = subprocess.Popen(
            [sys.executable, str(Path(__file__).resolve()), "--mirror", source, target],
            stdin=subprocess.PIPE,
            stdout=subprocess.PIPE,
        )
        self.pair = dict(source=source, target=target)
        self.ready = self.kept = False
        self.error = ""

    def keep(self):
        if not self.ready or self.process.poll() is not None:
            raise ValueError("The mirror is no longer available.")
        self.process.stdin.write(b"keep\n")
        self.process.stdin.flush()
        if (
            not select.select([self.process.stdout], [], [], 1)[0]
            or self.process.stdout.readline() != b"kept\n"
        ):
            self.stop()
            raise ValueError("The display confirmation expired.")
        try:
            if self.pair != load_file(self.config):
                save_file(self.config, self.pair)
        except OSError:
            self.stop()
            raise
        self.kept = True

    def stop(self, *, forget=False):
        if forget:
            self.config.unlink(missing_ok=True)
        if self.process:
            try:
                self.process.stdin.close()
            except BrokenPipeError:
                pass  # The supervisor already exited after timeout or unplug.
            self.process.wait(timeout=8)
            self.process.stdout.close()
            self.process = None
        self.pair = {}
        self.ready = self.kept = False

    def poll(self, outputs):
        topology = frozenset(outputs)
        if self.process and (
            not topology.issuperset(self.pair.values())
            or self.process.poll() is not None
        ):
            if self.process.poll() == 1:
                self.error = "The mirror closed or could not capture this display."
            self.stop()
        if topology != self.topology:
            self.topology = topology
            saved = load_file(self.config)
            if (
                not self.process
                and saved.get("source") in topology
                and saved.get("target") in topology
            ):
                try:
                    self.start(saved["source"], saved["target"], outputs)
                except (ValueError, OSError) as error:
                    self.error = str(error)
        if (
            self.process
            and not self.ready
            and select.select([self.process.stdout], [], [], 0)[0]
        ):
            self.ready = self.process.stdout.readline() == b"ready\n"
            if self.ready and self.pair == load_file(self.config):
                try:
                    self.keep()
                except (OSError, ValueError) as error:
                    self.stop()
                    self.error = str(error)

    def state(self):
        return dict(
            **self.pair,
            ready=self.ready,
            kept=self.kept,
            error=self.error,
            available=bool(shutil.which("wl-mirror")),
        )


def set_input(identifier, option, value):
    device = next((d for d in devices() if d["id"] == identifier), None)
    if not device:
        raise ValueError("Input device disconnected.")
    if (
        device["type"] == "keyboard"
        and option == "xkb_layout"
        and re.fullmatch("[a-z]{2,3}(,[a-z]{2,3}){0,3}", value)
    ):
        pass
    elif device["type"] == "keyboard" and option in ("repeat_rate", "repeat_delay"):
        bound = (1, 100) if option == "repeat_rate" else (100, 1800)
        if not value.isdigit() or not bound[0] <= int(value) <= bound[1]:
            raise ValueError("Repeat value outside supported range.")
    elif (
        option == "pointer_accel"
        and "accel_speed" in device["libinput"]
        and value in ("-1", "-0.5", "0", "0.5", "1")
    ) or (
        option in ("tap", "natural_scroll", "left_handed")
        and option in device["libinput"]
        and value in ("enabled", "disabled")
    ):
        pass
    elif device["type"] == "keyboard" and option == "xkb_switch_layout":
        if not value.isdecimal() or int(value) >= len(device["layouts"]):
            raise ValueError("Unknown keyboard layout.")
        run("input " + quoted(identifier) + " xkb_switch_layout " + value)
        return
    elif device["type"] == "keyboard" and option == "xkb_options":
        allowed = {
            "grp:alt_shift_toggle",
            "grp:win_space_toggle",
            "compose:ralt",
            "compose:menu",
            "compose:rwin",
        }
        if not all(v in allowed for v in value.split(",")):
            raise ValueError("Unsupported keyboard option.")
    elif (
        option == "accel_profile"
        and device["libinput"].get("accel_profile")
        and value in ("flat", "adaptive")
    ):
        pass
    else:
        raise ValueError("Unsupported input setting for this device.")
    command = "input " + quoted(identifier) + " " + option + " " + value
    run(command)
    persist_command("input-" + identifier + "-" + option, command)


if __name__ == "__main__" and len(sys.argv) == 3 and sys.argv[1] == "--revert":
    # EOF (shell/helper exit) has the same effect as the confirmation timeout.
    if (
        not select.select([sys.stdin], [], [], 15)[0]
        or sys.stdin.readline() != "keep\n"
    ):
        run(sys.argv[2])
        sys.exit(2)

if __name__ == "__main__" and len(sys.argv) == 4 and sys.argv[1] == "--mirror":
    sys.exit(supervise_mirror(sys.argv[2], sys.argv[3]))
