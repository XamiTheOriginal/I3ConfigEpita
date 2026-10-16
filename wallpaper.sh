#!/usr/bin/env bash
# ====Dossier des wallpaper (portable)======
if [ -n "${I3CONFIG_DIR:-}" ]; then
    WALLDIR="$I3CONFIG_DIR/utils/jpg"
else
    WALLDIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/utils/jpg" && pwd)"
fi

#Check if dir exist
if [ ! -d "$WALLDIR" ]; then
    echo "Directory doesn t exist: $WALLDIR"
    exit 1
fi

#List all the jpg/jpeg in the dir
mapfile -t wall < <(find "$WALLDIR" -type f \( -iname "*.jpg" -o -iname "*.jpeg" \))

if [ ${#wall[@]} -eq 0 ]; then
    echo "No wallpaper in file"
    exit 1
fi

RANWAL="${wall[RANDOM % ${#wall[@]}]}"

feh --bg-fill "$RANWAL"
