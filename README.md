# Codex for illumos (Overlay Repository)

> [!IMPORTANT]
> This is an unofficial, experimental illumos port of [OpenAI Codex](https://github.com/openai/codex) for `x86_64-unknown-illumos`, `aarch64-unknown-illumos`, and `aarch64_be-unknown-illumos`. It is not an OpenAI-supported release.

## Repository Structure

This repository contains **only** the illumos port patches, cross-compilation toolchain wrappers, packaging scripts, third-party licenses, and vendored Rusty V8 static archives (via Git LFS). It does **not** duplicate upstream Codex source files or commit history; instead, [`upstream`](./UPSTREAM_REF) is a Git submodule reference pinned to the target upstream release tag (`rust-v0.177.4`, commit `50c90d2e9294930c2a5ee77eb106498f1e2a096e`).

```text
.
├── UPSTREAM_REF            # Pinned openai/codex tag and commit
├── upstream/               # Git submodule ref -> https://github.com/openai/codex.git
├── patches/                # Clean git patches applied on top of upstream/
└── scripts/
    ├── apply-patches.sh    # Initialize upstream ref, apply patches, link scripts/solaris
    ├── verify-sanitization.sh  # Pre-release privacy & USTAR/binary sanitization gate
    └── solaris/            # Cross-compilation, packaging, docs, licenses, LFS V8 vendor
```

## Install Prebuilt Releases

Download the `x86_64-unknown-illumos`, `aarch64-unknown-illumos`, or `aarch64_be-unknown-illumos` archive and matching `.sha256` from [GitHub Releases](https://github.com/gx-song/codex-illumos-port/releases), then follow [`scripts/solaris/INSTALL.md`](scripts/solaris/INSTALL.md).

## Build From Source

```sh
git clone https://github.com/gx-song/codex-illumos-port.git
cd codex-illumos-port
git lfs pull
git submodule update --init --depth 1 upstream
./scripts/apply-patches.sh
```

After patching `upstream/`, follow [`scripts/solaris/README.md`](scripts/solaris/README.md) (or [`scripts/solaris/cross-arm64be/README.md`](scripts/solaris/cross-arm64be/README.md) for big-endian AArch64) to cross-compile `codex`, `codex-exec-server`, and `codex-code-mode-host` for `x86_64-unknown-illumos`, `aarch64-unknown-illumos`, or `aarch64_be-unknown-illumos`, then package with:

```sh
./scripts/solaris/release/make-release-packages.sh
./scripts/verify-sanitization.sh --artifacts ./release-artifacts --dist ./release-dist
```

## Documentation

- [Installation and update guide](scripts/solaris/INSTALL.md)
- [Latest release notes](scripts/solaris/RELEASE-NOTES.md)
- [Build, deploy, and configure guide](scripts/solaris/README.md)
- [Big-endian AArch64 cross-build guide](scripts/solaris/cross-arm64be/README.md)
- [Rust and dependency porting notes](scripts/solaris/PORTING_NOTES.md)
- [V8 cross-build notes](scripts/solaris/V8_BUILD.md)
- [Core feature test matrix](scripts/solaris/CORE_FEATURE_TEST.md)
- [Pre-publish sanitization checklist](scripts/solaris/PUBLISHING.md)

## Supported Features & Limits

Preserves the interactive TUI, shell and file tools, `apply_patch`, session resume, approvals, `codex-exec-server`, and V8-backed `codex-code-mode-host`. Native Linux/macOS/Windows sandboxing, desktop browser auto-launch, image clipboard integration, Sentry feedback upload, Amazon Bedrock, and Windows-only components are not supported on illumos.

Licensed under the [Apache-2.0 License](LICENSE).
