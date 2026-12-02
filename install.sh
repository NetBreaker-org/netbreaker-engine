#!/bin/sh
set -eu

ROOT="$(cd "$(dirname "$0")" && pwd)"
PREFIX="${PREFIX:-/usr/local}"
SYSCONFDIR="${SYSCONFDIR:-/etc}"
LOGDIR="${LOGDIR:-/var/log}"
BIN="$ROOT/main/netbreaker"
CONF_SRC="$ROOT/assets/FHSsimulation/etc/netbreaker"

if [ ! -x "$BIN" ]; then
  echo "Binary not found at $BIN. Run ./build.sh first." >&2
  exit 1
fi

for d in "$PREFIX" "$SYSCONFDIR" "$LOGDIR"; do
  if [ ! -w "$d" ]; then
    echo "Cannot write to $d. Run with sudo, or override PREFIX, SYSCONFDIR and LOGDIR." >&2
    exit 1
  fi
done

install -d "$PREFIX/bin" "$SYSCONFDIR/netbreaker" "$LOGDIR/netbreaker"
install -m 755 "$BIN" "$PREFIX/bin/netbreaker"

for f in "$CONF_SRC"/*; do
  [ -f "$f" ] || continue
  dest="$SYSCONFDIR/netbreaker/$(basename "$f")"
  if [ -e "$dest" ]; then
    echo "Keeping existing config: $dest"
  else
    install -m 640 "$f" "$dest"
  fi
done

echo "Installed $PREFIX/bin/netbreaker"
echo "Config: $SYSCONFDIR/netbreaker/  Logs: $LOGDIR/netbreaker/"