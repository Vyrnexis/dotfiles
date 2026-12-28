#!/usr/bin/env bash
# Session actions that work in KDE Plasma and in nimdow-wl.
#
# Usage: nimlaunch_session.sh lock|logout|reboot|shutdown
#
# Plasma ends the session itself, so that it is saved. Elsewhere systemd reboots
# and shuts down.
set -euo pipefail

# Stops with status $1 and a message, shown as a notification too.
fail() {
  printf 'nimlaunch_session: %s\n' "$2" >&2
  if command -v notify-send >/dev/null 2>&1; then
    notify-send "NimLaunch" "$2" -i dialog-error || true
  fi
  exit "$1"
}

case "${XDG_CURRENT_DESKTOP:-}" in
  *KDE*) desktop=kde ;;
  *nimdow-wl*) desktop=nimdow ;;
  *) desktop=other ;;
esac

case "$desktop:${1:-}" in
  nimdow:lock) exec nimdow-wl --lock-session ;;
  *:lock) exec loginctl lock-session ;;
  kde:logout) exec qdbus6 org.kde.Shutdown /Shutdown logout ;;
  nimdow:logout) exec nimdow-wl --exit-session ;;
  *:logout) fail 1 "cannot log out of this desktop: ${XDG_CURRENT_DESKTOP:-unknown}" ;;
  kde:reboot) exec qdbus6 org.kde.Shutdown /Shutdown logoutAndReboot ;;
  *:reboot) exec systemctl reboot ;;
  kde:shutdown) exec qdbus6 org.kde.Shutdown /Shutdown logoutAndShutdown ;;
  *:shutdown) exec systemctl poweroff ;;
  *) fail 2 "usage: nimlaunch_session.sh lock|logout|reboot|shutdown" ;;
esac
