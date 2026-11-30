# robertguss/homebrew-tap

Official Homebrew tap for [CodeKnife](https://github.com/robertguss/codeknife) (`codeknife`), [Dana](https://github.com/robertguss/dana) (`dana`), [Mo](https://github.com/robertguss/mo) (`mo`), [MoDB](https://github.com/robertguss/modb) (`modb`), [MoBrowse](https://github.com/robertguss/mobrowse) (`mobrowse`), [Arvo](https://github.com/robertguss/arvo) (`arvo`), and [Mosh](https://github.com/robertguss/mosh) (`mosh`).

## Install

```sh
brew tap robertguss/tap

brew install codeknife
brew install dana
brew install mo
brew install modb               # depends on robertguss/tap/mo
brew install mobrowse           # depends on robertguss/tap/mo
brew install arvo               # depends on robertguss/tap/mo, modb, and mobrowse
brew install mosh               # depends on robertguss/tap/mo, modb, and arvo
```

Or install directly without tapping first:

```sh
brew install robertguss/tap/codeknife
brew install robertguss/tap/dana
brew install robertguss/tap/mo
brew install robertguss/tap/modb
brew install robertguss/tap/mobrowse
brew install robertguss/tap/arvo
brew install robertguss/tap/mosh
```

Optional bleeding-edge `--HEAD` builds from `main`:

```sh
brew install --HEAD robertguss/tap/codeknife
brew install --HEAD robertguss/tap/mo
brew install --HEAD robertguss/tap/mobrowse
brew install --HEAD robertguss/tap/arvo
brew install --HEAD robertguss/tap/mosh
```

Verify installation:

```sh
codeknife --version
dana --version
mo --version
modb --help
mobrowse --help
arvo --help
mosh doctor
brew test robertguss/tap/codeknife robertguss/tap/dana robertguss/tap/mo robertguss/tap/modb robertguss/tap/mobrowse robertguss/tap/arvo robertguss/tap/mosh
```

## Upgrade

```sh
brew update
brew upgrade codeknife dana mo modb mobrowse arvo mosh
```

## Notes

- **CodeKnife:** Apple Silicon macOS and `x86_64` Linux install prebuilt release binaries; Intel macOS, ARM Linux, and `--HEAD` build from source with Rust.
- **Dana:** Apple Silicon macOS and `x86_64` Linux install prebuilt release binaries; Intel macOS, ARM Linux, and `--HEAD` build from source with Rust + `pkg-config`.
- **Mo:** Apple Silicon macOS and `x86_64` Linux install prebuilt release binaries; Intel macOS, ARM Linux, and `--HEAD` build from source with Rust.
- **MoDB:** Installs `modb` CLI and `modb-mcp` bridge wired to `mo`.
- **MoBrowse:** Installs `mobrowse` and `mobrowse-viewer` zero-Chromium browser binaries/runners wired to `mo`.
- **Arvo:** Installs `arvo` CLI wired to `mo`, `modb`, and `mobrowse`.
- **Mosh:** Apple Silicon macOS and `x86_64` Linux install prebuilt release binaries (with `mo`, `modb`, `arvo`, and the Arvo companion UI pre-wired); Intel macOS, ARM Linux, and `--HEAD` build from source with Rust + Node.
- **Automation:** Pushing a `v*` tag to any of the repositories triggers its `.github/workflows/release.yml` workflow, publishes the GitHub Release, and updates its formula in this tap automatically when `HOMEBREW_TAP_TOKEN` is configured.

## Linux Without Homebrew

On minimal Linux VMs (such as `exe.dev`), install or upgrade `mo`, `modb`, `modb-mcp`, `mobrowse`, `mobrowse-viewer`, and `arvo` into `~/.local/bin` and `~/.local/share` using [`install.sh`](https://github.com/robertguss/arvo/blob/main/scripts/install.sh):

```sh
curl -fsSL https://raw.githubusercontent.com/robertguss/arvo/main/scripts/install.sh | sh
```

Or manage `mo` and `dana` via [`mise`](https://mise.jdx.dev/) and install `modb` + `arvo` on top:

```sh
mise use -g github:robertguss/mo@latest github:robertguss/dana@latest
curl -fsSL https://raw.githubusercontent.com/robertguss/arvo/main/scripts/install.sh | sh -s -- --skip-mo
```
