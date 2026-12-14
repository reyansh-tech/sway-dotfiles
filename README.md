# Sway Dotfiles — Minimal Sunset Pier

A minimal, dark **Sway** desktop setup built for Debian 13 (`trixie`), styled around a muted warm sunset-pier palette.

## Color Palette

| Role | Hex |
| :--- | :--- |
| Background | `#171719` |
| Panel | `#222126` |
| Surface | `#2B272B` |
| Foreground | `#E8E4E1` |
| Muted | `#AAA3A0` |
| Accent (Orange) | `#D9825B` |
| Accent (Pink) | `#C98E9C` |

## Stack

- **Window Manager:** `sway` (`2px` inner / `1px` outer gaps, `2px` borders, smart borders & gaps)
- **Status Bar:** `waybar`
- **App Launcher:** `fuzzel`
- **Terminal:** `foot` (`JetBrainsMono Nerd Font`)
- **Notifications:** `swaync` (`sway-notification-center`)
- **File Manager:** `thunar`
- **Lock Screen & Power Menu:** `swaylock` & `wlogout`
- **Screenshots:** `grim` + `slurp` + `wl-clipboard`
- **Audio & Brightness:** `pamixer`, `playerctl`, `brightnessctl`

## Installation

Clone the repository and run the installer (existing `~/.config/*` folders are automatically backed up):

```bash
git clone https://github.com/reyansh-tech/sway-dotfiles.git
cd sway-dotfiles

# Install configs only:
./install.sh

# Or install Debian/Ubuntu packages + configs:
./install.sh --packages
```

Then log out and select **Sway** in your display manager (SDDM / GDM / LightDM).

## Keybindings

`$mod` is **`Super`** (`Mod4` / Windows key).

### Apps & Tiling Workflow
New apps launched with `Super + d`, `Super + Enter`, or `Super + e` automatically open in the **next empty workspace** if your current workspace is occupied. Use `Super + b` or `Super + v` when you want to tile a new app inside your current workspace.

| Keybind | Action |
| :--- | :--- |
| `Super + Enter` | Open terminal (`foot`) in a fresh workspace |
| `Super + d` | Open app launcher (`fuzzel`) in a fresh workspace |
| `Super + e` | Open file manager (`thunar`) in a fresh workspace |
| `Super + b` | Split **horizontally** and open `fuzzel` to tile side-by-side |
| `Super + v` | Split **vertically** and open `fuzzel` to tile below |
| `Super + t` | Toggle existing split between horizontal and vertical |
| `Super + n` | Toggle notification center (`swaync`) |

### Window & Session Management

| Keybind | Action |
| :--- | :--- |
| `Super + Shift + q` | Close focused window |
| `Super + Shift + c` | Reload Sway config |
| `Super + Shift + e` | Open logout/power menu (`wlogout`) |
| `Super + Ctrl + l` | Lock screen (`swaylock`) |
| `Super + f` | Toggle fullscreen |
| `Super + Shift + Space` | Toggle floating mode |
| `Super + Space` | Switch focus between tiling & floating layers |
| `Super + s` / `Super + w` | Stacking / tabbed layout |
| `Super + a` | Focus parent container |
| `Super + r` | Enter resize mode (`h/j/k/l` or Arrows, `Enter`/`Esc` to exit) |

### Focus, Movement & Workspaces

| Keybind | Action |
| :--- | :--- |
| `Super + h/j/k/l` or `Arrows` | Focus left / down / up / right |
| `Super + Shift + h/j/k/l` or `Arrows` | Move window left / down / up / right |
| `Super + 1`..`9`, `0` | Switch to workspace 1–10 |
| `Super + Shift + 1`..`9`, `0` | Move window to workspace 1–10 |
| `Super + Ctrl + Left` / `Right` | Previous / next workspace |
| `Super + Tab` | Jump to last used workspace |
| 3-finger swipe left / right | Switch workspace on touchpad |

### Volume, Media, Brightness & Screenshots

| Keybind | Action |
| :--- | :--- |
| `Super + =` / `Volume Up` | Volume `+5%` |
| `Super + -` / `Volume Down` | Volume `-5%` |
| `Super + m` / `Volume Mute` | Toggle mute |
| `Brightness Up` / `Down` | Brightness `±5%` |
| `Play/Pause`, `Next`, `Prev` | Media playback (`playerctl`) |
| `Print` | Region screenshot to clipboard |
| `Shift + Print` | Fullscreen screenshot to `~/Pictures/Screenshots/` |

## Changing Wallpaper

```bash
~/.config/sway/scripts/set-wallpaper.sh /path/to/wallpaper.png
```
