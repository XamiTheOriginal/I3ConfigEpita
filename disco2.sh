#!/bin/bash

# Fonction pour générer une couleur hexadécimale aléatoire
random_color() {
    printf "#%02X%02X%02X" $((RANDOM % 256)) $((RANDOM % 256)) $((RANDOM % 256))
}

random() {
    printf "#%02X%02X%02X" $((RANDOM % 256)) $((RANDOM % 256)) $((RANDOM % 256))
}

FontSize()
{
    printf "%d" $((1 + $RANDOM % 50))
}

# Fonction pour arrêter le disco
stop_disco() {
    if [ -f ~/.disco_pid ]; then
        kill $(cat ~/.disco_pid) 2>/dev/null
        rm -f ~/.disco_pid
        # Remettre la couleur de fond à la valeur par défaut (noir)
        alacritty msg config -w -1 'colors.primary.background="#000000"'
        alacritty msg config -w -1 'colors.primary.foreground="#FFFFFF"'
        #alacritty msg config -w -1 'font.size=11'
    else
	true        
    fi
}

# Fonction pour démarrer le disco
start_disco() {
    if [ -f ~/.disco_pid ]; then
        return
    fi
    # Démarrer le processus de changement de couleur en arrière-plan
    local OUTPUT
    OUTPUT="${DISCO_OUTPUT:-$(xrandr --query 2>/dev/null | awk '/ connected/{print $1; exit}')}"
    {
        while true; do
            color=$(random_color)
            color2=$(random)
            sizeF=$(FontSize)
            alacritty msg config -w -1 "colors.primary.background=\"$color\""
            sleep 0.1
            alacritty msg config -w -1 "colors.primary.foreground=\"$color2\""
            sleep 0.1
            #alacritty msg config -w -1 "font.size=$sizeF"
         r=$(awk -v r=$RANDOM 'BEGIN { printf "%.2f", r/32767 }')
         g=$(awk -v r=$RANDOM 'BEGIN { printf "%.2f", r/32767 }')
         b=$(awk -v r=$RANDOM 'BEGIN { printf "%.2f", r/32767 }')
        [ -n "$OUTPUT" ] && xrandr --output "$OUTPUT" --gamma "$r":"$g":"$b"
        done
    } &
    
    # Enregistrer le PID pour pouvoir l'arrêter plus tard
    echo $! > ~/.disco_pid
}

# Exécuter la fonction selon l'argument fourni
case "$1" in
    start)
        start_disco
        ;;
    stop)
        stop_disco
        ;;
    *)
        # Si aucun argument n'est fourni, afficher l'aide
        ;;
esac
