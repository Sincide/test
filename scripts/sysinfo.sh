#!/usr/bin/env bash
# Basic system information
set -Eeuo pipefail

cpu=$(lscpu | awk -F: '/Model name/ {print $2; exit}')
ram=$(free -h | awk '/Mem:/ {print $3 "/" $2}')
disk=$(df -h / | awk 'NR==2{print $3 "/" $2}')

printf '{"cpu":"%s","ram":"%s","disk":"%s"}' "$cpu" "$ram" "$disk"
