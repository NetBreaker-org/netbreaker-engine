usage() {
  cat <<'EOF'
Usage: ./uninstall.sh (run with root)
EOF
}


if [[ ${EUID} -ne 0 ]]; then
  echo "Error: uninstall.sh must be run as root. Maybe try sudo?" >&2
  exit 1
fi


rm -f /usr/local/bin/netbreaker /tmp/netbreaker-uds.sock
rm -rf /etc/netbreaker /var/log/netbreaker

printf 'NetBreaker and its configuration uninstalled successfully.\n'
