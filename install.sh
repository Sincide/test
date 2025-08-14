#!/usr/bin/env bash
# Idempotent installer for Quickshell setup
set -Eeuo pipefail
IFS=$'\n\t'

# List of packages
PKGS=(quickshell swaync hyprland niri jq lm_sensors wpctl playerctl nmcli bluetoothctl brightnessctl upower powerprofilesctl lm_sensors cliphist grim slurp satty wlogout)

# Ensure running on Arch
if ! grep -qi 'arch' /etc/os-release; then
  echo "This installer targets Arch Linux" >&2
  exit 1
fi

# Install packages via yay
if ! command -v yay >/dev/null; then
  echo "yay not found; install yay first" >&2
  exit 1
fi

yay -S --needed "${PKGS[@]}"

# Run stow to link configs
scripts/stow.sh link

# Enable systemd user services
systemctl --user enable --now quickshell.service swaync.service

# Probe sensors once
if command -v sensors >/dev/null; then sensors >/dev/null || true; fi

echo "Installation complete. Log out/in or restart compositor."
