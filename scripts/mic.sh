#!/usr/bin/env bash
# Microphone mute status
set -Eeuo pipefail

if command -v wpctl >/dev/null; then
  mute=$(wpctl get-mute @DEFAULT_AUDIO_SOURCE@ | awk '{print $2}')
  printf '{"muted":%s}' "$mute"
else
  printf '{"error":"wpctl missing"}'
fi
