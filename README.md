# Homebrew Tap for Specly

Official Homebrew tap for [Specly](https://specly.app), an indie native macOS API client written in Swift 6 by [howznguyen](https://github.com/howznguyen).

## Install

```bash
brew install --cask speclyapp/tap/specly
```

Or tap first:

```bash
brew tap speclyapp/tap
brew install --cask specly
```

## Upgrade

```bash
brew upgrade --cask speclyapp/tap/specly
```

## Uninstall

```bash
brew uninstall --cask specly
```

## Unsigned Preview Note

`v0.x` preview builds are currently ad-hoc signed (not yet notarized with an Apple Developer ID). If macOS Gatekeeper blocks the first launch, run once after installing:

```bash
xattr -cr /Applications/Specly.app
```

*Requires macOS 14+ (Sonoma or later) on Apple Silicon (`arm64`).*
