# Slag — repo notes

Slag is a Rust CLI clipboard utility (formerly **akclip**, renamed
2026-12-05). Rust only — build and test with cargo, never another
language's toolchain.

## Release pipeline

GitHub Actions (`.github/workflows/build.yml`) on push to `main`:

1. Computes the next version from the latest GitHub release
   (vX.Y.Z, patch-bumped until the tag is free). The akclip-era
   releases carry the version sequence over the rename.
2. Syncs the `version` in `Cargo.toml` to that tag and pushes the
   bump commit — `slag --version` prints `CARGO_PKG_VERSION`, so the
   two must never drift.
3. Builds, runs `cargo test --release`, and creates the GitHub
   release with the bare `slag` binary as its only asset.
4. Renders `.github/workflows/slag_formula.tpl` into
   `Akinus21/homebrew-tap` (`Formula/slag.rb`, branch master) using
   this repo's `TAP_DEPLOY_KEY` secret (a deploy key with write
   access to that one tap).

Rules that carry over from the old pipeline:

- Formula `sha256` values are always the real `sha256sum` output of
  the uploaded binary — never a placeholder or an ID.
- The release API creates the tag; never push tags separately.

The pre-2026 Forgejo Actions pipeline (`.forgejo/workflows/`,
opencode orchestration, bottle builds) was retired with Forgejo
itself; its history is in git log.
