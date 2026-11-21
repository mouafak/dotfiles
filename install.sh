#!/usr/bin/env bash
# Installe les dotfiles dans le dossier personnel (devbox ou autre machine).
# Sans danger si on le relance : un fichier existant est sauvegardé en .bak
# avant d'être remplacé par un lien symbolique.
set -euo pipefail

DOTFILES="$(cd "$(dirname "$0")" && pwd)"

link() {
  local src="$DOTFILES/$1" dest="$2"
  mkdir -p "$(dirname "$dest")"
  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
    echo "ok      $dest"
    return
  fi
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    mv "$dest" "$dest.bak"
    echo "backup  $dest -> $dest.bak"
  fi
  ln -s "$src" "$dest"
  echo "lien    $dest -> $src"
}

# --- Shell et Git ---------------------------------------------------------
# On garde le .bashrc d'Ubuntu : il charge automatiquement ~/.bash_aliases.
link .bash_aliases "$HOME/.bash_aliases"
link .gitconfig    "$HOME/.gitconfig"

# --- VS Code ----------------------------------------------------------------
# code-server (devbox) et VS Code bureau n'utilisent pas le même dossier.
if command -v code-server >/dev/null 2>&1; then
  VSCODE_USER="$HOME/.local/share/code-server/User"
  VSCODE_CLI="code-server"
elif command -v code >/dev/null 2>&1; then
  VSCODE_USER="$HOME/.config/Code/User"
  VSCODE_CLI="code"
else
  VSCODE_USER=""
  VSCODE_CLI=""
fi

if [ -n "$VSCODE_USER" ]; then
  link vscode/settings.json    "$VSCODE_USER/settings.json"
  link vscode/keybindings.json "$VSCODE_USER/keybindings.json"

  # Une extension par ligne ; lignes vides et commentaires (#) ignorés.
  { grep -v -E '^\s*(#|$)' "$DOTFILES/vscode/extensions.txt" || true; } | while read -r ext; do
    "$VSCODE_CLI" --install-extension "$ext" --force
  done
else
  echo "info    ni code-server ni code trouvé : paramètres VS Code ignorés"
fi

echo "Terminé. Ouvre un nouveau terminal pour charger .bash_aliases."
