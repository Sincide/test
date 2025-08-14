#!/usr/bin/env bash
# Detect running compositor
set -Eeuo pipefail
if pgrep -x hyprland >/dev/null; then
  echo hyprland
elif pgrep -x niri >/dev/null; then
  echo niri
else
  echo unknown
fi
