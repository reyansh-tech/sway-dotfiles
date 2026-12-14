#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 1 ]; then
    echo "Usage: $0 <path-to-wallpaper>"
    exit 1
fi

TARGET="$(realpath "$1")"
if [ ! -f "$TARGET" ]; then
    echo "Error: File not found: $TARGET"
    exit 1
fi

ln -sf "$TARGET" "$HOME/Pictures/Wallpapers/current"
if pgrep -x sway >/dev/null; then
    swaymsg "output * bg $HOME/Pictures/Wallpapers/current fill"
fi
echo "Wallpaper updated to $TARGET"
