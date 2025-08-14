#!/usr/bin/env bash
# CPU temperature via lm-sensors
set -Eeuo pipefail

if command -v sensors >/dev/null; then
  temp=$(sensors | awk '/^Package id 0:/ {print int($4)}')
  printf '{"cpu":%s}' "${temp:-0}"
else
  printf '{"error":"sensors missing"}'
fi
