# Desktop session and window management

The test ran on Pika OS in a separate Sway 1.12 compositor with its own Wayland socket, D-Bus and OctoFox data directory. The host GNOME session stayed up.

## Windows and input

- Opened Foot and GNOME Calculator as Wayland clients and xterm as an XWayland client. Compared the three container IDs, PIDs and focused window before hiding the group and after restoring it.
- Exercised workspace creation, naming, moving a client, rejection of removing an occupied workspace, scratchpad minimize/restore, gaps and shortcut changes using Sway IPC.
- Used a virtual mouse to enter Apps → Workspace, open Manage windows, return to Home and open application actions on the clicked tile. Pressed Super+D twice using a virtual keyboard and observed the focused workspace switch to Home and back. Searched for MIME settings with a keyboard and opened Default apps with Enter.
- At 1280 × 720 the workspace reserved 146 logical pixels above native tiled clients and 69 below. The accessible shell controls include the workspace strip, Quick Apps and the footer. A fullscreen client can cover chrome. Floating windows retain their native minimum sizes.
- Created a second compositor output, previewed scale 1.5 and restored the previous scale. Waited for the 15-second preview to time out without input and verified the previous scale by reading Sway. The watchdog regression also closes the parent pipe and checks the rollback command. Physical docking and EDID/DRM hotplug remain separate checks.

[Workspace with three live clients](workspace.png) · [Application actions at the pointer](app-options.png)

## Regression checks

Qt interaction tests passed all 67 cases, including the two-process Ship Home avatar check against the installed Godot 4.7.2 runtime. The ship test reads the public skeleton pose before and after locomotion. The Apps suite passed all 23 cases. The pointer test covered real mouse and synthesized touch in the desktop and dedicated handheld policies. Python passed 25 application lifecycle tests, 12 desktop handoff tests and 7 desktop device/settings tests.

## Graphics and system services

Separate headless GLES sessions used the render nodes of the Intel UHD 630 and the GeForce GTX 1660 Ti Mobile. Qt reported Mesa 26.3.1 on Intel and NVIDIA 595.112.07 on the GeForce. Direct scanout, display-manager login and suspend/resume require physical-seat testing. AMD was unavailable.

The workstation exposed one audio output, two sources and handlers for five file/URI categories through the desktop settings providers. The shared settings providers could enumerate XDG startup entries and portal permissions on the development machine. The power-profile provider reported unavailable on this machine. The installed per-user Desktop Preview also opened its first-run wizard in a nested Wayland window. Killing only the isolated shell process restarted the shell while preserving all three native clients and their container IDs.

The independent test does not authenticate against the owner's PAM account or establish portal screen-sharing acceptance.

## Installing the independent session

Configure with `-DOCTOFOX_DESKTOP_SESSION=ON` and install to the target system prefix. Build dependencies include Qt and the development files for KDE LayerShellQt (tested with 6.7.4). Runtime packages include Sway, XWayland, LayerShellQt's Wayland plugin, swayidle, swaylock with the distribution's PAM configuration, D-Bus and the GTK/wlr desktop portals. Install wl-mirror for output duplication, AccountsService for local users, and the wlr portal with an interactive output chooser such as slurp for screen sharing. Install a distribution-supported Polkit agent for graphical authorization. The optional session entry appears as **OctoFox Desktop** in a Wayland-capable display manager. Selecting it at login leaves the other session entries available.

Start → Switch → Choose another session returns to the greeter after the shell's existing save/exit checks. The compositor reserves Super+L for locking, Super+Home for shell recovery and Super+Shift+E for the guarded logout request. Applications that declare a desktop-file new-window action expose it in their application menu.

To test from an existing graphical desktop, the installed libexec helper octofox-desktop/preview opens a nested session with a private D-Bus and separate XDG profile. On the development PC the launcher is **OctoFox Desktop Preview** (octofox-workspace).

## Displays, local accounts and desktop portals

- In Settings → Desktop & devices → Displays, moved OctoFox Home to the second 1280 × 720 output, confirmed there, then removed that output. Home returned to the surviving display. This choice controls the shell and its reserved edges.
- Compared frames from two independent Sway outputs with **wl-mirror** running. The downsampled 128 × 72 images agreed on all three colour channels. Exercised Keep, extended mode, restoration of the saved pair on restart, timeout without confirmation and target removal. The mirror window stays out of Quick Apps. HDR and adaptive sync use Sway’s per-output feature flags, current values and readback. The virtual outputs reported both unsupported. [Displays screenshot](displays.png)
- Under Accounts & communication → Linux users, the shared panel read the local user from AccountsService. A private D-Bus fixture exercised display-name editing, both directions of automatic login and permission denial. No host login policy was changed. A locked account or an existing automatic-login user blocks a conflicting enable request.
- Opened the GTK file portal over Settings in a nested compositor. Cancel returned response 1, and Select returned response 0 with the selected test file. Tested screen sharing with a private PipeWire server, WirePlumber policy, xdg-desktop-portal-wlr and the interactive slurp chooser. Cancellation yielded no stream. On consent, a GStreamer client received 1280 × 720 RGBx frames via the portal file descriptor.
- The real swaylock client locked the private compositor. A disposable PAM test service rejected an incorrect fixture credential and accepted the correct one. The Pika login session continued running.
- Ran the Ship Home cabin scene as a native Wayland client, with Intel UHD 630 rendering the compositor and the GTX 1660 Ti rendering Godot. In one five-second sample the shell used **0.8% of one CPU core and 621 MiB RSS**, and Godot used **33.6% and 1,731 MiB RSS**. Godot reported about 60 FPS in the stationary cabin. The test opened the scene directly with isolated data. Audio used the dummy driver. RSS includes shared mappings. [Cabin under test](ship-cabin.png)

## Scope still open in issue 281

Still requiring hardware acceptance: selecting the standalone session in the real greeter, authenticating with the distribution PAM stack, suspend/resume, docking to a physical TV, HDR/VRR on a compatible display, physical gamepad and game input capture, and AMD graphics. Account creation, deletion and password management remain the distribution's responsibility. This branch does not register the greeter entry on the owner's live PC. The per-user desktop preview is installed there.

## Runtime components

The shell uses KDE's dynamically linked LayerShellQt library for Wayland layer roles. The distribution package identifies the library license as LGPL-3+KDEeV. Sway, swayidle and swaylock use the MIT license. The compositor and locker remain separate distribution components. [LayerShellQt source](https://invent.kde.org/plasma/layer-shell-qt) · [Sway source](https://github.com/swaywm/sway) · [swaylock source](https://github.com/swaywm/swaylock) · [swayidle source](https://github.com/swaywm/swayidle)

The nested compositor displayed the secure lock surface. Real credential entry remains a physical login test. The regular Pika OS launcher and the desktop preview share the installed executable. The preview keeps a separate first-run profile.

For output duplication the session starts the distribution’s wl-mirror executable, licensed GPL-3.0-or-later. [wl-mirror source](https://github.com/Ferdi265/wl-mirror)
