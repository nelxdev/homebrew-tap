# nelxdev/homebrew-tap

My Homebrew tap.

## Install

```sh
brew tap nelxdev/tap
brew install nelxdev/tap/monochromium
```

## Packages

| Formula | Description |
|---|---|
| [monochromium](https://github.com/nelxdev/Monochromium) | Fast, local-first CLI note-taking app (installs the `mono` binary) |

## Keeping the tap updated

A GitHub Actions workflow (`.github/workflows/update.yml`) runs every 6 hours,
checks the [Monochromium GitHub releases](https://github.com/nelxdev/Monochromium/releases)
for the latest stable version, and bumps the formula's `url` and `sha256` (taken
from the release's `SHA256SUMS`) automatically. Pre-release tags (for example
`v0.6.2-beta.0`) are skipped. It can also be run manually via
"Run workflow".

The formula installs the prebuilt `macos-universal` release binary, so no Rust
toolchain is required and installation takes seconds.
