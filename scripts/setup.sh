#!/usr/bin/env bash
# Links the vim config into $HOME.
set -eu

scripts="$(cd "$(dirname "$0")" && pwd)"
repo="$(dirname "$scripts")"
target="$HOME/.vim"

# Move real files out of the way, never delete your work.
if [ -e "$target" ] && [ ! -L "$target" ]; then
    mv "$target" "$target.bak"
    echo "backed up $target -> $target.bak"
fi

ln -sfn "$repo/.vim" "$target"
echo "linked $target -> $repo/.vim"
read -r -p "Press Enter to close..."
