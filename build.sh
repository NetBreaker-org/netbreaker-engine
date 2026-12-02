#!/bin/sh
set -eu

ROOT="$(cd "$(dirname "$0")" && pwd)"

if [ "$(id -u)" -eq 0 ]; then
  echo "Do not build as root. Run ./build.sh as your normal user, then sudo ./install.sh" >&2
  exit 1
fi

command -v go >/dev/null 2>&1 || {
  echo "Go not found in PATH. Install Go (see go.mod for the required version)." >&2
  exit 1
}

cd "$ROOT/main"
CGO_ENABLED=0 go build -trimpath -o netbreaker .
echo "Built $ROOT/main/netbreaker"