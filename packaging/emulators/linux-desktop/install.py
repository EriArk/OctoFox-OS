#!/usr/bin/env python3
"""Install the validated PikaOS amd64 RetroArch profile for the OctoFox desktop."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import platform
import re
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


def compile_core(name, tree, jobs, env):
    recipe = REPO / "packaging/emulators/handheld"
    patches = {"sameboy": "sameboy-linked-pair.patch", "DoubleCherryGB": "doublecherry-rtc.patch",
               "mgba_splitscreen": "mgba-linked-pair.patch"}
    if name == "DoubleCherryGB":
        for filename in ("dmy_renderer.cpp", "dmy_renderer.h", "inline/inline_functions.h",
                         "libretro.cpp", "libretro_core_options.h"):
            source = tree / "libretro" / filename
            source.write_bytes(source.read_bytes().replace(b"\r", b""))
        shutil.copyfile(recipe / "TrainerMbc3Rtc.h", tree / "libretro/TrainerMbc3Rtc.h")
    if name in patches:
        run("git", "-C", tree, "apply", recipe / patches[name])
    if name in ("mgba", "mgba_splitscreen"):
        target = name + "_libretro"
        flags = (["-DBUILD_LIBRETRO_SPLITSCREEN=ON", "-DCMAKE_C_FLAGS_RELEASE=-O2 -DNDEBUG -DCOLOR_16_BIT -DCOLOR_5_6_5"]
                 if name == "mgba_splitscreen" else ["-DBUILD_LIBRETRO=ON"])
        run("cmake", "-S", ".", "-B", "build", "-DCMAKE_BUILD_TYPE=Release", "-DLIBMGBA_ONLY=ON",
            "-DBUILD_QT=OFF", "-DBUILD_SDL=OFF", *flags, cwd=tree, env=env)
        run("cmake", "--build", "build", "--target", target, f"-j{jobs}", cwd=tree, env=env)
        return tree / "build" / (target + ".so")
    wd = tree / {"snes9x": "libretro", "stella": "src/os/libretro", "sameboy": "libretro",
                 "fbneo": "src/burner/libretro"}.get(name, ".")
    makefile = "Makefile.libretro" if (wd / "Makefile.libretro").is_file() else "Makefile"
    extra = ["MKDIR=mkdir"] if name == "sameboy" else []
    run("make", "-f", makefile, f"-j{jobs}", "platform=unix", *extra, cwd=wd, env=env)
    return wd / (name + "_libretro.so")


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
        binary = compile_core(name, tree, jobs, {**os.environ, "SOURCE_DATE_EPOCH": epoch})
        run("strip", "--strip-unneeded", "--remove-section=.note.gnu.build-id",
            "-o", destination / filename, binary)


def core_hashes(pairs):
    return {**pairs["soloCores"], **{name: pair["desktop"] for name, pair in pairs["cores"].items()}}


def build(stage, temp, pairs, jobs, cache):
    run("apt-get", "download", *PACKAGES, cwd=temp)
    for deb in sorted(temp.glob("*.deb")):
        run("dpkg-deb", "-x", deb, stage)
    cores = stage / "cores"
    cores.mkdir()
    build_cores(cores, temp, core_hashes(pairs), jobs, cache)
    fetch(temp / "pads", "https://github.com/libretro/retroarch-joypad-autoconfig.git", PADS)
    shutil.copytree(temp / "pads", stage / "autoconfig", ignore=shutil.ignore_patterns(".git"))


def verify(root, pairs):
    binary = root / "usr/bin/retroarch"
    check(binary, pairs["desktopRuntime"])
    for name, expected in core_hashes(pairs).items():
        check(root / "cores" / (name + "_libretro.so"), expected)
    run(binary, "--version", env={**os.environ, "LD_LIBRARY_PATH": str(root / "usr/lib/x86_64-linux-gnu")})


def install_save_transport():
    recipe = REPO / "packaging/emulators/handheld"
    parent = Path(os.getenv("XDG_DATA_HOME", Path.home() / ".local/share")) / "TrainerOS/runtime"
    root = parent / "linked-save-20261010.1"
    expected = hashlib.sha256((recipe / "linked-save.py").read_bytes()).hexdigest()
    if not root.exists():
        parent.mkdir(parents=True, exist_ok=True)
        # Keep the venv in its final location, including absolute entry-point shebangs.
        directory = Path(tempfile.mkdtemp(prefix=".linked-save-", dir=parent))
        try:
            run("python3", "-m", "venv", directory / "venv")
            python = directory / "venv/bin/python"
            run(python, "-m", "pip", "install", "-r", recipe / "linked-save-requirements.txt")
            shutil.copyfile(recipe / "linked-save.py", directory / "linked-save.py")
            run(python, "-I", "-c", "from wormhole import create; from cryptography import x509")
            try:
                root.symlink_to(directory.name, target_is_directory=True)
            except FileExistsError:
                shutil.rmtree(directory)
        except BaseException:
            shutil.rmtree(directory, ignore_errors=True)
            raise
    helper = root / "linked-save.py"
    # The released helper predates the October rebrand. Both exact versions
    # implement the same pinned TLS exchange and are accepted by the shell.
    if not helper.is_file() or hashlib.sha256(helper.read_bytes()).hexdigest() not in {
            expected, "30e7225594b5217317b35adbc2f18a0a86c1f6f020e3c21fb05b516358f09dc4"}:
        raise SystemExit(f"Unexpected linked-save helper at {root}")
    run(root / "venv/bin/python", "-I", "-c", "from wormhole import create; from cryptography import x509")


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
        for name, expected in core_hashes(pairs).items():
            target = root / "cores" / (name + "_libretro.so")
            if target.exists():
                check(target, expected)
            else:
                missing.append(name)
        if missing:
            with tempfile.TemporaryDirectory(dir=root.parent) as tmp:
                temp = Path(tmp)
                build_cores(temp, temp, missing, args.jobs, args.core_cache)
                for name in missing:
                    check(temp / (name + "_libretro.so"), core_hashes(pairs)[name])
                for name in missing:
                    filename = name + "_libretro.so"
                    try:
                        os.link(temp / filename, root / "cores" / filename)
                    except FileExistsError:
                        check(root / "cores" / filename, core_hashes(pairs)[name])
    verify(root, pairs)
    install_save_transport()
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
    # Record the stock save layout explicitly so protected link sessions can
    # identify the owner's ordinary SRAM. Keep any user-selected layout.
    original = config.read_text()
    defaults = {"sort_savefiles_enable": "true", "sort_savefiles_by_content_enable": "false",
                "savefiles_in_content_dir": "false"}
    missing = [f'{key} = "{value}"' for key, value in defaults.items()
               if not re.search(rf"^\s*{key}\s*=", original, re.MULTILINE)]
    if missing:
        with tempfile.NamedTemporaryFile(mode="w", dir=config.parent, delete=False) as updated:
            updated.write(original.rstrip("\n") + "\n" + "\n".join(missing) + "\n")
        os.replace(updated.name, config)
    seed(profile, json.dumps({"version": 1, "program": "/usr/bin/env", "runtimeFile": str(binary),
                             "prefixArguments": launch, "coresDirectory": str(root/"cores"),
                             "backupProtocol": "mgba-sram-v1", "configFile": str(config), "setupProgram": "/usr/bin/env", "detectLocalPad": True,
                             "setupArguments": [*launch, "--config", str(config), "--menu"]}, indent=2)+"\n")
    # Extend older profiles owned by this installer, keeping registered firmware.
    current = json.loads(profile.read_text())
    if "backupProtocol" not in current:
        current["backupProtocol"] = "mgba-sram-v1"
        with tempfile.NamedTemporaryFile(mode="w", dir=profile.parent, delete=False) as updated:
            json.dump(current, updated, indent=2)
            updated.write("\n")
        os.replace(updated.name, profile)
    print(f"Installed desktop netplay profile at {profile}")


if __name__ == "__main__":
    install()
