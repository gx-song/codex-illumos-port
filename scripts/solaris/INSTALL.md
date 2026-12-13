# Install or update a Codex illumos package

Use the release archive that matches the target architecture:
`x86_64-unknown-illumos` for 64-bit x86 and `aarch64-unknown-illumos` for
AArch64 illumos. The archive contains one package directory with `bin/`,
`codex-path/`, `codex-resources/`, `codex-package.json`, licenses, and build
provenance. Keep that directory intact: Codex locates its helper binaries and
version metadata relative to `bin/codex`.

These commands run on the illumos host. `$HOME/.local/opt` is only an example
install location; choose a writable directory outside `CODEX_HOME`.

## Verify and extract

Download the `.tar.gz` and its `.sha256` file, then verify the archive before
extracting it:

```sh
cd "$HOME/Downloads"
digest -a sha256 codex-<version>-<target>.tar.gz
cat codex-<version>-<target>.tar.gz.sha256
```

The digest printed by `digest` must equal the hash in the `.sha256` file before
continuing. Extract into the parent of the install location so the archive's
single package directory is preserved:

```sh
mkdir -p "$HOME/.local/opt"
tar -xzf codex-<version>-<target>.tar.gz -C "$HOME/.local/opt"
```

The archive is created in USTAR format for the native SunOS `tar`. Check the
extracted layout and the per-file checksums:

```sh
package="$HOME/.local/opt/codex-<version>-<target>"
ls -l "$package/bin" "$package/codex-path" "$package/codex-resources"
cat "$package/codex-package.json"
(cd "$package" && while read -r expected file; do
    actual="$(digest -a sha256 "$file")"
    [ "$actual" = "$expected" ] || { echo "checksum mismatch: $file" >&2; exit 1; }
done < SHA256SUMS)
```

If `digest` is unavailable, use `sha256sum` with the equivalent arguments.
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

For Desktop SSH compatibility, optionally install the packaged compatibility
scripts and source their profile as described in
[README.md](README.md#enable-desktop-mcp-over-ssh).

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
