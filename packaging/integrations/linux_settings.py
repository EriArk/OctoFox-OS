"""User-session defaults, audio streams and power profiles for the shared Settings panel."""

import json
import os
import shutil
import subprocess

MIME_TYPES = {
    "Browser": "x-scheme-handler/https",
    "Text files": "text/plain",
    "PDF files": "application/pdf",
    "Images": "image/png",
    "Mail": "x-scheme-handler/mailto",
}


def call(*args):
    result = subprocess.run(args, capture_output=True, text=True, timeout=2, check=True)
    return result.stdout.strip()


def volume_rows(kind):
    rows = []
    for item in json.loads(call("pactl", "-f", "json", "list", kind)):
        levels = item.get("volume", {}).values()
        levels = [int(channel["value_percent"].rstrip("%")) for channel in levels]
        if not levels:
            continue
        rows.append(
            dict(
                id=str(item["index"]),
                name=item.get("description")
                or item.get("properties", {}).get("application.name")
                or "Stream " + str(item["index"]),
                level=round(sum(levels) / len(levels)),
                mute=bool(item.get("mute")),
                device=item.get("name", ""),
            )
        )
    return rows


def portal_permissions():
    if not shutil.which("flatpak"):
        raise ValueError("The Flatpak permission-store client is unavailable.")
    records = json.loads(call("flatpak", "permissions", "--json"))
    return [
        dict(
            app=r["app"],
            table=r["table"],
            object=r["object"],
            permissions=r["permissions"],
        )
        for r in records
        if r.get("app") and r.get("table") and r.get("object")
    ]


ACCOUNTS = "org.freedesktop.Accounts"
ACCOUNT_ROOT = "/org/freedesktop/Accounts"


def account_call(gio, path, interface, method, args=None, *, interactive=False):
    bus = gio.bus_get_sync(gio.BusType.SYSTEM, None)
    flags = (
        gio.DBusCallFlags.ALLOW_INTERACTIVE_AUTHORIZATION
        if interactive
        else gio.DBusCallFlags.NONE
    )
    return bus.call_sync(
        ACCOUNTS,
        path,
        interface,
        method,
        args,
        None,
        flags,
        60000 if interactive else 2000,
        None,
    ).unpack()


def linux_users(gio):
    from gi.repository import GLib

    (paths,) = account_call(gio, ACCOUNT_ROOT, ACCOUNTS, "ListCachedUsers")
    rows = []
    for path in paths:
        (props,) = account_call(
            gio,
            path,
            "org.freedesktop.DBus.Properties",
            "GetAll",
            GLib.Variant("(s)", (ACCOUNTS + ".User",)),
        )
        if props["SystemAccount"]:
            continue
        rows.append(
            dict(
                id=path,
                login=props["UserName"],
                name=props["RealName"],
                current=props["Uid"] == os.getuid(),
                admin=props["AccountType"] == 1,
                locked=props["Locked"],
                automatic=props["AutomaticLogin"],
            )
        )
    return sorted(rows, key=lambda row: (not row["current"], row["login"]))


def change_account(gio, op, target, value):
    from gi.repository import GLib

    users = linux_users(gio)
    row = next((user for user in users if user["id"] == target), None)
    if not row:
        raise ValueError("This Linux account is no longer available.")
    if op == "name" and 0 < len(value.strip()) <= 80 and value.isprintable():
        method, field, desired = "SetRealName", "name", value.strip()
        args = GLib.Variant("(s)", (desired,))
    elif op == "automatic" and value in ("0", "1"):
        method, field, desired = "SetAutomaticLogin", "automatic", value == "1"
        if desired and row["locked"]:
            raise ValueError("This account is locked.")
        if desired and any(
            user["automatic"] and user["id"] != target for user in users
        ):
            raise ValueError("Disable automatic login for the other account first.")
        args = GLib.Variant("(b)", (desired,))
    else:
        raise ValueError("Invalid Linux account change.")
    account_call(gio, target, ACCOUNTS + ".User", method, args, interactive=True)
    if not any(
        user["id"] == target and user[field] == desired for user in linux_users(gio)
    ):
        raise ValueError("AccountsService did not confirm the change.")


def read(page, gio):
    import desktop_system as desktop

    if page == "storage-devices":
        return desktop.storage_read(gio)
    if page == "system-proxy":
        return dict(proxy=desktop.proxy_read(gio))
    if page == "linux-users":
        return dict(users=linux_users(gio))
    if page == "portal-access":
        return {"permissions": portal_permissions()}
    if page == "autostart":
        rows = []
        for target, (_, config) in autostart_entries().items():
            row = config["Desktop Entry"]
            only = set(row.get("OnlyShowIn", "").split(";")) - {""}
            excluded = set(row.get("NotShowIn", "").split(";"))
            if (
                only and not only.intersection({"sway", "OctoFox"})
            ) or excluded.intersection({"sway", "OctoFox"}):
                continue
            if row.get("TryExec") and not shutil.which(row["TryExec"]):
                continue
            rows.append(
                dict(
                    id=target,
                    name=row.get("Name") or target,
                    enabled=not row.getboolean("Hidden", False),
                )
            )
        return dict(startup=sorted(rows, key=lambda r: r["name"].casefold()))

    if page == "sound-devices":
        if not shutil.which("pactl"):
            raise ValueError(
                "The PulseAudio or PipeWire Pulse interface is unavailable."
            )
        return dict(
            outputs=volume_rows("sinks"),
            inputs=volume_rows("sources"),
            streams=volume_rows("sink-inputs"),
            output=call("pactl", "get-default-sink"),
            input=call("pactl", "get-default-source"),
        )
    if page == "default-apps":
        defaults = []
        for label, mime in MIME_TYPES.items():
            current = gio.AppInfo.get_default_for_type(mime, False)
            handlers = {
                a.get_id(): a.get_display_name()
                for a in gio.AppInfo.get_all_for_type(mime)
                if a.get_id()
            }
            if current and current.get_id():
                handlers[current.get_id()] = current.get_display_name()
            defaults.append(
                dict(
                    label=label,
                    mime=mime,
                    current=current.get_id() if current else "",
                    handlers=[
                        dict(id=k, name=v)
                        for k, v in sorted(
                            handlers.items(), key=lambda p: p[1].casefold()
                        )
                    ],
                )
            )
        return dict(defaults=defaults)
    if page == "power-profiles":
        from pathlib import Path

        state = desktop.policy()
        state["lidPresent"] = any(Path("/proc/acpi/button/lid").glob("*/state"))
        listing = current = ""
        if shutil.which("powerprofilesctl"):
            try:
                listing = call("powerprofilesctl", "list")
                current = call("powerprofilesctl", "get")
            except (OSError, ValueError, subprocess.SubprocessError):
                pass
        return dict(
            **state,
            current=current,
            profiles=[
                p
                for p in ("power-saver", "balanced", "performance")
                if p + ":" in listing
            ],
        )
    raise ValueError("Unknown settings page.")


def apply(page, op, target, value, gio):
    import desktop_system as desktop

    if page == "power-profiles" and op in ("lid", "blank", "lock"):
        return desktop.set_policy(op, value)
    if page == "storage-devices":
        return desktop.storage_apply(gio, op, target, value)
    if page == "system-proxy" and op == "save":
        return desktop.proxy_apply(gio, value)
    if page == "linux-users":
        return change_account(gio, op, target, value)
    if page == "portal-access" and op == "revoke":
        table, object_id = json.loads(target)
        if not any(
            (r["app"], r["table"], r["object"]) == (value, table, object_id)
            for r in portal_permissions()
        ):
            raise ValueError("This permission has already changed.")
        call("flatpak", "permission-remove", "--", table, object_id, value)
        return
    if page == "autostart" and op == "enable":
        set_autostart(target, value)
        return
    if page == "default-apps" and op == "default" and target in MIME_TYPES.values():
        app = next(
            (a for a in gio.AppInfo.get_all_for_type(target) if a.get_id() == value),
            None,
        )
        if not app or not app.set_as_default_for_type(target):
            raise ValueError("Could not change the default application.")
    elif (
        page == "power-profiles"
        and op == "profile"
        and value in read(page, gio)["profiles"]
    ):
        call("powerprofilesctl", "set", value)
    elif page == "sound-devices" and op in ("mute", "volume", "default"):
        kind, index = target.split("/", 1)
        plural = {
            "sink": "sinks",
            "source": "sources",
            "sink-input": "sink-inputs",
        }.get(kind)
        if not plural or not index.isdecimal():
            raise ValueError("Unknown audio device.")
        row = next((r for r in volume_rows(plural) if r["id"] == index), None)
        if not row:
            raise ValueError("The audio stream or device has disconnected.")
        if op == "default" and kind in ("sink", "source"):
            call("pactl", "set-default-" + kind, row["device"])
        elif op == "volume" and value.isdecimal() and 0 <= int(value) <= 100:
            call("pactl", "set-" + kind + "-volume", index, value + "%")
        elif op == "mute" and value in ("0", "1"):
            call("pactl", "set-" + kind + "-mute", index, value)
        else:
            raise ValueError("Unsupported audio setting.")
    else:
        raise ValueError("Unsupported system setting.")


def autostart_entries():
    import configparser
    import os
    from pathlib import Path

    home = Path(os.environ.get("XDG_CONFIG_HOME") or Path.home() / ".config")
    roots = [home, *map(Path, os.environ.get("XDG_CONFIG_DIRS", "/etc/xdg").split(":"))]
    entries = {}
    for root in roots:
        for path in sorted((root / "autostart").glob("*.desktop")):
            if path.name in entries:
                continue
            parser = configparser.ConfigParser(interpolation=None, strict=False)
            parser.optionxform = str
            try:
                parser.read(path, encoding="utf8")
                row = parser["Desktop Entry"]
                if row.get("Type") != "Application":
                    continue
                entries[path.name] = (path, parser)
            except (KeyError, OSError, ValueError, configparser.Error):
                continue
    return entries


def set_autostart(target, enabled):
    import os
    import tempfile
    from pathlib import Path

    entry = autostart_entries().get(target)
    if not entry or enabled not in ("0", "1"):
        raise ValueError("Startup application is unavailable.")
    source, config = entry
    inherited = config["Desktop Entry"]
    if not inherited.get("Exec") and not inherited.getboolean("DBusActivatable", False):
        raise ValueError("This startup entry has no launch target.")
    inherited["Hidden"] = "false" if enabled == "1" else "true"
    directory = (
        Path(os.environ.get("XDG_CONFIG_HOME") or Path.home() / ".config") / "autostart"
    )
    directory.mkdir(mode=0o700, parents=True, exist_ok=True)
    with tempfile.NamedTemporaryFile(
        mode="w", encoding="utf8", dir=directory, delete=False
    ) as stream:
        try:
            config.write(stream, space_around_delimiters=False)
            stream.flush()
            os.replace(stream.name, directory / source.name)
        finally:
            Path(stream.name).unlink(missing_ok=True)
