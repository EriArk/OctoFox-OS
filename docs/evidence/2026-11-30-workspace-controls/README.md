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

Qt interaction tests passed all 67 cases, including the two-process Ship Home avatar check against the installed Godot 4.7.2 runtime. The ship test reads the public skeleton pose before and after locomotion. The Apps suite passed all 23 cases. The pointer test covered real mouse and synthesized touch in the desktop and dedicated handheld policies. Python passed 25 application lifecycle tests, 12 desktop handoff tests and 5 desktop device/settings tests.

## Graphics and system services

Separate headless GLES sessions used the render nodes of the Intel UHD 630 and the GeForce GTX 1660 Ti Mobile. Qt reported Mesa 26.3.1 on Intel and NVIDIA 595.112.07 on the GeForce. Direct scanout, display-manager login and suspend/resume require physical-seat testing. AMD was unavailable.

The workstation exposed one audio output, two sources and handlers for five file/URI categories through the desktop settings providers. The shared settings providers could enumerate XDG startup entries and portal permissions on the development machine. The power-profile provider reported unavailable on this machine. The installed per-user Desktop Preview also opened its first-run wizard in a nested Wayland window. Killing only the isolated shell process restarted the shell while preserving all three native clients and their container IDs.

The independent test does not authenticate against the owner's PAM account or establish portal screen-sharing acceptance.

## Installing the independent session

Configure with `-DOCTOFOX_DESKTOP_SESSION=ON` and install to the target system prefix. Build dependencies include Qt and the development files for KDE LayerShellQt (tested with 6.7.4). Runtime packages include Sway, XWayland, LayerShellQt's Wayland plugin, swayidle, swaylock with the distribution's PAM configuration, D-Bus and the GTK/wlr desktop portals. Install a distribution-supported Polkit agent for graphical authorization. The optional session entry appears as **OctoFox Desktop** in a Wayland-capable display manager. Selecting it at login leaves the other session entries available.

Start → Switch → Choose another session returns to the greeter after the shell's existing save/exit checks. The compositor reserves Super+L for locking, Super+Home for shell recovery and Super+Shift+E for the guarded logout request. Applications that declare a desktop-file new-window action expose it in their application menu.

To test from an existing graphical desktop, the installed libexec helper octofox-desktop/preview opens a nested session with a private D-Bus and separate XDG profile. On the development PC the launcher is **OctoFox Desktop Preview** (octofox-workspace).

## Scope still open in issue 281

Real greeter/physical seat, lock/unlock through PAM, suspend/resume, portal consent, AMD, physical TV, game/input capture and performance under a representative gaming load need acceptance. Display mirroring, HDR/VRR control on supported hardware, the remaining privacy/permissions and Linux account administration controls are outside the tested set. The optional desktop session is independent of the Armada Gamescope installer and OTA.

## Runtime components

The shell uses KDE's dynamically linked LayerShellQt library for Wayland layer roles. The distribution package identifies the library license as LGPL-3+KDEeV. Sway, swayidle and swaylock use the MIT license. The compositor and locker remain separate distribution components. [LayerShellQt source](https://invent.kde.org/plasma/layer-shell-qt) · [Sway source](https://github.com/swaywm/sway) · [swaylock source](https://github.com/swaywm/swaylock) · [swayidle source](https://github.com/swaywm/swayidle)

The nested compositor displayed the secure lock surface. Real credential entry remains a physical login test. The regular Pika OS launcher and the desktop preview share the installed executable. The preview keeps a separate first-run profile.
