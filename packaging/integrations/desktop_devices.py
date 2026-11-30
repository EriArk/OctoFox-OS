"""Read Sway devices and preview active-output changes with a separate watchdog."""

import re
import select
import subprocess
import sys
from pathlib import Path

from sway_workspace import ipc, persist_command, quoted, run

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


def monitors():
    return [
        dict(
            name=o["name"],
            label=o.get("model") or o["name"],
            mode=mode_name(o["current_mode"]),
            modes=[mode_name(m) for m in o.get("modes", [])],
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
        old = []
        new = []
        self.confirmed = {}
        for key, value in settings.items():
            if key == "scale" and float(value) in (
                0.75,
                1,
                1.25,
                1.5,
                1.75,
                2,
                2.5,
                3,
                4,
            ):
                new += ["scale", str(float(value))]
                old += ["scale", str(float(monitor[key]))]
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
