# Sway Dotfiles — Minimal Sunset Pier

![OS](https://img.shields.io/badge/OS-Debian%2013%20Trixie-A81D33?style=flat-square&logo=debian&logoColor=white)
![WM](https://img.shields.io/badge/WM-Sway-D9825B?style=flat-square)
![Protocol](https://img.shields.io/badge/Display-Wayland-C98E9C?style=flat-square)
![License](https://img.shields.io/badge/License-MIT-222126?style=flat-square)

A minimal, dark **Sway** desktop rice built for Debian 13 (`trixie`), styled around a muted warm sunset-pier color palette with tight window gaps and an automatic workspace-per-app workflow.

![Sunset Pier Wallpaper](wallpapers/sunset-pier.png)

---

## Color Palette

| Role | Hex | Preview |
| :--- | :--- | :--- |
| Background | `#171719` | `rgb(23, 23, 25)` |
| Panel | `#222126` | `rgb(34, 33, 38)` |
| Surface | `#2B272B` | `rgb(43, 39, 43)` |
| Foreground | `#E8E4E1` | `rgb(232, 228, 225)` |
| Muted | `#AAA3A0` | `rgb(170, 163, 160)` |
| Accent (Orange) | `#D9825B` | `rgb(217, 130, 91)` |
| Accent (Pink) | `#C98E9C` | `rgb(201, 142, 156)` |

## Components

| Category | Tool | Notes |
| :--- | :--- | :--- |
| Window Manager | `sway` | `2px` inner / `1px` outer gaps, `2px` borders, smart borders & gaps |
| Status Bar | `waybar` | 28px top bar with workspaces, active window, clock, audio, network, Bluetooth, battery, notifications & tray |
| App Launcher | `fuzzel` | Compact dark launcher with `Papirus-Dark` icons |
| Terminal | `foot` | `JetBrainsMono Nerd Font`, `12x12` padding |
| Notifications | `swaync` | Notification history, Clear button, and Do Not Disturb toggle |
| File Manager | `thunar` | Dark GTK 3/4 theme overrides |
| Lock & Power Menu | `swaylock` / `wlogout` | Sunset-pier styled lock ring & icon power menu |
| Screenshots | `grim` + `slurp` + `wl-clipboard` | Region-to-clipboard & fullscreen-to-file |
| Media & Hardware | `pamixer`, `playerctl`, `brightnessctl` | Volume, media keys, and screen brightness |

## Repository Structure

```text
sway-dotfiles/
├── install.sh                 # Automated installer with automatic backups
├── LICENSE                    # MIT License
├── README.md
├── config/
│   ├── sway/
│   │   ├── config             # Main Sway configuration
│   │   └── scripts/
│   │       ├── run-in-empty-ws.sh   # Opens new apps in the next empty workspace
│   │       └── set-wallpaper.sh     # Updates wallpaper symlink & reloads Sway
│   ├── waybar/                # Top status bar config & CSS
│   ├── fuzzel/                # App launcher config
│   ├── swaync/                # Notification center config & CSS
│   ├── foot/                  # Terminal config
│   ├── swaylock/              # Lock screen config
│   ├── wlogout/               # Power menu layout & icon CSS
│   ├── gtk-3.0/               # GTK 3 dark theme & Thunar styling
│   └── gtk-4.0/               # GTK 4 dark theme
└── wallpapers/
    └── sunset-pier.png
```

## Installation

Clone the repository and run `install.sh`. Any existing `~/.config/*` directories are automatically backed up to `~/.config-backup-<timestamp>/`.

```bash
git clone https://github.com/reyansh-tech/sway-dotfiles.git
cd sway-dotfiles

# Install Debian/Ubuntu packages + dotfiles:
./install.sh --packages

# Or install dotfiles only (if packages are already installed):
./install.sh
```

Log out and select **Sway** in your display manager (SDDM / GDM / LightDM).

## Keybindings

`$mod` is **`Super`** (`Mod4` / Windows key).

### Apps & Tiling Workflow

New apps launched via `Super + d`, `Super + Enter`, or `Super + e` automatically open in the **next empty workspace** if your current workspace is occupied. Use `Super + b` or `Super + v` to tile a new app inside your current workspace.

| Keybind | Action |
| :--- | :--- |
| `Super + Enter` | Open terminal (`foot`) in a fresh workspace |
| `Super + d` | Open app launcher (`fuzzel`) in a fresh workspace |
| `Super + e` | Open file manager (`thunar`) in a fresh workspace |
| `Super + b` | Split **horizontally** and open `fuzzel` to tile side-by-side |
| `Super + v` | Split **vertically** and open `fuzzel` to tile below |
| `Super + t` | Flip existing split between horizontal and vertical |
| `Super + n` | Toggle notification center (`swaync`) |

### Window & Session Management

| Keybind | Action |
| :--- | :--- |
| `Super + Shift + q` | Close focused window |
| `Super + Shift + c` | Reload Sway config |
| `Super + Shift + e` | Open power/logout menu (`wlogout`) |
| `Super + Ctrl + l` | Lock screen (`swaylock`) |
| `Super + f` | Toggle fullscreen |
| `Super + Shift + Space` | Toggle floating mode |
| `Super + Space` | Switch focus between tiling and floating layers |
| `Super + s` / `Super + w` | Stacking / tabbed layout |
| `Super + a` | Focus parent container |
| `Super + r` | Resize mode (`h/j/k/l` or Arrows, `Enter`/`Esc` to exit) |

### Focus, Movement & Workspaces

| Keybind | Action |
| :--- | :--- |
| `Super + h/j/k/l` or `Arrows` | Focus left / down / up / right |
| `Super + Shift + h/j/k/l` or `Arrows` | Move window left / down / up / right |
| `Super + 1`..`9`, `0` | Switch to workspace 1–10 |
| `Super + Shift + 1`..`9`, `0` | Move window to workspace 1–10 |
| `Super + Ctrl + Left` / `Right` | Previous / next workspace |
| `Super + Tab` | Jump back to last used workspace |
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
| `Shift + Print` | Fullscreen screenshot saved to `~/Pictures/Screenshots/` |

## Customization & Tips

- **Change wallpaper:**
  ```bash
  ~/.config/sway/scripts/set-wallpaper.sh /path/to/your-wallpaper.png
  ```
- **Adjust window gaps:** Edit `gaps inner` and `gaps outer` in `~/.config/sway/config`, then press `Super + Shift + c` to reload.
- **Restart Waybar or SwayNC:**
  ```bash
  pkill waybar && waybar &
  pkill swaync && swaync &
  ```
- **Validate Sway config:**
  ```bash
  sway -C
  ```

## License

This project is licensed under the [MIT License](LICENSE).
