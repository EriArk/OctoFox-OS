# OctoFox OS Alpha 10 — installation and update

English · [Русская инструкция](https://github.com/EriArk/OctoFox-OS/releases/download/v0.1.0-alpha.10/INSTALL-RU.txt)

The official Alpha 10 release includes separate [English installation instructions](https://github.com/EriArk/OctoFox-OS/releases/download/v0.1.0-alpha.10/INSTALL-EN.txt) and [Russian installation instructions](https://github.com/EriArk/OctoFox-OS/releases/download/v0.1.0-alpha.10/INSTALL-RU.txt). Use the [OctoFox OS Alpha 10 release page](https://github.com/EriArk/OctoFox-OS/releases/tag/v0.1.0-alpha.10) for the download and both released guides.

## Supported installer

Alpha 10 Full Setup is an ARM64 installer for a supported ArmadaOS handheld. The release guide requires Wi-Fi and power during setup. Download `OctoFox-OS-Full-Setup.tar`, extract the entire folder on the device, then open `Install OctoFox OS.sh` from the desktop and follow the installer prompts. Do not use the Android installer path or treat the archive as a general Linux installer.

Games, BIOS, console firmware and keys are not included. Add only files you are entitled to use through the supported interface.

## Update Software 76 to 77

1. From Home, press **Start** and open **Settings → System → Software updates**.
2. Check the **Alpha** channel and confirm the offered version is `0.1.0-alpha.10`, Software 77.
3. Select **Download update**, then **Apply**. When prompted, confirm the OctoFox OS restart.
4. After Home returns, reopen Software updates and confirm the installed version.

The shell OTA is separate from ArmadaOS host updates and individual Crates app updates. The Alpha 10 record reports a Software 76→77 update in a separate test installation on Flip 2, signature verification, first-frame readiness and retained test data. It does not establish a clean installation, automatic session switch after fresh Setup, Odin acceptance or physical-control acceptance. Read the [verification record](../../evidence/2026-12-02-alpha10/README.md) before relying on those paths.
