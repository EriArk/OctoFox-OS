"""Exercise tray and notification protocols on a private D-Bus."""

import os
from pathlib import Path
import subprocess
import sys
import tempfile
import time
import unittest

sys.path.insert(
    0, str(Path(__file__).resolve().parents[1] / "packaging" / "integrations")
)


def scenario():
    import dbus
    import dbus.service
    from gi.repository import GLib
    from desktop_bus import DesktopBus, ITEM, NOTIFY, PROPS, WATCH

    service = DesktopBus()
    client = dbus.SessionBus(private=True)
    client.set_exit_on_disconnect(False)
    calls = []
    state = {}

    def pump(predicate):
        deadline = time.monotonic() + 4
        ctx = GLib.MainContext.default()
        while time.monotonic() < deadline:
            while ctx.pending():
                ctx.iteration(False)
            state.update(service.poll() or {})
            if predicate():
                return
            time.sleep(0.01)
        raise AssertionError(
            f"Timed out waiting for private D-Bus, state={state}, calls={calls}"
        )

    def error(exc):
        calls.append(str(exc))

    class Item(dbus.service.Object):
        @dbus.service.method(PROPS, in_signature="s", out_signature="a{sv}")
        def GetAll(self, interface):
            return {
                "Title": "Tray fixture",
                "Status": "Active",
                "IconName": "utilities-terminal",
            }

        @dbus.service.method(ITEM, in_signature="ii")
        def Activate(self, x, y):
            calls.append("activated")

    item = Item(client, "/StatusNotifierItem")
    watcher = client.get_object(WATCH, "/StatusNotifierWatcher", introspect=False)
    watcher.RegisterStatusNotifierItem(
        "/StatusNotifierItem",
        dbus_interface=WATCH,
        reply_handler=lambda: None,
        error_handler=error,
    )
    pump(lambda: any(i["name"] == "Tray fixture" for i in state.get("tray", [])))
    service.perform("tray", state["tray"][0]["id"], "")
    pump(lambda: "activated" in calls)

    notices = client.get_object(
        NOTIFY, "/org/freedesktop/Notifications", introspect=False
    )
    client.add_signal_receiver(
        lambda number, key: calls.append(str(key)),
        signal_name="ActionInvoked",
        dbus_interface=NOTIFY,
    )
    result = []

    def notify(replaces, title):
        notices.Notify(
            "Fixture",
            dbus.UInt32(replaces),
            "",
            title,
            "Text",
            dbus.Array(["open", "Open"], signature="s"),
            dbus.Dictionary({}, signature="sv"),
            dbus.Int32(0),
            dbus_interface=NOTIFY,
            reply_handler=result.append,
            error_handler=error,
        )
        pump(lambda: bool(result) and state["notices"][0]["name"] == title)
        return result.pop()

    number = notify(0, "First")
    assert notify(number, "Replaced") == number
    assert len(state["notices"]) == 1
    service.perform("note-action", state["notices"][0]["id"], "open")
    pump(lambda: "open" in calls and not state["notices"])
    item.remove_from_connection()
    client.close()
    pump(lambda: not state["tray"])


class ProtocolTests(unittest.TestCase):
    def test_private_bus(self):
        import importlib.util

        if not all(importlib.util.find_spec(m) for m in ("dbus", "gi")):
            self.skipTest("Requires dbus-python and PyGObject")
        with tempfile.TemporaryDirectory() as root:
            subprocess.run(
                ["dbus-run-session", "--", sys.executable, __file__, "--session-test"],
                check=True,
                timeout=20,
                env=dict(os.environ, HOME=root),
            )


if __name__ == "__main__":
    if "--session-test" in sys.argv:
        scenario()
    else:
        unittest.main()
