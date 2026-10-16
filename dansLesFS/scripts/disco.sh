#!/bin/bash

# Ce script gère le démarrage et l'arrêt de tous les processus "disco",
# y compris les effets de gamma, traités comme des composants standards.

SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)
PID_DIR=~/.disco_pids_dir
mkdir -p "$PID_DIR"

# Detecte automatiquement la sortie ecran connectee (fini le "HDMI-4" en dur).
# Surchargeable : DISCO_OUTPUT=eDP-1 d
OUTPUT="${DISCO_OUTPUT:-$(xrandr --query 2>/dev/null | awk '/ connected/{print $1; exit}')}"
export DISCO_OUTPUT="$OUTPUT"

# Liste des scripts "standard"
CORE_DAEMONS=(
    "background_daemon.sh"
    "color_text_daemon.sh"
    "font_size_daemon.sh"
    "brightness_daemon.sh"
)
# Liste des scripts pour le gamma
GAMMA_DAEMONS=(
    "gamma_disco_daemon.sh"
    "gamma_blend_daemon.sh"
)
# Liste complète de tous les démons possibles
ALL_DAEMONS=("${CORE_DAEMONS[@]}" "${GAMMA_DAEMONS[@]}")


# --- Fonctions de base ---

start_one() {
    local daemon_script="$1"
    local pid_file="$PID_DIR/$daemon_script.pid"
    if [ -f "$pid_file" ]; then
        echo "Le composant '$daemon_script' est déjà en cours (PID $(cat "$pid_file"))."
        return
    fi
    echo "Démarrage du composant '$daemon_script'..."
    bash "$SCRIPT_DIR/$daemon_script" &
    local pid=$!
    echo "$pid" > "$pid_file"
    echo "  -> Démarré avec le PID $pid."
}

stop_one() {
    local daemon_script="$1"
    local pid_file="$PID_DIR/$daemon_script.pid"
    if [ -f "$pid_file" ]; then
        local pid=$(cat "$pid_file")
        echo "Arrêt du composant '$daemon_script' (PID $pid)..."
        # Tue aussi les eventuels enfants (sleep, awk...)
        pkill -P "$pid" 2>/dev/null
        kill "$pid" 2>/dev/null
        # Filet de securite : si toujours vivant apres un court delai, SIGKILL
        for _ in 1 2 3; do
            kill -0 "$pid" 2>/dev/null || break
            sleep 0.3
        done
        kill -0 "$pid" 2>/dev/null && kill -9 "$pid" 2>/dev/null
        rm -f "$pid_file"
        echo "  -> Arrêté."
    else
        # Message silencieux pour ne pas polluer la sortie de 'stop all'
        true
    fi
}

# --- Fonctions de haut niveau ---

stop_all() {
    echo "Arrêt de tous les processus disco..."
    for daemon in "${ALL_DAEMONS[@]}"; do
        stop_one "$daemon"
    done
    echo "Réinitialisation des paramètres du terminal et de l'écran."
    xrandr -o 0
    [ -n "$OUTPUT" ] && xrandr --output "$OUTPUT" --brightness 1
    [ -n "$OUTPUT" ] && xrandr --output "$OUTPUT" --gamma 1:1:1
    alacritty msg config -w -1 'colors.primary.background="#000000"'
    alacritty msg config -w -1 'colors.primary.foreground="#FFFFFF"'
    alacritty msg config -w -1 'font.size=11'
    echo "Disco arrêté et paramètres réinitialisés."
}

start_all() {
    echo "Démarrage des composants principaux (sans les effets gamma)..."
    for daemon in "${CORE_DAEMONS[@]}"; do
        start_one "$daemon"
    done
}

show_usage() {
    echo "Usage : $0 {start|stop} [component_name|all]"
    echo ""
    echo "Commandes:"
    echo "  start all          - Démarre tous les composants de base (sans le gamma)."
    echo "  stop all           - Arrête TOUS les composants et réinitialise."
    echo "  start <component>  - Démarre un composant spécifique."
    echo "  stop <component>   - Arrête un composant spécifique."
    echo ""
    echo "Composants disponibles:"
    for daemon in "${ALL_DAEMONS[@]}"; do
        echo "  - $daemon"
    done
    exit 1
}

# --- Logique principale du script ---

if [ $# -eq 0 ]; then
  show_usage
fi

COMMAND="$1"
COMPONENT="${2:-all}"

case "$COMMAND" in
    start)
        if [ "$COMPONENT" = "all" ]; then
            start_all
        else
            is_valid=false
            for d in "${ALL_DAEMONS[@]}"; do [[ "$d" == "$COMPONENT" ]] && is_valid=true; done
            if $is_valid; then
                # Assure que les effets gamma sont mutuellement exclusifs
                if [[ "$COMPONENT" == "gamma_disco_daemon.sh" ]]; then
                    echo "Vérification de l'exclusivité gamma..."
                    stop_one "gamma_blend_daemon.sh"
                elif [[ "$COMPONENT" == "gamma_blend_daemon.sh" ]]; then
                    echo "Vérification de l'exclusivité gamma..."
                    stop_one "gamma_disco_daemon.sh"
                fi
                start_one "$COMPONENT"
            else
                echo "Erreur: Composant '$COMPONENT' non valide."
                show_usage
            fi
        fi
        ;;
    stop)
        if [ "$COMPONENT" = "all" ]; then
            stop_all
        else
            is_valid=false
            for d in "${ALL_DAEMONS[@]}"; do [[ "$d" == "$COMPONENT" ]] && is_valid=true; done
            if $is_valid; then
                stop_one "$COMPONENT"
                # Si on arrête un effet gamma, on réinitialise le gamma de l'écran
                if [[ "$COMPONENT" == "gamma_disco_daemon.sh" || "$COMPONENT" == "gamma_blend_daemon.sh" ]]; then
                    echo "Réinitialisation du gamma à la normale."
                    [ -n "$OUTPUT" ] && xrandr --output "$OUTPUT" --gamma 1:1:1
                fi
            else
                echo "Erreur: Composant '$COMPONENT' non valide."
                show_usage
            fi
        fi
        ;;
    *)
        show_usage
        ;;
esac

