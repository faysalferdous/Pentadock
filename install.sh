#!/usr/bin/env bash
#
# Simple installer for Pentadock
# Installs pentadock to /usr/local/bin/pentadock
#

set -euo pipefail

if [[ "${EUID}" -ne 0 ]]; then
  echo "[!] Please run this script as root:"
  echo "    sudo ./install.sh"
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="/usr/local/bin/pentadock"

echo "[+] Installing pentadock to ${TARGET}"
install -Dm755 "${SCRIPT_DIR}/pentadock" "${TARGET}"

echo "[+] Done."
echo "[+] You can now run: pentadock help"
