#!/bin/bash

OUTPUT="HDMI-4"

random_float() {
    awk -v r=$RANDOM 'BEGIN { printf "%.2f", r/32767 }'
}

# Boucle infinie
while true; do
    BRIGHTNESS=$(random_float)
    R=$(random_float)
    G=$(random_float)
    B=$(random_float)
    
    xrandr --output "$OUTPUT" --brightness "$BRIGHTNESS"
    # xrandr --output "$OUTPUT" --gamma "$R:$G:$B"
    sleep 0.8
done
