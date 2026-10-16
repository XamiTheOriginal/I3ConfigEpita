# I3ConfigEpita — Installation

Clone le repo **n'importe où**, puis une seule commande :

```sh
git clone https://github.com/XamiTheOriginal/I3ConfigEpita.git
cd I3ConfigEpita
./install.sh
source ~/.bashrc      # ou ouvre un nouveau terminal
```

`install.sh` :

- détecte automatiquement l'emplacement du repo (plus de `~/afs/...` en dur) ;
- sauvegarde ton `~/.bashrc` dans `~/.bashrc.i3configepita.backup` (une fois) ;
- ajoute un bloc balisé `# >>> i3configepita >>>` qui exporte `I3CONFIG_DIR`
  et source `dansLesFS/bashrc_config` ;
- est **rejouable** : relancer `./install.sh` remplace l'ancien bloc (pas de doublon).

Désinstaller :

```sh
./install.sh --uninstall
```

## Commandes disco (une fois installé)

| Alias | Effet                                         |
|-------|-----------------------------------------------|
| `d`   | démarre les effets de base (fond/texte/police/luminosité) |
| `n`   | **arrête tout** et réinitialise l'écran       |
| `dall`| effets de base + fondu gamma                  |
| `g` / `gg` | gamma stroboscope start/stop             |
| `b` / `bb` | fondu gamma start/stop                   |
| `wall`| wallpaper aléatoire (feh)                     |

La sortie écran est détectée automatiquement. Pour forcer :
`DISCO_OUTPUT=eDP-1 d`
