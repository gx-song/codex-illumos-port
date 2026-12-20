# Install or update a Codex illumos package

Use the release archive for your target.

- `x86_64-unknown-illumos` for 64-bit x86
- `aarch64-unknown-illumos` for little-endian AArch64
- `aarch64_be-unknown-illumos` for big-endian AArch64

On AArch64, `isainfo -n` reports the same ISA for both targets. Read the byte
at offset 5 with `od -An -tu1 -j5 -N1 /usr/bin/true`. ELF encodes little endian
as 1 and big endian as 2. After extraction, run
`desktop-ssh-compat/detect-target.sh` to check the host against the manifest.

The archive contains one package directory with `bin/`,
`codex-path/`, `codex-resources/`, `codex-package.json`, licenses, and build
provenance. Keep that directory intact: Codex locates its helper binaries and
version metadata relative to `bin/codex`.

Run the shell commands below with `/usr/bin/ksh93`. `$HOME/.local/opt` is an example
install location; choose a writable directory outside `CODEX_HOME`.

## Verify and extract

Download the `.tar.gz` and its `.sha256` file, then verify the archive before
extracting it:

```sh
cd "$HOME/Downloads"
name=codex-0.177.4+illumos.2-aarch64_be-unknown-illumos # Change to match the downloaded archive.
archive="$PWD/$name.tar.gz"
sha256() { openssl dgst -sha256 "$1" | awk '{print $NF}'; }
[ "$(sha256 "$archive")" = "$(cat "$archive.sha256")" ] || exit 1

mkdir -p "$HOME/.local/opt"
set -o pipefail
(cd "$HOME/.local/opt" && python3 -c '
import gzip, shutil, sys
with gzip.open(sys.argv[1], "rb") as archive:
    shutil.copyfileobj(archive, sys.stdout.buffer)
' "$archive" | tar -xf -)
```

The extraction command works with native SunOS `tar` on images without
`gzcat`. The archive is created in USTAR format. Check the
extracted layout and the per-file checksums:

```sh
package="$HOME/.local/opt/$name"
ls -l "$package/bin" "$package/codex-path" "$package/codex-resources"
cat "$package/codex-package.json"
(cd "$package" && while read -r expected file; do
    actual="$(sha256 "$file")"
    [ "$actual" = "$expected" ] || { echo "checksum mismatch: $file" >&2; exit 1; }
done < SHA256SUMS)
```

`SHA256SUMS` covers every regular file in the package except itself.

## New installation

Confirm the binary runs on this host and reports the version recorded in
`codex-package.json`:

```sh
"$package/bin/codex" --version
ldd "$package/bin/codex"
```

Then expose the packaged CLI through a stable symlink rather than copying it:

```sh
mkdir -p "$HOME/.local/bin"
ln -s "$package/bin/codex" "$HOME/.local/bin/codex"
export PATH="$HOME/.local/bin:$PATH"
```

Add the `PATH` change to the login profile if `codex` should be available in
new shells. The package directory must remain in place: Codex canonicalizes
the executable path through the symlink to discover `bin/`, `codex-path/`, and
`codex-resources/`.

For Desktop SSH compatibility, copy the package's `desktop-ssh-compat/` to
`$HOME/.local/share/codex/desktop-ssh-compat/` and source its `profile.sh` from
the remote user's login profile.

The manifest's `codeModeHostIncluded` field indicates whether the package
ships the separate V8 helper. Code Mode requires a matching helper. The
Codex CLI and app-server daemon can run directly from a package without it.

## Update an existing installation

Verify and extract the new package next to the old one; do not extract over the
running package. Check the new binary before changing the symlink:

```sh
"$package/bin/codex" --version
ldd "$package/bin/codex"
"$package/bin/codex" app-server --help >/dev/null
```

Stop the CLI sessions using the old release, then atomically replace the
symlink:

```sh
ln -s "$package/bin/codex" "$HOME/.local/bin/codex.next"
mv -f "$HOME/.local/bin/codex.next" "$HOME/.local/bin/codex"
```

If a managed app-server daemon is running, update its installed package from
the new CLI:

```sh
"$package/bin/codex" app-server daemon update --from-cli --yes
"$package/bin/codex" app-server daemon version
```

Leave the previous package directory until the new CLI and daemon have been
validated. Remove it afterward; `CODEX_HOME` must be outside both source
package directories.

## Compatibility

The binaries are dynamically linked against the illumos userspace used to build
them. Recorded target OS, Rust and LLVM versions, and V8 provenance are in
`BUILD-INFO`. Run `ldd` on the target after every update; compatibility with
other illumos distributions or Oracle Solaris is not guaranteed.
