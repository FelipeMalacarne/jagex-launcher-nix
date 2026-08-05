# Jagex Launcher for Nix

This flake packages the official, proprietary x86_64 Linux Jagex Launcher
AppImage (version `0.0.27`) as an unfree binary-native Nix package.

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

Choose a versioned release URL from Jagex, update `version` and the URL in
`package.nix`, then obtain the SRI hash with:

```sh
nix store prefetch-file --json 'https://.../release.AppImage'
```

Replace the package hash with the returned `hash`, run `nix flake lock`, and
verify with `nix flake check` and `nix build .#jagex-launcher`. Inspect the
extracted AppImage contents before changing the desktop/icon install paths.

## Licensing and redistribution

Jagex Launcher is proprietary software and is packaged under the unfree
license. The upstream Electron and Chromium notices shipped in the AppImage
are installed under `share/licenses/jagex-launcher`.

This repository does not provide a binary cache. Do not redistribute the
AppImage or derived binaries unless Jagex's current terms explicitly permit
it; users should fetch the official release themselves.
