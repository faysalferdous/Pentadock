#!/usr/bin/env bash
#
# scripts/blackarch-postinstall.sh
# Post-install tool setup for BlackArch inside Pentadock
#

set -u  # don't use -e so we can skip missing packages gracefully
set -o pipefail

if [[ "${EUID}" -ne 0 ]]; then
  echo "[!] Please run this script as root:"
  echo "    sudo $0"
  exit 1
fi

echo "[+] Synchronizing package databases..."
pacman -Sy --noconfirm

PKGS=(
  curl
  wget
  nmap
  gobuster
  ffuf
  hydra
  john
  sqlmap
  metasploit
  enum4linux
  smbmap
  theharvester
  wafw00f
  nikto
  amass
  bind
  binwalk
  exiftool
  gdb
  yara
  apktool
  git
)

echo "[+] Installing tools (BlackArch)..."
for pkg in "${PKGS[@]}"; do
  echo "[*] Installing: ${pkg}"
  if ! pacman -S --needed --noconfirm "${pkg}"; then
    echo "[!] Failed to install ${pkg}, continuing..."
  fi
done

echo "[+] BlackArch post-install complete!"
