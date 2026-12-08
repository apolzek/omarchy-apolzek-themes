#!/usr/bin/env bash
# Install (or update) the themes from this repo into ~/.config/omarchy/themes.
# Usage: ./install.sh            -> install all themes
#        ./install.sh retro-games -> install only the named theme(s)
set -euo pipefail
src="$(cd "$(dirname "$0")" && pwd)/themes"
dest="$HOME/.config/omarchy/themes"
mkdir -p "$dest"
names=("$@"); [ ${#names[@]} -eq 0 ] && names=($(ls "$src"))
for n in "${names[@]}"; do
  [ -d "$src/$n" ] || { echo "unknown theme: $n" >&2; exit 1; }
  rm -rf "${dest:?}/$n"
  cp -r "$src/$n" "$dest/$n"
  echo "installed $n"
done
echo "Apply one with: omarchy theme set \"Windows 95\" (or \"Mac Os X Aqua\", \"Mac Os 9 Platinum\", \"Retro Games\")"
