#!/usr/bin/env bash
# Battery percentage via upower
set -Eeuo pipefail

if ! command -v upower >/dev/null; then
  printf '{"error":"upower missing"}'
  exit 0
fi

device=$(upower -e | grep BAT | head -n1)
perc=$(upower -i "$device" | awk '/percentage:/ {print int($2)}')

printf '{"percent":%s}' "${perc:-0}"
