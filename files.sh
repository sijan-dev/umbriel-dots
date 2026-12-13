# Versioned files: "path/in/repo:path/relative/to/$HOME"
# @HOME@ in repo files is replaced with $HOME by install.sh.
# Add a line here to track another file in both directions.
FILES=(
    # Umbriel (compositor)
    "umbriel/config.toml:.config/umbriel/config.toml"
    "umbriel/scripts/float.sh:.config/umbriel/scripts/float.sh"

    # Noctalia (merged user config -> hand-written layer; GUI settings layer is
    # regenerated into this file by scripts/noctalia-sync.py)
    "noctalia/config.toml:.config/noctalia/config.toml"
    "noctalia/palettes/mono.json:.config/noctalia/palettes/mono.json"
    "noctalia/palettes/red.json:.config/noctalia/palettes/red.json"

    # Session / portals
    "session/portals.conf:.config/xdg-desktop-portal/portals.conf"

    # Terminal & shell
    "kitty/kitty.conf:.config/kitty/kitty.conf"
    "fish/config.fish:.config/fish/config.fish"
    "fish/aliases.fish:.config/fish/aliases.fish"
    "fish/functions/ibuild.fish:.config/fish/functions/ibuild.fish"
    "fish/functions/idev.fish:.config/fish/functions/idev.fish"
    "fish/functions/istart.fish:.config/fish/functions/istart.fish"
    "fastfetch/config.jsonc:.config/fastfetch/config.jsonc"
    "starship/starship.toml:.config/starship.toml"
    "fontconfig/fonts.conf:.config/fontconfig/fonts.conf"

    # GTK
    "gtk-3.0/settings.ini:.config/gtk-3.0/settings.ini"
    "gtk-3.0/gtk.css:.config/gtk-3.0/gtk.css"
    "gtk-4.0/settings.ini:.config/gtk-4.0/settings.ini"
    "gtk-4.0/gtk.css:.config/gtk-4.0/gtk.css"

    # Apps
    "btop/btop.conf:.config/btop/btop.conf"
    "zed/settings.json:.config/zed/settings.json"
    "mpv/mpv.conf:.config/mpv/mpv.conf"
    "mpv/input.conf:.config/mpv/input.conf"
    "mpv/script-opts/uosc.conf:.config/mpv/script-opts/uosc.conf"
    "sonora/settings.json:.config/sonora/settings.json"
    "luciole/settings.toml:.config/luciole/settings.toml"
    "herdr/config.toml:.config/herdr/config.toml"
    "zathura/zathurarc:.config/zathura/zathurarc"
    "zathura/epub.css:.config/zathura/epub.css"
)

# Whole directories, copied file-by-file ("repoDir:homeRelDir").
DIRS=(
    "nvim:.config/nvim"
)
