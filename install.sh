#!/usr/bin/env bash
# Copy repo configs into $HOME. @HOME@ placeholders become $HOME.
# Existing differing files are backed up next to themselves as <file>.bak-<timestamp>.
# Usage: ./install.sh [--dry-run] [--extra]
#   --extra    also install the optional extras (currently: greetd +
#              noctalia-greeter config from extra/, needs sudo)
set -euo pipefail
cd "$(dirname "$0")"
# shellcheck disable=SC1091
source ./files.sh

usage() {
    echo "Usage: ./install.sh [--dry-run] [--extra]"
    echo "  --dry-run  print what would be done, write nothing"
    echo "  --extra    install optional extras (greeter: /etc/greetd/config.toml via sudo)"
}

DRY_RUN=0
EXTRA=0
EXTRA_OK=1
for arg in "$@"; do
    case "$arg" in
        --dry-run) DRY_RUN=1 ;;
        --extra) EXTRA=1 ;;
        -h|--help) usage; exit 0 ;;
        *) echo "unknown argument: $arg" >&2; usage >&2; exit 2 ;;
    esac
done

ts="$(date +%Y%m%d-%H%M%S)"
tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT

install_file() { # src dst
    local src="$1" dst="$2"
    [ -e "$src" ] || { echo "skip (missing in repo): $src"; return; }
    sed "s|@HOME@|$HOME|g" "$src" > "$tmp"
    if [ "$DRY_RUN" = 1 ]; then
        echo "would install: $src -> $dst"
        return
    fi
    mkdir -p "$(dirname "$dst")"
    if [ -e "$dst" ] && ! cmp -s "$tmp" "$dst"; then
        cp "$dst" "$dst.bak-$ts"
        echo "backup: $dst.bak-$ts"
    fi
    cp "$tmp" "$dst"
    [ -x "$src" ] && chmod +x "$dst"
    echo "installed: $dst"
}

for entry in "${FILES[@]}"; do
    install_file "${entry%%:*}" "$HOME/${entry#*:}"
done

for entry in "${DIRS[@]}"; do
    src_dir="${entry%%:*}"
    dst_dir="$HOME/${entry#*:}"
    [ -d "$src_dir" ] || continue
    while IFS= read -r f; do
        install_file "$f" "$dst_dir/${f#$src_dir/}"
    done < <(find "$src_dir" -type f | sort)
done

# GTK4 theme symlinks (adw-gtk3-dark ships these; recreate if the theme is present)
if [ -d /usr/share/themes/adw-gtk3-dark/gtk-4.0 ]; then
    if [ "$DRY_RUN" = 1 ]; then
        echo "would symlink adw-gtk3-dark assets/gtk-dark.css into ~/.config/gtk-4.0/"
    else
        mkdir -p "$HOME/.config/gtk-4.0"
        ln -sfn /usr/share/themes/adw-gtk3-dark/gtk-4.0/assets "$HOME/.config/gtk-4.0/assets"
        ln -sfn /usr/share/themes/adw-gtk3-dark/gtk-4.0/gtk-dark.css "$HOME/.config/gtk-4.0/gtk-dark.css"
        echo "linked adw-gtk3-dark gtk-4.0 assets"
    fi
fi

# Bundled wallpapers: copy only if missing, never overwrite yours
if [ -d wallpapers ]; then
    mkdir -p "$HOME/Pictures/wallpapers"
    for f in wallpapers/*; do
        [ -e "$f" ] || continue
        dst="$HOME/Pictures/wallpapers/$(basename "$f")"
        if [ -e "$dst" ]; then
            echo "keep existing wallpaper: $dst"
        elif [ "$DRY_RUN" = 1 ]; then
            echo "would copy wallpaper: $dst"
        else
            cp "$f" "$dst"
            echo "copied wallpaper: $dst"
        fi
    done
fi

# Optional extras (--extra). Kept out of FILES above because they target
# system paths (/etc) instead of $HOME - currently just the greeter.
install_extra() {
    local src="extra/greeter/greetd-config.toml" dst="/etc/greetd/config.toml"
    [ -e "$src" ] || { echo "skip extra (missing in repo): $src"; return; }
    echo ""
    echo "Extra: greeter (greetd + noctalia-greeter) -> $dst"
    if [ "$DRY_RUN" = 1 ]; then
        echo "would run: sudo useradd -r -s /usr/bin/nologin -d /var/lib/noctalia-greeter greeter  (if user missing)"
        echo "would run: sudo mkdir -p /etc/greetd"
        echo "would run: sudo cp -a $dst $dst.bak-$ts  (if $dst exists)"
        echo "would run: sudo cp $src $dst"
        echo "would run: sudo systemctl enable --now greetd"
        return
    fi
    if ! command -v sudo >/dev/null; then
        echo "WARN: sudo not found, cannot install greeter. Run manually:" >&2
        echo "  sudo useradd -r -s /usr/bin/nologin -d /var/lib/noctalia-greeter greeter || true" >&2
        echo "  sudo cp $src $dst" >&2
        echo "  sudo systemctl enable --now greetd" >&2
        EXTRA_OK=0
        return
    fi
    if ! id greeter >/dev/null 2>&1; then
        sudo useradd -r -s /usr/bin/nologin -d /var/lib/noctalia-greeter greeter || true
    fi
    sudo mkdir -p /etc/greetd
    if [ -e "$dst" ]; then
        sudo cp -a "$dst" "$dst.bak-$ts"
        echo "backup: $dst.bak-$ts"
    fi
    sudo cp "$src" "$dst"
    echo "installed extra: $dst"
    sudo systemctl enable --now greetd || echo "WARN: could not enable greetd (is it installed? noctalia-greeter package needed)" >&2
    echo "Then log out and pick the Umbriel session."
}

if [ "$EXTRA" = 1 ]; then
    install_extra
else
    echo ""
    echo "Optional: greeter (greetd + noctalia-greeter) not installed."
    echo "Run ./install.sh --extra to install it from extra/greeter/greetd-config.toml (uses sudo)."
fi

if [ "$DRY_RUN" = 1 ]; then
    echo "dry-run: nothing written"
    exit 0
fi

# Validation (warnings only - a fresh machine may still lack some tools)
command -v umbriel >/dev/null && umbriel config validate || echo "WARN: umbriel validation failed or umbriel missing"
command -v noctalia >/dev/null && noctalia config export --credentials omit >/dev/null 2>&1 \
    || echo "WARN: noctalia config export failed or noctalia missing"
if command -v fish >/dev/null; then
    fish -n "$HOME/.config/fish/config.fish" 2>/dev/null || echo "WARN: fish config syntax check failed"
fi
command -v noctalia >/dev/null && noctalia msg config-reload >/dev/null 2>&1 || true

[ "$EXTRA_OK" = 1 ] || { echo "done with warnings (see above)" >&2; exit 1; }
echo "ok"
