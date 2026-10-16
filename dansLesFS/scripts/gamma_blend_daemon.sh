#!/bin/bash
# Arret propre et immediat sur signal (interrompt le sleep en cours)
trap 'exit 0' INT TERM

OUTPUT="${DISCO_OUTPUT:-$(xrandr --query 2>/dev/null | awk '/ connected/{print $1; exit}')}"

colors=(
    "1.0 1.0 1.0"  # blanc
    "1.0 1.0 0.2"  # jaune
    "0.2 1.0 0.2"  # vert
    "0.2 1.0 1.0"  # cyan
    "0.2 0.2 1.0"  # bleu
    "1.0 0.2 1.0"  # magenta
    "1.0 0.2 0.2"  # rouge
    "1.0 1.0 1.0"  # retour blanc
)
steps=50
delay=0.05

while true; do
    for ((i=0; i<${#colors[@]}-1; i++)); do
        IFS=' ' read -r r1 g1 b1 <<< "${colors[i]}"
        IFS=' ' read -r r2 g2 b2 <<< "${colors[i+1]}"
        for ((s=0; s<=steps; s++)); do
            ratio=$(awk "BEGIN {print $s/$steps}")
            r=$(awk "BEGIN {v=($r1 + ($r2 - $r1)*$ratio); if(v<0.1){v=0.1}; printf \"%.2f\", v}")
            g=$(awk "BEGIN {v=($g1 + ($g2 - $g1)*$ratio); if(v<0.1){v=0.1}; printf \"%.2f\", v}")
            b=$(awk "BEGIN {v=($b1 + ($b2 - $b1)*$ratio); if(v<0.1){v=0.1}; printf \"%.2f\", v}")
            xrandr --output "$OUTPUT" --gamma "$r":"$g":"$b"
            sleep $delay
        done
    done
done
