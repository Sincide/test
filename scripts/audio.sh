#!/usr/bin/env bash
# Audio volume via wpctl
set -Eeuo pipefail

if ! command -v wpctl >/dev/null; then
  printf '{"error":"wpctl missing"}'
  exit 0
fi

vol=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{print int($2*100)}')
mute=$(wpctl get-mute @DEFAULT_AUDIO_SINK@ | awk '{print $2}')

printf '{"volume":%s,"mute":%s}' "${vol:-0}" "${mute:-false}"
