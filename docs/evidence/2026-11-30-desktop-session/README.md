# OctoFox Desktop on PikaOS 4

First integration pass for [issue #281](https://github.com/EriArk/OctoFox-OS/issues/281).
The optional CMake flag `OCTOFOX_DESKTOP_SESSION=ON` installs a Wayland session
entry, a Sway configuration and the shell launcher into the selected prefix.
The runtime needs Sway (including swaymsg and swaynag), XWayland, util-linux
flock and the usual OctoFox shell dependencies. For display-manager discovery
use a system package with its session entry in the DM's Wayland session directory.
On this PC the installation went into a private staging prefix.

## Controls in this pass

Open Quick Apps from Home to focus a live window. Super+D switches between
Home and the last workspace. Super+2 opens Apps, Super+3 opens another
workspace, and Super+Shift+2/3 moves a window. Super+Shift+Space toggles
floating, and Super+arrow changes focus. Super+Home starts the shell after a
failed launch. Super+Shift+E asks for confirmation before ending the desktop
session. These are development defaults.

## Observations on 30 November 2026

The compiled Qt shell ran with a disposable local profile on a private D-Bus
and a Sway headless output with software rendering. A native Wayland foot,
GNOME Calculator and an XWayland xterm appeared together in the compositor
tree and the existing Quick Apps drawer. Choosing Calculator through the drawer
focused the same process and window. Moving foot to a third workspace and
floating xterm preserved both. After restarting the Qt shell all three kept
their compositor IDs, PIDs and workspace assignments. A full test session
exit followed by a new session launch also succeeded.

[Quick Apps](quick-apps.png) · [Tiled and floating applications](workspace.png)

KWin also accepted a native client on a private virtual Wayland output.
Its XWayland endpoint failed to initialize in this unprivileged test setup.
Sway is the provisional backend for the next integration work. Neither test
measures physical GPU performance or establishes proprietary NVIDIA support.

## Remaining acceptance

A physical GDM login/logout, return to the greeter, PAM screen lock, portals,
hotplug, multiple displays and GPU/handheld tests are still pending. The next
UI pass adds Apps → Workspace and group hide/restore over arbitrary OctoFox
tabs. The broader Settings and responsive UI requirements remain tracked
in the [desktop specification](../../OCTOFOX_DESKTOP_SESSION_RU.md).
