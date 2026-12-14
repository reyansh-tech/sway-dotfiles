#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.config-backup-$(date +%Y%m%d-%H%M%S)"
INSTALL_PKGS=false

for arg in "$@"; do
    case "$arg" in
        --packages)
            INSTALL_PKGS=true
            ;;
        -h|--help)
            echo "Usage: $0 [--packages]"
            echo "  --packages   Also install required Debian/Ubuntu apt packages"
            exit 0
            ;;
        *)
            echo "Unknown option: $arg"
            exit 1
            ;;
    esac
done

if [ "$INSTALL_PKGS" = true ]; then
    echo "Installing packages via apt..."
    sudo apt update && sudo apt install -y \
        sway waybar fuzzel sway-notification-center thunar \
        wlogout swaylock foot papirus-icon-theme fonts-jetbrains-mono \
        grim slurp wl-clipboard brightnessctl playerctl pamixer \
        network-manager-gnome blueman jq
fi

CONFIG_DIRS=(sway waybar fuzzel swaync foot swaylock wlogout gtk-3.0 gtk-4.0)
BACKED_UP=false

mkdir -p "$HOME/.config"

for dir in "${CONFIG_DIRS[@]}"; do
    target="$HOME/.config/$dir"
    if [ -e "$target" ]; then
        mkdir -p "$BACKUP_DIR"
        cp -a "$target" "$BACKUP_DIR/"
        BACKED_UP=true
    fi
    mkdir -p "$target"
    cp -a "$REPO_DIR/config/$dir/." "$target/"
done

chmod +x "$HOME/.config/sway/scripts/"*.sh

# Expand $HOME in swaylock config for compatibility across swaylock versions
sed -i "s|^image=~|image=$HOME|" "$HOME/.config/swaylock/config"

# Install wallpaper and point ~/Pictures/Wallpapers/current to it
mkdir -p "$HOME/Pictures/Wallpapers" "$HOME/Pictures/Screenshots"
cp -a "$REPO_DIR/wallpapers/sunset-pier.png" "$HOME/Pictures/Wallpapers/sunset-pier.png"
ln -sf "$HOME/Pictures/Wallpapers/sunset-pier.png" "$HOME/Pictures/Wallpapers/current"

if [ "$BACKED_UP" = true ]; then
    echo "Backed up existing configs to: $BACKUP_DIR"
fi

if command -v sway >/dev/null 2>&1; then
    sway -C && echo "Sway config validated successfully."
    if pgrep -x sway >/dev/null 2>&1; then
        swaymsg reload >/dev/null 2>&1 || true
        echo "Reloaded running Sway session."
    fi
fi

echo "Done! Log out and select Sway from your display manager."
