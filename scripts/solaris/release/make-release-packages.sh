#!/usr/bin/env bash
set -euo pipefail

W="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
V="${CODEX_RELEASE_VERSION:-0.177.4+illumos.1}"
UPSTREAM_TAG="${CODEX_UPSTREAM_TAG:-rust-v0.177.4}"
UPSTREAM_COMMIT="${CODEX_UPSTREAM_COMMIT:-50c90d2e9294930c2a5ee77eb106498f1e2a096e}"
PORT_COMMIT="${CODEX_PORT_COMMIT:-$(git -C "$W" rev-parse HEAD 2>/dev/null || echo uncommitted)}"
ARTIFACTS_DIR="${CODEX_ARTIFACTS_DIR:-$W/release-artifacts}"
OUT="${CODEX_RELEASE_OUT:-$W/release-dist}"

# Do not embed the build account or its numeric IDs in USTAR headers.
case "$(tar --version)" in
  *bsdtar*) owner_flags=(--uid 0 --gid 0 --uname root --gname root) ;;
  *GNU*) owner_flags=(--owner=0 --group=0 --numeric-owner) ;;
  *) echo 'Packaging requires bsdtar or GNU tar' >&2; exit 1 ;;
esac

mkdir -p "$OUT"

for arch in x86_64-unknown-illumos aarch64-unknown-illumos; do
  case "$arch" in
    x86_64-unknown-illumos)
      src="$ARTIFACTS_DIR/x86"
      sysroot='OmniOS r151058, amd64'
      v8sha='20c293507a90e0c7d3311856ed0d973b5f94f4c40ed59955dc8095ca482ba0f9'
      ;;
    aarch64-unknown-illumos)
      src="$ARTIFACTS_DIR/arm64"
      sysroot='OmniOS r151061 braich, arm64'
      v8sha='08fd56a25b33173fb04a6a0ee2ce6ad947c541dbeab243e80c14c1c5f7b53a8f'
      ;;
  esac

  for bin in codex codex-code-mode-host codex-exec-server rg; do
    if [ ! -f "$src/$bin" ]; then
      echo "Missing required binary: $src/$bin" >&2
      exit 1
    fi
  done

  pkg="codex-$V-$arch"
  dir="$OUT/$pkg"
  rm -rf "$dir"
  mkdir -p "$dir/bin" "$dir/codex-path" "$dir/codex-resources" "$dir/licenses/native" "$dir/licenses/ripgrep" "$dir/desktop-ssh-compat"
  cp -p "$src/codex" "$src/codex-code-mode-host" "$src/codex-exec-server" "$dir/bin/"
  cp -p "$src/rg" "$dir/codex-path/rg"
  chmod 755 "$dir/bin/"* "$dir/codex-path/rg"

  cat > "$dir/codex-package.json" <<JSON
{
  "layoutVersion": 1,
  "version": "$V",
  "target": "$arch",
  "variant": "codex",
  "entrypoint": "bin/codex",
  "execServer": "bin/codex-exec-server",
  "resourcesDir": "codex-resources",
  "pathDir": "codex-path"
}
JSON

  cp -p "$W/LICENSE" "$W/NOTICE" "$dir/"
  if [ -f "$W/scripts/solaris/release/licenses/THIRD-PARTY-LICENSES.md" ]; then
    cp -p "$W/scripts/solaris/release/licenses/THIRD-PARTY-LICENSES.md" "$dir/"
  fi
  cp -p "$W/scripts/solaris/release/licenses/native/"* "$dir/licenses/native/"
  cp -p "$W/scripts/solaris/release/licenses/ripgrep/"* "$dir/licenses/ripgrep/"
  cp -p "$W/scripts/solaris/desktop-ssh-compat/awk" "$W/scripts/solaris/desktop-ssh-compat/profile.sh" "$dir/desktop-ssh-compat/"

  cat > "$dir/BUILD-INFO" <<INFO
Codex $V for $arch (non-debug release)
Port commit: $PORT_COMMIT
Upstream: https://github.com/openai/codex at $UPSTREAM_TAG ($UPSTREAM_COMMIT)
rustc 1.99.1 (58cf8f9c3 2026-10-13)
Homebrew clang 23.1.7 / LLD 23.1.7
Rusty V8 152.2.0 / V8 15.2.124.1
V8 static archive SHA-256: $v8sha
ripgrep 15.2.0
Sysroot: $sysroot
Source paths remapped to /usr/src/build; release binaries stripped; USTAR owners normalized to root:root.
INFO

  (cd "$dir" && find . -type f ! -name SHA256SUMS -print0 | sort -z | xargs -0 shasum -a 256 | sed 's|  \./|  |' > SHA256SUMS)
  (cd "$OUT" && COPYFILE_DISABLE=1 tar --format=ustar "${owner_flags[@]}" -czf "$pkg.tar.gz" "$pkg")
  shasum -a 256 "$OUT/$pkg.tar.gz" | awk '{print $1}' > "$OUT/$pkg.tar.gz.sha256"
  echo "PACKAGE $pkg $(du -h "$OUT/$pkg.tar.gz" | cut -f1)"
done
