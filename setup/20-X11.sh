#!/usr/bin/env bash
set -euo pipefail

PACKAGES=(
    xorg-xinit
    xorg-xrandr
    arandr
    xorg-server
)

echo "==> Installing core packages"
sudo pacman -S --needed --noconfirm "${PACKAGES[@]}"
echo "==> Base system setup complete!"

