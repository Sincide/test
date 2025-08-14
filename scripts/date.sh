#!/usr/bin/env bash
# Current date + calendar JSON
set -Eeuo pipefail

now=$(date --iso-8601=seconds)
printf '{"now":"%s"}' "$now"
