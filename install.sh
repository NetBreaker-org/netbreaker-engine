set -euo pipefail

PROJECT_ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)

if [[ ${EUID} -ne 0 ]]; then
  echo "Error: install.sh must be run as root. Maybe try sudo?" >&2
  exit 1
fi

if ! command -v go >/dev/null 2>&1; then
  echo "Error: Go is required to build NetBreaker! Please install go from your package manager" >&2
  exit 1
fi

TEMP_BINARY=$(mktemp)
trap 'rm -f "$TEMP_BINARY"' EXIT

if [[ ! -d "$PROJECT_ROOT/main" ]]; then
  echo "Error: cannot find the project at $PROJECT_ROOT/main! Are you in the right directory?" >&2
  exit 1
fi

printf 'Building NetBreaker...\n'
(
  cd "$PROJECT_ROOT/main"
  go build -o "$TEMP_BINARY" .
)

printf 'Installing binary to %s...\n' "/usr/local/bin/netbreaker"
install -Dm755 "$TEMP_BINARY" "/usr/local/bin/netbreaker"

install -d -m0755 /etc/netbreaker /etc/netbreaker/instances /var/log/netbreaker

if [[ -f "$PROJECT_ROOT/FHSsimulation/etc/netbreaker/master_config.json" ]]; then
  if [[ ! -f /etc/netbreaker/master_config.json ]]; then
    install -Dm644 "$PROJECT_ROOT/FHSsimulation/etc/netbreaker/master_config.json" /etc/netbreaker/master_config.json
  fi
fi
if [[ -f "$PROJECT_ROOT/FHSsimulation/etc/netbreaker/instances.json" ]]; then
  if [[ ! -f /etc/netbreaker/instances.json ]]; then
    install -Dm644 "$PROJECT_ROOT/FHSsimulation/etc/netbreaker/instances.json" /etc/netbreaker/instances.json
  fi
fi
if [[ -f "$PROJECT_ROOT/FHSsimulation/etc/netbreaker/test_seed.json" ]]; then
  install -Dm644 "$PROJECT_ROOT/FHSsimulation/etc/netbreaker/test_seed.json" /etc/netbreaker/test_seed.json
fi

rm -rf /etc/netbreaker/seed_schemas
cp -a "$PROJECT_ROOT/FHSsimulation/etc/netbreaker/seed_schemas" /etc/netbreaker/seed_schemas

REAL_USER="${SUDO_USER:-$(whoami)}"
REAL_GROUP=$(id -gn "$REAL_USER")

chown -R "$REAL_USER:$REAL_GROUP" /etc/netbreaker


printf 'NetBreaker installed successfully.\n'
printf 'Run: netbreaker --help\n'
