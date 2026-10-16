#!/usr/bin/env bash
# Fait varier aleatoirement la taille de police d'Alacritty en boucle.

PIDFILE=~/.font_pid

FontSize() {
    printf "%d" $(( 1 + RANDOM % 50 ))
}

stop_hardStyle() {
    if [ -f "$PIDFILE" ]; then
        kill "$(cat "$PIDFILE")" 2>/dev/null
        rm -f "$PIDFILE"
        alacritty msg config -w -1 'font.size=11'
    fi
}

start_hardStyle() {
    if [ -f "$PIDFILE" ]; then
        echo "hardStyle deja en cours (PID $(cat "$PIDFILE"))."
        return
    fi
    {
        while true; do
            fontSize=$(FontSize)
            alacritty msg config -w -1 "font.size=$fontSize"
            sleep 0.2
        done
    } &
    echo $! > "$PIDFILE"
}

case "$1" in
    start) start_hardStyle ;;
    stop)  stop_hardStyle ;;
    *)     echo "Usage: $0 {start|stop}" ;;
esac
