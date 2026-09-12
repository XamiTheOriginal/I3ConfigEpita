#!/bin/bash

random_color() {
    printf "#%02X%02X%02X" $((RANDOM % 256)) $((RANDOM % 256)) $((RANDOM % 256))
}

while true; do
    COLOR=$(random_color)
    alacritty msg config -w -1 "colors.primary.foreground=\"$COLOR\""
    sleep 0.8
done
