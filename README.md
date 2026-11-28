# robertguss/homebrew-tap

Official Homebrew tap for [Dana](https://github.com/robertguss/dana) (`dana`), [Mo](https://github.com/robertguss/mo) (`mo`), [MoDB](https://github.com/robertguss/modb) (`modb`), and [Arvo](https://github.com/robertguss/arvo) (`arvo`).

## Install

```sh
brew tap robertguss/tap

brew install dana
brew install mo
brew install modb               # depends on robertguss/tap/mo
brew install arvo               # depends on robertguss/tap/mo and robertguss/tap/modb
```

Or install directly without tapping first:

```sh
brew install robertguss/tap/dana
brew install robertguss/tap/mo
brew install robertguss/tap/modb
brew install robertguss/tap/arvo
```

Optional bleeding-edge `--HEAD` builds from `main`:

```sh
brew install --HEAD robertguss/tap/mo
brew install --HEAD robertguss/tap/arvo
```

Verify installation:

```sh
dana --version
mo --version
modb --help
arvo --help
brew test robertguss/tap/dana robertguss/tap/mo robertguss/tap/modb robertguss/tap/arvo
```

## Upgrade

```sh
brew update
brew upgrade dana mo modb arvo
```

## Notes

- **Dana:** Apple Silicon macOS and `x86_64` Linux install prebuilt release binaries; Intel macOS, ARM Linux, and `--HEAD` build from source with Rust + `pkg-config`.
- **Mo:** Apple Silicon macOS and `x86_64` Linux install prebuilt release binaries; Intel macOS, ARM Linux, and `--HEAD` build from source with Rust.
- **MoDB:** Installs `modb` CLI and `modb-mcp` bridge wired to `mo`.
- **Arvo:** Installs `arvo` CLI wired to `mo` and `modb`.
- **Automation:** Pushing a `v*` tag to any of the four repositories triggers its `.github/workflows/release.yml` workflow, publishes the GitHub Release, and updates its formula in this tap automatically.

## Linux Without Homebrew

On minimal Linux VMs (such as `exe.dev`), install or upgrade `mo`, `modb`, `modb-mcp`, and `arvo` into `~/.local/bin` and `~/.local/share` using [`install.sh`](https://github.com/robertguss/arvo/blob/main/scripts/install.sh):

```sh
curl -fsSL https://raw.githubusercontent.com/robertguss/arvo/main/scripts/install.sh | sh
```

Or manage `mo` and `dana` via [`mise`](https://mise.jdx.dev/) and install `modb` + `arvo` on top:

```sh
mise use -g github:robertguss/mo@latest github:robertguss/dana@latest
curl -fsSL https://raw.githubusercontent.com/robertguss/arvo/main/scripts/install.sh | sh -s -- --skip-mo
```
