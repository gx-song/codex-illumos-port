#!/usr/bin/env python3
"""Prepare private, version-locked source overrides for an illumos BE build."""

import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import tomllib


def prepare_crate(package, patch, src, cache):
    name = f'{package["name"]}-{package["version"]}'
    dest = src / name
    digest = package["checksum"]
    signature = digest + ":" + hashlib.sha256(patch.read_bytes()).hexdigest()
    stamp = dest / ".codex-be-source"
    if stamp.is_file() and stamp.read_text() == signature:
        return dest

    with tempfile.TemporaryDirectory(dir=src) as scratch:
        archive = next(cache.glob(f"*/{name}.crate"), None)
        if archive is None:
            archive = Path(scratch) / f"{name}.crate"
            url = f'https://static.crates.io/crates/{package["name"]}/{archive.name}'
            subprocess.run(["curl", "-fsSL", "--retry", "2", url, "-o", archive], check=True)
        if hashlib.sha256(archive.read_bytes()).hexdigest() != digest:
            raise SystemExit(f"Checksum mismatch for {archive}")
        subprocess.run(["tar", "xf", archive, "-C", scratch], check=True)
        staged = Path(scratch) / name
        with patch.open() as diff:
            subprocess.run(["patch", "-p1", "-d", staged], stdin=diff, check=True)
        (staged / stamp.name).write_text(signature)
        if dest.exists():
            shutil.rmtree(dest)
        staged.rename(dest)
    return dest


def get_packages(lockfile):
    with lockfile.open("rb") as lock:
        packages = {}
        for package in tomllib.load(lock)["package"]:
            packages.setdefault(package["name"], []).append(package)
        return packages


def main():
    work, rust_src, workspace_lock = map(Path, sys.argv[1:])
    patches = Path(__file__).resolve().parent
    cargo_home = Path(os.environ.get("CARGO_HOME", Path.home() / ".cargo"))
    cache = cargo_home / "registry" / "cache"
    src = work / "src"
    src.mkdir(parents=True, exist_ok=True)
    patch_for = {
        "aws-lc-sys": "aws-lc-arm64be.patch",
        "httparse": "httparse-arm64be.patch",
        "libc": "libc-arm64be.patch",
        "memchr": "memchr-aarch64-be.patch",
    }

    overrides = {}
    for lockfile, names in (
        (workspace_lock, patch_for),
        (rust_src / "Cargo.lock", ("libc", "memchr")),
    ):
        packages = get_packages(lockfile)
        overrides[lockfile] = [
            (name, prepare_crate(package, patches / patch_for[name], src, cache))
            for name in names
            for package in packages[name]
        ]

    library = src / "library"
    manifest = (rust_src / "Cargo.toml").read_text()
    for name, path in overrides[rust_src / "Cargo.lock"]:
        manifest += f'\n{name} = {{ path = "../{path.name}" }}'
    manifest += "\n"
    if not library.exists() or (
        (library / "Cargo.toml").read_text() != manifest
        or (library / "Cargo.lock").read_bytes() != (rust_src / "Cargo.lock").read_bytes()
    ):
        with tempfile.TemporaryDirectory(dir=src) as scratch:
            staged = Path(scratch) / "library"
            shutil.copytree(rust_src, staged)
            (staged / "Cargo.toml").write_text(manifest)
            if library.exists():
                shutil.rmtree(library)
            staged.rename(library)

    # A Cargo path override matches by name, so both locked zlib-rs versions
    # need individually named patches. Change only their source in a copy of
    # the workspace lockfile so Cargo can still enforce every locked version.
    zlib_patches = []
    for package in get_packages(workspace_lock)["zlib-rs"]:
        path = prepare_crate(package, patches / "zlib-rs-arm64be.patch", src, cache)
        key = json.dumps(path.name)
        value = json.dumps(str(path.resolve()))
        zlib_patches.append(f'{key} = {{ package = "zlib-rs", path = {value} }}\n')
    separator = "\n[[package]]\n"
    lock_sections = workspace_lock.read_text().split(separator)
    for index, section in enumerate(lock_sections):
        if section.startswith('name = "zlib-rs"\n'):
            lock_sections[index] = "".join(
                line for line in section.splitlines(keepends=True)
                if not line.startswith(("source = ", "checksum = "))
            )
    (work / "Cargo.lock").write_text(separator.join(lock_sections))

    if os.environ.get("CODEX_BUILD_CODE_MODE_HOST") == "1":
        # The BE fork override uses native-endian u16s instead of UTF-16LE SIMD.
        rusty = Path(os.environ["SOLARIS_ARM64BE_RUSTY_V8"])
        (expected,) = get_packages(workspace_lock)["v8"]
        vendor = json.loads((rusty.parent / "manifest.json").read_text())
        version = tomllib.loads((rusty / "Cargo.toml").read_text())["package"]["version"]
        if (version != expected["version"]
                or expected["source"].split("#")[-1] != vendor["rusty_v8_revision"]):
            raise SystemExit("BE rusty_v8 override does not match Cargo.lock")
        overrides[workspace_lock].append(("v8", rusty))

    paths = json.dumps([str(path.resolve()) for _, path in overrides[workspace_lock]])
    lockfile = json.dumps(str((work / "Cargo.lock").resolve()))
    (work / "cargo.toml").write_text(
        f"paths = {paths}\n[resolver]\nlockfile-path = {lockfile}\n"
        "[profile.release.package.aws-lc-sys]\nopt-level = 2\n"
        "[patch.crates-io]\n" + "".join(zlib_patches)
    )


if __name__ == "__main__":
    main()
