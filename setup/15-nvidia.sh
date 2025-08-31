#!/usr/bin/env bash
set -euo pipefail

# NVIDIA driver packages
NVIDIA_PACKAGES=(
    nvidia
    nvidia-utils
    nvidia-settings
)

echo "==> Installing NVIDIA drivers"
sudo pacman -S --needed --noconfirm "${NVIDIA_PACKAGES[@]}"

echo "==> Configuring NVIDIA DRM modeset"
NVIDIA_CONF="/etc/modprobe.d/nvidia.conf"
if [[ ! -f "$NVIDIA_CONF" ]] || ! grep -q "nvidia_drm" "$NVIDIA_CONF"; then
    echo "options nvidia_drm modeset=1" | sudo tee "$NVIDIA_CONF" > /dev/null
    echo "    → Added modeset option to $NVIDIA_CONF"
else
    echo "    → NVIDIA DRM modeset option already set"
fi

echo "==> Ensuring NVIDIA modules are in mkinitcpio.conf"
MKINITCPIO_CONF="/etc/mkinitcpio.conf"
MODULES_LINE=$(grep "^MODULES=" "$MKINITCPIO_CONF" || true)

REQUIRED_MODULES=(nvidia nvidia_modeset nvidia_uvm nvidia_drm)
MISSING_MODULES=()

for mod in "${REQUIRED_MODULES[@]}"; do
    if ! echo "$MODULES_LINE" | grep -qw "$mod"; then
        MISSING_MODULES+=("$mod")
    fi
done

if [[ ${#MISSING_MODULES[@]} -gt 0 ]]; then
    echo "    → Adding missing modules: ${MISSING_MODULES[*]}"
    sudo sed -i "s/^MODULES=(/MODULES=(${MISSING_MODULES[*]} /" "$MKINITCPIO_CONF"
else
    echo "    → All NVIDIA modules already present"
fi

echo "==> Rebuilding initramfs"
sudo mkinitcpio -P

echo "==> NVIDIA setup complete!"

