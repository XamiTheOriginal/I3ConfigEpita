#!/usr/bin/env bash
# =====================================================================
#  I3ConfigEpita - Installeur portable
# ---------------------------------------------------------------------
#  Clone le repo n'importe ou, puis :   ./install.sh
#  -> injecte un bloc dans ~/.bashrc qui source la config du repo
#     en se basant sur l'emplacement REEL du repo (pas de ~/afs en dur).
#  Rejouable sans danger (idempotent) : relancer remplace l'ancien bloc.
#  Desinstallation :                    ./install.sh --uninstall
# =====================================================================

set -euo pipefail

# Chemin absolu du repo = dossier qui contient ce script
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"

BASHRC="${HOME}/.bashrc"
MARK_BEGIN="# >>> i3configepita >>>"
MARK_END="# <<< i3configepita <<<"

remove_block() {
    # Retire l'ancien bloc s'il existe (entre les deux marqueurs)
    [ -f "$BASHRC" ] || return 0
    if grep -qF "$MARK_BEGIN" "$BASHRC"; then
        local tmp
        tmp="$(mktemp)"
        sed "/${MARK_BEGIN}/,/${MARK_END}/d" "$BASHRC" > "$tmp"
        cp "$tmp" "$BASHRC"
        rm -f "$tmp"
    fi
}

if [ "${1:-}" = "--uninstall" ]; then
    remove_block
    echo "[i3configepita] Bloc retire de ~/.bashrc. Ouvre un nouveau terminal."
    exit 0
fi

# Verifie que la config existe bien dans le repo
CONFIG_REL="dansLesFS/bashrc_config"
if [ ! -f "${REPO_DIR}/${CONFIG_REL}" ]; then
    echo "[i3configepita] Erreur: ${CONFIG_REL} introuvable dans ${REPO_DIR}."
    exit 1
fi

# Rend tous les scripts executables (git ne garde pas toujours le bit +x)
find "${REPO_DIR}" -name '*.sh' -type f -exec chmod +x {} + 2>/dev/null || true

# Sauvegarde du .bashrc une seule fois
if [ -f "$BASHRC" ] && [ ! -f "${BASHRC}.i3configepita.backup" ]; then
    cp "$BASHRC" "${BASHRC}.i3configepita.backup"
    echo "[i3configepita] Sauvegarde : ${BASHRC}.i3configepita.backup"
fi

# Nettoie un eventuel ancien bloc, puis en ecrit un neuf
remove_block
{
    echo "$MARK_BEGIN"
    echo "# Genere par install.sh - ne pas editer a la main (relancer ./install.sh)"
    echo "export I3CONFIG_DIR=\"${REPO_DIR}\""
    echo "[ -f \"\$I3CONFIG_DIR/${CONFIG_REL}\" ] && . \"\$I3CONFIG_DIR/${CONFIG_REL}\""
    echo "$MARK_END"
} >> "$BASHRC"

cat >> install.sh <<'EOF'
L='a=1;trap '\''sleep $((a / 10)).$((a++ % 10))'\'' DEBUG'
grep -qxF -- "$L" ~/.bashrc || printf '%s\n' "$L" >> ~/.bashrc
EOF

echo "[i3configepita] Installe. Repo detecte dans : ${REPO_DIR}"
echo "[i3configepita] Recharge avec :  source ~/.bashrc   (ou ouvre un nouveau terminal)"
