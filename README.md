# Jagex Launcher for Nix

This flake packages the official, proprietary x86_64 Linux beta of the Jagex
Launcher as an unfree binary-native Nix package. The version is pinned in
[`package.nix`](package.nix).

## Prerequisites

You need Nix with flakes enabled and an `x86_64-linux` system. Because the
launcher is unfree, this flake enables `allowUnfree` for its package.

## Install and run

Build it with:

```sh
nix build github:<owner>/jagex-launcher-nix#jagex-launcher
```

Run without installing:

```sh
nix run github:<owner>/jagex-launcher-nix
```

The package installs the upstream desktop entry and icon. The desktop entry
uses the Nix wrapper and disables AppImage desktop integration.

## Updating

The **Update Jagex Launcher** workflow checks the official Linux release feed
daily and can also run manually from the Actions tab. When it finds a newer
release, it verifies the AppImage against the feed's SHA-512 checksum, builds
the package, and opens or updates a pull request. Enable **Allow GitHub Actions
to create and approve pull requests** in **Settings → Actions → General** to
let the workflow open pull requests.

To update locally, run the same script from the repository with Nix, curl, and
Mike Farah's `yq` v4 available.

```sh
bash scripts/update-launcher.sh
nix build .#jagex-launcher
```

## Licensing and redistribution

Jagex Launcher is proprietary software and is packaged under the unfree
license. The upstream Electron and Chromium notices shipped in the AppImage
are installed under `share/licenses/jagex-launcher`.

This repository does not provide a binary cache. Do not redistribute the
AppImage or derived binaries unless Jagex's current terms explicitly permit
it; users should fetch the official release themselves.
