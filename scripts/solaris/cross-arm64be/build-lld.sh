#!/usr/bin/env bash
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo="$(cd "$here/../../.." && pwd)"
work="${SOLARIS_ARM64BE_WORK:-$repo/codex-rs/target/arm64be-work}"
llvm="${SOLARIS_LLVM_BIN:-/opt/homebrew/opt/llvm/bin}"
src="$work/llvm-project"
patch="$here/lld-aarch64-be-thunks.patch"
mkdir -p "$work"
if [[ ! -d "$src/.git" ]]; then
    git clone --filter=blob:none --no-checkout --depth=1 --single-branch \
        --branch llvmorg-23.1.7 https://github.com/llvm/llvm-project.git "$src"
fi
git -C "$src" sparse-checkout set lld cmake llvm/cmake
git -C "$src" checkout
if ! git -C "$src" apply --reverse --check "$patch" 2>/dev/null; then
    git -C "$src" apply "$patch"
fi

cmake -G Ninja -S "$src/lld" -B "$work/lld-build" \
    -DLLVM_DIR="$llvm/../lib/cmake/llvm" \
    -DCMAKE_C_COMPILER="$llvm/clang" -DCMAKE_CXX_COMPILER="$llvm/clang++" \
    "-DCMAKE_CXX_FLAGS=-nostdinc++ -I\"$llvm/../include/c++/v1\"" \
    -DCMAKE_BUILD_TYPE=Release -DLLVM_INCLUDE_TESTS=OFF \
    -DLLVM_INCLUDE_BENCHMARKS=OFF -DLLVM_INCLUDE_EXAMPLES=OFF \
    -DLLVM_LINK_LLVM_DYLIB=ON -DLLVM_ENABLE_WARNINGS=OFF \
    -DLLD_VENDOR='Codex illumos BE8'
cmake --build "$work/lld-build" --target lld -j "${CARGO_BUILD_JOBS:-5}"
ln -sfn lld "$work/lld-build/bin/ld.lld"
"$work/lld-build/bin/ld.lld" --version
