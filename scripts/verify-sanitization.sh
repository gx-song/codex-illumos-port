#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ARTIFACTS_DIR=""
DIST_DIR=""

while [ "$#" -gt 0 ]; do
  case "$1" in
    --artifacts) ARTIFACTS_DIR="$2"; shift 2 ;;
    --dist) DIST_DIR="$2"; shift 2 ;;
    -h|--help)
      echo "Usage: $0 [--artifacts <dir>] [--dist <dir>]"
      exit 0
      ;;
    *) echo "Unknown argument: $1" >&2; exit 2 ;;
  esac
done

python3 - "$ROOT" "$ARTIFACTS_DIR" "$DIST_DIR" <<'PY'
import os
import re
import subprocess
import sys
import tarfile
from pathlib import Path

root = Path(sys.argv[1]).resolve()
artifacts_dir = Path(sys.argv[2]).resolve() if sys.argv[2] else None
dist_dir = Path(sys.argv[3]).resolve() if sys.argv[3] else None

violations = []

# High-signal personal/private identifiers (built dynamically so this script does not self-match).
FORBIDDEN_LITERALS = [
    "/" + "Users" + "/",
    "/" + "export" + "/" + "home" + "/",
    "pig" + "song",
    "pkgsrc" + "-dev",
    "82." + "157.",
    "39." + "96.",
    "134." + "175.",
    "bohe" + "shui",
    "yto" + "ken",
]

IPV4_RE = re.compile(r'(?<![0-9.])(\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3})(?![0-9.])')
ALLOWED_IPV4_PREFIXES = (
    "127.0.0.",
    "0.0.0.",
    "192.0.2.",
    "198.51.100.",
    "203.0.113.",
    "15.2.124.",   # V8 version 15.2.124.1
    "15.0.245.",   # Historical V8 version
)
ALLOWED_IPV4_EXACT = {"1.2.3.4", "255.255.255.0", "255.255.255.255"}

SKIP_DIRS = {".git", "upstream", "release-dist", "release-artifacts", ".build-logs", "artifacts", "__pycache__"}
SKIP_SUFFIXES = {".a", ".o", ".tar", ".gz", ".tgz", ".png", ".jpg", ".ico"}

def is_suspicious_ipv4(ip: str) -> bool:
    if ip in ALLOWED_IPV4_EXACT or any(ip.startswith(p) for p in ALLOWED_IPV4_PREFIXES):
        return False
    parts = [int(x) for x in ip.split(".")]
    if any(p > 255 for p in parts):
        return False
    # Ignore version-like quads where first octet is 0
    if parts[0] == 0:
        return False
    return True

# 1. Scan repository text files
for dirpath, dirnames, filenames in os.walk(root):
    dirnames[:] = [d for d in dirnames if d not in SKIP_DIRS]
    for fn in filenames:
        p = Path(dirpath) / fn
        if p.suffix.lower() in SKIP_SUFFIXES:
            continue
        rel = p.relative_to(root).as_posix()
        # Skip self script and PUBLISHING.md regex examples
        if rel == "scripts/verify-sanitization.sh":
            continue
        try:
            data = p.read_bytes()
        except OSError:
            continue
        if b"\x00" in data[:4096]:
            continue
        text = data.decode("utf-8", errors="replace")
        for lineno, line in enumerate(text.splitlines(), 1):
            if rel == "scripts/solaris/PUBLISHING.md" and "user@([0-9]" in line:
                continue
            if rel == "scripts/solaris/vendor/arm64be/rusty-v8/README.md" and "/Users/<name>/" in line:
                continue
            for tok in FORBIDDEN_LITERALS:
                if tok in line:
                    violations.append(f"REPO {rel}:{lineno}: forbidden token {tok!r}")
            # Avoid false positives on Cargo.lock / patch version numbers inside patches/
            if not rel.startswith("patches/"):
                for m in IPV4_RE.finditer(line):
                    ip = m.group(1)
                    if is_suspicious_ipv4(ip):
                        violations.append(f"REPO {rel}:{lineno}: suspicious IPv4 {ip}")

# 2. Scan release binaries if requested
BINARY_FORBIDDEN = [
    "/" + "Users" + "/",
    "pig" + "song",
    "pkgsrc" + "-dev",
    "82." + "157.",
    "39." + "96.",
    "134." + "175.",
]
BINARY_UNREMAPPED_TMP_RE = re.compile(r'(?<!/usr/src)(?:/private)?/tmp/(?:codex-|v8-arm64|arm64-illumos)')
if artifacts_dir:
    if not artifacts_dir.is_dir():
        violations.append(f"ARTIFACTS: directory not found: {artifacts_dir}")
    else:
        for p in sorted(artifacts_dir.rglob("*")):
            if not p.is_file():
                continue
            out = subprocess.check_output(["strings", "-a", str(p)], text=True, errors="replace")
            for tok in BINARY_FORBIDDEN:
                cnt = out.count(tok)
                if cnt > 0:
                    violations.append(f"BINARY {p.relative_to(artifacts_dir)}: {cnt} hit(s) for {tok!r}")
            m_tmp = BINARY_UNREMAPPED_TMP_RE.findall(out)
            if m_tmp:
                violations.append(f"BINARY {p.relative_to(artifacts_dir)}: {len(m_tmp)} unremapped /tmp path(s)")

# 3. Scan USTAR tarballs if requested
if dist_dir:
    if not dist_dir.is_dir():
        violations.append(f"DIST: directory not found: {dist_dir}")
    else:
        tarballs = sorted(dist_dir.glob("*.tar.gz"))
        if not tarballs:
            violations.append(f"DIST: no .tar.gz archives found in {dist_dir}")
        for tb in tarballs:
            with tarfile.open(tb, "r:gz") as tf:
                for m in tf.getmembers():
                    if m.uid != 0 or m.gid != 0 or m.uname not in ("root", "") or m.gname not in ("root", ""):
                        violations.append(
                            f"TAR {tb.name} member {m.name}: non-root owner uid={m.uid} gid={m.gid} uname={m.uname!r} gname={m.gname!r}"
                        )
                    for tok in FORBIDDEN_LITERALS:
                        if tok in m.name:
                            violations.append(f"TAR {tb.name} member name {m.name}: forbidden token {tok!r}")
                    if m.isfile() and m.size < 2_000_000:
                        raw = tf.extractfile(m).read()
                        if b"\x00" not in raw[:4096]:
                            txt = raw.decode("utf-8", errors="replace")
                            for tok in FORBIDDEN_LITERALS:
                                if tok in txt:
                                    violations.append(f"TAR {tb.name} member {m.name}: forbidden token {tok!r}")

if violations:
    print("SANITIZATION FAILED:", file=sys.stderr)
    for v in violations:
        print("  -", v, file=sys.stderr)
    sys.exit(1)

print("SANITIZATION PASSED (0 violations).")
PY
