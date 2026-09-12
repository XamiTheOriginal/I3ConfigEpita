#!/bin/sh

REPO_BASHRC="../../../.bashrc" # Chemin relatif, lance ce script dans le repo
LOCAL_BASHRC=~/bashrc_config
BACKUP_BASHRC=~/.bashrc.backup.$(date +%Y%m%d%H%M%S)

# 1. Vérifier que le .bashrc du repo existe
if [ ! -f "$REPO_BASHRC" ]; then
    echo "Le fichier $REPO_BASHRC n'existe pas."
    exit 1
fi

# 2. Sauvegarder l'ancien .bashrc
if [ -f "$LOCAL_BASHRC" ]; then
    cp "$LOCAL_BASHRC" "$BACKUP_BASHRC"
    echo "Backup de l'ancien .bashrc dans $BACKUP_BASHRC"
fi

# 3. Remplacer ton .bashrc par celui du repo
cp "$REPO_BASHRC" "$LOCAL_BASHRC"
echo ".bashrc remplacé par celui du repo !"

# 4. Conseiller de recharger le bashrc
echo "Recharge ta configuration avec : source ~/.bashrc"

source ~/.bashrc
