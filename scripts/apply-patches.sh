#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
UPSTREAM_DIR="${CODEX_UPSTREAM_DIR:-$ROOT/upstream}"
REF_FILE="$ROOT/UPSTREAM_REF"

if [ ! -f "$REF_FILE" ]; then
  echo "Missing $REF_FILE" >&2
  exit 1
fi

expected_commit="$(awk -F= '$1=="commit"{print $2}' "$REF_FILE")"
expected_tag="$(awk -F= '$1=="tag"{print $2}' "$REF_FILE")"

if [ ! -e "$UPSTREAM_DIR/.git" ]; then
  echo "Upstream submodule is not initialized at $UPSTREAM_DIR." >&2
  echo "Run: git submodule update --init --depth 1 upstream" >&2
  exit 1
fi

actual_commit="$(git -C "$UPSTREAM_DIR" rev-parse HEAD)"
if [ "$actual_commit" != "$expected_commit" ]; then
  echo "Upstream HEAD ($actual_commit) does not match pinned $expected_tag ($expected_commit)." >&2
  echo "Checkout $expected_commit in $UPSTREAM_DIR before applying patches." >&2
  exit 1
fi

shopt -s nullglob
patches=("$ROOT"/patches/*.patch)
if [ "${#patches[@]}" -eq 0 ]; then
  echo "No patch files found under $ROOT/patches/." >&2
  exit 1
fi

for p in "${patches[@]}"; do
  echo "Checking $(basename "$p")..."
  git -C "$UPSTREAM_DIR" apply --check "$p"
done

for p in "${patches[@]}"; do
  echo "Applying $(basename "$p")..."
  git -C "$UPSTREAM_DIR" apply "$p"
done

if [ ! -e "$UPSTREAM_DIR/scripts/solaris" ]; then
  ln -s "$ROOT/scripts/solaris" "$UPSTREAM_DIR/scripts/solaris"
fi

echo "Applied ${#patches[@]} patch(es) onto upstream ($expected_tag @ ${expected_commit:0:10})."
