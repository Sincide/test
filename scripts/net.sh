#!/usr/bin/env bash
# Network info via nmcli
set -Eeuo pipefail

if ! command -v nmcli >/dev/null; then
  printf '{"error":"nmcli missing"}'
  exit 0
fi

ssid=$(nmcli -t -f active,ssid dev wifi | awk -F: '$1=="yes"{print $2; exit}')
ip=$(nmcli -t -f ip4.address dev show | awk -F: 'NR==1{print $2}')

printf '{"ssid":"%s","ipv4":"%s"}' "${ssid:-""}" "${ip:-""}"
