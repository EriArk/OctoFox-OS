# OctoFox OS

**A Linux gaming environment for handhelds, TVs and gaming PCs — built around your games, your friends and your life as a player.**

OctoFox OS brings retro and PC games, multiplayer, social features, applications and a persistent player profile into one interface. Play a game, join a friend, collect something rare, or return to your own little spacecraft and explore the Egregore.

You do not need a game adapter, an online account or a virtual world to enjoy an ordinary local game. Those features build on top of the library, rather than getting in the way of it.

<p align="center">
  <img src="docs/alpha-release/publications/screenshots/alpha-9/interface/29-home.png" alt="OctoFox OS Home on AYN Odin 2" width="850">
</p>

<p align="center">
  <a href="https://github.com/EriArk/OctoFox-OS/releases/tag/v0.1.0-alpha.10"><strong>Download full installer</strong></a> ·
  <a href="https://github.com/EriArk/OctoFox-OS/releases/tag/v0.1.0-alpha.11">Latest Alpha update</a> ·
  <a href="web-demo/README.md">Interactive interface demo</a> ·
  <a href="docs/alpha-release/publications/screenshots/alpha-9/README.md">Screenshot gallery</a>
</p>

## Download and installation

**Latest public release: Alpha 11 (Software 78), 2 December 2026.**

The public ARM64 Alpha is distributed as an installer over **ArmadaOS** for **AYN Odin 2** and **Retroid Pocket Flip 2**. Alpha 11 is an OTA update; Alpha 10 is the current full installer.

1. Download [OctoFox-OS-Full-Setup.tar](https://github.com/EriArk/OctoFox-OS/releases/download/v0.1.0-alpha.10/OctoFox-OS-Full-Setup.tar).
2. Extract the entire folder on your handheld and open **Install OctoFox OS.sh** from the desktop. Connect power and Wi-Fi.
3. Once installed, open **Start → Settings → System → Software updates**.
4. Select the Alpha channel, download **Alpha 11**, then apply and restart.

[Installation guide (English)](https://github.com/EriArk/OctoFox-OS/releases/download/v0.1.0-alpha.10/INSTALL-EN.txt) · [Инструкция на русском](https://github.com/EriArk/OctoFox-OS/releases/download/v0.1.0-alpha.10/INSTALL-RU.txt) · [Release notes](https://github.com/EriArk/OctoFox-OS/releases)

The updater verifies signed software and retains a previous version for recovery. Existing player data and game libraries are preserved during the documented update scenarios.

OctoFox is still in Alpha. Updates have been exercised on real handhelds; first installation and automatic session entry on a completely fresh ArmadaOS system still require further acceptance. The desktop session and other Linux distribution installers are under development, not part of the public handheld installer.

## Your games, without the emulator menus

OctoFox is designed to be the interface you use when you turn on your gaming device, rather than an extra menu between you and your games.

Browse a unified library of collections, platforms and series. Choose a wheel, shelves, list or grid. Select a prepared game and play. The system manages the appropriate runtime and its configuration; individual emulator interfaces remain available when you need them.

<table>
  <tr>
    <td width="50%"><img src="docs/alpha-release/publications/screenshots/alpha-9/interface/30-games.png" alt="Games library"></td>
    <td width="50%"><img src="docs/alpha-release/publications/screenshots/alpha-9/interface/31-emulators.png" alt="Installed emulators"></td>
  </tr>
</table>

- Retro and handheld game libraries, including existing Batocera-style folders, artwork and video previews.
- GameHub with play history, achievements, screenshots and game-specific experiences.
- RetroAchievements integration, ordinary native saves, game preparation and BIOS import.
- Game Options overlay for returning to the system, minimizing and resuming a supported running game, managing a lobby and exiting.
- PC game registration and installation tooling, including portable games and Wine/Proton-based routes under development and testing.

A game does not need a specialized adapter to belong in OctoFox. Ordinary games remain first-class citizens.

[Game library and launch](docs/LIBRARY_AND_LAUNCH.md) · [Emulator documentation](docs/emulators/README.md) · [PC games](packaging/pc/README.md)

## Invite and play

Friends, messages, communities, voice calls, invitations and game lobbies are part of the system through its Fluxer integration.

A lobby can organize a game, gather players, prepare the appropriate runtime, show readiness and start the match. OctoFox coordinates the underlying multiplayer route instead of expecting everyone to configure an emulator room or exchange IP addresses manually.

<table>
  <tr>
    <td width="50%"><img src="docs/alpha-release/publications/screenshots/alpha-9/interface/32-online.png" alt="Online lobby catalogue"></td>
    <td width="50%"><img src="docs/alpha-release/publications/screenshots/alpha-9/interface/33-create-lobby.png" alt="Creating a lobby"></td>
  </tr>
</table>

Different games need different solutions. OctoFox works with supported emulator netplay, native networking, linked handheld games and remote-play routes. Game-independent Remote Play, spectator access and broader network compatibility remain active areas of development.

Real paired gameplay has been tested on the handhelds, and the December 2026 development builds extend testing to native x86-64 Linux. Nine RetroArch cores cover 15 PC library platforms in the documented PC ↔ Flip 2 Wi-Fi checks. Handheld systems such as GB/GBC/GBA and PSP have separate networking paths. Compatibility is verified per game, build, runtime and transport; local-network success does not establish universal internet or four-player support.

[Multiplayer architecture](docs/MULTIPLAYER_EXPERIENCE.md) · [Lobby](docs/LOBBY.md) · [PC/handheld network tests](docs/evidence/2026-12-02-desktop-netplay-batch/README.md) · [Handheld-platform tests](docs/evidence/2026-12-02-pocket-pc-flip/README.md)

## Games that become part of your profile

Game adapters are what allow OctoFox to do more than launch a game. A supported adapter understands particular game versions and their actual saved data, so it can present the player's collection, characters, equipment or progress in an interface designed for that game.

The first Pokémon experience already demonstrates this in both directions: the Field Guide, Party, Boxes and Journey read the real save, while supported actions can heal creatures, move them between slots, manage held items and make purchases using the game's own resources. Protected nearby trades, gifts, sales, trade evolutions and team battles have also been exercised on real handhelds.

<table>
  <tr>
    <td width="50%"><img src="screenshots/site-2026-10-04/06-field-guide.png" alt="Field Guide reading game progress"></td>
    <td width="50%"><img src="screenshots/site-2026-10-04/07-party.png" alt="Party from the actual game save"></td>
  </tr>
</table>

The next adapter concepts move beyond creature collecting:

| Game | Approved interface concept |
| --- | --- |
| Monster Hunter Freedom Unite | Smithy and equipment |
| Phantasy Star Online | Item storage |
| Final Fantasy Tactics | Character roster |
| Golden Sun | Party |
| Yu-Gi-Oh! GX Tag Force | Deck building |
| Mega Man Battle Network 3 | Battle chip folder |

These six are design and research targets, not released adapters. They illustrate how different genres can have their own meaningful companion experience instead of sharing a generic inventory screen.

[Adapter knowledge base](docs/adapters/README.md) · [New adapter designs](docs/design/adapter-ux-review/) · [Adapter development scope](https://github.com/EriArk/OctoFox-OS/issues/287)

## One player across many games

Your OctoFox profile is independent of any individual game. Local players can share an installed library while keeping their own identity, history and supported save ownership. A Fluxer sign-in creates or restores the corresponding online account.

The system brings together a customizable shared avatar, wardrobe, inventory, play history, RetroAchievements and Hall of Fame records. The same avatar can appear in compatible games and social spaces, rather than remaining a static profile picture.

The long-term goal is a persistent gaming identity that can move between devices without leaving its history behind.

<img src="docs/alpha-release/publications/screenshots/alpha-9/interface/40-profile.png" alt="OctoFox player profile and shared character">

## The Egregore and your Ship Home

OctoFox also has its own world.

Your personal spacecraft is a home, workshop and starting point for exploring **the Egregore**: a strange universe of floating islands, stations, living creatures and ships moving between regions. Step away from a game, walk around your cabin, sit in the cockpit and fly somewhere.

<table>
  <tr>
    <td width="50%"><img src="docs/alpha-release/publications/screenshots/alpha-9/ship/04-cabin.jpg" alt="Living deck inside Ship Home"></td>
    <td width="50%"><img src="docs/evidence/2026-12-02-helm-shade/flip-power.webp" alt="Alpha 11-era cockpit lighting on Flip 2"></td>
  </tr>
  <tr>
    <td><img src="docs/alpha-release/publications/screenshots/alpha-9/egregore/13-island-seas.jpg" alt="Floating island seas in the Egregore"></td>
    <td><img src="docs/alpha-release/publications/screenshots/alpha-9/fishing/19-aquarium.jpg" alt="Collected fish in the ship aquarium"></td>
  </tr>
</table>

Ship Home already has playable development systems for flight and landing, regional navigation, stations, field scanning, fishing, plant gathering, mining, refining, fabrication and outfit customization. Collected specimens can become part of your living space; materials can be processed into useful resources and equipment.

Alpha 11 bundles Ship Home with the system OTA, including the updated cockpit lighting. Some of the more recent development mechanics depend on compatible services and are not all available in the public release.

A separate Rust simulation service is also being developed for a shared universe: NPC fleets, finite resources, markets, freight contracts, regional traffic and persistent account-owned flight state. This is a development integration, not a claim that a public MMO is running today.

The wider plan includes shared exploration, discovery and settlement, professions, regional laws, multiplayer crews, ship upgrades, dynamic events and dangerous frontier worlds. The aim is to combine space adventure with the quieter pleasures of having a home, collecting things and meeting people.

[Ship Home](experiences/ship-home/README.md) · [Egregore simulation](services/egregore-sim/README.md) · [World design](docs/SHIP_HOME_EGREGORE_DISCUSSION_RU.md) · [Exploration and settlement](docs/EGREGORE_FORMATIONS_EXPLORATION_RU.md)

## Bazaar, Sparks and a shared economy

Bazaar is a social and commercial space inside the OctoFox ecosystem. Visit the Festival Park, meet other players, try attractions, browse goods and eventually create your own shops and social spaces.

<table>
  <tr>
    <td width="50%"><img src="docs/alpha-release/publications/screenshots/alpha-9/bazaar/20-festival-park.jpg" alt="Bazaar Festival Park"></td>
    <td width="50%"><img src="docs/alpha-release/publications/screenshots/alpha-9/bazaar/21-toy-gallery.jpg" alt="Toy Gallery festival attraction"></td>
  </tr>
</table>

**Sparks** are the shared virtual currency. The existing server foundation verifies RetroAchievements rewards and records progression. The broader economy is designed to connect gameplay, resources, crafting, cosmetics and player trade; trading redistributes currency rather than creating it.

A particularly important future feature is the ability to bring eligible rare items out of supported games and trade them through Bazaar. That requires an opt-in trusted-save mode, verified progression and protected ownership transfer. Ordinary local play, imported saves and savestates will not be restricted by those market rules.

The economy and Bazaar are still in active development. Some trading and rental paths have been tested with dedicated accounts, but the complete player-operated market, trusted cross-game loot and final economic balance are not released features.

[Bazaar](docs/BAZAAR.md) · [Sparks and economy](docs/ECONOMY_LIVING_SPEC_RU.md) · [Trusted saves and trading](docs/TRUSTED_SAVE_TRADE_RU.md)

## Crates: games, apps and extensions

**Crates** is OctoFox's integrated catalogue for games, applications, widgets and extensions. Packages can be installed, updated and removed through the system, using signed catalogue records, integrity checks and architecture-specific builds.

It is also home to original games and experiments such as **Micro Rally**, **Pocket Golf**, **Pocket Artillery**, competitive arcade games and Bazaar. New games and utilities are being developed in the separate Crates repository.

<table>
  <tr>
    <td width="50%"><img src="docs/alpha-release/publications/screenshots/alpha-9/rally/26-pack.jpg" alt="Micro Rally"></td>
    <td width="50%"><img src="docs/alpha-release/publications/screenshots/alpha-9/golf/23-island.jpg" alt="Pocket Golf"></td>
  </tr>
</table>

The **Platform SDK** lets external developers connect to the system from their own applications and engines. The preview API includes capabilities for shared avatars, account identity, game context, activity/lobby handoff, scorecards and widgets. It uses a local JSON protocol, with examples for Godot, Qt and Python.

Developers can create standalone games, utilities and widgets without modifying the shell. Crates is the distribution layer; the SDK is the integration layer.

[Crates repository](https://github.com/EriArk/crates) · [Platform SDK](sdk/README.md) · [SDK capabilities and limits](docs/PLATFORM_SDK.md)

## Handheld, TV and Desktop

The same shell is being adapted to three ways of using a gaming device:

| Profile | Experience |
| --- | --- |
| Handheld | Controller-first navigation, touch, quick actions and game overlays. |
| TV | A larger couch-friendly layout with controller navigation. |
| Desktop | A gaming-focused Linux desktop with mouse, keyboard, native application windows and customizable Home. |

The public ARM64 Alpha provides the handheld system and TV layout profile. Support for arbitrary TV devices is not implied.

The new **OctoFox Desktop** is being developed as a standalone Wayland login session, not an application that requires an existing GNOME or Plasma desktop. It uses the same library, accounts, services, applications and settings. The first Sway-based integration has exercised native Wayland and XWayland application windows, focus, workspaces and shell restarts in a controlled PikaOS development session.

<p align="center">
  <img src="docs/design/desktop-ux-review/01-home.svg" alt="Approved concept for the customizable desktop Home dashboard" width="850">
</p>

<table>
  <tr>
    <td width="50%"><img src="docs/design/desktop-ux-review/41-workspace-live-windows.svg" alt="Desktop Workspace concept"></td>
    <td width="50%"><img src="docs/design/desktop-ux-review/43-overlay-home.svg" alt="Desktop Overlay mode concept"></td>
  </tr>
</table>

*These are approved desktop design references, not screenshots of released features.*

The next implementation passes cover adaptive layouts, a personal Home dashboard, native window management, Workspace and Overlay modes, contextual mouse actions and fuller system settings. Handheld and TV layouts must remain independent of desktop-specific changes.

The existing system already includes Apps, Quick Apps, an integrated Browser, Files, a widget dashboard, first-run setup and system settings. Desktop development builds on those components rather than creating a second shell.

[Desktop specification](docs/OCTOFOX_DESKTOP_SESSION_RU.md) · [Desktop integration evidence](docs/evidence/2026-11-30-desktop-session/README.md) · [45 approved desktop screen designs](docs/design/desktop-ux-review/)

## Development status

The project deliberately distinguishes implemented source code, installed development builds, public releases and verified compatibility.

| Area | Current stage |
| --- | --- |
| Armada ARM64 installation and OTA | Public Alpha 10 installer; Alpha 11 OTA. Odin 2 and Flip 2 are the target handhelds. |
| Library, game lifecycle, social and settings | Working Alpha shell with real-device evidence; compatibility and usability testing continue. |
| Multiplayer | Supported game-specific paths, paired device evidence and PC/handheld development tests; broader internet and group acceptance remain open. |
| Game adapters | First Pokémon experience implemented for supported builds; new RPG, loot and deck-building adapters are in design/research. |
| Crates and SDK | Signed package distribution and preview SDK; package availability and tested compatibility vary. |
| Ship Home and Egregore | Playable development experience bundled in Alpha 11; expanded world systems and shared simulation under development. |
| Bazaar and economy | Playable social-space previews and server foundations; full player economy remains in development. |
| Linux desktop | Initial standalone-session integration and approved UI designs; not yet a public general-purpose desktop release. |
| Other hosts and distributions | Steam Deck / SteamOS / Bazzite and wider Linux support remain development targets. |

For the current implementation and acceptance boundaries, use the dated records rather than inferring feature availability from a screenshot or roadmap.

[Project status (RU)](PROJECT_STATUS.md) · [Changelog (RU)](CHANGELOG.md) · [Feature readiness](docs/FEATURE_READINESS.md) · [Roadmap](docs/ROADMAP.md) · [Open issues](https://github.com/EriArk/OctoFox-OS/issues)

## For developers and testers

OctoFox is built around a C++20 / Qt Quick shell, Linux runtime and session integration, Godot experiences, a Python/FastAPI backend with PostgreSQL, and a Rust Egregore simulation service.

- [Build and run from source](docs/DEVELOPMENT.md)
- [Product architecture (RU)](docs/PRODUCT_ARCHITECTURE_RU.md) and [product specification](docs/PRODUCT_SPEC.md)
- [Design journal (RU)](docs/OCTOFOX_DESIGN_JOURNAL_RU.md)
- [Documentation index](docs/README.md) and [development evidence](docs/evidence/)
- [Contributing and reporting bugs](CONTRIBUTING.md)
- [Security reporting](SECURITY.md)

If you encounter a bug, please include your device, OctoFox version, relevant game or application, and steps to reproduce it. Logs and screenshots are welcome when they do not contain private information.

### Source archives for Alpha 10

The [Alpha 10 release](https://github.com/EriArk/OctoFox-OS/releases/tag/v0.1.0-alpha.10) includes the [OctoFox OS source](https://github.com/EriArk/OctoFox-OS/releases/download/v0.1.0-alpha.10/OctoFox-OS-source.tar.gz) and the five dependency archives listed in `RELEASE-SOURCES.txt`. Use these links in place of the old Alpha 7 address. The original filenames and SHA-256 hashes are unchanged.

[Emulator cores](https://github.com/EriArk/OctoFox-OS/releases/download/v0.1.0-alpha.10/TrainerOS-Core-Sources.tar) · [Dependencies](https://github.com/EriArk/OctoFox-OS/releases/download/v0.1.0-alpha.10/TrainerOS-Dependency-Sources.tar) · [Native components](https://github.com/EriArk/OctoFox-OS/releases/download/v0.1.0-alpha.10/TrainerOS-Native-Sources.tar) · [Remote Play](https://github.com/EriArk/OctoFox-OS/releases/download/v0.1.0-alpha.10/TrainerOS-Remote-Play-Sources.tar) · [Software dependencies](https://github.com/EriArk/OctoFox-OS/releases/download/v0.1.0-alpha.10/TrainerOS-Software-Dependency-Sources.tar)

## License and project history

OctoFox OS was formerly called **TrainerOS**. The project was renamed on 13 November 2026; older downloads, internal package identifiers and compatible data may retain the former name. See [branding compatibility](docs/BRANDING.md).

Original OctoFox OS code is licensed under **GNU GPL version 3 or later (GPL-3.0-or-later)**. See [LICENSE](LICENSE), [licensing scope](LICENSING.md) and [third-party notices](THIRD_PARTY_NOTICES.md). Third-party software, artwork, media and trademarks retain their respective terms and rights.

OctoFox OS does not distribute commercial ROMs, BIOS files, console firmware, keys, commercial saves or private ripped media. Users provide their own legally obtained game content.

OctoFox OS is an independent, unofficial project and is not affiliated with game publishers, AYN, Retroid, ArmadaOS, Valve, Fluxer, ScreenScraper, RetroAchievements, Libretro or the emulator projects it integrates.
