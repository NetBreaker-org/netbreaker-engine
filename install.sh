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

if [ ! -d "$CONF_SRC" ]; then
  echo "Default config folder not found at $CONF_SRC." >&2
  exit 1
fi

check_writable() {
  p="$1"
  while [ ! -e "$p" ]; do
    p="$(dirname "$p")"
  done
  if [ ! -w "$p" ]; then
    echo "Cannot write to $p (needed for $1)." >&2
    echo "Run with sudo, or override PREFIX, SYSCONFDIR and LOGDIR." >&2
    exit 1
  fi
}

check_writable "$PREFIX/bin"
check_writable "$SYSCONFDIR/netbreaker"
check_writable "$LOGDIR/netbreaker"

install -d "$PREFIX/bin" "$SYSCONFDIR/netbreaker" "$LOGDIR/netbreaker"
install -m 755 "$BIN" "$PREFIX/bin/netbreaker"

# Config: recreate folder tree, never overwrite existing files
(
  cd "$CONF_SRC"
  find . -type d | while IFS= read -r d; do
    install -d "$SYSCONFDIR/netbreaker/$d"
  done
  find . -type f | while IFS= read -r f; do
    dest="$SYSCONFDIR/netbreaker/$f"
    if [ -e "$dest" ]; then
      echo "Keeping existing config: $dest"
    else
      install -m 640 "$CONF_SRC/$f" "$dest"
    fi
  done
)

echo "Installed $PREFIX/bin/netbreaker"
echo "Config: $SYSCONFDIR/netbreaker/  Logs: $LOGDIR/netbreaker/"