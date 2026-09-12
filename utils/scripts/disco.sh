#~/bash

colors=(black red green yellow blue magenta cyan white)

while true; do
    for c in "${colors[@]}"; do
        setterm -background $c ; clear
        sleep 0.1
    done
done
