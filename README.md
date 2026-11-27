# robertguss/homebrew-tap

Official Homebrew tap for [Dana](https://github.com/robertguss/dana) (`dana`) and related tools.

## Install Dana

```sh
brew install robertguss/tap/dana
```

Or tap first, then install:

```sh
brew tap robertguss/tap
brew install dana
```

Verify installation:

```sh
dana --version
brew test robertguss/tap/dana
```

## Upgrade

```sh
brew update
brew upgrade dana
```

## Notes

- **macOS (Apple Silicon) & Linux (`x86_64`):** installs the signed prebuilt release archive directly.
- **macOS (Intel) & Linux (`arm64`) / `--HEAD`:** builds from source with Rust + `pkg-config`.
