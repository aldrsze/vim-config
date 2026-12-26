#!/usr/bin/env bash
set -euo pipefail

target="$HOME/.vim"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

curl -fsSL "https://github.com/aldrsze/vim-config/archive/refs/heads/main.tar.gz" | tar -xz -C "$tmp"

if [ -e "$target" ] || [ -L "$target" ]; then
    rm -rf "$target.bak"
    mv "$target" "$target.bak"
    echo "backed up $target -> $target.bak"
fi

cp -r "$tmp/vim-config-main/.vim" "$target"
echo "installed $target"
