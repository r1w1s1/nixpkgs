#!/bin/sh
set -eu

version="${1:-}"

if [ -z "$version" ]; then
    printf 'Brave Origin version: '
    read -r version
fi

[ -n "$version" ] || exit 1

base="https://github.com/brave/brave-browser/releases/download/v${version}"

prefetch() {
    hash=$(nix store prefetch-file --json "$base/$2" | jq -er .hash)
    printf '%s:\n  hash = "%s";\n\n' "$1" "$hash"
}

prefetch aarch64-linux "brave-origin_${version}_arm64.deb"
prefetch x86_64-linux "brave-origin_${version}_amd64.deb"
prefetch aarch64-darwin "Brave-Origin-arm64.dmg"
