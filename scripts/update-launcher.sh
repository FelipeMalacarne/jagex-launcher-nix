#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."

base_url='https://rs-launcher-updates.runescape.com/production'
manifest=$(curl --fail --silent --show-error --retry 3 --max-time 30 "$base_url/latest-linux.yml")
version=$(yq -er '.version' <<< "$manifest")
if [[ ! "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  printf 'Expected a numeric Jagex Launcher version.\n' >&2
  exit 1
fi

release_path="linux/x64/releases/$version/jagex-launcher-beta-linux-x86_64.AppImage"
checksum=$(RELEASE_PATH="$release_path" yq -er '.files[] | select(.url == strenv(RELEASE_PATH)) | .sha512' <<< "$manifest")
if [[ ! "$checksum" =~ ^[A-Za-z0-9+/]{86}==$ ]]; then
  printf 'Expected a single SHA-512 checksum for %s.\n' "$release_path" >&2
  exit 1
fi

current_version=$(nix eval --raw path:.#jagex-launcher.version)
if [[ "$version" == "$current_version" ]]; then
  printf 'Already at Jagex Launcher %s.\n' "$version"
  exit 0
fi

if [[ "$(printf '%s\n' "$current_version" "$version" | LC_ALL=C sort -V | tail -n 1)" != "$version" ]]; then
  printf 'Upstream version %s is older than the packaged version %s.\n' "$version" "$current_version" >&2
  exit 1
fi

hash="sha512-$checksum"
nix store prefetch-file --hash-type sha512 --expected-hash "$hash" "$base_url/$release_path"
sed -i -E \
  -e "s|^  version = \"[^\"]+\";$|  version = \"$version\";|" \
  -e "s|^    hash = \"[^\"]+\";$|    hash = \"$hash\";|" \
  package.nix

printf 'Updated Jagex Launcher from %s to %s.\n' "$current_version" "$version"
if [[ -n "${GITHUB_OUTPUT:-}" ]]; then
  printf 'version=%s\n' "$version" >> "$GITHUB_OUTPUT"
fi
