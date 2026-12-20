#!/usr/bin/env bash
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo="$(cd "$here/../../.." && pwd)"
if [[ ! -d "$repo/codex-rs" && -d "$repo/upstream/codex-rs" ]]; then
    repo="$repo/upstream"
fi
target=aarch64_be-unknown-illumos
cd "$repo/codex-rs"

work="${SOLARIS_ARM64BE_WORK:-$PWD/target/arm64be-work}"
export SOLARIS_ARM64BE_WORK="$work"
: "${SOLARIS_ARM64BE_SYSROOT:?Set SOLARIS_ARM64BE_SYSROOT to the BE illumos sysroot}"
: "${SOLARIS_ARM64BE_UNWIND:?Set SOLARIS_ARM64BE_UNWIND to the BE SDK libunwind.a}"
llvm="${SOLARIS_LLVM_BIN:-/opt/homebrew/opt/llvm/bin}"
export SOLARIS_LD="${SOLARIS_LD:-$work/lld-build/bin/ld.lld}"
if [[ ! -x "$SOLARIS_LD" ]]; then
    echo "Missing BE8-aware LLD at $SOLARIS_LD. Run $here/build-lld.sh or set SOLARIS_LD." >&2
    exit 2
fi
export SOLARIS_ARM64BE_SYSROOT SOLARIS_ARM64BE_UNWIND
export SOLARIS_CLANG="${SOLARIS_CLANG:-$llvm/clang}" SOLARIS_CLANGXX="${SOLARIS_CLANGXX:-$llvm/clang++}"
export CARGO_TARGET_AARCH64_BE_UNKNOWN_ILLUMOS_LINKER="$here/bin/ld"
export CC_aarch64_be_unknown_illumos="$here/bin/clang"
export CXX_aarch64_be_unknown_illumos="$here/bin/clang++"
export AR_aarch64_be_unknown_illumos="$llvm/llvm-ar"
export RANLIB_aarch64_be_unknown_illumos="$llvm/llvm-ranlib"
export AARCH64_BE_UNKNOWN_ILLUMOS_OPENSSL_INCLUDE_DIR="$SOLARIS_ARM64BE_SYSROOT/usr/include"
export AARCH64_BE_UNKNOWN_ILLUMOS_OPENSSL_LIB_DIR="$SOLARIS_ARM64BE_SYSROOT/usr/lib"
export AWS_LC_SYS_CMAKE_BUILDER_aarch64_be_unknown_illumos=0
export AWS_LC_SYS_NO_ASM_aarch64_be_unknown_illumos=1
export STABLE_GIT_COMMIT="${STABLE_GIT_COMMIT:-$(git -C "$repo" rev-parse HEAD)}"

for required in lib/ld.so.1 lib/libc.so.1 usr/lib/crt1.o usr/lib/crti.o \
    usr/lib/crtn.o usr/lib/values-Xa.o usr/include/openssl/opensslv.h \
    usr/lib/libssl.so usr/lib/libcrypto.so; do
    test -f "$SOLARIS_ARM64BE_SYSROOT/$required" || {
        echo "BE sysroot is missing $required" >&2
        exit 2
    }
done
test -f "$SOLARIS_ARM64BE_UNWIND"

rust_src="$(rustc --print sysroot)/lib/rustlib/src/rust/library"
python=
if [[ -n ${SOLARIS_PYTHON:-} ]]; then
    python_candidates=("$SOLARIS_PYTHON")
else
    python_candidates=(python3 python3.15 python3.14 python3.13 python3.12 python3.11)
fi
for candidate in "${python_candidates[@]}"; do
    if "$candidate" -c 'import sys, tomllib; sys.exit(sys.version_info < (3, 11))' 2>/dev/null; then
        python="$candidate"
        break
    fi
done
if [[ -z "$python" ]]; then
    echo "Python 3.11 or later is required. Set SOLARIS_PYTHON to its executable." >&2
    exit 2
fi
"$python" "$here/prepare.py" "$work" "$rust_src" "$PWD/Cargo.lock"
export __CARGO_TESTS_ONLY_SRC_ROOT="$work/src/library" RUSTC_BOOTSTRAP=1
export CARGO_PROFILE_RELEASE_OPT_LEVEL="${CARGO_PROFILE_RELEASE_OPT_LEVEL:-1}"
export CARGO_PROFILE_RELEASE_LTO="${CARGO_PROFILE_RELEASE_LTO:-off}"
export CARGO_PROFILE_RELEASE_CODEGEN_UNITS="${CARGO_PROFILE_RELEASE_CODEGEN_UNITS:-16}"
debug=0
if [[ ${NO_STRIP:-0} == 1 ]]; then
    debug=line-tables-only
fi
export CARGO_PROFILE_RELEASE_DEBUG="${CARGO_PROFILE_RELEASE_DEBUG:-$debug}"
export CARGO_PROFILE_RELEASE_STRIP=none CARGO_PROFILE_RELEASE_PANIC=abort
remap_flags="--remap-path-prefix=${HOME}=/usr/src/build --remap-path-prefix=${work}=/usr/src/build --remap-path-prefix=/private/tmp=/usr/src/tmp --remap-path-prefix=/tmp=/usr/src/tmp"
export RUSTFLAGS="${RUSTFLAGS:+${RUSTFLAGS} }${remap_flags}"

if [[ ${CODEX_BUILD_CODE_MODE_HOST:-0} == 1 ]]; then
    package=codex-code-mode-host
    binary=codex-code-mode-host
elif [[ ${CODEX_BUILD_EXEC_SERVER:-0} == 1 ]]; then
    package=codex-exec-server-cli
    binary=codex-exec-server
elif [[ ${CODEX_BUILD_FULL_CLI:-0} == 1 ]]; then
    package=codex-cli
    binary=codex
else
    package=codex-tui
    binary=codex-tui
fi

cargo -Zjson-target-spec -Zbuild-std=std,panic_abort --config "$work/cargo.toml" \
    build --locked --release -p "$package" --bin "$binary" --target "$here/$target.json" "$@"
output="${CARGO_TARGET_DIR:-$PWD/target}/$target/release/$binary"
if [[ ${NO_STRIP:-0} != 1 ]]; then
    "$llvm/llvm-strip" --strip-all "$output"
fi
"$llvm/llvm-readelf" -h -l "$output"
printf 'Built %s\n' "$output"
