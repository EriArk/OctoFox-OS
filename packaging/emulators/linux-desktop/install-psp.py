#!/usr/bin/env python3
"""Build and register the verified native PSP package on PikaOS x86-64."""
import argparse
import hashlib
import json
import os
import platform
import shutil
import subprocess
import tempfile
from pathlib import Path

REPO = Path(__file__).resolve().parents[3]
DIGEST = "2cd73bbbf576ea57bb620b547d77a675c4ac6dcc337a153c149c89aba91ccfd4"


def run(*args):
    subprocess.run(args, check=True)


def build(work, jobs):
    relay = REPO / "tools/ppsspp-relay"
    run("sh", relay / "build.sh", work, "--prepare-source")
    source = work / "source"
    build_dir = work / "build"
    flags = f"-ffile-prefix-map={source}=ppsspp -ffile-prefix-map={build_dir}=build"
    run("cmake", "-S", source, "-B", build_dir, "-G", "Ninja", "-DCMAKE_BUILD_TYPE=Release",
        "-DUSING_QT_UI=OFF", "-DUSE_DISCORD=OFF", "-DUSE_SYSTEM_FFMPEG=OFF",
        "-DUSE_SYSTEM_ZSTD=OFF", "-DUSE_SYSTEM_LIBZIP=OFF", f"-DCMAKE_C_FLAGS={flags}",
        f"-DCMAKE_CXX_FLAGS={flags}")
    run("cmake", "--build", build_dir, "--target", "PPSSPPSDL", "-j", jobs)
    run("strip", "--strip-unneeded", "--remove-section=.note.gnu.build-id", "-o", work / "PPSSPPSDL",
        build_dir / "PPSSPPSDL")
    run("sh", relay / "build-host.sh", source / "ext/aemu_postoffice", work / "psp_relay")
    for folder, recipe, target, options in (
        ("transport", "remote-play-stream/transport", "stream_transport", ["-DBUILD_TESTING=OFF"]),
        ("content", "ppsspp-content", "psp-content-probe", [f"-DPPSSPP_SOURCE={source}"]),
    ):
        run("cmake", "-S", REPO / "tools" / recipe, "-B", work / folder, "-G", "Ninja",
            "-DCMAKE_BUILD_TYPE=Release", *options)
        run("cmake", "--build", work / folder, "--target", target, "-j", jobs)


def verify(binary, digest):
    with binary.open("rb") as stream:
        if hashlib.file_digest(stream, "sha256").hexdigest() != digest:
            raise SystemExit(f"Unexpected PSP build at {binary}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--work", required=True, type=Path, help="Reusable build directory")
    parser.add_argument("--built", action="store_true", help="Install an already built work directory")
    parser.add_argument("--jobs", type=int, default=4)
    data = Path(os.getenv("XDG_DATA_HOME", Path.home() / ".local/share"))
    parser.add_argument("--state", type=Path, default=data / "octofox-desktop")
    args = parser.parse_args()
    if args.jobs < 1 or platform.system() != "Linux" or platform.machine() != "x86_64":
        parser.error("This package requires x86-64 Linux and a positive build job count")
    work = args.work.resolve()
    state = args.state.resolve()
    if not args.built:
        build(work, str(args.jobs))
    verify(work / "PPSSPPSDL", DIGEST)
    root = state / "emulators/ppsspp-1.20.4-pika-1"
    binary = root / "PPSSPPSDL"
    profile = state / "integrations/ppsspp.json"
    integration = dict(version=1, adapter="ppsspp", program=str(binary), runtimeFile=str(binary),
                       prefixArguments=[], validatedPlatforms=["psp"])
    current = json.loads(profile.read_text()) if profile.exists() else {}
    if current and any(current.get(key) != value for key, value in integration.items()):
        raise SystemExit(f"Another PSP installation already owns {profile}")
    integration = {**integration, "setupProgram": str(binary), "setupArguments": [], **current}
    root.parent.mkdir(parents=True, exist_ok=True)
    if not root.exists():
        with tempfile.TemporaryDirectory(dir=root.parent) as scratch:
            package = Path(scratch) / "package"
            package.mkdir()
            shutil.copy2(work / "PPSSPPSDL", package / binary.name)
            shutil.copytree(work / "build/assets", package / "assets", ignore=shutil.ignore_patterns(".git"))
            shutil.copy2(work / "source/LICENSE.TXT", package / "LICENSE.TXT")
            package.rename(root)
    verify(binary, DIGEST)
    run(binary, "--version")
    tools = data / "traineros"
    tools.mkdir(parents=True, exist_ok=True)
    for name, recipe, inputs in (
        ("psp-content", "ppsspp-content/package.py", [work / "content/psp-content-probe", work / "source"]),
        ("psp-network", "ppsspp-relay/package-host.py", ["--relay-source", work / "source/ext/aemu_postoffice",
         "--relay-binary", work / "psp_relay", "--transport-build", work / "transport", "--output"]),
    ):
        target = tools / name
        if not target.exists():
            with tempfile.TemporaryDirectory(dir=tools) as scratch:
                package = Path(scratch) / "package"
                run("python3", REPO / "tools" / recipe, *inputs, package)
                package.rename(target)
        manifest = json.loads((target / "manifest.json").read_text())
        names = ["psp-content-probe"] if name == "psp-content" else ["psp_relay", "stream_transport"]
        for filename in names:
            verify(target / filename, manifest["files"][filename])
            with (target / filename).open("rb") as program:
                header = program.read(20)
            if header[:6] != b"\x7fELF\x02\x01" or int.from_bytes(header[18:20], "little") != 62:
                raise SystemExit(f"Expected native x86-64 executable in {target}")
    # A lobby can be the first PSP launch. The game binds saves to its normal
    # console MAC, so create it once and keep user/per-game settings intact.
    config = Path(os.getenv("XDG_CONFIG_HOME", Path.home() / ".config")) / "ppsspp/PSP/SYSTEM/ppsspp.ini"
    config.parent.mkdir(parents=True, exist_ok=True)
    if not config.exists():
        mac = ":".join(f"{byte:02x}" for byte in b"\x02" + os.urandom(5))
        with tempfile.NamedTemporaryFile(mode="w", dir=config.parent) as out:
            out.write(f"[SystemParam]\nMacAddress = {mac}\n")
            out.flush()
            try:
                os.link(out.name, config)
            except FileExistsError:
                pass
    profile.parent.mkdir(parents=True, exist_ok=True)
    if current != integration:
        with tempfile.NamedTemporaryFile(mode="w", dir=profile.parent, delete=False) as out:
            json.dump(integration, out, indent=2)
            out.write("\n")
            out.flush()
        os.replace(out.name, profile)
    print(f"Installed PSP integration at {profile}")


if __name__ == "__main__":
    main()
