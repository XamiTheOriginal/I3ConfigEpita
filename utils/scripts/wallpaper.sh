#!/usr/bin/env bash

# === Dossier des wallpapers (portable) ===
# S'appuie sur $I3CONFIG_DIR si defini, sinon se localise via le script.
if [ -n "${I3CONFIG_DIR:-}" ]; then
    WALLDIR="$I3CONFIG_DIR/utils/jpg"
else
    WALLDIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../utils/jpg" && pwd)"
fi

if [ ! -d "$WALLDIR" ]; then
    echo "Directory doesn't exist: $WALLDIR"
    exit 1
fi

# Liste tous les jpg/jpeg
mapfile -t wall < <(find "$WALLDIR" -type f \( -iname "*.jpg" -o -iname "*.jpeg" \))

if [ ${#wall[@]} -eq 0 ]; then
    echo "No wallpaper in folder"
    exit 1
fi

RANWAL="${wall[RANDOM % ${#wall[@]}]}"
feh --bg-fill "$RANWAL"
