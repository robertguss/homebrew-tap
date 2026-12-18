# robertguss/homebrew-tap

Official Homebrew tap for [CodeKnife](https://github.com/robertguss/codeknife) (`codeknife`), [Dana](https://github.com/robertguss/dana) (`dana`), [Mirage](https://github.com/robertguss/mirage) (`mirage`), [Mo](https://github.com/robertguss/mo) (`mo`), [MoDB](https://github.com/robertguss/modb) (`modb`), [MoBrowse](https://github.com/robertguss/mobrowse) (`mobrowse`), [Arvo](https://github.com/robertguss/arvo) (`arvo`), [Mosh](https://github.com/robertguss/mosh) (`mosh`), [Rain](https://github.com/robertguss/rain) (`rain`), [raindb](https://github.com/robertguss/raindb) (`raindb`), [rainkv](https://github.com/robertguss/rainkv) (`rainkv`), and [trusted-ts](https://github.com/robertguss/trusted-ts) (`trusted-ts`).

## Install

```sh
brew tap robertguss/tap

brew install codeknife
brew install dana
brew install mirage             # depends on z3
brew install mo
brew install modb               # depends on robertguss/tap/mo
brew install mobrowse           # depends on robertguss/tap/mo
brew install arvo               # depends on robertguss/tap/mo, modb, and mobrowse
brew install mosh               # depends on robertguss/tap/mo, modb, and arvo
brew install rain
brew install raindb
brew install rainkv
brew install trusted-ts         # installs tts and tts-box (depends on z3)
```

Or install directly without tapping first:

```sh
brew install robertguss/tap/codeknife
brew install robertguss/tap/dana
brew install robertguss/tap/mirage
brew install robertguss/tap/mo
brew install robertguss/tap/modb
brew install robertguss/tap/mobrowse
brew install robertguss/tap/arvo
brew install robertguss/tap/mosh
brew install robertguss/tap/rain
brew install robertguss/tap/raindb
brew install robertguss/tap/rainkv
brew install robertguss/tap/trusted-ts
```

Optional bleeding-edge `--HEAD` builds from `main`:

```sh
brew install --HEAD robertguss/tap/codeknife
brew install --HEAD robertguss/tap/mirage
brew install --HEAD robertguss/tap/mo
brew install --HEAD robertguss/tap/mobrowse
brew install --HEAD robertguss/tap/arvo
brew install --HEAD robertguss/tap/mosh
brew install --HEAD robertguss/tap/rain
brew install --HEAD robertguss/tap/raindb
brew install --HEAD robertguss/tap/rainkv
```

Verify installation:

```sh
codeknife --version
dana --version
mirage --version
mo --version
modb --help
mobrowse --help
arvo --help
mosh doctor
rain version
raindb --version
rainkv --version
tts --version
tts-box --version
brew test robertguss/tap/codeknife robertguss/tap/dana robertguss/tap/mirage robertguss/tap/mo robertguss/tap/modb robertguss/tap/mobrowse robertguss/tap/arvo robertguss/tap/mosh robertguss/tap/rain robertguss/tap/raindb robertguss/tap/rainkv robertguss/tap/trusted-ts
```

## Upgrade

```sh
brew update
brew upgrade codeknife dana mirage mo modb mobrowse arvo mosh rain raindb rainkv trusted-ts
```

## Notes

- **CodeKnife:** Apple Silicon macOS and `x86_64` Linux install prebuilt release binaries; Intel macOS, ARM Linux, and `--HEAD` build from source with Rust.
- **Dana:** Apple Silicon macOS and `x86_64` Linux install prebuilt release binaries (zero external runtime dependencies); Intel macOS, ARM Linux, and `--HEAD` build from source with Rust.
- **Mirage:** Apple Silicon macOS and `x86_64` Linux install prebuilt release binaries with Homebrew `z3` for formal contract proving (`mirage check --z3`, `spec-probe`, `why-not`, `impact`); Intel macOS, ARM Linux, and `--HEAD` build from source with Rust.
- **Mo:** Apple Silicon macOS and `x86_64` Linux install prebuilt release binaries; Intel macOS, ARM Linux, and `--HEAD` build from source with Rust.
- **MoDB:** Installs `modb` CLI and `modb-mcp` bridge wired to `mo`.
- **MoBrowse:** Installs `mobrowse` and `mobrowse-viewer` zero-Chromium browser binaries/runners wired to `mo`.
- **Arvo:** Installs `arvo` CLI wired to `mo`, `modb`, and `mobrowse`.
- **Mosh:** Apple Silicon macOS and `x86_64` Linux install prebuilt release binaries (with `mo`, `modb`, `arvo`, and the Arvo companion UI pre-wired); Intel macOS, ARM Linux, and `--HEAD` build from source with Rust + Node.
- **Rain:** Builds its zero-dependency C17 compiler (`rainc`) and relocatable CLI + `std/` from the GitHub source tarball on macOS (Apple Silicon & Intel) and Linux (`python@3.13` + system `clang` on macOS or Homebrew `llvm` on Linux).
- **raindb:** Apple Silicon macOS and `x86_64` Linux install prebuilt release binaries (`~913 KB`, zero runtime dependencies); Intel macOS, ARM Linux, and `--HEAD` build from source with `robertguss/tap/rain`.
- **rainkv:** Apple Silicon macOS and `x86_64` Linux install prebuilt release binaries (`~743 KB`, zero runtime dependencies); Intel macOS, ARM Linux, and `--HEAD` build from source with `robertguss/tap/rain`.
- **trusted-ts:** Installs prebuilt `tts` and `tts-box` binaries on Apple Silicon macOS, `x86_64` Linux, and `aarch64` Linux with Homebrew `z3` for formal proving (`tts prove`).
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
