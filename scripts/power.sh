#!/usr/bin/env bash
# Power profile via powerprofilesctl
set -Eeuo pipefail

if command -v powerprofilesctl >/dev/null; then
  prof=$(powerprofilesctl get)
  printf '{"profile":"%s"}' "$prof"
else
  printf '{"error":"powerprofilesctl missing"}'
fi
