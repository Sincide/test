#!/usr/bin/env bash
# Update checker using pacman and yay
set -Eeuo pipefail

count=0
if command -v checkupdates >/dev/null; then
  count=$((count + $(checkupdates 2>/dev/null | wc -l)))
fi
if command -v yay >/dev/null; then
  count=$((count + $(yay -Qua 2>/dev/null | wc -l)))
fi
printf '{"count":%s}' "$count"
