# Packages

Generated from `pacman -Qqe` (explicit) and `pacman -Qqm` (AUR) on the original machine.
Base system packages (`base`, kernel, firmware, …) are included in the explicit list as installed;
trim to taste for a fresh Arch install. AUR packages need `paru`/`yay`.

## Official repos (`pacman -Qqe`)

```
adw-gtk-theme
adwaita-icon-theme
ani-cli
base
base-devel
bat
blanket
bluez
bluez-utils
brightnessctl
btop
cliphist
dnsmasq
dux-icons
edk2-ovmf
efibootmgr
eza
fastfetch
ffmpegthumbnailer
fish
freeglut
fzf
gd
git
github-cli
glow
gst-plugin-pipewire
gst-plugins-good
helium-browser-bin
herdr-bin
intel-media-driver
intel-ucode
inxi
jq
kitty
less
libheif
libpulse
libvirt
linux
linux-firmware
localsend-bin
luciole
mkinitcpio
mpv
neovim
networkmanager
noctalia
noctalia-greeter
noto-fonts-emoji
obs-studio
opencode
pacman-contrib
paru
pavucontrol
pipewire
pipewire-alsa
pipewire-jack
pipewire-pulse
playerctl
plymouth
polkit-gnome
power-profiles-daemon
python-gobject
python-pip
qemu-desktop
sonora-bin
starship
sudo
swtpm
ttf-dejavu
umbriel
unzip
vesktop-bin
virt-manager
vulkan-intel
wget
wireplumber
wl-clipboard
wpa_supplicant
xdg-desktop-portal-gtk
xdg-user-dirs
xdg-utils
zathura
zathura-pdf-mupdf
zed
zip
zram-generator
```

## AUR (`pacman -Qqm`)

```
ani-cli
dux-icons
helium-browser-bin
herdr-bin
localsend-bin
paru
sonora-bin
vesktop-bin
```

## Fonts used

Iosevka, IosevkaTerm Nerd Font, Maple Mono NF, Noto Sans/Emoji, Adwaita, DejaVu, Newsreader (zathura, bundled locally there — not shipped here).
Install equivalents for your distro; font names in configs must match `fc-list`.
