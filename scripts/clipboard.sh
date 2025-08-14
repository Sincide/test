#!/usr/bin/env bash
# Clipboard history via cliphist
set -Eeuo pipefail

if command -v cliphist >/dev/null; then
  count=$(cliphist list | wc -l)
  printf '{"items":%s}' "$count"
else
  printf '{"error":"cliphist missing"}'
fi
