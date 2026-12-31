#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FILES_DIR="${SCRIPT_DIR}/files"
WITH_ALL=false

if [ "${1:-}" = "--all" ]; then
  WITH_ALL=true
elif [ -n "${1:-}" ]; then
  echo "Verwendung: $0 [--all]" >&2
  exit 1
fi

mkdir -p "$FILES_DIR"
cd "$FILES_DIR"

echo "Zielordner: ${FILES_DIR}"

# Proxmox VE ISO (neueste 9.x amd64, Fallback: proxmox-ve_9.3-1.iso)
PVE_ISO="$(curl -fsSL https://enterprise.proxmox.com/iso/ \
  | grep -oE 'proxmox-ve_9\.[0-9]+-[0-9]+\.iso' \
  | sort -V | tail -n1 || true)"
PVE_ISO="${PVE_ISO:-proxmox-ve_9.3-1.iso}"
echo "-> Lade ${PVE_ISO} ..."
wget -c "https://enterprise.proxmox.com/iso/${PVE_ISO}"

# Proxmox Backup Server ISO (neueste 4.x amd64, Fallback: proxmox-backup-server_4.2-1.iso)
PBS_ISO="$(curl -fsSL https://enterprise.proxmox.com/iso/ \
  | grep -oE 'proxmox-backup-server_4\.[0-9]+-[0-9]+\.iso' \
  | sort -V | tail -n1 || true)"
PBS_ISO="${PBS_ISO:-proxmox-backup-server_4.2-1.iso}"
echo "-> Lade ${PBS_ISO} ..."
wget -c "https://enterprise.proxmox.com/iso/${PBS_ISO}"

# Debian 13 Cloud Image (für VM Template Aufsetzen)
echo "-> Lade Debian 13 Cloud Image ..."
wget -c https://cloud.debian.org/images/cloud/trixie/latest/debian-13-genericcloud-amd64.qcow2

# Kurs-Vault als ZIP (Fallback ohne Git)
echo "-> Lade HomelabKurs.zip ..."
wget -O HomelabKurs.zip https://github.com/userrand6/HomelabKurs/archive/refs/heads/main.zip

# Obsidian Installer (Mac .dmg, Windows .exe, Linux amd64 .deb & .AppImage)
echo "-> Lade Obsidian Installer ..."
curl -fsSL https://api.github.com/repos/obsidianmd/obsidian-releases/releases/latest \
  | grep -oE 'https://[^"]+(\.dmg|\.exe|_amd64\.deb|[^-]\.AppImage)' \
  | grep -v -E 'arm64|universal\.exe' | sort -u | xargs -r -n1 wget -c

# Rufus (Windows Boot-Stick-Tool)
echo "-> Lade Rufus ..."
curl -fsSL https://api.github.com/repos/pbatard/rufus/releases/latest \
  | grep -oE 'https://[^"]+rufus-[0-9.]+\.exe' | head -n1 | xargs -r wget -c

if [ "$WITH_ALL" = true ]; then
  echo "-> Lade optionale Tag-3-ISOs ..."

  DEB_ISO="$(curl -fsSL https://cdimage.debian.org/debian-cd/current/amd64/iso-cd/ \
    | grep -oE 'debian-13\.[0-9.]+-amd64-netinst\.iso' | head -n1)"
  if [ -n "$DEB_ISO" ]; then
    wget -c "https://cdimage.debian.org/debian-cd/current/amd64/iso-cd/${DEB_ISO}"
  fi

  UBU_ISO="$(curl -fsSL https://releases.ubuntu.com/24.04/ \
    | grep -oE 'ubuntu-24\.04\.[0-9]+-live-server-amd64\.iso' | head -n1)"
  if [ -n "$UBU_ISO" ]; then
    wget -c "https://releases.ubuntu.com/24.04/${UBU_ISO}"
  fi

  curl -fsSL https://api.github.com/repos/home-assistant/operating-system/releases/latest \
    | grep -oE 'https://[^"]+haos_ova-[0-9.]+\.qcow2\.xz' | head -n1 | xargs -r wget -c
fi

echo ""
echo "Fertig! Inhalte in ${FILES_DIR}:"
ls -lh "$FILES_DIR"
