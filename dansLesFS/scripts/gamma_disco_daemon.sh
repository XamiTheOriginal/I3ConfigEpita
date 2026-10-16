#!/bin/bash
# Arret propre et immediat sur signal (interrompt le sleep en cours)
trap 'exit 0' INT TERM

OUTPUT="${DISCO_OUTPUT:-$(xrandr --query 2>/dev/null | awk '/ connected/{print $1; exit}')}"

while true; do
    r=$(awk -v r=$RANDOM 'BEGIN { printf "%.2f", 0.3 + (r/32767)*1.7 }')
    g=$(awk -v r=$RANDOM 'BEGIN { printf "%.2f", 0.3 + (r/32767)*1.7 }')
    b=$(awk -v r=$RANDOM 'BEGIN { printf "%.2f", 0.3 + (r/32767)*1.7 }')
    
    xrandr --output "$OUTPUT" --gamma "$r":"$g":"$b"
    sleep 0.2
done
