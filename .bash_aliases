# Chargé automatiquement par le .bashrc par défaut d'Ubuntu.
# Ajoute ici tes alias et réglages bash.

alias ll='ls -alF'
alias gs='git status'

# Outils installés dans ~/.local/bin (Claude Code…)
case ":$PATH:" in
  *":$HOME/.local/bin:"*) ;;
  *) export PATH="$HOME/.local/bin:$PATH" ;;
esac
