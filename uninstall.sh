#!/bin/sh
set -eu

PREFIX="${PREFIX:-/usr/local}"
SYSCONFDIR="${SYSCONFDIR:-/etc}"
LOGDIR="${LOGDIR:-/var/log}"

BIN="${PREFIX:?}/bin/netbreaker"
CONF_DIR="${SYSCONFDIR:?}/netbreaker"
LOG_DIR="${LOGDIR:?}/netbreaker"

PURGE=0
case "${1:-}" in
  "")       ;;
  --purge)  PURGE=1 ;;
  *)        echo "Usage: $0 [--purge]" >&2; exit 1 ;;
esac

if [ -e "$BIN" ] && [ ! -w "$(dirname "$BIN")" ]; then
  echo "Cannot write to $(dirname "$BIN"). Run with sudo, or set PREFIX, SYSCONFDIR and LOGDIR to match your install." >&2
  exit 1
fi

if [ -e "$BIN" ]; then
  rm -f "$BIN"
  echo "Removed $BIN"
else
  echo "Binary not found at $BIN (already removed?)"
fi

if [ "$PURGE" -eq 1 ]; then
  for d in "$CONF_DIR" "$LOG_DIR"; do
    if [ -d "$d" ]; then
      rm -rf "$d"
      echo "Removed $d"
    fi
  done
else
  echo "Kept config ($CONF_DIR) and logs ($LOG_DIR). Run with --purge to remove them."
fi