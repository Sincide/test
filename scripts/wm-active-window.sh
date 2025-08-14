#!/usr/bin/env bash
# Active window title
set -Eeuo pipefail

if [[ ${WM:-hyprland} == hyprland ]]; then
  title=$(hyprctl -j activewindow 2>/dev/null | jq -r '.title')
else
  title=$(niri msg -j active-window 2>/dev/null | jq -r '.title')
fi

printf '{"title":"%s"}' "${title:-?}"
