#!/bin/bash
# Arret propre et immediat sur signal (interrompt le sleep en cours)
trap 'exit 0' INT TERM

random_font_size() {
    printf "%d" $(( (RANDOM % 96) + 1 ))
}

while true; do
    SIZE=$(random_font_size)
    alacritty msg config -w -1 "font.size=$SIZE"
    sleep 0.8
done
