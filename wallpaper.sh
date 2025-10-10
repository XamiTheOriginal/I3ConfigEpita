#~/bash
# ====Dossier des wallpaper======
WALLDIR=~/afs/utils/jpg

#Check if dir exist
if [ ! -d "$WALLDIR" ]; then
    echo "Directory doesn t exist"
    exit 1
fi

#List all the jpg in the dir
wall=("$WALLDIR"/*.{jpg,jpeg})

if [ ${#wall[@]} -eq 0 ]; then
    echo "No wallpaper in file"
    exit 1
fi

RANWAL="${wall[RANDOM % ${#wall[@]}]}"

feh --big-fill "$RANWAL"
