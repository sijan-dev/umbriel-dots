# umbriel-dots

Personal dotfiles for **Arch Linux + [Umbriel](https://github.com/noctalia-dev/umbriel) + [Noctalia](https://github.com/noctalia-dev/noctalia)** —
a scrolling-tiling compositor and its matching shell, with the whole theme
(bar, GTK, kitty, luciole, editors…) driven by Noctalia from the wallpaper/palette.

![Desktop](screenshots/desktop.jpg)

![Terminal — kitty + fish + fastfetch + starship](screenshots/terminal.jpg)

![Neovim (snacks picker) + Zathura — both at once](screenshots/zathura-nvim.jpg)

![herdr panes — lavat, pipes.sh, csakura screensavers](screenshots/screensavers.jpg)

## Stack

| Component | Detail |
|---|---|
| OS | Arch Linux (rolling, kernel 7.3.x at time of writing) |
| Compositor | Umbriel 1.0.0 |
| Shell / bar / launcher / lock | Noctalia v5.7.0, greetd + noctalia-greeter |
| Shell prompt | fish + starship (Noctalia palette) |
| Terminal | kitty (IosevkaTerm Nerd Font, cursor trail) |
| Editors | Neovim (AstroNvim-based), Zed |
| File chooser / files | Luciole |
| Extras | fastfetch, btop, herdr, mpv (+uosc), Sonora, Zathura |
| Fonts | Iosevka (+Term Nerd Font), Maple Mono NF, Noto, Adwaita, DejaVu |
| GTK theme / icons / cursor | adw-gtk3-dark, dux-icons, CK-Icons |

Full package lists (official + AUR): [`docs/packages.md`](docs/packages.md).

## Install

```sh
git clone https://github.com/sijan-dev/umbriel-dots.git
cd umbriel-dots
./install.sh            # or ./install.sh --dry-run to preview
./install.sh --extra    # optional: also install the greeter (see below, uses sudo)
```

`install.sh` copies (never symlinks) each file listed in [`files.sh`](files.sh)
into `$HOME`, substituting `@HOME@` placeholders with your home directory.
Any file it overwrites is first backed up next to itself as `<file>.bak-<timestamp>`.
It also copies the bundled wallpapers into `~/Pictures/wallpapers/` **only if
missing** (your existing wallpapers are never overwritten), recreates the
adw-gtk3-dark GTK4 symlinks if that theme is installed, and validates the
Umbriel and Noctalia configs.

The greeter is optional and lives under `extra/` — it is only installed when
you pass `--extra` (it targets `/etc`, so it uses `sudo`: creates the
`greeter` user if missing, backs up any existing `/etc/greetd/config.toml`
as `.bak-<timestamp>`, copies the config, and enables `greetd`). Equivalent
manual steps:

```sh
sudo useradd -r -s /usr/bin/nologin -d /var/lib/noctalia-greeter greeter || true
sudo cp extra/greeter/greetd-config.toml /etc/greetd/config.toml
sudo systemctl enable --now greetd
```

Then log out and choose the **Umbriel** session. To pin a session in the
greeter, change the command to
`/usr/bin/noctalia-greeter-session -- --session <name>`.

## Layout

| Repo path | Goes to | Notes |
|---|---|---|
| `umbriel/` | `~/.config/umbriel/` | compositor config + `scripts/float.sh` (Mod+, float toggle) |
| `noctalia/config.toml` | `~/.config/noctalia/config.toml` | merged export, see below |
| `noctalia/palettes/` | `~/.config/noctalia/palettes/` | custom `mono` / `red` palettes |
| `session/` | `~/.config/xdg-desktop-portal/` | portal preferences (FileChooser=luciole, ScreenCast/Screenshot=umbriel) |
| `kitty/ fish/ fastfetch/ starship/ fontconfig/` | matching `~/.config/…` | terminal & shell; `starship/` maps to the single file `~/.config/starship.toml` |
| `gtk-3.0/ gtk-4.0/` | `~/.config/gtk-…/` | settings + imports only; Noctalia-generated CSS is regenerated |
| `btop/ zed/ nvim/ mpv/ sonora/ luciole/ herdr/ zathura/` | `~/.config/…` | app configs (see exclusions below) |
| `extra/greeter/` | `/etc/greetd/config.toml` | optional extras — only installed via `./install.sh --extra` (sudo) |
| `wallpapers/` | `~/Pictures/wallpapers/` | 3 defaults + avatar image, copy-if-missing |
| `nvim/` | `~/.config/nvim/` | AstroNvim-based config incl. `lazy-lock.json` |

To track another file, add one `"repo/path:home/relative/path"` line to
`files.sh` — `install.sh` uses it, and copying the changed file back here
(at the repo path) is all an update takes.

## Noctalia config

This repo only copies one file into `~/.config/noctalia/`: `config.toml`
(a merged export of the hand-written + GUI settings layers, home paths
rewritten to `@HOME@` and plugin `api_key`s blanked). Plugins themselves
are **not** installed by this repo — install the ones you want from
Noctalia's plugin manager (the `official` + `community` sources are
already configured in the file) and refill any keys there.

One thing to know: anything you later change in the Noctalia GUI is
written to `~/.local/state/noctalia/settings.toml`, which overrides this
file. To fold GUI changes back into the repo copy, run
`python3 scripts/noctalia-sync.py` (regenerates the merged file with
secrets blanked), review the `git diff`, and commit.

## Keybinds (Umbriel, excerpt)

| Keys | Action |
|---|---|
| `Mod+Return` | kitty |
| `Mod+Space` / `Mod+A` | launcher / control center |
| `Mod+B` / `Mod+O` | Helium browser / ChatGPT in Helium |
| `Mod+E` / `Mod+C` | Luciole / Zed |
| `Mod+S` / `Mod+Y` | Noctalia settings / wallpaper picker |
| `Mod+P` / `Mod+V` | screenshot region / clipboard |
| `Mod+N` / `Mod+Shift+B` / `Mod+Shift+O` / `Mod+Shift+H` | nvim / btop / opencode / herdr in kitty |
| `Mod+M` | Sonora |
| `Mod+Q` / `Mod+L` / `Mod+x` | close window / lock / session menu |
| `Mod+Tab` or `Mod+W` | overview |
| `Mod+←↓↑→`, `Mod+J/K` | focus (arrows + J/K) |
| `Mod+1…3`, `Mod+Shift+1…3` | workspaces / move window |
| `Mod+D` / `Mod+F` | maximize / fullscreen |
| `Mod+,` | toggle floating (via `float.sh`, centers + sizes) |
| `Mod+[/]` | consume window left/right (stacking) |
| `Caps` = `Escape` | keyboard option |

Media/brightness keys are routed through Noctalia.

## Machine-specific bits to adjust

- **Monitor**: `[output.eDP-1] 1366x768@60` in `umbriel/config.toml`, and the
  `eDP-1` lockscreen widgets / wallpaper entries in `noctalia/config.toml`.
  Run `umbriel outputs` for your connector name.
- **Wallpaper paths**: `@HOME@/Pictures/wallpapers/…` (the 3 bundled defaults
  are copied there by `install.sh`). Plugin dirs (notes, save folders,
  avatar) likewise point under `$HOME` — create `~/Documents/Notes` for the
  notes plugin or change `notes_dir`.
- **Cursor/icons**: CK-Icons cursor (via `vn1k/cursor` plugin) and dux-icons
  are set in GTK settings + Umbriel `[input.cursor]`.
- **Apps named in keybinds**: `helium-browser`, `zeditor`, `luciole`,
  `sonora`, `herdr`, `opencode` — swap for yours.
- **Media folders**: mpv's default directory and Sonora's `local_folders`
  use `@HOME@/Videos` / `@HOME@/Music` placeholders here — adjust to your
  own media paths (the live machine uses `/mnt/Storage/…`).
- **Locale/weather**: `Kathmandu, Nepal` in the base config history; check
  `[location]` after export.

## Deliberately excluded

- **Generated by Noctalia templates** (regenerated on first launch/theme
  change): `umbriel/noctalia.toml`, `kitty/themes/noctalia.conf`,
  `gtk-*/noctalia*.css`, `zed/themes/`, `sonora/themes/`, `luciole/colors.toml`,
  `herdr/noctalia-colors.toml`, `zathura/noctaliarc`, `nvim/lua/matugen.lua`.
  (Umbriel's include of `noctalia.toml` is `[include.optional]`, so a missing
  file is fine.)
- **State/cache/logs**: Noctalia `state.toml`, community template/palette
  caches, `fish_variables`, herdr sessions/logs/sockets, GTK bookmarks.
- **Backups**: `noctalia/backups/`, `*.bak*` everywhere.
- **mpv scripts**: uosc + thumbfast are vendored upstream (incl. binaries) —
  not shipped here. Install uosc/thumbfast yourself and keep
  `mpv/script-opts/uosc.conf`; fonts in `~/.config/mpv/fonts/` come with uosc.
- **The other ~2300 wallpapers** (9 GB) — only the 3 defaults referenced by
  the config are included.
- `~/.gitconfig`, browser/OBS profiles, and everything under `~/.local/state`
  (incl. Noctalia GUI settings — see the Noctalia note above).

## License

MIT — see [`LICENSE`](LICENSE). Wallpapers are included for setup
convenience; rights remain with their original artists.
