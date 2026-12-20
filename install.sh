#!/usr/bin/env bash

set -euo pipefail

has_command() {
  command -v "$1" >/dev/null 2>&1
}

declare -A packages=(
  [git]=git
  [nvim]=neovim
  [fish]=fish
  [tmux]=tmux
  [stow]=stow
  [noctalia]=noctalia
  [niri]=niri
  [notify_send]=libnotify
  [whisper_cli]=whisper-cpp
  [pw_record]=pipewire
  [wl_copy]=wl-clipboard
  [python3]=python
  [fd]=fd
  [curl]=curl
  [zenity]=zenity
  [adblock]=python-adblock
  [font]=ttf-iosevka-nerd
)

missing_packages=()

for command_name in "${!packages[@]}"; do
  if ! has_command "$command_name"; then
    missing_packages+=("${packages[$command_name]}")
  fi
done

if ((${#missing_packages[@]} > 0)); then
  printf 'Installing: %s\n' "${missing_packages[*]}"
  sudo pacman -Syu --needed "${missing_packages[@]}"
else
  echo "All programs installed."
fi

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

stow -R -t "$HOME" --ignore='^scripts$' .

SCRIPTS_SRC="$PWD/scripts"
BIN_DIR="$HOME/.local/bin"

mkdir -p -- "$BIN_DIR"

if [[ -d "$SCRIPTS_SRC" ]]; then
  for script in "$SCRIPTS_SRC"/*; do
    [[ -f "$script" ]] || continue
    chmod +x -- "$script"
    ln -sfn -- "$script" "$BIN_DIR/$(basename -- "$script")"
  done
fi

fish -c '
  curl --fail --silent --show-error \
    https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source
  fisher install jorgebucaran/fisher
  fisher install IlanCosman/tide@v6
  . ~/.config/fish/config.fish
  tide configure
'

noctalia msg color-scheme-set builtin Noctalia &>/dev/null
noctalia msg config-set theme.terminal_colors "'palette'" &>/dev/null
noctalia msg wallpaper-set /usr/share/noctalia/assets/noctalia-wallpaper.png &>/dev/null
noctalia msg templates-apply &>/dev/null
exec fish
clear 2>/dev/null

notify-send \
  -a "Dotfiles installer" \
  "Everything has been installed!" || true

if [[ "${XDG_CURRENT_DESKTOP:-}" == "niri" ]]; then
  noctalia -d &>/dev/null
else
  niri-session -l
fi
