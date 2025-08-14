#!/usr/bin/env bash
# Brightness control via brightnessctl
set -Eeuo pipefail

cmd=${1:-get}

if ! command -v brightnessctl >/dev/null; then
  printf '{"error":"brightnessctl missing"}'
  exit 0
fi

case "$cmd" in
  get)
    pct=$(brightnessctl -m | awk -F, '{gsub(/%/,"",$4);print $4}')
    printf '{"percent":%s}' "${pct:-0}"
    ;;
  wheel)
    delta=${2:-0}
    if (( delta > 0 )); then
      brightnessctl set +5%
    else
      brightnessctl set 5%-
    fi
    pct=$(brightnessctl -m | awk -F, '{gsub(/%/,"",$4);print $4}')
    printf '{"percent":%s}' "${pct:-0}"
    ;;
  *) printf '{}' ;;
esac
