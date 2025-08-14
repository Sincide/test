#!/usr/bin/env bash
# VPN status via nmcli
set -Eeuo pipefail

if command -v nmcli >/dev/null; then
  name=$(nmcli -t -f NAME,TYPE,STATE con show --active | awk -F: '$2=="vpn"{print $1; exit}')
  printf '{"vpn":"%s"}' "${name:-off}"
else
  printf '{"error":"nmcli missing"}'
fi
