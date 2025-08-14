#!/usr/bin/env bash
# Media info via playerctl
set -Eeuo pipefail

if command -v playerctl >/dev/null; then
  title=$(playerctl metadata --format '{{title}}' 2>/dev/null)
  printf '{"title":"%s"}' "${title:-stopped}"
else
  printf '{"error":"playerctl missing"}'
fi
