#~/bash

# === Dossier des wallpapers ===
WALLDIR=~/afs/i3configepita/utils/jpg

# Vérifie si le dossier existe
if [ ! -d "$WALLDIR" ]; then
    echo "Directory doesn't exist"
    exit 1
fi

# Liste tous les fichiers jpg et jpeg du dossier
mapfile -t wall < <(find "$WALLDIR" -type f \( -iname "*.jpg" -o -iname "*.jpeg" \))

# Vérifie s'il y a des fichiers
if [ ${#wall[@]} -eq 0 ]; then
    echo "No wallpaper in folder"
    exit 1
fi

# Choisit un wallpaper aléatoire
RANWAL="${wall[RANDOM % ${#wall[@]}]}"

# Définit le wallpaper
feh --bg-fill "$RANWAL"
