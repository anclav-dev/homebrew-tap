# anclav Homebrew Tap

Official Homebrew tap for [anclav](https://github.com/anclav-dev/anclav) on macOS Apple Silicon (`arm64`).

## Install

```sh
brew tap anclav-dev/tap

# Desktop app + CLI (recommended)
brew trust anclav-dev/tap
brew install --cask anclav
xattr -dr com.apple.quarantine /Applications/anclav.app

# CLI + VMM only
brew install anclav-dev/tap/anclav
```

## Verification

`anclav` is currently distributed without Apple Developer ID notarization.
Every release publishes `SHA256SUMS.txt` on the [GitHub Releases](https://github.com/anclav-dev/anclav/releases) page.

If you installed without `--no-quarantine`, clear the quarantine attribute after verifying the checksum:

```sh
xattr -dr com.apple.quarantine /Applications/anclav.app
```

## Upgrade / Uninstall

```sh
brew upgrade --cask anclav
brew uninstall --cask anclav
```
