# Homebrew tap for Paint4Mac

[![Test Paint4Mac cask](https://github.com/tidus4400/homebrew-tap/actions/workflows/test.yml/badge.svg)](https://github.com/tidus4400/homebrew-tap/actions/workflows/test.yml)

[Paint4Mac](https://github.com/tidus4400/Paint4Mac) is a native macOS bitmap editor. Homebrew selects the separate Apple Silicon or Intel download and checks its SHA-256 digest.

## Install

```sh
brew install --cask tidus4400/tap/paint4mac
```

Paint4Mac requires macOS 11 or later. Starting with v0.1.8, both the Intel and Apple Silicon builds are signed with a Developer ID certificate and notarized by Apple. Each app includes Apple’s notarization ticket so macOS can verify it offline.

On first launch, macOS may ask whether you want to open Paint4Mac because it was downloaded from the internet. Choose **Open** in this [standard confirmation dialog](https://support.apple.com/en-us/102445).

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

The [Paint4Mac release workflow](https://github.com/tidus4400/Paint4Mac/blob/main/.github/workflows/homebrew.yml) starts the [updater](https://github.com/tidus4400/homebrew-tap/actions/workflows/update.yml) after publishing a stable release. The updater also runs when its scripts or workflows change. Maintainers can retry with **Run workflow** on `main`. There is no polling schedule.

The updater checks both disk images against GitHub's digests and the release checksum file. It tests installation, Apple signatures, architecture, Homebrew audit and removal on native Intel and Apple Silicon Macs. Only the final job has permission to commit the tested cask. Repeating an update leaves the tap unchanged.

Edit [the template](Scripts/paint4mac.rb.in) for cask changes and run `python3 -B -m unittest discover -s Scripts`. Never replace hashes at the same version. Publish a new app version for a different build.

[Changelog](https://github.com/tidus4400/Paint4Mac/blob/main/CHANGELOG.md) · [Downloads](https://github.com/tidus4400/Paint4Mac/releases/latest) · [Report a problem](https://github.com/tidus4400/Paint4Mac/issues)
