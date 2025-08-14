# Quickshell Arch Setup

![screenshot](assets/screens/placeholder.png)

## Features
- Dual bars per monitor via Quickshell
- Hyprland and Niri compositor support
- System modules: audio, network, battery, power, sensors, updates, clipboard, media
- Notification center using swaync
- Config panel for live tweaks
- Symlink-friendly using GNU Stow

## Prerequisites
- Arch Linux
- `yay` AUR helper

## Install
```bash
make deps
make install
```

## Autostart
- systemd --user services `quickshell.service` and `swaync.service`
- Hyprland include: `.config/hypr/includes/quickshell.conf`
- Niri snippet: `.config/niri/config.d/quickshell.kdl`

## Usage
- Bars spawn automatically per monitor
- Launcher: click ⌘ icon
- Clock: shows time, click for calendar (placeholder)

## Customization
- Edit `.config/quickshell/styles/colors.json` for theme
- Modify tokens in `styles/tokens.qml`

## Troubleshooting
| Symptom | Cause | Fix |
|---|---|---|
| No audio | `wpctl` missing | install `pipewire` tools |

## Maintenance
- `git pull`
- `make link` after updates

## Uninstall
```bash
make uninstall
```

## Security
- Scripts avoid sudo; use user services

## Performance
- Scripts return JSON quickly; polling minimal
