#!/usr/bin/env bash
set -euo pipefail

PACKAGES=(
    bspwm
    xfce4
    sxhkd
    polybar
    picom
    dmenu
    dunst
    yasm
    nitrogen
    lightdm
    lightdm-slick-greeter
    rofi
    inetutils
    sakura
    nemo
    gedit
    lxappearance-gtk3
    keepassxc
    thunderbird
    fastfetch
    go
    vlc
    ffmpeg
    libde265
    x264
    x265
    dav1d
    aom
    vlc-plugin-ffmpeg
    ansible
    ansible-lint
    python-passlib
    podman
    podman-compose
    pacman-contrib
    engrampa
    file-roller
    nemo-fileroller
    mousepad
    libreoffice-fresh
    hunspell
    hunspell-en_gb
    libmythes
    mythes-en
    mesa-utils
    gimp
    gimp-help-en_gb
    gimp-nufraw
    leafpad
    mysql-workbench
    noto-fonts-emoji
    numlockx
    noto-fonts-cjk
    nemo-emblems
    flameshot
    xclip
    ttf-firacode-nerd
    gsimplecal
    geoclue2
    redshift
    steam
    syncthing
)

echo "==> Installing core packages"
sudo pacman -S --needed --noconfirm "${PACKAGES[@]}"
echo "==> Base system setup complete!"

