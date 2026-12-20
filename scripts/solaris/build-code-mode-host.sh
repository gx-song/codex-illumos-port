#!/usr/bin/env bash
#
# Build the illumos-native `codex-code-mode-host` against the vendored V8
# static archive. This avoids rebuilding V8 from source: the archive under
# `scripts/solaris/vendor/librusty_v8.a` is consumed through the official
# `RUSTY_V8_ARCHIVE` override, and the matching generated binding is supplied
# through `RUSTY_V8_SRC_BINDING_PATH`.
#
# Prerequisites (same as the rest of the illumos cross build):
#   - LLVM/Clang + lld (set LLVM_PREFIX, or let env.sh discover it)
#   - an illumos sysroot (set SOLARIS_SYSROOT, or use the default cache path)
#   - the rust toolchain from codex-rs/rust-toolchain.toml with the
#     x86_64-unknown-illumos target installed
#
# Usage:
#   scripts/solaris/build-code-mode-host.sh [--release]
#   For aarch64_be-unknown-illumos, set CODEX_ILLUMOS_TARGET and
#   V8_BE_VENDOR_DIR as described in cross-arm64be/README.md.
#
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo_root="$(cd "${script_dir}/../.." && pwd)"
if [[ ! -d "${repo_root}/codex-rs" && -d "${repo_root}/upstream/codex-rs" ]]; then
  repo_root="${repo_root}/upstream"
fi
export STABLE_GIT_COMMIT="${STABLE_GIT_COMMIT:-$(git -C "${repo_root}" rev-parse HEAD)}"
target="${CODEX_ILLUMOS_TARGET:-x86_64-unknown-illumos}"
case "${target}" in
  x86_64-unknown-illumos) vendor_dir="${script_dir}/vendor" ;;
  aarch64-unknown-illumos) vendor_dir="${script_dir}/vendor/arm64" ;;
  aarch64_be-unknown-illumos) vendor_dir="${V8_BE_VENDOR_DIR:-${script_dir}/vendor/arm64be}" ;;
  *) echo "Unsupported V8 vendor target: ${target}" >&2; exit 2 ;;
esac
if [[ "$vendor_dir" != /* ]]; then
  vendor_dir="$PWD/$vendor_dir"
fi
archive="${vendor_dir}/librusty_v8.a"
binding="${vendor_dir}/src_binding_prefixed.rs"

if [[ ! -f "${archive}" ]]; then
  echo "Vendored V8 archive not found: ${archive}" >&2
  echo "Run the one-time V8 cross build, then place the archive here." >&2
  exit 2
fi
if [[ ! -f "${binding}" ]]; then
  echo "Vendored V8 binding not found: ${binding}" >&2
  exit 2
fi

# Keep the archive and generated layout bindings tied to the workspace V8 API.
# A stale archive can link partially while exposing incompatible C++ object layouts.
archive_sha=$(python3 - "${repo_root}/codex-rs/Cargo.toml" "${vendor_dir}" "$target" <<'VERIFY_V8'
import hashlib
import json
import re
import sys
from pathlib import Path

workspace = Path(sys.argv[1]).read_text()
vendor = Path(sys.argv[2])
manifest_path = vendor / "manifest.json"
if not manifest_path.is_file():
    sys.exit("Vendored illumos V8 manifest is missing; rebuild the archive and bindings.")
manifest = json.loads(manifest_path.read_text())
if sys.argv[3] == "aarch64_be-unknown-illumos":
    features = manifest.get("features", {})
    required = ("sparkplug", "maglev", "turbofan", "webassembly", "i18n", "array_sort_fix")
    if (manifest.get("target") != sys.argv[3] or features.get("jitless") is not False
            or not all(features.get(key) is True for key in required)):
        sys.exit("Expected BE illumos V8 with JS JIT, Wasm, ICU and the Array.sort fix.")
    files = {"librusty_v8.a", "src_binding_prefixed.rs", "icudtb.dat",
             "rusty-v8/src/string.rs", "rusty-v8/Cargo.toml", "rusty-v8/build.rs"}
    if not files.issubset(manifest["sha256"]):
        sys.exit("Missing BE V8 checksums.")
version = re.search(r'^v8\s*=\s*"=?([^"\n]+)"', workspace, re.MULTILINE)
if version is None or version.group(1) != manifest["rusty_v8_version"]:
    sys.exit("Vendored illumos V8 does not match Cargo.toml; rebuild the archive and bindings.")
for name, expected in manifest["sha256"].items():
    digest = hashlib.sha256()
    with (vendor / name).open("rb") as source:
        for chunk in iter(lambda: source.read(1024 * 1024), b""):
            digest.update(chunk)
    if digest.hexdigest() != expected:
        sys.exit(f"Vendored V8 checksum mismatch: {name}")
print(manifest["sha256"]["librusty_v8.a"])
VERIFY_V8
)

if [[ "$target" == aarch64_be-unknown-illumos ]]; then
  # Only link the verified local archive, including in a reused Cargo target.
  unset V8_FROM_SOURCE RUSTY_V8_SKIP_DOWNLOAD
  export RUSTY_V8_ARCHIVE="$archive" RUSTY_V8_SRC_BINDING_PATH="$binding"
  # The pinned fork tracks the digest even if the archive path stays the same.
  export RUSTY_V8_ARCHIVE_SHA256="$archive_sha"
  export SOLARIS_ARM64BE_RUSTY_V8="$vendor_dir/rusty-v8"
  export CODEX_BUILD_CODE_MODE_HOST=1
  exec "${script_dir}/cross-arm64be/build.sh"
fi

profile=""
if [[ "${1:-}" == "--release" ]]; then
  profile="--release"
fi

cd "${repo_root}/codex-rs"

# Reuse the cross-compilation environment (CC/CXX, linker, sysroot, LLVM tools).
cross_env="$(bash "${script_dir}/cross/env.sh")"
eval "${cross_env}"

# Point openssl-sys at the sysroot headers and libraries, the same way
# build-tui.sh does. The host binary links OpenSSL through the -sys crate.
sysroot="${SOLARIS_SYSROOT:-${HOME}/.cache/codex/solaris-sysroot}"
openssl_include_dir="${sysroot}/usr/include"
openssl_libdir=""
for candidate in "${sysroot}/usr/lib/amd64" "${sysroot}/lib/amd64"; do
  if [[ -e "${candidate}/libssl.so" && -e "${candidate}/libcrypto.so" ]]; then
    openssl_libdir="${candidate}"
    break
  fi
done
if [[ -z "${openssl_libdir}" ]]; then
  echo "Sysroot is missing amd64 libssl.so and libcrypto.so." >&2
  exit 2
fi
export X86_64_UNKNOWN_ILLUMOS_OPENSSL_INCLUDE_DIR="${openssl_include_dir}"
export X86_64_UNKNOWN_ILLUMOS_OPENSSL_LIB_DIR="${openssl_libdir}"
export AWS_LC_SYS_CMAKE_BUILDER="${AWS_LC_SYS_CMAKE_BUILDER:-0}"

export RUSTY_V8_ARCHIVE="${archive}"
export RUSTY_V8_SRC_BINDING_PATH="${binding}"

exec cargo build -p codex-code-mode-host \
  --target "${target}" \
  ${profile} \
  --locked
