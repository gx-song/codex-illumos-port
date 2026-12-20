#!/usr/bin/env bash
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
W="$(cd "$here/../../.." && pwd)"
solaris="$W/scripts/solaris"
V="${CODEX_RELEASE_VERSION:-0.177.4+illumos.2}"
UPSTREAM_TAG="${CODEX_UPSTREAM_TAG:-rust-v0.177.4}"
UPSTREAM_COMMIT="${CODEX_UPSTREAM_COMMIT:-50c90d2e9294930c2a5ee77eb106498f1e2a096e}"
PORT_COMMIT="${CODEX_PORT_COMMIT:-$(git -C "$W" rev-parse HEAD 2>/dev/null || echo uncommitted)}"
ARTIFACTS_DIR="${CODEX_ARTIFACTS_DIR:-$W/release-artifacts}"
OUT="${CODEX_RELEASE_OUT:-$W/release-dist}"

usage() {
  cat <<'USAGE'
Usage: make-release-packages.sh [TARGET [ARTIFACT_DIR]]
With no arguments, package each populated target in release-artifacts/{x86,arm64,arm64be}.
ARTIFACT_DIR must contain codex and rg. It may also contain codex-code-mode-host
and codex-exec-server. Set CODEX_RELEASE_RG to use an rg binary elsewhere.
USAGE
}

case "${1:-}" in
  -h|--help) usage; exit 0 ;;
esac
if [[ $# -gt 2 ]]; then
  usage >&2
  exit 2
fi

# Do not embed the build account or its numeric IDs in USTAR headers.
case "$(tar --version)" in
  *bsdtar*) owner_flags=(--uid 0 --gid 0 --uname root --gname root) ;;
  *GNU*) owner_flags=(--owner=0 --group=0 --numeric-owner) ;;
  *) echo 'Packaging requires bsdtar or GNU tar' >&2; exit 1 ;;
esac

readelf="${SOLARIS_READELF:-}"
if [[ -z "$readelf" ]]; then
  readelf="$(command -v llvm-readelf || command -v readelf || true)"
  readelf="${readelf:-${SOLARIS_LLVM_BIN:-/opt/homebrew/opt/llvm/bin}/llvm-readelf}"
fi

check_elf() {
  local filename=$1 expected=$2 actual headers
  if [[ ! -f "$filename" ]]; then
    printf 'Missing release binary: %s\n' "$filename" >&2
    return 2
  fi
  actual="$(bash "$solaris/desktop-ssh-compat/detect-target.sh" "$filename")"
  if [[ "$actual" != "$expected" ]]; then
    printf '%s is %s, expected %s\n' "$filename" "$actual" "$expected" >&2
    return 2
  fi
  if [[ -x "$readelf" ]]; then
    headers="$(LC_ALL=C "$readelf" -l "$filename")"
    case "$expected:$headers" in
      x86_64-*:*'Requesting program interpreter: /lib/amd64/ld.so.1]'* | \
      x86_64-*:*'Requesting program interpreter: /lib/64/ld.so.1]'* | \
      aarch64-*:*'Requesting program interpreter: /lib/64/ld.so.1]'* | \
      aarch64*-*:*'Requesting program interpreter: /lib/ld.so.1]'*) ;;
      *)
        printf 'Unexpected or missing illumos ELF interpreter in %s\n' "$filename" >&2
        return 2
        ;;
    esac
  fi
}

mkdir -p "$OUT"

targets=(x86_64-unknown-illumos aarch64-unknown-illumos aarch64_be-unknown-illumos)
if [[ $# -gt 0 ]]; then
  targets=("$1")
fi

packaged=0
for arch in "${targets[@]}"; do
  case "$arch" in
    x86_64-unknown-illumos)
      default_src="$ARTIFACTS_DIR/x86"
      sysroot="${CODEX_RELEASE_SYSROOT:-OmniOS r151058, amd64}"
      linker_info="${CODEX_RELEASE_LINKER:-Homebrew clang 23.1.7 / LLD 23.1.7}"
      v8sha="${CODEX_RELEASE_V8_SHA256:-20c293507a90e0c7d3311856ed0d973b5f94f4c40ed59955dc8095ca482ba0f9}"
      ;;
    aarch64-unknown-illumos)
      default_src="$ARTIFACTS_DIR/arm64"
      sysroot="${CODEX_RELEASE_SYSROOT:-OmniOS r151061 braich, arm64}"
      linker_info="${CODEX_RELEASE_LINKER:-Homebrew clang 23.1.7 / LLD 23.1.7}"
      v8sha="${CODEX_RELEASE_V8_SHA256:-08fd56a25b33173fb04a6a0ee2ce6ad947c541dbeab243e80c14c1c5f7b53a8f}"
      ;;
    aarch64_be-unknown-illumos)
      default_src="$ARTIFACTS_DIR/arm64be"
      sysroot="${CODEX_RELEASE_SYSROOT:-illumos-arm64be-2026.12}"
      linker_info="${CODEX_RELEASE_LINKER:-Codex illumos BE8 LLD 23.1.7 / Homebrew clang 23.1.7}"
      v8sha="${CODEX_RELEASE_V8_SHA256:-9077dd44012ef7fd45a202465b1d62f037ac1b0b6cdee2b7b10aa6b73fdcd51b}"
      ;;
    *)
      echo "Unsupported release target: $arch" >&2
      exit 2
      ;;
  esac

  src="${2:-$default_src}"
  if [[ $# -eq 0 && ! -f "$src/codex" ]]; then
    continue
  fi

  rg_bin="${CODEX_RELEASE_RG:-$src/rg}"
  check_elf "$src/codex" "$arch"
  check_elf "$rg_bin" "$arch"

  host_included=false
  if [[ -f "$src/codex-code-mode-host" ]]; then
    check_elf "$src/codex-code-mode-host" "$arch"
    host_included=true
  fi

  exec_server_included=false
  if [[ -f "$src/codex-exec-server" ]]; then
    check_elf "$src/codex-exec-server" "$arch"
    exec_server_included=true
  fi

  pkg="codex-$V-$arch"
  dir="$OUT/$pkg"
  rm -rf "$dir"
  mkdir -p "$dir/bin" "$dir/codex-path" "$dir/codex-resources" \
    "$dir/licenses/native" "$dir/licenses/ripgrep" "$dir/desktop-ssh-compat"

  install -m 755 "$src/codex" "$dir/bin/codex"
  install -m 755 "$rg_bin" "$dir/codex-path/rg"
  if [[ "$host_included" == true ]]; then
    install -m 755 "$src/codex-code-mode-host" "$dir/bin/codex-code-mode-host"
  fi
  if [[ "$exec_server_included" == true ]]; then
    install -m 755 "$src/codex-exec-server" "$dir/bin/codex-exec-server"
  fi

  {
    cat <<JSON
{
  "layoutVersion": 1,
  "version": "$V",
  "target": "$arch",
  "variant": "codex",
  "entrypoint": "bin/codex",
  "codeModeHostIncluded": $host_included,
JSON
    if [[ "$exec_server_included" == true ]]; then
      printf '  "execServer": "bin/codex-exec-server",\n'
    fi
    cat <<'JSON'
  "resourcesDir": "codex-resources",
  "pathDir": "codex-path"
}
JSON
  } > "$dir/codex-package.json"

  cp -p "$W/LICENSE" "$W/NOTICE" "$solaris/INSTALL.md" "$dir/"
  if [[ -f "$here/licenses/THIRD-PARTY-LICENSES.md" ]]; then
    cp -p "$here/licenses/THIRD-PARTY-LICENSES.md" "$dir/"
  fi
  cp -p "$here/licenses/native/"* "$dir/licenses/native/"
  cp -p "$here/licenses/ripgrep/"* "$dir/licenses/ripgrep/"
  cp -p "$solaris/desktop-ssh-compat/"{awk,detect-target.sh,profile.sh} "$dir/desktop-ssh-compat/"

  cat > "$dir/BUILD-INFO" <<INFO
Codex $V for $arch (non-debug release)
Port commit: $PORT_COMMIT
Upstream: https://github.com/openai/codex at $UPSTREAM_TAG ($UPSTREAM_COMMIT)
rustc 1.99.1 (58cf8f9c3 2026-10-13)
$linker_info
V8 code-mode host included: $host_included
Rusty V8 152.2.0 / V8 15.2.124.1
V8 static archive SHA-256: $v8sha
ripgrep 15.2.0
Sysroot: $sysroot
Source paths remapped to /usr/src/build; release binaries stripped; USTAR owners normalized to root:root.
INFO

  (cd "$dir" && LC_ALL=C find . -type f ! -name SHA256SUMS -print0 | LC_ALL=C sort -z | xargs -0 shasum -a 256 | sed 's|  \./|  |' > SHA256SUMS)
  (cd "$OUT" && COPYFILE_DISABLE=1 tar --format=ustar "${owner_flags[@]}" -czf "$pkg.tar.gz" "$pkg")
  shasum -a 256 "$OUT/$pkg.tar.gz" | awk '{print $1}' > "$OUT/$pkg.tar.gz.sha256"
  echo "PACKAGE $pkg $(du -h "$OUT/$pkg.tar.gz" | cut -f1)"
  packaged=1
done

if [[ "$packaged" -eq 0 ]]; then
  echo "No release binaries found in $ARTIFACTS_DIR." >&2
  exit 2
fi
