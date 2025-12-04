#!/usr/bin/env bash
#
# scripts/kali-postinstall.sh
# Post-install tool setup for Kali inside Pentadock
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
  autopsy
  bloodhound
  curl
  wget
  enum4linux
  feroxbuster
  ligolo-ng-common-binaries
  sublist3r
  wordlists
  seclists
  subfinder
  web-cache-vulnerability-scanner
  payloadsallthethings
  httprobe
  hashrat
  android-sdk
  crackmapexec
  ligolo-ng
  massdns
  name-that-hash
  s3scanner
  7zip
  binwalk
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
  netexec
  metasploit-framework
  impacket-scripts
  axel
  amass
  bind9-dnsutils
  dirb
  evil-winrm
  git
  john
  mimikatz
  sqlmap
  stegsnow
  steghide
  exiftool
  gdb
  yara
  apktool
  jadx
  ffuf
  ghidra
  g++
  gcc
  hydra
  wapiti
  kali-linux-headless
)

echo "[+] Installing tools (Kali)..."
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

echo "[+] Kali post-install complete!"
