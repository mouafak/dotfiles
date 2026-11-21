# dotfiles

Ma configuration personnelle (bash, Git, VS Code), réinstallable sur n'importe quelle machine : devbox (code-server) ou PC (VS Code).

## Installation

```bash
git clone https://github.com/<compte>/dotfiles.git ~/dotfiles
~/dotfiles/install.sh
```

Le script crée des liens symboliques vers ce dépôt. Un fichier existant est sauvegardé en `.bak`. On peut le relancer sans risque.

## Contenu

| Fichier | Rôle | Installé dans |
|---|---|---|
| `.bash_aliases` | Alias et réglages bash (le `.bashrc` d'Ubuntu reste celui par défaut) | `~/.bash_aliases` |
| `.gitconfig` | Identité et réglages Git | `~/.gitconfig` |
| `vscode/settings.json` | Paramètres de l'éditeur | dossier utilisateur de code-server ou VS Code |
| `vscode/keybindings.json` | Raccourcis clavier | idem |
| `vscode/extensions.txt` | Extensions à installer (une par ligne) | installées par `install.sh` |

## Règle

Dépôt public : **aucun secret** (jeton, clé, mot de passe). Les identifiants vont dans Vaultwarden.
