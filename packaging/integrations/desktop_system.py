"""Settings shared by the desktop session supervisor and the shell."""

import hashlib
import json
import os
from pathlib import Path
import re
import stat
import tempfile
from urllib.parse import urlsplit

POLICY = {"blank": 15, "lock": 10, "lid": "system", "automount": False}
MINUTES = (0, 1, 2, 5, 10, 15, 30, 60)
UD = "org.freedesktop.UDisks2"
_cache = {}


def policy_path():
    return (
        Path(os.getenv("XDG_CONFIG_HOME") or Path.home() / ".config")
        / "octofox"
        / "desktop-policy.json"
    )


def valid(key, value):
    if key in ("blank", "lock"):
        return type(value) is int and value in MINUTES
    if key == "lid":
        return value in ("system", "lock", "ignore")
    return key == "automount" and isinstance(value, bool)


def policy():
    try:
        saved = json.loads(policy_path().read_text())
    except (ValueError, OSError):
        saved = {}
    return {
        key: saved[key]
        if isinstance(saved, dict) and key in saved and valid(key, saved[key])
        else default
        for key, default in POLICY.items()
    }


def set_policy(key, value):
    parsed = value if key == "lid" else json.loads(value)
    if not valid(key, parsed):
        raise ValueError("Unsupported desktop policy.")
    path = policy_path()
    path.parent.mkdir(parents=True, exist_ok=True)
    import fcntl

    with path.with_suffix(".lock").open("a") as lock:
        fcntl.flock(lock, fcntl.LOCK_EX)
        updated = policy()
        updated[key] = parsed
        with tempfile.NamedTemporaryFile(
            mode="w", dir=path.parent, delete=False
        ) as out:
            json.dump(updated, out)
        os.replace(out.name, path)


def scan_cache(expected=None):
    """Only consider owned regular thumbnail files under real cache directories."""
    base = Path(os.getenv("XDG_CACHE_HOME") or Path.home() / ".cache")
    dirs = []
    flags = os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW
    files = []
    try:
        try:
            parent = os.open(base / "thumbnails", flags)
        except FileNotFoundError:
            parent = None
        if parent is not None:
            dirs.append(parent)
            for group in ("normal", "large", "x-large", "xx-large"):
                try:
                    fd = os.open(group, flags, dir_fd=parent)
                except (FileNotFoundError, NotADirectoryError):
                    continue
                dirs.append(fd)
                for name in sorted(os.listdir(fd)):
                    if not re.fullmatch(r"[0-9a-f]{32}\.png", name):
                        continue
                    try:
                        st = os.stat(name, dir_fd=fd, follow_symlinks=False)
                    except FileNotFoundError:
                        continue
                    if stat.S_ISREG(st.st_mode) and st.st_uid == os.getuid():
                        files.append(
                            (
                                group,
                                name,
                                st.st_dev,
                                st.st_ino,
                                st.st_mtime_ns,
                                st.st_size,
                                fd,
                            )
                        )
        token = hashlib.sha256(repr([r[:-1] for r in files]).encode()).hexdigest()
        if expected is not None:
            if expected != token:
                raise ValueError("Cache changed. Preview the new size before clearing.")
            for _, name, dev, ino, mtime, size, fd in files:
                st = os.stat(name, dir_fd=fd, follow_symlinks=False)
                if (st.st_dev, st.st_ino, st.st_mtime_ns, st.st_size) != (
                    dev,
                    ino,
                    mtime,
                    size,
                ):
                    raise ValueError("Cache changed. Preview again.")
                os.unlink(name, dir_fd=fd)
        return dict(token=token, count=len(files), size=sum(r[-2] for r in files))
    finally:
        for fd in reversed(dirs):
            os.close(fd)


def disks(gio):
    bus = gio.bus_get_sync(gio.BusType.SYSTEM, None)
    root = "/org/freedesktop/UDisks2"
    objects = bus.call_sync(
        UD,
        root,
        "org.freedesktop.DBus.ObjectManager",
        "GetManagedObjects",
        None,
        None,
        0,
        2500,
        None,
    ).unpack()[0]
    rows = []
    for path, interfaces in objects.items():
        block = interfaces.get(UD + ".Block", {})
        drive_id = block.get("Drive", "")
        drive = objects.get(drive_id, {}).get(UD + ".Drive", {})
        fs = interfaces.get(UD + ".Filesystem")
        if (
            fs is None
            or block.get("HintIgnore")
            or block.get("HintSystem")
            or not (
                drive.get("Removable") or drive.get("ConnectionBus") in ("usb", "sdio")
            )
        ):
            continue
        mounted = [os.fsdecode(bytes(p).rstrip(b"\x00")) for p in fs["MountPoints"]]
        if any(
            not (
                p.startswith("/media/")
                or p.startswith("/run/media/")
                or p.startswith("/mnt/")
            )
            for p in mounted
        ):
            continue
        rows.append(
            dict(
                id=path,
                drive=drive_id,
                name=block.get("IdLabel")
                or drive.get("Model")
                or path.rsplit("/", 1)[-1],
                mounted=mounted,
                size=block["Size"],
                eject=False,
            )
        )
    for r in rows:
        props = objects[r["drive"]][UD + ".Drive"]
        siblings = [
            v
            for v in objects.values()
            if v.get(UD + ".Block", {}).get("Drive") == r["drive"]
        ]
        r["eject"] = bool(
            props.get("Ejectable") or props.get("CanPowerOff")
        ) and not any(
            v.get(UD + ".Filesystem", {}).get("MountPoints")
            or v.get(UD + ".Block", {}).get("HintSystem")
            or v.get(UD + ".Block", {}).get("IdUsage") in ("crypto", "raid", "other")
            or v.get(UD + ".Swapspace", {}).get("Active")
            for v in siblings
        )
        r["method"] = "Eject" if props.get("Ejectable") else "PowerOff"
    return bus, rows


def drive_action(gio, op, target):
    from gi.repository import GLib

    bus, rows = disks(gio)
    row = next((r for r in rows if r["id"] == target), None)
    if not row:
        raise ValueError("Removable volume is no longer available.")
    if op == "eject" and row["eject"]:
        path, iface, method = row["drive"], ".Drive", row["method"]
    elif (op == "mount" and not row["mounted"]) or (op == "unmount" and row["mounted"]):
        path, iface, method = target, ".Filesystem", op.capitalize()
    else:
        raise ValueError("Unmount all volumes before ejecting the drive.")
    bus.call_sync(
        UD,
        path,
        UD + iface,
        method,
        GLib.Variant("(a{sv})", ({},)),
        None,
        gio.DBusCallFlags.ALLOW_INTERACTIVE_AUTHORIZATION,
        60000,
        None,
    )


def proxy_settings(gio):
    source = gio.SettingsSchemaSource.get_default()
    if not source or not source.lookup("org.gnome.system.proxy", True):
        raise ValueError("System proxy settings are unavailable.")
    return gio.Settings.new("org.gnome.system.proxy")


def proxy_read(gio):
    settings = proxy_settings(gio)
    result = dict(
        mode=settings.get_string("mode"), url=settings.get_string("autoconfig-url")
    )
    for scheme in ("http", "https"):
        child = settings.get_child(scheme)
        result[scheme] = child.get_string("host")
        result[scheme + "Port"] = child.get_int("port")
    return result


def proxy_apply(gio, value):
    data = json.loads(value)
    mode = data["mode"]
    settings = proxy_settings(gio)
    fields = []
    if mode == "auto":
        url = urlsplit(data["url"])
        if (
            url.scheme not in ("http", "https")
            or not url.hostname
            or url.username
            or url.password
            or any(c.isspace() for c in data["url"])
        ):
            raise ValueError("Enter an HTTP or HTTPS configuration URL.")
        fields.append((settings, "autoconfig-url", data["url"]))
    elif mode == "manual":
        if not data["http"] and not data["https"]:
            raise ValueError("Enter at least one proxy host.")
        for scheme in ("http", "https"):
            host = data[scheme].strip()
            port = int(data[scheme + "Port"])
            if host and (
                not re.fullmatch(r"[a-zA-Z0-9.:%_\[\]-]+", host)
                or not 1 <= port <= 65535
            ):
                raise ValueError("Enter a host and a port from 1 to 65535.")
            child = settings.get_child(scheme)
            fields.append((child, "host", host))
            if host:
                fields.append((child, "port", port))
    elif mode != "none":
        raise ValueError("Unknown proxy mode.")
    fields.append((settings, "mode", mode))
    if any(not obj.is_writable(key) for obj, key, _ in fields):
        raise ValueError("Proxy configuration is managed by your administrator.")
    for obj, key, val in fields:
        if not (
            obj.set_int(key, val) if type(val) is int else obj.set_string(key, val)
        ):
            raise ValueError("Could not save the proxy configuration.")
    gio.Settings.sync()


def storage_read(gio):
    try:
        drives = disks(gio)[1]
        error = ""
    except Exception as exc:
        drives, error = [], str(exc)
    return dict(
        drives=drives,
        driveError=error,
        cache=_cache.copy(),
        automount=policy()["automount"],
    )


def storage_apply(gio, op, target, value):
    if op == "preview":
        _cache.clear()
        _cache.update(scan_cache())
    elif op == "clear" and value and value == _cache.get("token"):
        _cache.clear()
        scan_cache(value)
    elif op == "automount":
        set_policy("automount", value)
    else:
        drive_action(gio, op, target)
