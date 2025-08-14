#!/usr/bin/env bash
# Bluetooth status
set -Eeuo pipefail

if command -v bluetoothctl >/dev/null; then
  status=$(bluetoothctl show | awk '/Powered:/ {print $2}')
  printf '{"status":"%s"}' "${status:-off}"
else
  printf '{"error":"bluetoothctl missing"}'
fi
