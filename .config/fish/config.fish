if status is-interactive
    # Commands to run in interactive sessions can go here
    set -g fish_greeting
    set -Ux EDITOR nvim
    set -Ux VISUAL nvim
    bind \es 'fish_commandline_prepend sudo'

    command -v zoxide &>/dev/null && zoxide init fish | source
    command -v lsd &>/dev/null && alias ls="lsd"
    command -v qutebrowser &>/dev/null && alias s='qutebrowser :open'

    alias i='sudo pacman -Syu'
    alias un='sudo pacman -Rns'
    alias rgdb="rust-gdb"
    alias ff='fastfetch'
    alias da="deactivate"
    alias ac=". .venv/bin/activate.fish"

end

fish_add_path "$HOME/.local/bin"
fish_add_path "$HOME/.cargo/bin"
