# Codex illumos Release `0.177.4+illumos.1`

This is an unofficial, experimental non-debug port of [OpenAI Codex](https://github.com/openai/codex) for illumos, not an OpenAI-supported release.

- **Upstream release**: [`openai/codex` `rust-v0.177.4`](https://github.com/openai/codex/releases/tag/rust-v0.177.4) (`50c90d2e9294930c2a5ee77eb106498f1e2a096e`)
- **Targets**: `x86_64-unknown-illumos` and `aarch64-unknown-illumos`

## Packages

| Target | Archive | Included Binaries |
| --- | --- | --- |
| `x86_64-unknown-illumos` | `codex-0.177.4+illumos.1-x86_64-unknown-illumos.tar.gz` | `bin/codex`, `bin/codex-code-mode-host`, `bin/codex-exec-server`, `codex-path/rg` |
| `aarch64-unknown-illumos` | `codex-0.177.4+illumos.1-aarch64-unknown-illumos.tar.gz` | `bin/codex`, `bin/codex-code-mode-host`, `bin/codex-exec-server`, `codex-path/rg` |

Each USTAR gzip archive contains a single top-level package directory with the canonical Codex layout (`bin/`, `codex-path/`, `codex-resources/`, `codex-package.json`, licenses, `BUILD-INFO`, and `SHA256SUMS`) compatible with native SunOS `tar`. Download the matching `.tar.gz.sha256`, verify the checksum, and follow [INSTALL.md](INSTALL.md).

## Build Provenance

- Non-debug Rust release profile (`CARGO_PROFILE_RELEASE_DEBUG=none`), stripped with `llvm-strip --strip-all`.
- Source paths remapped to `/usr/src/build`; USTAR tar headers normalized to `root:root` (`0:0`).
- Rust `1.99.1`; LLVM Clang/LLD `23.1.7`.
- Rusty V8 `152.2.0` / V8 `15.2.124.1` (x86_64 and AArch64 illumos static archives vendored via Git LFS under `scripts/solaris/vendor/`).
- ripgrep `15.2.0`.

## Known Limits

Binaries are dynamically linked against the OmniOS userspace recorded in `BUILD-INFO`; compatibility with other illumos distributions or Oracle Solaris is not guaranteed.
