# Big-endian AArch64 illumos cross-build

Build on macOS with the workspace Rust toolchain and its `rust-src` component,
Homebrew LLVM 23.1.7, CMake, Ninja, and Python 3.11 or later. Use a sysroot from the target
illumos image, including its OpenSSL headers and shared libraries. The
arm64-unified cross SDK supplies a static BE LLVM unwinder. Its Rust 1.97.1
rlibs are tied to that compiler, so Cargo builds std with the workspace compiler.

```sh
work="$PWD/codex-rs/target/arm64be-work"
assets="$HOME/Downloads/illumos_arm/arm64-unified/out/arm64be"
scripts/solaris/cross-arm64be/build-lld.sh
mkdir -p "$work/sysroot" "$work/sdk"
set -o pipefail
ssh -C root@<be-illumos-host> 'cd / && tar cf - usr/include usr/lib lib' |
    tar xf - -C "$work/sysroot"
tar xzf "$assets/rust/arm64be-rust-cross-1.97.1.tar.gz" -C "$work/sdk"
export SOLARIS_ARM64BE_SYSROOT="$work/sysroot"
export SOLARIS_ARM64BE_UNWIND="$work/sdk/arm64be-rust-cross-1.97.1/lib/libunwind.a"
export SOLARIS_ARM64BE_LIBGCC="$assets/builtins/archive/lib/libgcc_be.a"
CODEX_BUILD_FULL_CLI=1 scripts/solaris/build-tui.sh aarch64_be-unknown-illumos
```

The build detects Python 3.11 or later on `PATH`. Use `SOLARIS_PYTHON` to
select a particular executable.

The default package is `codex-tui`. Set `CODEX_BUILD_FULL_CLI=1` for
`codex-cli --bin codex`, which includes the `exec` and `app-server`
subcommands. The separate V8-backed `codex-code-mode-host` requires its own
BE V8 archive and ABI bindings.

The build uses `-Zjson-target-spec -Zbuild-std=std,panic_abort` and
`--locked --release`. The default profile uses opt-level 1, 16 codegen
units, and panic abort. LLD uses the BE ELF emulation, the target CRT, the
SysV hash table and `/lib/ld.so.1`. The workspace lockfile stays in force
with private, checksum-verified copies of patched crates. The patch for
`libc` supplies the BE AArch64 context ABI. This build uses the scalar
`memchr` path and portable C in AWS-LC. `httparse` uses its scalar path
because the NEON implementation misreads valid HTTP tokens on AArch64 BE,
including WebSocket upgrade requests and HTTP/1.1 HTTPS responses.
Both locked versions of `zlib-rs` use the scalar Adler-32 implementation
on AArch64 BE so valid compressed assets pass checksum verification.

Stock LLD 23.1.7 writes some AArch64 thunk opcodes using the object's data
endianness. BE8 instructions are little-endian, so a large binary that needs
those thunks can fault during CRT startup. `build-lld.sh` builds a local
LLD with the instruction writes corrected. `SOLARIS_LD` can select another
linker that has the BE8 thunk fix. The build defaults to
`$work/lld-build/bin/ld.lld`.

The CLI output defaults to
`codex-rs/target/aarch64_be-unknown-illumos/release/codex`. Copy it,
`scripts/solaris/exec-smoke.py`, and `terminal-smoke.py` to the target and run
the following in their destination directory.

```sh
ldd -r ./codex
./codex --version
./codex --help
python3 exec-smoke.py "$PWD/codex"
python3 exec-smoke.py "$PWD/codex" --tls
python3 terminal-smoke.py "$PWD/codex" --no-daemon
```

Pass the installed package's `bin/codex` to `terminal-smoke.py` without
`--no-daemon` to also verify TUI daemon startup. The smoke test stops its
daemon when it exits.

The Responses fixtures use loopback and temporary state. The TLS fixture
uses a private trust anchor. The image's normal CA bundle is at
`/etc/ssl/cacert.pem` and is also available as `/usr/ssl/cert.pem`.

## Code-mode host with JavaScript JIT and WebAssembly

Keep the V8 build outside the checkout. The BE vendor directory contains
`librusty_v8.a`, matching `src_binding_prefixed.rs`, ICU 78 `icudtb.dat`,
`manifest.json`, and a private `rusty-v8/` copy of the fork pinned in
`Cargo.lock` with `04-rusty-v8-utf16.patch` applied. The static library embeds
the BE ICU data and a snapshot produced by running the matching `mksnapshot`
on the BE target. Runtime installation only needs the host binary.

The manifest must identify the target, `rusty_v8_version` and
`rusty_v8_revision`, and list SHA-256 hashes under `sha256` for the archive,
binding, ICU data and fork files. Set `features.jitless` to false and verify
`sparkplug`, `maglev`, `turbofan`, `webassembly`, `i18n` and `array_sort_fix`
before recording them as true in `features`. The last flag requires the
workspace mixed-element Array.sort fix in both optimizing compilers.

With the same sysroot, SDK and patched linker as the CLI, run

```sh
# Defaults to the vendored LFS archive at scripts/solaris/vendor/arm64be.
# Set V8_BE_VENDOR_DIR to override with an external build directory.
CODEX_ILLUMOS_TARGET=aarch64_be-unknown-illumos \
  scripts/solaris/build-code-mode-host.sh --release
export CODEX_RELEASE_V8_SHA256="$(shasum -a 256 "${V8_BE_VENDOR_DIR:-scripts/solaris/vendor/arm64be}/librusty_v8.a" | awk '{print $1}')"
```

The BE host enables WebAssembly in ordinary code cells. UI plugin processes
still disable JIT and reject Wasm. To check an unpacked package, run the
following on the build machine with `protoc`, Python `h2` and `protobuf`
installed. SSH carries gRPC over stdio without a network listener.

```sh
python3 scripts/solaris/cross-arm64be/code-mode-grpc-smoke.py \
  --ssh "$BE_HOST" "$REMOTE_PACKAGE/bin/codex-code-mode-host"
```

The test checks hot loops, Float64, ICU, Unicode, cross-cell state, error
recovery and asynchronous Wasm instantiation. It checks the byte sequence
`78 56 34 12` after an i32.store of `0x12345678` alongside the native BE
`12 34 56 78`. Use `--libc` to repeat without the CLI's libumem preload.

## Release archive

To build the release archive, pass the directory containing the CLI. Use a
verified big-endian ripgrep build for `CODEX_RELEASE_RG`. The packager
includes a matching `codex-code-mode-host` or `codex-exec-server` from that
directory when available.

```sh
CODEX_RELEASE_OUT="$work/release" \
CODEX_RELEASE_RG=/path/to/be/rg \
CODEX_RELEASE_SYSROOT='illumos-arm64be-2026.12' \
CODEX_RELEASE_LINKER="$("$work/lld-build/bin/ld.lld" --version)" \
  scripts/solaris/release/make-release-packages.sh aarch64_be-unknown-illumos \
    codex-rs/target/aarch64_be-unknown-illumos/release
```
