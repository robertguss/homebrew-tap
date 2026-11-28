# robertguss/homebrew-tap

Official Homebrew tap for [Dana](https://github.com/robertguss/dana) (`dana`), [Mo](https://github.com/robertguss/mo) (`mo`), [MoDB](https://github.com/robertguss/modb) (`modb`), and [Arvo](https://github.com/robertguss/arvo) (`arvo`).

## Install

```sh
brew tap robertguss/tap

brew install dana
brew install modb               # pulls mo automatically once mo has a tagged release
brew install --HEAD mo          # until the first Rust-era v0.4.0+ tag is pushed
brew install --HEAD arvo        # until the first v* tag is pushed (pulls mo + modb)
```

Or install directly without tapping first:

```sh
brew install robertguss/tap/dana
brew install robertguss/tap/modb
brew install --HEAD robertguss/tap/mo
brew install --HEAD robertguss/tap/arvo
```

Verify installation:

```sh
dana --version
mo --version
modb --help
arvo --help
brew test robertguss/tap/dana
```

## Upgrade

```sh
brew update
brew upgrade dana modb
brew upgrade --fetch-HEAD mo arvo
```

## Notes

- **Dana:** Apple Silicon macOS and `x86_64` Linux install prebuilt release binaries; Intel macOS, ARM Linux, and `--HEAD` build from source with Rust + `pkg-config`.
- **MoDB (`v0.9.0`):** Installs `modb` CLI and `modb-mcp` bridge wired to `mo`.
- **Mo & Arvo (`--HEAD` until first release tag):** Pushing a `v*` tag to `robertguss/mo` or `robertguss/arvo` triggers `.github/workflows/release.yml`, publishes the GitHub Release, and updates `Formula/mo.rb` (with prebuilt binaries for Apple Silicon macOS & `x86_64` Linux) / `Formula/arvo.rb` in this tap automatically.
