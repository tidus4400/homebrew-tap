# Homebrew tap for Paint4Mac

[![Test Paint4Mac cask](https://github.com/tidus4400/homebrew-tap/actions/workflows/test.yml/badge.svg)](https://github.com/tidus4400/homebrew-tap/actions/workflows/test.yml)

[Paint4Mac](https://github.com/tidus4400/Paint4Mac) is a native macOS bitmap editor. Homebrew selects the separate Apple Silicon or Intel download and checks its SHA-256 digest.

## Install

```sh
brew install --cask tidus4400/tap/paint4mac
```

The app supports macOS 11 or later. It is signed with Apple Developer ID. Apple has not notarized it, so macOS may block the first launch.

## Upgrade

```sh
brew update
brew upgrade --cask paint4mac
```

## Uninstall

```sh
brew uninstall --cask paint4mac
```

## Maintenance

The [Paint4Mac release workflow](https://github.com/tidus4400/Paint4Mac/blob/main/Documentation/Releasing.md) updates the cask after each stable release. Make changes to the cask template in the app repository. Each published update runs installation, signature, architecture, audit and removal checks on native Intel and Apple Silicon Macs.

[Changelog](https://github.com/tidus4400/Paint4Mac/blob/main/CHANGELOG.md) · [Downloads](https://github.com/tidus4400/Paint4Mac/releases/latest) · [Report a problem](https://github.com/tidus4400/Paint4Mac/issues)
