# Codex for illumos/Solaris

This directory contains an experimental cross-build path for running the Codex
CLI or standalone terminal UI on a 64-bit x86 illumos or Solaris host over SSH.

统一的中文使用流程见 [USAGE.zh-CN.md](USAGE.zh-CN.md)。

By default, `build-tui.sh` builds the standalone `codex-tui` binary. Set
`CODEX_BUILD_FULL_CLI=1` to build the multipurpose `codex` CLI required by
desktop SSH remote connections. Neither mode builds the V8-backed
`codex-code-mode-host` executable.

The TUI still uses Codex core, exec-server, app-server client/protocol, and
other internal crates. The goal is a working SSH TUI, not a new minimal Codex
architecture.

## Status

The `illumos-main-native-copy` branch now follows upstream main at
`8196bcdc18` (October 20, 2026). Main builds report `codex-cli 0.0.0`.
The full CLI cross-build passed deployment preflight, app-server initialization,
and a local Responses fixture with shell/file execution on OmniOS r151058.
The fixture also passed with both shell snapshot implementations enabled.
Fullscreen and transcript pager screens retain native terminal mouse selection;
plain Ctrl+C remains an interrupt even while application text is selected.
The V8 152.2.0 code-mode host also passed IPC initialization, array sorting,
typed-array allocation, ICU formatting and promise execution on that host.
The V8 platform patch includes the required 16-byte Solaris static TLS alignment.

The `illumos-0.156.1` branch incorporates upstream commit `b412ff32c417`
(tag `rust-v0.156.1`). On September 24, 2026, the full CLI and
`codex-code-mode-host` cross-built successfully for `x86_64-unknown-illumos`.
On an OmniOS r151058 test zone, the CLI printed `codex-cli 0.156.1`,
the app-server answered `initialize` with `platformOs: illumos`; both binaries
resolved their dynamic libraries. The code-mode host executed JavaScript and
returned `illumos-v8-ok` under the libumem mmap backend. These checks used a
temporary directory and did not replace the installed Codex binary.

The following combination was verified on September 18, 2026:

| Component | Tested value |
| --- | --- |
| Upstream Codex commit | `799f378ee7f` (tag `rust-v0.155.0`) |
| Local port commit | `0ada45d906d` |
| Codex version | `0.155.0` (`codex --version` prints `codex-cli 0.155.0`) |
| Rust target | `x86_64-unknown-illumos` |
| Rust | `1.95.0`, pinned by `codex-rs/rust-toolchain.toml` |
| LLVM and LLD | `23.1.1` from Homebrew |
| `pkgconf` | `3.0.7` from Homebrew |
| Runtime OS | OmniOS r151058, amd64 |
| Stripped full CLI | approximately 101 MiB |
| Standalone TUI | approximately 88 MiB |
| V8-backed code-mode host | approximately 163 MiB (unstripped) |

Oracle Solaris can use Rust's `x86_64-pc-solaris` target, but that path has not
been validated by this work.

## Included files

| File | Purpose |
| --- | --- |
| `build-tui.sh` | Builds and strips the standalone TUI or full CLI |
| `fetch-sysroot.sh` | Copies headers, libraries, and GCC runtime files from the target |
| `cross/` | Reusable C/C++ environment, compiler wrappers, and CMake toolchain |
| `clang-solaris.sh` | Compatibility entry for the reusable C compiler wrapper |
| `clangxx-solaris.sh` | Compatibility entry for the reusable C++ compiler wrapper |
| `ld.lld` | Compatibility entry for the reusable LLD argument translator |
| `clangd/` | Standalone LLVM/clangd cross-build environment |
| `config.toml` | Redacted self-hosted Responses gateway example |
| `remote-smoke-test.sh` | Non-destructive remote deployment checks |
| `exec-smoke.py` | Runs a shell/file round trip against a local Responses fixture |
| `code-mode-host-smoke.py` | Runs a JavaScript cell through the host IPC protocol |
| `CORE_FEATURE_TEST.md` | Interactive SSH TUI test matrix |
| `INSTALL.md` | Verify, extract, install, and update a release package |
| `PORTING_NOTES.md` | Source changes, dependency choices, and limitations |
| `PUBLISHING.md` | Public-release and secret-removal checklist |
| `RELEASE_NOTES.md` | Preview release provenance, installation, and limitations |
| `RELEASE-SYNC.md` | Current x86 and AArch64 sync release manifest and provenance |
| `release/make-release-packages.sh` | Reproduce USTAR release packages from verified binaries |

## Prerequisites

The build host needs:

- macOS with Homebrew, or a Linux distribution with a package manager
- the Rust toolchain selected by this repository
- SSH access to an ABI-compatible illumos/Solaris target
- enough local memory and disk space for a release build with fat LTO

Install the local cross-build tools on macOS:

```sh
brew install llvm lld pkgconf
(cd codex-rs && rustup target add x86_64-unknown-illumos)
```

On Linux, install an LLVM distribution that bundles `clang`, `ld.lld`, and the
LLVM binutils (Debian/Ubuntu `llvm-XX` packages, an official LLVM release
tarball, or similar), plus `pkg-config`:

```sh
sudo apt install pkg-config # and an LLVM package or tarball
(cd codex-rs && rustup target add x86_64-unknown-illumos)
```

Set `LLVM_PREFIX` when the LLVM installation is not auto-detected (for example
an official release tarball unpacked under `/opt`):

```sh
export LLVM_PREFIX=/path/to/llvm
```

Building `clangd` additionally requires:

```sh
brew install cmake ninja
```

See [clangd/README.md](clangd/README.md) for the standalone CMake/Ninja build.

For ordinary C and C++ projects, configure the reusable environment:

```sh
export SOLARIS_SYSROOT="$HOME/.cache/codex/solaris-sysroot"
scripts/solaris/cross/install.sh
eval "$(solaris-cross-env)"
```

This installs the tools under `$HOME/.local` and exports `CC`, `CXX`, Cargo
linker variables, LLVM binutils, pkg-config sysroot variables, and
`SOLARIS_CMAKE_TOOLCHAIN_FILE`. See [cross/README.md](cross/README.md) for
direct compiler, CMake, Rust, and remote validation examples.

`build-tui.sh` runs Cargo from `codex-rs`, so rustup automatically selects the
repository-pinned toolchain. Verify it before publishing a binary:

```sh
(cd codex-rs && rustc --version)
```

The target host must provide:

- SunOS 5.11 on 64-bit x86
- `/usr/include`
- `/usr/lib/amd64` and `/lib/amd64`
- 64-bit GCC startup objects and `libgcc_s.so.1` under `/usr/gcc` or
  `/opt/local/gcc*`

The scripts validate these files before compiling.

The tested OmniOS binary also resolves `liblzma.so.5` and embeds a RUNPATH to
the GCC runtime copied from the target sysroot. On the verified host this was
GCC 13.4.0 under `/opt/local/gcc13/lib/amd64`. Run `ldd` after every deployment
instead of assuming another illumos distribution has the same package layout.

## Obtain the sysroot

Set an SSH target. A jump host is optional:

```sh
export TARGET_SSH="user@illumos-host"
export SOLARIS_SSH_PROXY_JUMP="user@jump-host"
```

Copy the target userspace into a local cache:

```sh
scripts/solaris/fetch-sysroot.sh "$TARGET_SSH"
```

The default destination is:

```text
$HOME/.cache/codex/solaris-sysroot
```

Specify a different destination as the second argument when needed:

```sh
scripts/solaris/fetch-sysroot.sh \
  "$TARGET_SSH" \
  "$HOME/.cache/codex/omnios-r151058-sysroot"
```

The sysroot must match the target release and architecture. Do not commit or
redistribute it: it contains operating-system headers and libraries whose
licenses are separate from the Codex source license.

The tested sysroot occupies approximately 1.2 GiB. When replacing an existing
destination, `fetch-sysroot.sh` retains the old directory with a `.previous`
suffix, so allow roughly twice that space until the backup is reviewed and
removed.

## Build

Build the full CLI used by the deployment steps below:

```sh
export SOLARIS_SYSROOT="$HOME/.cache/codex/solaris-sysroot"
CODEX_BUILD_FULL_CLI=1 \
  scripts/solaris/build-tui.sh x86_64-unknown-illumos
```

```text
codex-rs/target/x86_64-unknown-illumos/release/codex
```

Build only the standalone TUI:

```sh
scripts/solaris/build-tui.sh x86_64-unknown-illumos
```

```text
codex-rs/target/x86_64-unknown-illumos/release/codex-tui
```

The build script uses:

- the detected online CPU count for Cargo jobs and codegen units
- `opt-level=z`
- thin LTO
- `panic=abort`
- no release debug information
- final target-only `llvm-strip --strip-all`

These settings keep the build parallel while retaining size optimization.
`panic=abort` also disables Rust panic unwinding and normal panic backtraces.
Set `CARGO_PROFILE_RELEASE_LTO=fat` when minimum artifact size is more important
than build parallelism.

For a diagnostic build with symbols and line tables:

```sh
NO_STRIP=1 scripts/solaris/build-tui.sh x86_64-unknown-illumos
```

Override parallelism with `CARGO_BUILD_JOBS` and
`CARGO_PROFILE_RELEASE_CODEGEN_UNITS`. Other release settings can be overridden
through Cargo profile environment variables such as
`CARGO_PROFILE_RELEASE_LTO`.

## Cross-linker design

Rust invokes the reusable Clang wrapper under `cross/bin` for C dependencies
and the final link.
For the illumos Rust target, the wrapper uses Clang's
`x86_64-pc-solaris2.11` frontend ABI because the Darwin-hosted illumos driver
otherwise emits macOS linker options.

The reusable `cross/bin/ld.lld` wrapper translates the Solaris driver arguments
used by this build, selects the amd64 startup objects from the sysroot, adds
the target GCC runtime, and sets:

```text
/lib/amd64/ld.so.1
```

Before Cargo starts, `build-tui.sh` compiles and links a small C probe and
checks that its ELF interpreter is correct.

`AWS_LC_SYS_CMAKE_BUILDER=0` selects the `aws-lc-sys` crate's `cc` build path,
avoiding CMake host-target inference for SunOS.

## Deploy

### Copy a single CLI binary

Use this layout if you run the CLI directly or let Desktop launch app-server
over SSH. A first managed daemon launch requires the package in the next section.

Create the destination:

```sh
ssh -J "$SOLARIS_SSH_PROXY_JUMP" "$TARGET_SSH" \
  'mkdir -p "$HOME/.local/bin"'
```

Record the expected version and checksum, then copy the binary:

```sh
artifact=codex-rs/target/x86_64-unknown-illumos/release/codex
export CODEX_EXPECTED_VERSION='codex-cli 0.177.4'
export CODEX_EXPECTED_SHA256="$(shasum -a 256 "$artifact" | awk '{print $1}')"

scp -o "ProxyJump=$SOLARIS_SSH_PROXY_JUMP" \
  "$artifact" \
  "$TARGET_SSH:.local/bin/codex.new"

ssh -J "$SOLARIS_SSH_PROXY_JUMP" "$TARGET_SSH" \
  'chmod 755 "$HOME/.local/bin/codex.new"'
```

Verify the temporary upload before replacing the installed binary. This checks
the exact version, SHA-256, dynamic libraries, and the full CLI-only
`app-server` command:

```sh
CODEX_REMOTE_BIN=.local/bin/codex.new \
CODEX_EXPECT_FULL_CLI=1 \
SOLARIS_SSH_PROXY_JUMP="$SOLARIS_SSH_PROXY_JUMP" \
  scripts/solaris/remote-smoke-test.sh "$TARGET_SSH"

ssh -J "$SOLARIS_SSH_PROXY_JUMP" "$TARGET_SSH" \
  'mv "$HOME/.local/bin/codex.new" "$HOME/.local/bin/codex"'
```

When no jump host is required, omit `-J` and the `ProxyJump` option.

### Install a daemon-capable illumos package

Build the full CLI and the matching [Code Mode host](#code-mode-host). Set
`ILLUMOS_RG_BIN` to an executable `rg` built for the target illumos machine.
Use a unique port version for each build so version reports identify the
installed release.

```sh
release=0.177.4+illumos.1
package_name="codex-illumos-$release"
package_dir="$(mktemp -d "${TMPDIR:-/tmp}/codex-package.XXXXXX")/$package_name"
artifacts=codex-rs/target/x86_64-unknown-illumos/release

install -d "$package_dir/bin" "$package_dir/codex-path"
install -m 755 "$artifacts/codex" "$package_dir/bin/codex"
install -m 755 "$artifacts/codex-code-mode-host" "$package_dir/bin/codex-code-mode-host"
install -m 755 "$ILLUMOS_RG_BIN" "$package_dir/codex-path/rg"
cat >"$package_dir/codex-package.json" <<EOF
{"version":"$release","target":"x86_64-unknown-illumos","entrypoint":"bin/codex"}
EOF
```

Copy the whole package directory to a new directory outside `CODEX_HOME` and
run the same binary preflight against the staged package. These commands assume
the SSH connection variables above. For archives extracted with native SunOS
`tar`, create the archive in USTAR format (`tar --format=ustar -czf` on the build
host) so the extractor can read the member headers.

```sh
ssh -J "$SOLARIS_SSH_PROXY_JUMP" "$TARGET_SSH" 'mkdir -p "$HOME/.local/opt"'
scp -r -o "ProxyJump=$SOLARIS_SSH_PROXY_JUMP" \
  "$package_dir" "$TARGET_SSH:.local/opt/"

CODEX_REMOTE_BIN=".local/opt/$package_name/bin/codex" \
CODEX_EXPECTED_VERSION="codex-cli $release" \
CODEX_EXPECTED_SHA256="$(shasum -a 256 "$package_dir/bin/codex" | awk '{print $1}')" \
CODEX_EXPECT_FULL_CLI=1 \
SOLARIS_SSH_PROXY_JUMP="$SOLARIS_SSH_PROXY_JUMP" \
  scripts/solaris/remote-smoke-test.sh "$TARGET_SSH"
```

To check package discovery and PID tracking, run the following on the illumos
host. This starts and stops a test daemon under a temporary `CODEX_HOME`.
The version response should include `"backend":"pid"` and the temporary socket
path.

```sh
(
  set -e
  cli="$HOME/.local/opt/codex-illumos-0.177.4+illumos.1/bin/codex"
  CODEX_HOME="$(mktemp -d "${TMPDIR:-/tmp}/codex-daemon-smoke.XXXXXX")"
  export CODEX_HOME
  trap '"$cli" app-server daemon stop >/dev/null && rm -rf -- "$CODEX_HOME"' 0
  "$cli" app-server daemon start
  "$cli" app-server daemon restart
  "$cli" app-server daemon version
)
```

For the real `CODEX_HOME`, invoke `app-server daemon start` from the packaged
CLI. On a fresh managed installation, Codex copies the package into
`$CODEX_HOME/packages/app-server-daemon/` and selects its `current/bin/codex`.
If Desktop already started an app-server on that socket, disconnect the SSH host
in Desktop. Confirm the listener's PID, send `SIGTERM` to that process, and wait
for it to exit before starting the managed daemon. Use `daemon version` to
confirm PID management before relying on `daemon restart`. To replace an existing
daemon package on illumos, run `app-server daemon update --from-cli` from the new
package.

### Enable Desktop MCP over SSH

Some Desktop builds check the reverse TCP forward with Linux's
`/proc/net/tcp` and `/proc/net/tcp6` before launching `codex app-server proxy`.
On illumos, install the compatibility scripts on the remote host:

```sh
ssh "$TARGET_SSH" 'mkdir -p "$HOME/.local/share/codex/desktop-ssh-compat"'
scp scripts/solaris/desktop-ssh-compat/awk \
  scripts/solaris/desktop-ssh-compat/profile.sh \
  "$TARGET_SSH:.local/share/codex/desktop-ssh-compat/"
ssh "$TARGET_SSH" 'chmod 755 "$HOME/.local/share/codex/desktop-ssh-compat/awk"'
```

Add this block to the remote login profile, such as `~/.profile` for ksh93:

```sh
if [ -r "$HOME/.local/share/codex/desktop-ssh-compat/profile.sh" ]; then
    . "$HOME/.local/share/codex/desktop-ssh-compat/profile.sh"
fi
```

Reconnect Desktop to use the new login environment. The compatibility script
uses the native TCP listener table and accepts the forward only when a single
IPv4 loopback listener owns its port. The profile adds it to `PATH` only for
the matching Desktop SSH command. When Desktop uses private Unix socket
forwarding, the profile uses native `mv -T` where available and falls back to
`/usr/gnu/bin/mv` on older images. Remove the profile block when using a Desktop release
with native illumos forwarding checks.

## Configure a self-hosted gateway

Copy `config.toml` to `$CODEX_HOME/config.toml`, then replace the example model
and gateway URL. Keep credentials in an environment variable:

```sh
export LOCAL_GATEWAY_API_KEY="replace-at-runtime"
```

Uncomment this line in the configuration:

```toml
env_key = "LOCAL_GATEWAY_API_KEY"
```

Do not put the token value in a Git-tracked TOML file.

The loopback HTTP URL in the sample is only appropriate when the gateway runs
on the same host or is reached through an SSH tunnel. Use HTTPS for a remote
gateway because bearer credentials sent over plain HTTP are visible on the
network.

For a private CA bundle, set one of:

```sh
export CODEX_CA_CERTIFICATE="/path/to/ca-bundle.pem"
export SSL_CERT_FILE="/path/to/ca-bundle.pem"
```

The gateway must implement the OpenAI Responses protocol at
`POST <base_url>/responses`, including streaming events and the function/tool
call forms used by Codex. A Chat Completions-only endpoint is insufficient.

Live web search is a Responses hosted tool. If the gateway does not implement
it, set `web_search = "disabled"` and omit `--search`.

## Configure Amazon Bedrock

The illumos build includes the Amazon Bedrock provider. Select it in
`config.toml`:

```toml
model_provider = "amazon-bedrock"

[model_providers.amazon-bedrock.aws]
profile = "codex-bedrock"
region = "us-east-1"
```

The provider also accepts the AWS SDK default credential and region chains.
For a non-EC2 illumos host, set a usable home directory and disable IMDS
probing so missing credentials fail promptly:

```sh
export HOME="$HOME"
export AWS_PROFILE="codex-bedrock"
export AWS_REGION="us-east-1"
export AWS_EC2_METADATA_DISABLED=true
```

Bedrock support is experimental on this port. Validate the selected profile,
region, session token handling, TLS trust, and one real signed request on the
target host before publishing a binary.

## Code mode host

`codex-code-mode-host` embeds V8. Upstream does not publish illumos archives;
this port supplies a matching archive and generated ABI bindings under `vendor/`.
Build the host separately:

```sh
scripts/solaris/build-code-mode-host.sh --release
```

The script checks the workspace V8 version and both vendored checksums before
building. When the workspace updates V8, rebuild the archive and bindings
together; see [V8_BUILD.md](V8_BUILD.md) for the build configuration and platform
patches. Regular host builds reuse those files and do not rebuild V8.

The illumos runtime smoke test uses `libumem` with its mmap backend:

```sh
LD_PRELOAD_64=libumem.so UMEM_OPTIONS=backend=mmap \
  python3 scripts/solaris/code-mode-host-smoke.py /path/to/codex-code-mode-host
```

Keep code mode disabled if the matching host has not been installed beside the
CLI:

```toml
[features]
code_mode = false
```

## Validate

On the target, test a real shell/file tool round trip without model credentials:

```sh
python3 scripts/solaris/exec-smoke.py /path/to/codex
python3 scripts/solaris/exec-smoke.py /path/to/codex --shell-snapshot
```

The fixture uses a loopback HTTP server and an isolated temporary directory. It
explicitly bypasses the Codex sandbox to exercise the target OS execution path;
it does not validate an OS sandbox or a real gateway.

Run the automated deployment checks from the build host:

```sh
SOLARIS_SSH_PROXY_JUMP="$SOLARIS_SSH_PROXY_JUMP" \
  scripts/solaris/remote-smoke-test.sh \
  "$TARGET_SSH" \
  "example/model-a" \
  "example/model-b"
```

The static `model-catalog.json` file is optional. Model arguments require that
file and verify its exact model set. Without model arguments, a missing static
catalog produces a warning because the gateway may provide models through
another configured mechanism.

Then follow [CORE_FEATURE_TEST.md](CORE_FEATURE_TEST.md) for Responses
streaming, shell execution, file operations, `apply_patch`, approvals, web
search, interruption, and session resume.

Use `REDACT_OUTPUT=1` when capturing preflight output for a public issue:

```sh
REDACT_OUTPUT=1 \
SOLARIS_SSH_PROXY_JUMP="$SOLARIS_SSH_PROXY_JUMP" \
  scripts/solaris/remote-smoke-test.sh "$TARGET_SSH"
```

## Security boundary

Codex has no native Seatbelt, Landlock/seccomp, or Windows sandbox backend on
illumos/Solaris. `read-only` and `workspace-write` can influence policy and
approval decisions, but they do not create an OS-enforced process sandbox.

Run the binary in an illumos zone or another external isolation boundary, use a
dedicated Unix account, and review approval settings before allowing
model-generated commands.

## Publishing

Read [PUBLISHING.md](PUBLISHING.md) before pushing a branch or attaching a
binary to a GitHub release. In particular, do not publish:

- copied sysroot files
- gateway tokens or private model catalogs
- SSH hostnames, addresses, or usernames
- session rollout files or TUI logs
- locally generated binaries unless release provenance and system-library
  requirements are documented
