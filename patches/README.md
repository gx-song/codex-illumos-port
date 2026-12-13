# Illumos Patch Series

These patches apply cleanly on top of the pinned `openai/codex` commit recorded in [`../UPSTREAM_REF`](../UPSTREAM_REF) (`rust-v0.177.4`, commit `50c90d2e9294930c2a5ee77eb106498f1e2a096e`).

## Applying

```sh
git submodule update --init upstream
./scripts/apply-patches.sh
```

## Updating to a New Upstream Release

1. Update the `upstream` submodule to the desired upstream tag/commit and update `UPSTREAM_REF`.
2. Re-apply `patches/*.patch` in `upstream/`, resolve any conflicts, update `codex-rs/Cargo.lock`, and verify both `x86_64-unknown-illumos` and `aarch64-unknown-illumos` builds.
3. Regenerate `patches/0001-illumos-port.patch` from the clean diff against the upstream tag commit.
