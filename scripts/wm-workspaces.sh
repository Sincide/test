#!/usr/bin/env bash
# Output current workspace via compositor command
set -Eeuo pipefail

if [[ ${WM:-hyprland} == hyprland ]]; then
  current=$(hyprctl -j monitors 2>/dev/null | jq -r '.[0].activeWorkspace.id')
else
  current=$(niri msg -j workspaces 2>/dev/null | jq -r 'map(select(.focused))[0].name')
fi

printf '{"current":"%s"}' "${current:-?}"
