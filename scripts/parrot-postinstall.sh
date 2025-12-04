#!/usr/bin/env bash
#
# scripts/parrot-postinstall.sh
# Post-install tool setup for Parrot Security inside Pentadock
#

set -euo pipefail

if [[ "${EUID}" -ne 0 ]]; then
  echo "[!] Please run this script as root:"
  echo "    sudo $0"
  exit 1
fi

echo "[+] Updating package index..."
apt update -y

PKGS=(
  curl
  wget
  enum4linux
  feroxbuster
  sublist3r
  wordlists
  seclists
  subfinder
  httprobe
  massdns
  dnsenum
  gobuster
  netdiscover
  nikto
  pipx
  smbmap
  theharvester
  wafw00f
  whois
  wpscan
  wfuzz
  recon-ng
  nmap
  metasploit-framework
  impacket-scripts
  amass
  bind9-dnsutils
  dirb
  evil-winrm
  git
  john
  sqlmap
  stegsnow
  steghide
  exiftool
  gdb
  yara
  apktool
  ffuf
  g++
  gcc
  hydra
  wapiti
)

echo "[+] Installing tools (Parrot)..."
for pkg in "${PKGS[@]}"; do
  echo "[*] Installing: ${pkg}"
  if ! apt install -y "${pkg}"; then
    echo "[!] Failed to install ${pkg}, continuing..."
  fi
done

echo "[+] Running: pipx ensurepath (optional)"
if command -v pipx >/dev/null 2>&1; then
  pipx ensurepath || true
fi

echo "[+] Parrot post-install complete!"
