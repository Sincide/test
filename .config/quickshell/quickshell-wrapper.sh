#!/usr/bin/env bash
set -Eeuo pipefail
IFS=$'\n\t'

# Detect compositor
WM="hyprland"
if pgrep -x niri >/dev/null; then WM="niri"; fi
export WM

exec quickshell --config "$XDG_CONFIG_HOME/quickshell/main.qml"
