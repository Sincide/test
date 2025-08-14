#!/usr/bin/env bash
# GPU usage placeholder; tries nvidia-smi or cat from sysfs
set -Eeuo pipefail

if command -v nvidia-smi >/dev/null; then
  usage=$(nvidia-smi --query-gpu=utilization.gpu --format=csv,noheader,nounits)
elif command -v radeontop >/dev/null; then
  usage=0
else
  usage=0
fi
printf '{"usage":%s}' "${usage:-0}"
