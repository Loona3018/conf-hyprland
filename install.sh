#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$SCRIPT_DIR/config"
DEST="$HOME/.config"

mkdir -p "$DEST"

# Copie des dossiers et fichiers de configuration
for item in hypr waybar wofi dunst kitty xkb gtk-3.0 gtk-4.0 qt6ct systemd; do
    if [ -e "$SRC/$item" ]; then
        mkdir -p "$DEST/$item"
        cp -a "$SRC/$item/." "$DEST/$item/"
    fi
done

if [ -f "$SRC/kdeglobals" ]; then
    cp -a "$SRC/kdeglobals" "$DEST/kdeglobals"
fi

# Adapter le chemin du fond d'écran au nom d'utilisateur courant
if [ -f "$DEST/hypr/hyprpaper.conf" ]; then
    sed -i "s|/home/s3nk0d4sh|$HOME|g" "$DEST/hypr/hyprpaper.conf"
fi

# Préférence thème sombre GTK / Portail
if command -v gsettings >/dev/null 2>&1; then
    gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark' || true
    gsettings set org.gnome.desktop.interface gtk-theme 'Adwaita' || true
    gsettings set org.gnome.desktop.interface icon-theme 'Papirus-Dark' || true
fi

# Recharger systemd utilisateur (portail XDG)
if command -v systemctl >/dev/null 2>&1; then
    systemctl --user daemon-reload || true
fi

# Si exécuté depuis une session Hyprland active, recharger immédiatement
if [ -n "${HYPRLAND_INSTANCE_SIGNATURE:-}" ] && command -v hyprctl >/dev/null 2>&1; then
    hyprctl reload || true
    pkill -x waybar || true
    pkill -x hyprpaper || true
    pkill -x dunst || true
    sleep 0.3
    hyprctl dispatch 'hl.dsp.exec_cmd("waybar")' || true
    hyprctl dispatch 'hl.dsp.exec_cmd("hyprpaper")' || true
    hyprctl dispatch 'hl.dsp.exec_cmd("dunst")' || true
    systemctl --user restart xdg-desktop-portal-gtk xdg-desktop-portal-hyprland xdg-desktop-portal || true
fi

echo "Configuration Hyprland monochrome installée dans $DEST."
