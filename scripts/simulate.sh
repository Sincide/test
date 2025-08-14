#!/usr/bin/env bash
# Produce mock JSON outputs for modules
set -Eeuo pipefail
IFS=$'\n\t'

module=${1:-audio}
case "$module" in
  audio)
    echo '{"volume":50,"mute":false}' ;;
  net)
    echo '{"ssid":"demo","ipv4":"192.0.2.1"}' ;;
  *)
    echo '{}' ;;
esac
