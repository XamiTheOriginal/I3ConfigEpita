#!/bin/sh

I3LOCK_PATH="./result/bin/i3lock-color"
GIF_PATH="..image/wallpaper/gif.gif"
PICTURE="/home/matilin.jacquemet/afs/image/wallpaper/bg2.png"

# Vérifier que i3lock-color existe
if [ ! -x "$I3LOCK_PATH" ]; then
    echo "Erreur: i3lock-color non trouvé ou non exécutable!"
    echo "Recompilation..."
    nix-build '<nixpkgs>' -A i3lock-color

    # Vérifier si la recompilation a fonctionné
    if [ ! -x "$I3LOCK_PATH" ]; then
        echo "Échec de la recompilation. Sortie."
        exit 1
    fi
fi

$($I3LOCK_PATH \
    -i "$PICTURE" \
    --clock \
    --radius=350 \
    --time-pos="w/2:h/2-40" \
    --time-size=128 \
    --time-font="monospace" \
    --time-font=bold \
    --time-color=ffffffff \
    --date-pos="w/2:h/2+60" \
    --date-size=36 \
    --date-font="monospace" \
    --date-color=aaaaaaff \
    --greeter-text="" \
    --inside-color=00000000 \
    --insidever-color=00000000 \
    --insidewrong-color=00000000 \
    --ring-color=00000000 \
    --ringver-color=33ff99ff \
    --ringwrong-color=ff4444ff \
    --line-color=00000000 \
    --separator-color=00000000 \
    --keyhl-color=03a9f4ff \
    --bshl-color=ff4444ff \
    --noinput-text="" \
    --wrong-text="" \
    --verif-text="" \
    --indicator \
    --force-clock \
)
