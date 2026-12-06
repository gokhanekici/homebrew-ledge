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

## How a release arrives here

Nobody edits this repository for a release. `Casks/ledge.rb` holds one version
and one checksum, and both are decided by the release that already exists in
`gokhanekici/ledge`, so `.github/workflows/bump.yml` reads it:

1. ask GitHub for the newest release of the app,
2. compare it with the `version` in the cask,
3. download the asset named `Ledge-<version>.dmg`,
4. refuse to continue unless the app inside the image declares that same version
   and Gatekeeper accepts it,
5. stamp `version` and `sha256`, commit, push.

It runs daily at 05:17 UTC and can be started by hand:

```bash
gh workflow run bump --repo gokhanekici/homebrew-ledge
```

A release can also ping it, which is what `repository_dispatch: [ledge-release]`
is for. That needs a token in the app repository — a fine-grained PAT with
`contents: write` on this repository, stored as the secret `TAP_TOKEN` there:

```yaml
- name: Tell the tap
  env:
    TOKEN: ${{ secrets.TAP_TOKEN }}
  run: |
    curl -fsS -X POST \
      -H "Authorization: Bearer $TOKEN" \
      -H "Accept: application/vnd.github+json" \
      https://api.github.com/repos/gokhanekici/homebrew-ledge/dispatches \
      -d '{"event_type":"ledge-release"}'
```

Without it, the daily run is the whole mechanism: a release is in the tap within
a day, and `workflow_dispatch` closes the gap when someone wants it now.

## Doing it by hand

`tools/release.sh` in the app repository prints the checksum at the end of a
release; paste it in if a workflow run has to be skipped.

```bash
brew audit --cask gokhanekici/ledge/ledge
brew style --cask gokhanekici/ledge/ledge
```
