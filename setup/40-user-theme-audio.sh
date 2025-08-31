#!/usr/bin/env bash
set -euo pipefail


PACKAGES=(
    pipewire
    pipewire-pulse
    pipewire-alsa
    pipewire-jack
    pauvcontrol
    wireplumber
   
)


sudo pacman -S --needed --noconfirm "${PACKAGES[@]}"
echo "==> Installed Audio Bits!"

# --- Prompt user to run lxappearance ---
echo
echo "==> GTK theme and icon theme should be set via lxappearance."
echo "Run 'lxappearance' now to choose your preferred theme and icons."


# --- Set keyboard layout for X11 ---
echo "==> Setting X11 keymap to GB"
setxkbmap gb


# --- Start Pipewire services for current user ---
echo "==> Starting Pipewire services"
systemctl --user enable --now pipewire pipewire-pulse wireplumber

echo "==> User setup complete!"

