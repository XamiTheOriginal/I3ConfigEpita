#!/bin/bash
# Arret propre et immediat sur signal (interrompt le sleep en cours)
trap 'exit 0' INT TERM

random_color() {
    printf "#%02X%02X%02X" $((RANDOM % 256)) $((RANDOM % 256)) $((RANDOM % 256))
}

# Boucle infinie
while true; do
    COLOR=$(random_color)
    alacritty msg config -w -1 "colors.primary.background=\"$COLOR\""
    sleep 0.8
done
