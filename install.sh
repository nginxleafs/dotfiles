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
  [foot]=foot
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
  [gcc]=gcc
  [tree_sitter]=tree-sitter-cli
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

if has_command fish; then
  exec fish
  fish -c '
    if type -q curl
      curl --fail --silent --show-error \
        https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source
    else
      echo "curl not found, skipping fisher" >&2
    end

    if type -q fisher
      fisher install jorgebucaran/fisher
      fisher install IlanCosman/tide@v6
    else
      echo "fisher not found, skipping plugins" >&2
    end

    if type -q tide
      if test -f ~/.config/fish/config.fish
        . ~/.config/fish/config.fish
      end
    else
      echo "tide not found, skipping configure" >&2
    end
  ' || echo "Fish setup finished with errors, continuing..." >&2
else
  echo "fish not found, skipping fish setup" >&2
fi

if has_command noctalia; then
  noctalia msg color-scheme-set builtin Noctalia &>/dev/null || true
  noctalia msg config-set theme.terminal_colors "'palette'" &>/dev/null || true
  noctalia msg wallpaper-set /usr/share/noctalia/assets/noctalia-wallpaper.png &>/dev/null || true
  noctalia msg templates-apply &>/dev/null || true
fi

clear 2>/dev/null

notify-send \
  -a "Dotfiles installer" \
  "Everything has been installed!" || true

if [[ "${XDG_CURRENT_DESKTOP:-}" == "niri" ]]; then
  noctalia -d &>/dev/null
else
  niri-session -l
fi
