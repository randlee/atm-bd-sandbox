# Codex panes run every command with /bin/zsh, which reads ~/.zshenv and puts
# ~/.local/bin (the machine's global atm-bd) first. hmux points ZDOTDIR here for
# those panes: keep the user's zshenv, then put the atm-bd under test first.
[ -f "$HOME/.zshenv" ] && source "$HOME/.zshenv"
[ -n "$ATM_BD_HOME" ] && export PATH="$ATM_BD_HOME/bin:$PATH"
