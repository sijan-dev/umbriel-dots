source ~/.config/fish/aliases.fish

# ┌──────────────────────────────────────────────┐
# │ Shell Settings                               │
# └──────────────────────────────────────────────┘
set -g fish_greeting ""
export EDITOR="nvim"
export SUDO_EDITOR="$EDITOR"
export VISUAL="nvim"
export TERMINAL="kitty"
export BROWSER="helium-browser"
export DO_NOT_TRACK=1
export MANPAGER="nvim +Man!"

#Bindings
fish_default_key_bindings

# Interactive-only: the greeter login re-enters via `fish -l -c`, so unguarded
# output here flashes on the VT before the desktop starts.
if status is-interactive
    fastfetch
end

# Tools
if status is-interactive
    fzf --fish | source
    starship init fish | source
end
fish_add_path ~/.local/bin

# Envs
set -gx CHROME_EXECUTABLE /usr/bin/helium-browser

