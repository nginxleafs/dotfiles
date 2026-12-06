#!/bin/bash

has_command() {
  command -v "$1" >/dev/null 2>&1
}

programs=(
  git
  nvim
  fish
  tmux
  stow
  noctalia
  niri
  libnotify
)

missing=()

for program in "${programs[@]}"; do
  if ! has_command "$program"; then
    missing+=("$program")
  fi
done

if ((${#missing[@]} > 0)); then
  echo "Installing: ${missing[*]}"
  sudo pacman -S --needed "${missing[@]}"
else
  echo "All programs installed."
fi

rm -rf ~/dotfiles -i
git clone https://github.com/nginxleafs/dotfiles.git ~/dotfiles
cd ~/dotfiles
stow -R -t "$HOME" --override='.*' .
cd ~
fish
fisher install
tide configure

if [[ "$XDG_CURRENT_DESKTOP" == "niri" ]]; then
  noctalia &
else
  niri-session -l
fi

notify-send "Everything has been installed!"
