#!/usr/bin/python3
"""Desktop applications in the existing Gamescope session. JSON-lines IPC.

GIO owns desktop-entry precedence, visibility, localization and Exec expansion.
Window control is restricted to observed local XRes clients; it never signals a
process or borrows the game's save/exit policy. Launches use session Xwayland.
"""
import argparse
import base64
import ctypes as c
import json
import os
from collections import deque
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import select
import shlex
import re
import sys
import subprocess
import tempfile
import time
# Software updates carry this controller beside the shell. Shared input/window
# primitives remain the installed session integration (also used by games).
sys.path.append('/var/opt/traineros/integrations')
from overlay_support import X11, identity
from keyboard_input import KeyboardWriter


def emit(event, **data):
    print(json.dumps(dict(event=event, **data), ensure_ascii=False), flush=True)


def steam_game_id(app):
    try:
        command=shlex.split(app.get_commandline() or '')
        if not command:return ''
        executable=Path(command[0]).name
        if executable!='steam' and not (executable=='flatpak' and 'run' in command and 'com.valvesoftware.Steam' in command):return ''
        for argument in command[1:]:
            match=re.fullmatch(r'steam://(?:rungameid|run)/([1-9][0-9]{0,9})/?',argument)
            if match:return 'steam:'+match[1]
    except ValueError:pass
    return ''


def catalogue(Gio):
    result = {}
    for app in Gio.AppInfo.get_all():
        if not hasattr(app, 'get_startup_wm_class') or not app.should_show():
            continue
        app_id = app.get_id()
        if not app_id or app.get_boolean('Terminal'):
            continue  # A terminal host is a separate integration, not a hidden failed launch.
        if app_id in ('org.traineros.TrainerOS.desktop','art.abysstail.octofox.desktop-preview.desktop') or app_id.startswith(('traineros', 'armada-return-', 'armada-installer')):
            continue
        icon = app.get_icon()
        icon_name = icon.get_names()[0] if isinstance(icon,Gio.ThemedIcon) and icon.get_names() else (
            icon.get_file().get_path() if isinstance(icon,Gio.FileIcon) else '')
        result[app_id] = (app, dict(id=app_id, name=app.get_display_name(),
            description=app.get_description() or '', icon=icon_name or '',
            newWindow='new-window' in (app.list_actions() or []),
            startupClass=app.get_startup_wm_class() or '',gameId=steam_game_id(app)))
    # The Home button always resolves against the active, rollback-safe Software tree.
    ship = Path(__file__).resolve().parents[1] / 'ship-home'
    ship_id = 'art.abysstail.octofox.ship-home.desktop'
    installed = result.get(ship_id)
    if (ship/'ship-home').is_file() and not (installed and installed[0].get_boolean('X-OctoFox-Ship-Development')):
        from gi.repository import GLib
        entry = GLib.KeyFile()
        entry.set_string('Desktop Entry', 'Type', 'Application')
        entry.set_string('Desktop Entry', 'Name', 'OctoFox Ship Home')
        launcher = str(ship/'launch.py')
        quoted = ''.join(chr(92) + ch if ch in ('"', chr(92), '$', chr(96)) else ch for ch in launcher)
        entry.set_string('Desktop Entry', 'Exec', '/usr/bin/python3 "' + quoted.replace('%', '%%') + '"')
        app = Gio.DesktopAppInfo.new_from_keyfile(entry)
        if app:
            result[ship_id] = (app, dict(id=ship_id, name=app.get_name(), description='Your personal ship',
                icon='applications-games', newWindow=False, startupClass='', gameId=''))
    return result


def browser_identity(app_id, record):
    desktop_id=app_id.removesuffix('.desktop')
    if desktop_id.casefold() in [value.casefold() for value in record['classes']]:return True
    # Flatpak Firefox may expose Navigator/firefox instead of its desktop ID.
    # Its sandbox records the actual application ID independently of window titles.
    try:
        import configparser
        info=configparser.ConfigParser()
        info.read_string((Path('/proc')/str(record['pid'])/'root/.flatpak-info').read_text()[:16384])
        return info.get('Application','name',fallback='')==desktop_id
    except (OSError,ValueError,configparser.Error):return False


class Windows:
    def __init__(self):
        self.x = X11()
        class Attributes(c.Structure):
            _fields_ = [('x',c.c_int),('y',c.c_int),('width',c.c_int),('height',c.c_int),
                ('border_width',c.c_int),('depth',c.c_int),('visual',c.c_void_p),('root',c.c_ulong),
                ('klass',c.c_int),('bit_gravity',c.c_int),('win_gravity',c.c_int),('backing_store',c.c_int),
                ('backing_planes',c.c_ulong),('backing_pixel',c.c_ulong),('save_under',c.c_int),
                ('colormap',c.c_ulong),('map_installed',c.c_int),('map_state',c.c_int),
                ('all_event_masks',c.c_long),('your_event_mask',c.c_long),('do_not_propagate_mask',c.c_long),
                ('override_redirect',c.c_int),('screen',c.c_void_p)]
        self.Attributes = Attributes
        self.x.x.XGetWindowAttributes.argtypes = [c.c_void_p,c.c_ulong,c.POINTER(Attributes)]
        for name in ('XMapWindow', 'XRaiseWindow'):
            getattr(self.x.x, name).argtypes = [c.c_void_p, c.c_ulong]

    def all(self):
        x = self.x
        root, parent, children, count = c.c_ulong(), c.c_ulong(), c.POINTER(c.c_ulong)(), c.c_uint()
        found = set(x.prop(x.root, '_NET_CLIENT_LIST'))
        if x.x.XQueryTree(x.display, x.root, c.byref(root), c.byref(parent), c.byref(children), c.byref(count)):
            try: found.update(children[:count.value])
            finally:
                if children: x.x.XFree(children)
        result = {}
        for window in found:
            try:
                pid = x.pid(window)
                if pid <= 1 or (Path('/proc') / str(pid)).stat().st_uid != os.getuid(): continue
                # Exclude supporting/input-only windows. Dialogs with no title are
                # subsequently associated through WM_TRANSIENT_FOR.
                title = x.prop(window, '_NET_WM_NAME') or x.prop(window, 'WM_NAME')
                classes = x.prop(window, 'WM_CLASS')
                if not isinstance(classes, bytes): classes = b''
                transient = next(iter(x.prop(window, 'WM_TRANSIENT_FOR')), 0)
                if not title and not transient: continue
                attributes = self.Attributes()
                if not x.x.XGetWindowAttributes(x.display,window,c.byref(attributes)): continue
                # Games need not advertise WM_DELETE_WINDOW. Input-only and
                # override-redirect/tool windows must still never become apps.
                if attributes.klass != 1 or attributes.override_redirect: continue
                kinds=x.prop(window,'_NET_WM_WINDOW_TYPE')
                if kinds and not transient and not any(x.atom(name) in kinds for name in
                    ('_NET_WM_WINDOW_TYPE_NORMAL','_NET_WM_WINDOW_TYPE_DIALOG')): continue
                result[window] = dict(pid=pid, start=identity(pid),
                    classes=classes.decode(errors='replace').strip('\0').split('\0'),
                    transient=transient, mapped=attributes.map_state==2)
            except (OSError, ValueError): pass
        return result

    def valid(self, window, record):
        try:
            return self.x.pid(window) == record['pid'] and identity(record['pid']) == record['start']
        except OSError: return False

    def map(self, windows, visible):
        # Parents before dialogs; never resurrect a window the app hid itself.
        ordered=sorted(windows.items(),key=lambda item:bool(item[1]['transient']))
        for window, record in ordered:
            if visible and not record.get('restore',True):continue
            if self.valid(window, record):
                (self.x.x.XMapWindow if visible else self.x.x.XUnmapWindow)(self.x.display, window)
                if visible: self.x.x.XRaiseWindow(self.x.display, window)
        self.x.x.XFlush(self.x.display)

    def close(self, window, record):
        # Ordinary WM_DELETE only. In particular do not call the emulator helper's
        # close(), whose supported runtimes have special signal/confirmation rules.
        x = self.x
        if not self.valid(window, record) or x.atom('WM_DELETE_WINDOW') not in x.prop(window, 'WM_PROTOCOLS'):
            return False
        class Data(c.Union):
            _fields_ = [('l', c.c_long * 5), ('b', c.c_char * 20)]
        class Message(c.Structure):
            _fields_ = [('type', c.c_int), ('serial', c.c_ulong), ('send_event', c.c_int),
                        ('display', c.c_void_p), ('window', c.c_ulong), ('message_type', c.c_ulong),
                        ('format', c.c_int), ('data', Data)]
        class Event(c.Union):
            _fields_ = [('client', Message), ('pad', c.c_long * 24)]
        event = Event()
        event.client = Message(33, 0, True, x.display, window, x.atom('WM_PROTOCOLS'), 32, Data())
        event.client.data.l[0] = x.atom('WM_DELETE_WINDOW')
        x.x.XSendEvent.argtypes = [c.c_void_p, c.c_ulong, c.c_int, c.c_long, c.POINTER(Event)]
        ok = x.x.XSendEvent(x.display, window, False, 0, c.byref(event))
        x.x.XFlush(x.display)
        return bool(ok)


class Service:
    native_workspace = False

    def __init__(self, Gio, GLib, desktop=False):
        self.desktop = desktop
        self.Gio, self.GLib = Gio, GLib
        self.windows = self.window_backend()
        self.apps = catalogue(Gio)
        self.sessions = {}
        self.journal = Path(os.environ['XDG_RUNTIME_DIR'])/'traineros-apps-windows.json'
        self.current = ''
        self.last = None
        self.pending = None
        self.lease = None
        self.buffer = b''
        self.heartbeat = time.monotonic()
        self.settings_worker = ThreadPoolExecutor(max_workers=1)
        self.settings_job = None
        self.settings_changes = deque()
        self.settings_page = ''
        self.settings_previous = None
        self.settings_action_error = ""
        self.settings_next = 0.
        self.context = GLib.MainContext.default()
        self.monitor = Gio.AppInfoMonitor.get()
        self.monitor.connect('changed', self.catalogue_changed)
        self.restore_sessions()

    def window_backend(self):
        return Windows()

    def restore_sessions(self):
        try:
            if self.journal.is_symlink() or self.journal.stat().st_uid != os.getuid() or self.journal.stat().st_size > 1024*1024: return
            saved = json.loads(self.journal.read_text())
            windows = self.windows.all()
            for app_id, session in saved.items():
                root=session.get('root')
                if root:
                    try:
                        if identity(root[0])!=root[1]:root=None
                    except OSError:root=None
                matched = {int(w):dict(windows[int(w)],restore=r.get('restore',True)) for w,r in session['windows'].items()
                           if int(w) in windows and windows[int(w)]['pid']==r['pid'] and windows[int(w)]['start']==r['start']}
                if matched or root:
                    self.sessions[app_id] = dict(windows=matched,owners={(r['pid'],r['start']) for r in matched.values()},row=session['row'])
                    if root:self.sessions[app_id]['root']=root
                    self.windows.map(matched,False)
        except (OSError,ValueError,KeyError,TypeError): pass

    def save_sessions(self):
        saved = {app_id:dict(windows=session['windows'],row=session['row'],root=session.get('root')) for app_id,session in self.sessions.items()}
        fd, temporary = tempfile.mkstemp(prefix='.traineros-apps-', dir=self.journal.parent)
        try:
            with os.fdopen(fd,'w') as stream:
                json.dump(saved,stream);stream.flush();os.fsync(stream.fileno())
            os.replace(temporary,self.journal)
        finally:
            if os.path.exists(temporary): os.unlink(temporary)

    def catalogue_changed(self, *_):
        self.apps = catalogue(self.Gio); self.publish()

    def publish(self):
        rows = {key:value[1] for key,value in self.apps.items()}
        for app_id, session in self.sessions.items():
            if self.native_workspace:
                rows[app_id] = session['row']
            else:
                rows.setdefault(app_id, session['row'])
        emit('catalogue', rows=list(rows.values()))

    def scan(self):
        # Unmanaged desktop windows cannot become an owned app by discovery.
        # Launch captures its own before-set; restore_sessions scans at startup.
        windows = self.windows.all() if self.sessions or self.pending else {}
        for app_id, session in list(self.sessions.items()):
            root = session.get('root')
            root_alive = False
            if root:
                try: root_alive = identity(root[0]) == root[1]
                except OSError: pass
            session['windows'] = {w: dict(windows[w],restore=r.get('restore',True))
                                  for w, r in session['windows'].items()
                                  if w in windows and windows[w]['pid'] == r['pid'] and windows[w]['start'] == r['start']}
            # Include new windows/dialogs from the exact same application process,
            # plus direct transients. PID reuse must never inherit window ownership.
            descendants={}
            for w, r in windows.items():
                if not r['mapped']:continue
                owner=(r['pid'],r['start'])
                owned=owner in session['owners'] or r['transient'] in session['windows']
                if not owned:
                    if owner not in descendants:
                        descendants[owner]=(root_alive and self.windows.x.owns(w,*root)) or any(
                            self.windows.x.owns(w,pid,start) for pid,start in session['owners'])
                    owned=descendants[owner]
                if owned:
                    session['windows'][w] = dict(r,restore=True)
                    session['owners'].add((r['pid'],r['start']))
                    if app_id != self.current: self.windows.map({w:r},False)
            if session.get('activate_when_ready') and session['windows']:
                self.activate(app_id)
            if app_id==self.current and session['windows']:
                if any(r['mapped'] for r in session['windows'].values()):
                    session.pop('hidden_since',None)
                    for r in session['windows'].values():r['restore']=r['mapped']
                elif not root:
                    # The application's own Minimize button is also a return to
                    # the shell. Allow a short window-replacement transition;
                    # retain the last visible set for Quick Apps restoration.
                    since=session.setdefault('hidden_since',time.monotonic())
                    if time.monotonic()-since>=.35:
                        self.current='';self.release();emit('shell')
            if not session['windows'] and not root_alive:
                del self.sessions[app_id]
                if self.current == app_id:
                    self.current = ''; self.release(); emit('shell')
        if self.pending:
            app_id, before, pids, deadline, reuse_browser = self.pending
            app, row = self.apps[app_id]
            candidates = {}
            for w, r in windows.items():
                if not r['mapped']: continue
                owned = any(self.windows.x.owns(w, pid, start) for pid, start in pids)
                matches = (row['startupClass'] and row['startupClass'] in r['classes']) or (reuse_browser and browser_identity(app_id,r))
                # An explicit URL launch may reuse the default browser's window.
                # Keep its observed process identity; never adopt it on idle scans.
                reused = reuse_browser and matches and w in before and before[w]['pid']==r['pid'] and before[w]['start']==r['start']
                if (w not in before and (owned or matches)) or reused:
                    candidates[w] = r
            if candidates:
                owners = {(r['pid'], r['start']) for r in candidates.values()}
                self.sessions[app_id] = dict(windows=candidates, owners=owners, row=row)
                self.pending = None
                self.activate(app_id)
            elif time.monotonic() > deadline:
                self.pending = None
                self.release()
                emit('error', message='The application did not provide a manageable window. It may already be open in another session.')
        state = dict(current=self.current, running=list(self.sessions), launching=self.pending[0] if self.pending else '')
        # Window replacement/dialogs can change without changing the app IDs.
        # Persist those identities too so reconnect restores the current windows.
        journal=json.dumps({key:value['windows'] for key,value in self.sessions.items()},sort_keys=True)
        if state != self.last or journal != getattr(self,'last_windows',None):
            self.save_sessions();self.last_windows=journal
        if state != self.last:
            self.last = state; emit('state', **state)

    def activate(self, app_id):
        if app_id not in self.sessions: return
        session = self.sessions[app_id]
        session.pop('hidden_since',None)
        installer=session.get('root')
        if installer and not session['windows']:
            # Wine may spend minutes preparing a new prefix before creating its
            # first window. Keep the shell and Cancel reachable until then.
            session['activate_when_ready'] = True
            return
        session.pop('activate_when_ready',None)
        if self.lease and getattr(self.lease,'installer',None)!=installer:self.release()
        self.acquire(installer)
        for other, session in self.sessions.items():
            if other != app_id: self.windows.map(session['windows'], False)
        self.windows.map(self.sessions[app_id]['windows'], True)
        self.current = app_id
        session = self.sessions[app_id]
        pid = session['root'][0] if session.get('root') else next(iter(session['windows'].values()))['pid']
        emit('foreground', id=app_id, pid=pid)

    def acquire(self, installer=None):
        if self.desktop:
            return  # The desktop compositor owns input and window switching.
        if self.lease is None:
            from apps_input import Lease
            self.lease = Lease(installer)

    def release(self):
        self.close_keyboard_output()
        if self.lease:
            self.lease.close(); self.lease = None

    def close_keyboard_output(self):
        output=getattr(self,'keyboard_output',None)
        if output:output.close();self.keyboard_output=None

    def keyboard_focus(self):
        session=self.sessions.get(self.current)
        if not session:return False
        active=self.windows.x.active()
        record=session['windows'].get(active)
        return bool(record and self.windows.valid(active,record))

    def poll_settings(self):
        if self.settings_job:
            if not self.settings_job.done(): return
            try: data=self.settings_job.result()
            except Exception as error:
                data={'error':str(error)[:200]}
                if self.settings_job_mutation and self.settings_job_page == self.settings_page:
                    self.settings_action_error=data['error']
            if self.settings_action_error and self.settings_job_page == self.settings_page:
                data['error']=self.settings_action_error
            data['page']=self.settings_job_page
            if self.settings_job_page==self.settings_page and data!=self.settings_previous:
                emit('linux-settings',state=data)
                self.settings_previous=data
            self.settings_job=None
        if not self.settings_changes and (not self.settings_page or time.monotonic()<self.settings_next):return
        from linux_settings import apply,read
        page,mutation=self.settings_changes.popleft() if self.settings_changes else (self.settings_page,None)
        def task():
            if mutation:apply(page,*mutation,self.Gio)
            return read(page,self.Gio)
        self.settings_job_mutation=bool(mutation)
        if mutation and page==self.settings_page:
            self.settings_action_error=""
            pending=dict(self.settings_previous or {},page=page,busy=True)
            pending.pop('error',None)
            emit('linux-settings',state=pending)
            self.settings_previous=pending
        self.settings_job_page=page
        self.settings_next=time.monotonic()+3
        self.settings_job=self.settings_worker.submit(task)

    def command(self, message):
        op, app_id = message.get('command'), message.get('id', '')
        if op=='linux-settings':
            page=message.get('page','')
            if page not in ('','sound-devices','default-apps','power-profiles','autostart','portal-access','linux-users','storage-devices','system-proxy'):return
            if page!=self.settings_page:
                self.settings_previous=None
                self.settings_action_error=""
            self.settings_page=page
            self.settings_next=0.
            if page and message.get('op')!='read':
                if len(self.settings_changes)>=16: raise ValueError('Wait for pending settings changes.')
                self.settings_changes.append((page,(message.get('op'),message.get('target',''),message.get('value',''))))
            self.poll_settings()
            return
        if op == 'keyboard-close':
            self.close_keyboard_output()
            if self.lease and self.lease.keyboard:self.lease.resume()
            return
        if op == 'keyboard-input':
            if self.lease and self.lease.keyboard and self.keyboard_focus():
                record=self.sessions[self.current]['windows'][self.windows.x.active()]
                root=(record['pid'],record['start'])
                if getattr(self,'keyboard_output',None) and self.keyboard_output.root!=root:self.close_keyboard_output()
                if not getattr(self,'keyboard_output',None):self.keyboard_output=KeyboardWriter(root)
                self.keyboard_output.apply(message)
            return
        if op == 'watch-installer':
            # The shell owns ProcessService and the subreaper. This service owns
            # only windows/input, and never executes a supplied command.
            pid = int(message['pid'])
            proc = Path('/proc') / str(pid)
            if pid <= 1 or proc.stat().st_uid != os.getuid():
                raise ValueError('Installer process is unavailable.')
            command = (proc/'cmdline').read_bytes().split(b'\0')
            # Emulator setup is a direct QProcess child of this helper's shell.
            # Do not adopt unrelated native windows merely because the UID matches.
            parent = int((proc/'stat').read_text().rsplit(')', 1)[1].split()[1])
            if b'/var/opt/traineros/pc/launch.py' not in command and parent != os.getppid():
                raise ValueError('This is not a managed game installer or emulator setup.')
            app_id = 'traineros-pc-installer'
            row = dict(id=app_id, name=message.get('title', 'Game installer')[:96],
                       description='Game installation', icon='package-x-generic', startupClass='')
            self.sessions[app_id] = dict(windows={}, owners=set(), row=row, root=(pid,identity(pid)))
            self.publish(); self.activate(app_id)
        elif op == 'resume-installer': self.activate('traineros-pc-installer')
        elif op == 'finish-installer':
            session = self.sessions.pop('traineros-pc-installer', None)
            if session:
                if self.current == 'traineros-pc-installer':
                    self.current = ''; self.release(); emit('shell')
                self.publish()
        elif op == 'ping':
            self.heartbeat = time.monotonic()
            if self.lease: self.lease.ping()
        elif op == 'refresh': self.apps = catalogue(self.Gio); self.publish()
        elif op in ('launch', 'open-file', 'open-url', 'new-window') and not self.pending:
            uris = []
            if op in ('open-file', 'open-url'):
                from urllib.parse import urlsplit
                uri = message.get('url', '')
                parsed = urlsplit(uri)
                if op == 'open-url':
                    if parsed.scheme != 'https' or not parsed.hostname or parsed.username is not None or parsed.password is not None:
                        raise ValueError('Unsupported browser address.')
                    handler = self.Gio.AppInfo.get_default_for_uri_scheme('https')
                else:
                    if parsed.scheme not in ('file', 'smb', 'sftp', 'ftp', 'dav', 'davs') or parsed.password:
                        raise ValueError('Unsupported file location.')
                    content_type, uncertain = self.Gio.content_type_guess(parsed.path, None)
                    # A desktop entry is a document here, never an instruction to execute.
                    if content_type == 'application/x-desktop': content_type = 'text/plain'
                    handler = self.Gio.AppInfo.get_default_for_type(content_type, parsed.scheme != 'file')
                if handler is None: raise ValueError('No installed application can open this file type.')
                app_id = handler.get_id()
                if app_id not in self.apps: self.apps = catalogue(self.Gio)
                uris = [uri]
            elif op=='launch' and app_id in self.sessions: self.activate(app_id); return
            if app_id not in self.apps: raise ValueError('This application is no longer installed.')
            if self.apps[app_id][1].get('gameId'):
                raise ValueError('Open this game through OctoFox OS game controls.')
            self.acquire()
            app = self.apps[app_id][0]
            pids = []
            before = self.windows.all()
            context = self.Gio.AppLaunchContext()
            if op == 'launch' and app_id == 'art.abysstail.octofox.ship-home.desktop' and message.get('ship_key'):
                context.setenv('OCTOFOX_SHIP_LAUNCH', message['ship_key'])
                if self.desktop: context.setenv('OCTOFOX_DESKTOP_SESSION', '1')
            # Classic sessions track X11 clients. Sway also tracks native Wayland clients.
            if not self.native_workspace:
                context.setenv('QT_QPA_PLATFORM', 'xcb')
                context.setenv('GDK_BACKEND', 'x11')
                context.setenv('SDL_VIDEODRIVER', 'x11')
                context.setenv('MOZ_ENABLE_WAYLAND', '0')
                context.unsetenv('WAYLAND_DISPLAY')
            else:
                for name in ('QT_QPA_PLATFORM', 'GDK_BACKEND', 'SDL_VIDEODRIVER', 'MOZ_ENABLE_WAYLAND'):
                    context.unsetenv(name)
            context.unsetenv('QT_QUICK_BACKEND'); context.unsetenv('QT_SCALE_FACTOR')
            def started(info, pid, data):
                try: pids.append((pid, identity(pid)))
                except OSError: pass
            try:
                flags = self.GLib.SpawnFlags.SEARCH_PATH | self.GLib.SpawnFlags.STDOUT_TO_DEV_NULL
                if op=='new-window':
                    if not self.native_workspace or 'new-window' not in (app.list_actions() or []):
                        raise ValueError('This app does not offer a new-window action.')
                    app.launch_action('new-window',context)
                else: app.launch_uris_as_manager(uris, context, flags, None, None, started, None)
            except Exception:
                self.release(); raise
            if op in ('open-url', 'open-file') and app_id in self.sessions and self.sessions[app_id]['windows']:
                # The handler may reuse an already tracked window for another document.
                # Restore that owned session instead of waiting for a new X11 window.
                self.activate(app_id)
            else:
                self.pending = (app_id, before, pids, time.monotonic() + 20, op == 'open-url')
        elif op == 'controls' and self.current and self.lease:
            self.lease.open(); emit('controls')
        elif op == 'resume' and self.lease: self.lease.resume()
        elif op == 'minimize':
            self.scan()  # Capture a just-opened dialog before hiding its parent.
            if self.current in self.sessions: self.windows.map(self.sessions[self.current]['windows'], False)
            self.current = ''; self.release(); emit('shell')
        elif op == 'close' and app_id in self.sessions:
            self.activate(app_id)
            if self.lease: self.lease.resume()
            session = self.sessions[app_id]
            # Ask one top-level window; a save dialog must remain visible and
            # cancellation must leave the session running. No kill escalation.
            active = self.windows.x.active()
            top = [w for w, r in session['windows'].items() if not r['transient']]
            window = active if active in top else next((w for w in top if self.windows.x.atom('WM_DELETE_WINDOW') in self.windows.x.prop(w, 'WM_PROTOCOLS')), 0)
            if not window or not self.windows.close(window, session['windows'][window]):
                raise ValueError('Close this application using its own menu.')

    def run(self):
        self.publish(); emit('ready')
        next_scan = 0
        try:
            while time.monotonic() - self.heartbeat < 4:
                while self.context.pending(): self.context.iteration(False)
                if select.select([sys.stdin], [], [], .05)[0]:
                    data = os.read(sys.stdin.fileno(), 8192)
                    if not data: break
                    self.buffer += data
                    if len(self.buffer) > 65536: break
                    while b'\n' in self.buffer:
                        line, self.buffer = self.buffer.split(b'\n', 1)
                        try: self.command(json.loads(line))
                        except Exception as error: emit('error', message=str(error)[:240])
                if time.monotonic() >= next_scan:
                    self.poll_settings()
                    self.scan(); next_scan = time.monotonic() + .2
                if self.lease:
                    self.lease.poll(emit)
                    if self.lease.keyboard and not self.keyboard_focus():
                        self.lease.resume();emit('keyboard-closed')
                    if not self.lease.keyboard:self.close_keyboard_output()
        finally:
            self.release()
            # A shell/helper crash must not leave live applications inaccessible.
            # Never terminate them: restore all tracked windows for recovery.
            self.disconnect_windows()

    def disconnect_windows(self):
        for session in self.sessions.values(): self.windows.map(session['windows'], True)


def same_process(pid, owner):
    if pid != owner[0]:
        return False
    try:
        return identity(pid) == owner[1]
    except (OSError, IndexError):
        return False


def window_thumbnail(handle, width, height):
    """Only capture the compositor's own toplevel. Never fall back to a screen crop."""
    scale = min(1., 320 / max(1, width), 192 / max(1, height))
    try:
        image = subprocess.run(
            ['grim', '-T', handle, '-s', f'{scale:.5f}', '-t', 'png', '-l', '2', '-'],
            stdin=subprocess.DEVNULL, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL,
            timeout=1.25, check=True).stdout
    except (OSError, subprocess.SubprocessError):
        return ''
    if not image.startswith(b'\x89PNG\r\n\x1a\n') or len(image) > 320 * 1024:
        return ''
    return 'data:image/png;base64,' + base64.b64encode(image).decode('ascii')


class WorkspaceService(Service):
    native_workspace = True

    def window_backend(self):
        from desktop_devices import DisplayPreview, DisplayMirror
        from sway_workspace import SwayWorkspace
        self.preview = DisplayPreview()
        self.mirror = DisplayMirror()
        self.desktop_bus = None
        if os.environ.get("OCTOFOX_OWN_SEAT")=="1" or os.environ.get("OCTOFOX_PRIVATE_ACTIVATION")=="1":
            from desktop_bus import DesktopBus
            self.desktop_bus=DesktopBus()
        self.thumbnail_worker = ThreadPoolExecutor(max_workers=2)
        self.device_page = False
        self.device_refresh = 0.0
        return SwayWorkspace()

    def restore_sessions(self):
        # The compositor retains windows and layout across shell restarts.
        self.thumbnails = {}
        self.view_keys = {}
        self.shell_view = None
        self.last_layout = None

    def request_thumbnail(self, target, token):
        from sway_workspace import SwayWorkspace
        if not token:
            for _, _, job in self.thumbnails.values():
                job.cancel()
            self.thumbnails.clear()
            return
        if self.windows.single or not target.isdecimal() or len(target)>18 or len(token)>64:
            return
        wid=int(target)
        if wid not in self.view_keys or (wid not in self.thumbnails and len(self.thumbnails)>=16):
            return
        view=self.windows.all().get(wid)
        if not view or not SwayWorkspace.ordinary(view):
            return
        handle=view.get('foreign_toplevel_identifier')
        if not handle:
            return
        previous=self.thumbnails.get(wid)
        if previous and previous[0]==handle:
            job=previous[2]
        else:
            rect=view.get('rect') or {}
            job=self.thumbnail_worker.submit(window_thumbnail,handle,rect.get('width',0),rect.get('height',0))
        self.thumbnails[wid]=(handle,token,job)

    def poll_thumbnails(self, windows):
        # Bound each burst well below the shell's JSON-lines receive limit.
        budget=768*1024
        for wid,(handle,token,job) in list(self.thumbnails.items()):
            if not job.done():
                continue
            del self.thumbnails[wid]
            if self.windows.single or windows.get(wid,{}).get('foreign_toplevel_identifier')!=handle:
                continue
            if not job.cancelled() and not job.exception() and job.result():
                image=job.result()
                emit('window-preview',id=str(wid),request=token,image=image)
                budget-=len(image)
                if budget<=0:
                    break

    def disconnect_windows(self):
        self.thumbnail_worker.shutdown(wait=False,cancel_futures=True)
        self.mirror.stop()
        self.windows.disconnect()

    def activate(self, app_id):
        windows = self.sessions[app_id]['windows']
        if not windows:
            return
        window = next(iter(windows))
        # Restore parked rooms before explicit focus. A later shell restore
        # must not reselect whichever tile was active when leaving Workspace.
        if self.windows.hidden:
            self.windows.group(True)
        if self.windows.locations.get(window, ('',))[0] == '__i3_scratch':
            self.windows.request(window,'scratchpad show')
        self.windows.request(window, 'focus')
        self.current = app_id
        emit('foreground', id=app_id, pid=windows[window].get('pid', 0))

    def command(self, message):
        op = message.get('command')
        if op == 'workspace':
            try:
                action=message.get('action')
                target=message.get('target',''); value=message.get('value','')
                if action in ('tray','tray-menu','tray-entry','note-action','note-dismiss','notes-clear','note-hide'):
                    if self.desktop_bus:self.desktop_bus.perform(action,target,value)
                elif action=='window-preview':
                    self.request_thumbnail(target,value)
                elif action=='choose-window':
                    if not target.isdecimal() or int(target) not in self.view_keys:
                        raise ValueError("That window has closed.")
                    wid=int(target)
                    if self.windows.hidden:
                        self.windows.group(True)
                    self.windows.perform("focus",target)
                    emit("foreground",id=self.view_keys[wid],pid=self.windows.all().get(wid,{}).get("pid",0))
                elif action=='shortcut-capture':
                    from sway_workspace import run
                    run('mode "octofox-shortcut"' if value=='start' else 'mode "default"')
                    self.capture_deadline=time.monotonic()+12 if value=='start' else 0
                elif action=='device-page':
                    self.device_page=value=='open'; self.device_refresh=0
                elif action=='display-mirror':
                    if self.preview.active(): raise ValueError('Confirm the current preview first.')
                    self.mirror.start(target,value,self.windows.outputs); self.device_refresh=0
                elif action=='display-extend':
                    self.mirror.stop(forget=True); self.device_refresh=0
                elif action=='display-fit':
                    if self.windows.single or self.windows.mode != 'workspace':
                        raise ValueError('Switch to Desktop to fit windows.')
                    if self.mirror.process and not self.mirror.kept: raise ValueError('Confirm the mirror first.')
                    self.preview.apply(target,{'fit':True})
                    self.fit_preview=True
                    self.last_snapshot=None
                elif action=='display-preview':
                    if self.mirror.process and not self.mirror.kept: raise ValueError('Confirm the mirror first.')
                    self.preview.apply(target,json.loads(value)); self.device_refresh=0
                elif action in ('display-keep','display-revert'):
                    if self.mirror.process and not self.mirror.kept:
                        if action=='display-keep': self.mirror.keep()
                        else: self.mirror.stop()
                    else: self.preview.finish(action=='display-keep')
                    self.device_refresh=0
                elif action=='input':
                    from desktop_devices import set_input
                    opt,val=json.loads(value)
                    set_input(target,opt,val); self.device_refresh=0
                else:
                    if getattr(self,'fit_preview',False) and (action=='mode' or (action=='profile' and value!='desktop')):
                        self.preview.finish(False)
                    self.windows.perform(action,target,value)
            except (ValueError, OSError, subprocess.SubprocessError) as error:
                emit('workspace-error', message=str(error)[:180])
            return
        if op in ('minimize', 'close', 'resume'):
            if op == 'minimize':
                group=self.sessions.get(message.get('id') or self.current,{})
                for wid in group.get('windows',{}):self.windows.request(wid, 'move scratchpad')
                emit('shell')
            else:
                key = message.get('id') or self.current
                if key in self.sessions:
                    if op == 'resume':
                        self.activate(key)
                    else:
                        windows = self.sessions[key]['windows']
                        if windows:
                            self.windows.request(next(iter(windows)), 'kill')
            return
        super().command(message)

    def scan(self):
        from sway_workspace import SHELL_APP
        if getattr(self,'desktop_bus',None):
            status=self.desktop_bus.poll()
            if status is not None:emit('desktop-status',state=status)
        if getattr(self,'capture_deadline',0) and time.monotonic() >= self.capture_deadline:
            from sway_workspace import run
            run('mode "default"')
            self.capture_deadline=0
        windows = self.windows.all()
        if self.thumbnails: self.poll_thumbnails(windows)
        if hasattr(self,'mirror'): self.mirror.poll(self.windows.outputs)
        if getattr(self,'device_page',False) and time.monotonic() >= self.device_refresh:
            from desktop_devices import devices,monitors
            self.device_refresh=time.monotonic()+1
            try:
                state=dict(monitors=monitors(), inputs=devices(), mirror=self.mirror.state(), preview=self.preview.active() or (self.mirror.ready and not self.mirror.kept))
                if state != getattr(self,'device_state',None):
                    self.device_state=state;emit('desktop-devices',devices=state)
            except (OSError,ValueError,subprocess.SubprocessError) as error:emit('workspace-error',message=str(error)[:160])
        if self.windows.hotkeys:
            keys,self.windows.hotkeys=self.windows.hotkeys,[]
            for key in keys:
                try:
                    if key=='logout': emit('logout-requested')
                    elif key=='toggle' and self.windows.mode=='workspace' and not self.windows.single:
                        # Navigate with the shell so tiles never cover other tabs.
                        emit('workspace-toggle')
                    else: self.windows.perform(key)
                except (ValueError,subprocess.SubprocessError,OSError) as error:
                    emit('workspace-error',message=str(error)[:180])
            windows=self.windows.all()
        if getattr(self,'fit_preview',False) and not self.preview.active():
            self.fit_preview=False
            self.last_snapshot=None
        if windows is getattr(self, 'last_snapshot', None) and not self.pending:
            return
        self.last_snapshot = windows
        try:
            self.windows.arrange_new_windows(windows)
        except (ValueError, OSError, subprocess.SubprocessError) as error:
            emit('workspace-error',message=str(error)[:180])
        layout = self.windows.state()
        if getattr(self,'fit_preview',False):
            layout['fitPreview']=True
        if layout != self.last_layout:
            self.last_layout=layout
            emit('workspace', layout=layout)
        old_rows = {k: v['row'] for k, v in self.sessions.items()}
        installer = self.sessions.get('traineros-pc-installer')
        sessions = {}
        if installer:
            sessions['traineros-pc-installer'] = dict(installer, windows={})
        keys = {}
        current = ''
        self.shell_view = None
        previous_primary = {key: wid for wid, key in self.view_keys.items()
                            if wid in windows and key in self.apps}
        installed = {}
        for key, (_, row) in self.apps.items():
            for tag in (key.removesuffix('.desktop'), row.get('startupClass')):
                if tag:
                    installed[tag.casefold()] = key
        launch_view = None
        pending = self.pending
        for wid, view in windows.items():
            props = view.get('window_properties') or {}
            app = view.get('app_id') or props.get('class') or ''
            if app == SHELL_APP:
                self.shell_view = wid
                continue
            pid = view.get('pid')
            installed_key = installed.get(app.casefold())
            key = self.view_keys.get(wid)
            if installed_key and previous_primary.get(installed_key, wid) == wid and installed_key not in sessions:
                key = installed_key
            if pending:
                requested, before, pids, _, allow_reuse = pending
                if (wid not in before or allow_reuse) and (installed_key == requested or
                        any(same_process(pid, owner) for owner in pids)):
                    key = requested
                    launch_view = wid
            if installer and same_process(pid, installer['root']):
                key = 'traineros-pc-installer'
            if not key or (key != 'traineros-pc-installer' and
                           (key in sessions or previous_primary.get(key, wid) != wid)):
                key = f'window:{wid}'
            row = self.apps[key][1] if key in self.apps else dict(
                id=key, name=view.get('name') or app or 'Window', icon='application-x-executable')
            if key == 'traineros-pc-installer':
                row = installer['row']
            session = sessions.setdefault(key, dict(row=dict(row, workspaceWindow=True, windowId=str(wid)), windows={}))
            session['windows'][wid] = view
            session['row']['minimized']=self.windows.locations.get(wid,('',))[0]=='__i3_scratch'
            keys[wid] = key
            if view.get('focused'):
                current = key
        groups = {}
        for wid, key in keys.items():
            app = self.windows.application(windows[wid]).casefold()
            if app:
                groups.setdefault(installed.get(app, app), []).append((wid, key))
        for app, members in groups.items():
            if app in self.apps:
                for _, key in members:
                    sessions[key]['row']['icon']=self.apps[app][1].get('icon') or 'application-x-executable'
            if len(members) < 2:
                continue
            leader = next((key for _, key in members if key == app), members[0][1])
            choices = [dict(id=str(wid), label=windows[wid].get('name') or app) for wid, _ in members]
            for _, key in members:
                sessions[key]['row'].update(groupChild=key != leader, windowChoices=choices)
        self.sessions, self.view_keys, self.current = sessions, keys, current
        if old_rows != {k: v['row'] for k, v in sessions.items()}:
            self.publish()
        if launch_view is not None:
            self.pending = None
            self.activate(keys[launch_view])
        elif pending and time.monotonic() > pending[3]:
            self.pending = None
            emit('error', message='The application did not open a desktop window.')
        state = dict(current=self.current, running=list(sessions), launching=self.pending[0] if self.pending else '')
        if state != self.last:
            if self.last and self.last['current'] and self.shell_view and windows[self.shell_view].get('focused') and not self.current:
                emit('shell')
            self.last = state
            emit('state', **state)


def main():
    import gi
    gi.require_version('Gio', '2.0')
    from gi.repository import Gio, GLib
    parser = argparse.ArgumentParser()
    parser.add_argument('--catalogue', action='store_true')
    parser.add_argument('--desktop', action='store_true')
    args = parser.parse_args()
    if args.catalogue:
        emit('catalogue', rows=[v[1] for v in catalogue(Gio).values()]); return
    backend = WorkspaceService if args.desktop and os.environ.get('OCTOFOX_WINDOW_MANAGER') == 'sway' else Service
    backend(Gio, GLib, args.desktop).run()


if __name__ == '__main__':
    try: main()
    except Exception as error:
        emit('error', message='Applications are unavailable: ' + type(error).__name__)
        raise SystemExit(1)
