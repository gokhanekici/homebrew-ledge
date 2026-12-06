# Homebrew tap for Ledge

Ledge puts volume and brightness on the trackpad's edges: slide up or down along
the left border for brightness, along the right border for volume, with an
indicator drawn where the eye already is.

```bash
brew install --cask gokhanekici/ledge/ledge
```

Or tap first, then install:

```bash
brew tap gokhanekici/ledge
brew install --cask ledge
```

Upgrading is `brew upgrade --cask ledge`; `brew livecheck --cask ledge` asks the
same feed the app asks, so it always names the version the site publishes.

Ledge needs macOS 13 or later, and the current build is Apple silicon only.

## Publishing a new version

This repository is a tap, not a formula collection, so Homebrew does not build
anything here: a release is a new `version` and `sha256` in
`Casks/ledge.rb`, pushed to `main`. `tools/release.sh` in the app repository
prints the checksum at the end of a release; paste it in.

```bash
brew audit --cask --new gokhanekici/ledge/ledge
brew style --cask gokhanekici/ledge/ledge
```
