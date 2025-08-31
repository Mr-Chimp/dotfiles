#!/usr/bin/env bash
set -euo pipefail

# === Variables ===
DOTFILES_LIGHTDM_DIR="/home/richard/.dotfiles/lightdm"
WALLPAPER_SRC_DIR="$DOTFILES_LIGHTDM_DIR/backgrounds"
WALLPAPER_DEST_DIR="/usr/share/backgrounds/lightdm"
LIGHTDM_CONFIG_DIR="/etc/lightdm"

# === Root Check ===
if [[ $EUID -ne 0 ]]; then
    echo_error "This script must be run as root."
    echo "Usage: sudo $0"
    exit 1
fi

if ! systemctl is-enabled lightdm >/dev/null 2>&1; then
    sudo systemctl enable lightdm
fi

# === Wallpapers ===
sudo mkdir -p "$WALLPAPER_DEST_DIR"
sudo cp -r "$WALLPAPER_SRC_DIR"/* "$WALLPAPER_DEST_DIR/"
sudo chmod 755 "$WALLPAPER_DEST_DIR"
sudo chmod 644 "$WALLPAPER_DEST_DIR"/*

# === Copy all LightDM configs ===
echo "Copying LightDM configuration files..."
find "$DOTFILES_LIGHTDM_DIR" -maxdepth 1 -type f -name "*.conf" -o -name "display_setup.sh" | while read -r FILE; do
    BASENAME=$(basename "$FILE")
    DEST="$LIGHTDM_CONFIG_DIR/$BASENAME"
    
    cp "$FILE" "$LIGHTDM_CONFIG_DIR/$BASENAME"
    chown root:root "$LIGHTDM_CONFIG_DIR/$BASENAME"
    chmod 644 "$LIGHTDM_CONFIG_DIR/$BASENAME"
    
    if [[ "$BASENAME" == "display_setup.sh" ]]; then
        chmod 755 "$DEST"
        echo "  -> Installed $BASENAME (executable)"
    else
        chmod 644 "$DEST"
        echo "  -> Installed $BASENAME"
    fi
done
