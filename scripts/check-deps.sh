#!/usr/bin/env bash
# Verify presence of required executables
set -Eeuo pipefail
IFS=$'\n\t'

DEPS=(jq stow awk sed grep)
missing=()
for cmd in "${DEPS[@]}"; do
  command -v "$cmd" >/dev/null 2>&1 || missing+=("$cmd")
done

if (( ${#missing[@]} )); then
  echo "Missing dependencies: ${missing[*]}" >&2
  exit 1
fi

echo "All basic dependencies present"
