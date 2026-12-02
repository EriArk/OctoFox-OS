#!/usr/bin/env python3
"""Install the validated PikaOS amd64 RetroArch profile for the OctoFox desktop."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import platform
import shutil
import subprocess
import tempfile

REPO = Path(__file__).resolve().parents[3]
PACKAGES = ("retroarch=1:1.22.2-dmo2", "libmbedtls21", "libmbedx509-7", "libsixel1",
            "retroarch-assets", "libretro-core-info")
PADS = "0a675f2e98bd43d2eff088a2dd580797d3a8e89f"
VERSION = "retroarch-1.22.2-pika-1"


def run(*args, **kwargs):
    subprocess.run(args, check=True, **kwargs)


def fetch(directory, repository, revision):
    run("git", "init", "-q", directory)
    run("git", "-C", directory, "fetch", "--depth=1", repository, revision)
    run("git", "-C", directory, "checkout", "-q", "FETCH_HEAD")


def check(path, expected):
    with path.open("rb") as binary:
        if hashlib.file_digest(binary, "sha256").hexdigest() != expected:
            raise SystemExit(f"Build differs from the tested netplay binary: {path.name}")


def build_cores(destination, temp, names, jobs, cache):
    bindings = json.loads((REPO / "packaging/emulators/core-source-bindings.json").read_text())
    sources = {Path(item["path"]).name: item["source"] for item in bindings["cores"]}
    for name in names:
        filename = name + "_libretro.so"
        if cache and (cache / filename).is_file():
            shutil.copyfile(cache / filename, destination / filename)
            continue
        source = sources[filename]
        tree = temp / name
        fetch(tree, source["repository"], source["commit"])
        if (tree / ".gitmodules").exists():
            run("git", "-C", tree, "submodule", "update", "--init", "--recursive", "--depth=1")
        epoch = subprocess.check_output(["git", "-C", tree, "show", "-s", "--format=%ct"], text=True).strip()
        wd = tree / {"snes9x": "libretro", "stella": "src/os/libretro",
                     "fbneo": "src/burner/libretro"}.get(name, ".")
        makefile = "Makefile.libretro" if (wd / "Makefile.libretro").is_file() else "Makefile"
        run("make", "-f", makefile, f"-j{jobs}", "platform=unix", cwd=wd,
            env={**os.environ, "SOURCE_DATE_EPOCH": epoch})
        run("strip", "--strip-unneeded", "--remove-section=.note.gnu.build-id",
            "-o", destination / filename, wd / filename)


def build(stage, temp, pairs, jobs, cache):
    run("apt-get", "download", *PACKAGES, cwd=temp)
    for deb in sorted(temp.glob("*.deb")):
        run("dpkg-deb", "-x", deb, stage)
    cores = stage / "cores"
    cores.mkdir()
    build_cores(cores, temp, pairs["cores"], jobs, cache)
    fetch(temp / "pads", "https://github.com/libretro/retroarch-joypad-autoconfig.git", PADS)
    shutil.copytree(temp / "pads", stage / "autoconfig", ignore=shutil.ignore_patterns(".git"))


def verify(root, pairs):
    binary = root / "usr/bin/retroarch"
    check(binary, pairs["desktopRuntime"])
    for name, pair in pairs["cores"].items():
        check(root / "cores" / (name + "_libretro.so"), pair["desktop"])
    run(binary, "--version", env={**os.environ, "LD_LIBRARY_PATH": str(root / "usr/lib/x86_64-linux-gnu")})


def seed(path, text):
    # Publish a complete file once, including if two installers race.
    with tempfile.NamedTemporaryFile(mode="w", dir=path.parent) as temporary:
        temporary.write(text)
        temporary.flush()
        try:
            os.link(temporary.name, path)
        except FileExistsError:
            pass


def install():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--state", type=Path, default=Path(os.getenv("XDG_DATA_HOME", Path.home()/".local/share"))/"octofox-desktop")
    parser.add_argument("--core-cache", type=Path, help="Use prebuilt cores when available; the same pinned hashes are required.")
    parser.add_argument("--jobs", type=int, default=4)
    args = parser.parse_args()
    if platform.system() != "Linux" or platform.machine() != "x86_64" or args.jobs < 1:
        parser.error("This package requires x86-64 Linux and a positive build job count.")
    state = args.state.resolve()
    root = state / "emulators" / VERSION
    settings = state / "emulators/retroarch"
    profile = state / "integrations/retroarch.json"
    binary = root / "usr/bin/retroarch"
    launch = [f"LD_LIBRARY_PATH={root}/usr/lib/x86_64-linux-gnu", str(binary)]
    config = settings / "retroarch.cfg"
    if any(c in str(state) for c in ('|', '"', '\n', '\r')):
        parser.error("RetroArch cannot quote this installation path.")
    if profile.exists() and json.loads(profile.read_text()).get("prefixArguments") != launch:
        parser.error(f"Existing RetroArch profile at {profile} selects another installation.")
    pairs = json.loads((REPO / "data/emulators/retroarch-netplay-pairs.json").read_text())
    root.parent.mkdir(parents=True, exist_ok=True)
    if not root.exists():
        with tempfile.TemporaryDirectory(dir=root.parent) as tmp:
            temp = Path(tmp)
            stage = temp / "stage"
            stage.mkdir()
            build(stage, temp, pairs, args.jobs, args.core_cache)
            verify(stage, pairs)
            stage.rename(root)
    else:
        check(binary, pairs["desktopRuntime"])
        missing = []
        for name, pair in pairs["cores"].items():
            target = root / "cores" / (name + "_libretro.so")
            if target.exists():
                check(target, pair["desktop"])
            else:
                missing.append(name)
        if missing:
            with tempfile.TemporaryDirectory(dir=root.parent) as tmp:
                temp = Path(tmp)
                build_cores(temp, temp, missing, args.jobs, args.core_cache)
                for name in missing:
                    check(temp / (name + "_libretro.so"), pairs["cores"][name]["desktop"])
                for name in missing:
                    filename = name + "_libretro.so"
                    try:
                        os.link(temp / filename, root / "cores" / filename)
                    except FileExistsError:
                        check(root / "cores" / filename, pairs["cores"][name]["desktop"])
    verify(root, pairs)
    settings.mkdir(exist_ok=True)
    profile.parent.mkdir(parents=True, exist_ok=True)
    paths = {"libretro_directory": root/"cores", "libretro_info_path": root/"usr/share/libretro/info",
             "assets_directory": root/"usr/share/libretro/assets", "joypad_autoconfig_dir": root/"autoconfig",
             "system_directory": state/"bios", "savefile_directory": settings/"saves",
             "savestate_directory": settings/"states"}
    for key in ("system_directory", "savefile_directory", "savestate_directory"):
        paths[key].mkdir(exist_ok=True)
    seed(config, "".join(f'{k} = "{v}"\n' for k, v in paths.items()) +
         'input_joypad_driver = "sdl2"\ninput_autodetect_enable = "true"\n'
         'menu_mouse_enable = "true"\ninput_overlay_enable = "false"\n')
    seed(profile, json.dumps({"version": 1, "program": "/usr/bin/env", "runtimeFile": str(binary),
                             "prefixArguments": launch, "coresDirectory": str(root/"cores"),
                             "configFile": str(config), "setupProgram": "/usr/bin/env", "detectLocalPad": True,
                             "setupArguments": [*launch, "--config", str(config), "--menu"]}, indent=2)+"\n")
    print(f"Installed desktop netplay profile at {profile}")


if __name__ == "__main__":
    install()
