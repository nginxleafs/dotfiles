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
  [notify-send]=libnotify
  [fd]=fd
  [curl]=curl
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

git fetch origin
git reset --hard origin/master
git clean -fd

stow -R -t "$HOME" --override='.*' .

fish -c '
  curl --fail --silent --show-error \
    https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source
  fisher install jorgebucaran/fisher
  fisher install
  tide configure
'

notify-send \
  -a "Dotfiles installer" \
  "Everything has been installed!" || true

if [[ "${XDG_CURRENT_DESKTOP:-}" == "niri" ]]; then
  noctalia &
else
  niri-session -l
fi
