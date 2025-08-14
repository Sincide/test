#!/usr/bin/env bash
# Remove Quickshell setup
set -Eeuo pipefail
IFS=$'\n\t'

systemctl --user disable --now quickshell.service swaync.service || true

scripts/stow.sh unlink

read -r -p "Remove packages? [y/N] " ans
if [[ ${ans:-N} =~ ^[Yy]$ ]]; then
  yay -R quickshell swaync || true
fi

echo "Uninstall complete"
