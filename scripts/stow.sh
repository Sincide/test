#!/usr/bin/env bash
# Wrapper around GNU Stow for idempotent symlink management
set -Eeuo pipefail
IFS=$'\n\t'

# Determine repo root
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
STOW_DIR="$REPO_ROOT"
TARGET_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"

usage() {
  echo "Usage: $0 [link|unlink]" >&2
}

cmd=${1:-link}
case "$cmd" in
  link)
    stow --verbose=1 --dir "$STOW_DIR" --target "$HOME" .config systemd scripts || true
    ;;
  unlink)
    stow -D --verbose=1 --dir "$STOW_DIR" --target "$HOME" .config systemd scripts || true
    ;;
  *)
    usage; exit 1;;
esac
