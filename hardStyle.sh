#!/bin/bash

FontSize()
{
    printf "%d" $((1 + $RANDOM % 50))
}

stop_hardStyle()
{
    if [ -f ~/.font_pid ]; then
        kill $(cat ~/.disco_pid) 2>/dev/null
        rm -f ~/.font_pid
        alacritty msg config -w -1 'font.size=11'
     else
	    true
    fi
}

start_hardStyle()
{
    if [ -f ~/.font-pid ]; then
        echo "Error couldn t create a child"
        return
    fi
    {
        while true; do
            fontSize=$($FontSize)
            alacritty msg config -w -1 'font.size=fontSize'
            sleep 0.2
        done
    }&
    echo &! > ~/.font_pid
}

case "$1" in
    start)
        start_hardStyle
        ;;
    stop)
        stop_hardStyle
        ;;
    *)
        # Si aucun argument n'est fourni, afficher l'aide
        ;;
esac
