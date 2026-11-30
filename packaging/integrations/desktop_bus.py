"""Session-owned notification server and StatusNotifier watcher for OctoFox Desktop."""

import time
import dbus
import dbus.service
from dbus.mainloop.glib import DBusGMainLoop

WATCH = "org.kde.StatusNotifierWatcher"
ITEM = "org.kde.StatusNotifierItem"
NOTIFY = "org.freedesktop.Notifications"
PROPS = "org.freedesktop.DBus.Properties"


class Notices(dbus.service.Object):
    def __init__(self, bus, changed):
        self.changed = changed
        self.rows = {}
        self.serial = 0
        self.latest = None
        self.popup_until = 0
        super().__init__(bus, "/org/freedesktop/Notifications")

    @dbus.service.method(NOTIFY, out_signature="as")
    def GetCapabilities(self):
        return ["body", "actions"]

    @dbus.service.method(NOTIFY, out_signature="ssss")
    def GetServerInformation(self):
        return ("OctoFox Desktop", "OctoFox OS", "1", "1.2")

    @dbus.service.method(
        NOTIFY, in_signature="susssasa{sv}i", out_signature="u", sender_keyword="sender"
    )
    def Notify(
        self, app, replaces, icon, summary, body, actions, hints, timeout, sender=None
    ):
        number = int(replaces)
        if self.rows.get(number, {}).get("owner") != sender:
            self.serial += 1
            number = self.serial
        if number not in self.rows and len(self.rows) >= 100:
            self.close(next(iter(self.rows)), 1)
        self.rows[number] = dict(
            owner=sender,
            name=str(summary or app)[:240],
            detail=str(body)[:1600],
            actions=[str(v)[:256] for v in actions[:32]],
            resident=bool(hints.get("resident")),
            until=time.monotonic() + int(timeout) / 1000 if timeout > 0 else 0,
        )
        self.latest = number
        self.popup_until = time.monotonic() + 7
        self.changed()
        return dbus.UInt32(number)

    @dbus.service.signal(NOTIFY, signature="uu")
    def NotificationClosed(self, number, reason):
        pass

    @dbus.service.signal(NOTIFY, signature="us")
    def ActionInvoked(self, number, key):
        pass

    @dbus.service.method(NOTIFY, in_signature="u", sender_keyword="sender")
    def CloseNotification(self, number, sender=None):
        if self.rows.get(number, {}).get("owner") == sender:
            self.close(int(number), 3)

    def close(self, number, reason):
        if self.rows.pop(number, None) is not None:
            self.NotificationClosed(number, reason)
            self.changed()

    def action(self, number, key):
        row = self.rows.get(number)
        if not row:
            return
        if key in row["actions"][::2]:
            self.ActionInvoked(number, key)
        if not row["resident"] or not key:
            self.close(number, 2)

    def expire(self):
        if self.latest is not None and (
            self.latest not in self.rows or time.monotonic() >= self.popup_until
        ):
            self.latest = None
            self.changed()
        for n, row in list(self.rows.items()):
            if row["until"] and row["until"] <= time.monotonic():
                self.close(n, 1)

    def snapshot(self):
        return [
            dict(
                id="linux-note-" + str(n),
                provider="linux-note",
                name=row["name"],
                detail=row["detail"],
                actions=row["actions"],
                unread=True,
            )
            for n, row in reversed(self.rows.items())
        ]


class Watcher(dbus.service.Object):
    def __init__(self, bus, changed):
        self.bus = bus
        self.changed = changed
        self.items = {}
        self.receivers = {}
        super().__init__(bus, "/StatusNotifierWatcher")
        bus.add_signal_receiver(
            self.owner_changed,
            "NameOwnerChanged",
            "org.freedesktop.DBus",
            bus_name="org.freedesktop.DBus",
            path="/org/freedesktop/DBus",
        )

    def props(self):
        return {
            "RegisteredStatusNotifierItems": dbus.Array(
                list(self.items), signature="s"
            ),
            "IsStatusNotifierHostRegistered": dbus.Boolean(True),
            "ProtocolVersion": dbus.Int32(0),
        }

    @dbus.service.method(PROPS, in_signature="s", out_signature="a{sv}")
    def GetAll(self, interface):
        return self.props() if interface == WATCH else {}

    @dbus.service.method(PROPS, in_signature="ss", out_signature="v")
    def Get(self, interface, key):
        return self.GetAll(interface)[key]

    @dbus.service.method(WATCH, in_signature="s", sender_keyword="sender")
    def RegisterStatusNotifierItem(self, service, sender=None):
        path = str(service) if service.startswith("/") else "/StatusNotifierItem"
        dest = sender if service.startswith("/") else str(service)
        owner = dest if dest.startswith(":") else str(self.bus.get_name_owner(dest))
        if owner != sender:
            return
        dbus.validate_object_path(path)
        identity = dest + path
        if identity in self.items or len(self.items) >= 128:
            return
        obj = self.bus.get_object(sender, path, introspect=False)
        row = dict(
            id=identity,
            owner=sender,
            busname=dest,
            obj=obj,
            name=dest,
            icon="",
            status="Active",
            menu="",
            menuOnly=False,
        )
        self.items[identity] = row

        def refresh(*_):
            def received(props):
                if self.items.get(identity) is not row:
                    return
                row.update(
                    name=str(props.get("Title") or props.get("Id") or dest)[:128],
                    icon=str(props.get("IconName", ""))[:256],
                    status=str(props.get("Status", "Active")),
                    menu=str(props.get("Menu", "")),
                    menuOnly=bool(props.get("ItemIsMenu", False)),
                )
                self.changed()

            obj.GetAll(
                ITEM,
                dbus_interface=PROPS,
                reply_handler=received,
                error_handler=lambda _: None,
                timeout=2,
            )

        self.receivers[identity] = [
            self.bus.add_signal_receiver(
                refresh, signal_name=k, dbus_interface=ITEM, bus_name=sender, path=path
            )
            for k in ("NewTitle", "NewIcon", "NewStatus", "NewMenu", "NewAttentionIcon")
        ]
        refresh()
        self.StatusNotifierItemRegistered(identity)
        self.changed()

    @dbus.service.method(WATCH, in_signature="s")
    def RegisterStatusNotifierHost(self, service):
        pass

    @dbus.service.signal(WATCH, signature="s")
    def StatusNotifierItemRegistered(self, item):
        pass

    @dbus.service.signal(WATCH, signature="s")
    def StatusNotifierItemUnregistered(self, item):
        pass

    def owner_changed(self, name, old, new):
        if not old or old == new:
            return
        for identity, row in list(self.items.items()):
            if old == row["owner"] and name in (row["owner"], row["busname"]):
                self.items.pop(identity)
                for receiver in self.receivers.pop(identity, []):
                    receiver.remove()
                self.StatusNotifierItemUnregistered(identity)
                self.changed()

    def activate(self, identity, secondary=False):
        row = self.items.get(identity)
        if not row:
            return
        method = "ContextMenu" if secondary or row["menuOnly"] else "Activate"
        getattr(row["obj"], method)(
            dbus.Int32(0),
            dbus.Int32(0),
            dbus_interface=ITEM,
            reply_handler=lambda: None,
            error_handler=lambda _: None,
            timeout=3,
        )


class DesktopBus:
    def __init__(self):
        DBusGMainLoop(set_as_default=True)
        self.bus = dbus.SessionBus()
        self.dirty = True
        self.menu = []
        self.menu_target = None
        self.notices = self.tray = None
        for name, attr, cls in [(NOTIFY, "notices", Notices), (WATCH, "tray", Watcher)]:
            if (
                self.bus.request_name(name, dbus.bus.NAME_FLAG_DO_NOT_QUEUE)
                == dbus.bus.REQUEST_NAME_REPLY_PRIMARY_OWNER
            ):
                setattr(self, attr, cls(self.bus, self.changed))

    def changed(self):
        self.dirty = True

    def poll(self):
        if self.notices:
            self.notices.expire()
        if not self.dirty:
            return None
        self.dirty = False
        tray = (
            [
                {k: r[k] for k in ("id", "name", "icon", "menuOnly")}
                for r in self.tray.items.values()
                if r["status"] != "Passive"
            ]
            if self.tray
            else []
        )
        latest = self.notices.rows.get(self.notices.latest) if self.notices else None
        toast = (
            dict(title=latest["name"], detail=latest["detail"], kind="desktop")
            if latest
            else {}
        )
        return dict(
            notices=self.notices.snapshot() if self.notices else [],
            toast=toast,
            tray=tray,
            trayMenu=self.menu,
        )

    def perform(self, op, target, value):
        if op == "tray" and self.tray:
            self.tray.activate(target, value == "menu")
        elif op in ("tray-menu", "tray-entry") and self.tray:
            row = self.tray.items.get(target)
            if not row or not row["menu"] or row["menu"] == "/NO_DBUSMENU":
                if op == "tray-menu":
                    self.tray.activate(target, True)
                return
            api = dbus.Interface(
                self.bus.get_object(row["owner"], row["menu"], introspect=False),
                "com.canonical.dbusmenu",
            )
            if op == "tray-menu":
                self.menu_target = target
                self.menu = []
                self.changed()

                def layout(revision, tree):
                    if self.menu_target != target:
                        return
                    result = []

                    def visit(children, prefix=""):
                        for number, props, nested in children:
                            if len(result) >= 128 or not props.get("visible", True):
                                continue
                            label = str(props.get("label", "")).replace("_", "")
                            if nested:
                                visit(nested, prefix + label + " › ")
                            elif label:
                                result.append(
                                    dict(
                                        id=int(number),
                                        name=prefix + label,
                                        enabled=bool(props.get("enabled", True)),
                                    )
                                )

                    visit(tree[2])
                    self.menu = result
                    self.changed()

                api.GetLayout(
                    dbus.Int32(0),
                    dbus.Int32(4),
                    dbus.Array(["label", "visible", "enabled"], signature="s"),
                    reply_handler=layout,
                    error_handler=lambda _: None,
                    timeout=3,
                )
            elif self.menu_target == target and any(
                str(e["id"]) == value and e["enabled"] for e in self.menu
            ):
                api.Event(
                    dbus.Int32(int(value)),
                    "clicked",
                    dbus.String("", variant_level=1),
                    dbus.UInt32(0),
                    reply_handler=lambda: None,
                    error_handler=lambda _: None,
                    timeout=3,
                )
        elif self.notices:
            if op == "note-hide":
                self.notices.latest = None
                self.changed()
            elif op == "notes-clear":
                for n in list(self.notices.rows):
                    self.notices.close(n, 2)
            elif target.startswith("linux-note-") and target[11:].isdecimal():
                n = int(target[11:])
                if op == "note-dismiss":
                    self.notices.close(n, 2)
                elif op == "note-action":
                    self.notices.action(n, value)
