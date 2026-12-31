---
up: "[[Netzwerk]]"
aliases:
  - Cache
  - APT Cache
  - Docker Cache
  - Datenspende
tags:
---
## Im Kurs nutzen (Teilnehmer mit eigener Hardware)
- Im Kurs-LAN läuft auf dem Raspberry Pi (10.0.2.10) ein lokaler Cache für APT-Updates, Docker-/ghcr.io-Images und ISOs -> deutlich schneller als LTE
- Teilnehmer mit bereitgestellter Nested-PVE-VM brauchen das nicht (der Host hängt an einer Gigabit-Leitung)
- Übersicht im Browser: http://10.0.2.10:8080/ und ISOs / Dateien unter http://10.0.2.10:8080/files/ (Links direkt in Proxmox unter Download from URL oder per wget nutzbar)

Einzeiler zum Aktivieren:
```bash
# APT-Cache auf Proxmox VE / PBS (als root)
curl -fsSL http://10.0.2.10:8080/apt.sh | bash

# APT-Cache in Debian-VMs (mit sudo)
curl -fsSL http://10.0.2.10:8080/apt.sh | sudo bash

# Docker- & ghcr.io-Cache in der Docker-VM (nach Docker-Installation)
curl -fsSL http://10.0.2.10:8080/docker.sh | sudo bash
```
- Fail-Safe: Beide Caches erkennen automatisch, wenn 10.0.2.10 zuhause nicht erreichbar ist, und fallen auf direktes Internet zurück (Docker nach Neustart)

## Cache wieder entfernen (Tag 4)
Entfernt APT-Proxy, Docker-Proxy UND das temporäre Kurs-CA-Zertifikat sauber aus dem System-Truststore:
```bash
# Auf Debian-VMs:
sudo kurs-cache-off

# Auf Proxmox VE / PBS (als root):
kurs-cache-off
```
Falls der lokale Befehl fehlt, direkt vom Cache-Server starten:
```bash
curl -fsSL http://10.0.2.10:8080/off.sh | sudo bash
```

## Cache-Server selbst aufsetzen (Raspberry Pi / Kursleiter)
- Voraussetzung: Raspberry Pi 4/5 (64-Bit OS) oder x86-Linux-Server mit [[Docker installieren]] und statischer IP (hier 10.0.2.10), idealerweise USB-SSD oder mind. 64 GB freier Speicher
- Der fertige Multi-Arch-Stack liegt im Repo unter kurs-cache/ (apt-cacher-ng auf Port 3142, rpardini/docker-registry-proxy auf Port 3128 für docker.io / ghcr.io / lscr.io / quay.io, Script- & Datei-Server auf Port 8080)

Starten:
```bash
cd ~/HomelabKurs/kurs-cache
cp .env.example .env
nano .env
mkdir -p files
docker compose up -d --build
```
- Prüfen im Browser: http://10.0.2.10:8080/ (Übersicht), http://10.0.2.10:8080/files/ (Datenspende) und http://10.0.2.10:3142/acng-report.html (APT-Cache-Statistik)
- Optional: in .env AUTH_REGISTRIES mit einem Docker-Hub-Token setzen, um anonyme Pull-Rate-Limits beim Vorwärmen zu vermeiden

## Cache vorab befüllen (zuhause im schnellen Netz)
- ISOs & Dateien in ~/HomelabKurs/kurs-cache/files/ herunterladen:
	- Pflicht (spart am meisten LTE):
```bash
mkdir -p ~/HomelabKurs/kurs-cache/files
cd ~/HomelabKurs/kurs-cache/files

# Proxmox VE & Proxmox Backup Server (aktuellste Version ggf. unter https://enterprise.proxmox.com/iso/ prüfen)
wget -c https://enterprise.proxmox.com/iso/proxmox-ve_9.3-1.iso
wget -c https://enterprise.proxmox.com/iso/proxmox-backup-server_4.2-1.iso

# Debian 13 Cloud Image (für VM Template Aufsetzen)
wget -c https://cloud.debian.org/images/cloud/trixie/latest/debian-13-genericcloud-amd64.qcow2

# Kurs-Vault als ZIP (Fallback ohne Git)
wget -O HomelabKurs.zip https://github.com/userrand6/HomelabKurs/archive/refs/heads/main.zip

# Obsidian Installer (Mac .dmg, Windows .exe, Linux amd64 .deb & .AppImage)
curl -fsSL https://api.github.com/repos/obsidianmd/obsidian-releases/releases/latest \
  | grep -oE 'https://[^"]+(\.dmg|\.exe|_amd64\.deb|[^-]\.AppImage)' \
  | grep -v -E 'arm64|universal\.exe' | sort -u | xargs -r -n1 wget -c

# Rufus (Windows Boot-Stick-Tool)
curl -fsSL https://api.github.com/repos/pbatard/rufus/releases/latest \
  | grep -oE 'https://[^"]+rufus-[0-9.]+\.exe' | head -n1 | xargs -r wget -c
```
	- Optional für Tag 3 (bei genug Speicher auf dem Pi):
```bash
cd ~/HomelabKurs/kurs-cache/files

# Debian 13 Netinst (ermittelt automatisch die aktuelle Point-Release-Datei)
DEB_ISO=$(curl -fsSL https://cdimage.debian.org/debian-cd/current/amd64/iso-cd/ \
  | grep -oE 'debian-13\.[0-9.]+-amd64-netinst\.iso' | head -n1)
wget -c "https://cdimage.debian.org/debian-cd/current/amd64/iso-cd/${DEB_ISO}"

# Ubuntu 24.04 LTS Server (ermittelt automatisch die aktuelle Point-Release-Datei)
UBU_ISO=$(curl -fsSL https://releases.ubuntu.com/24.04/ \
  | grep -oE 'ubuntu-24\.04\.[0-9]+-live-server-amd64\.iso' | head -n1)
wget -c "https://releases.ubuntu.com/24.04/${UBU_ISO}"

# Home Assistant OS (KVM / Proxmox Image)
curl -fsSL https://api.github.com/repos/home-assistant/operating-system/releases/latest \
  | grep -oE 'https://[^"]+haos_ova-[0-9.]+\.qcow2\.xz' | head -n1 | xargs -r wget -c
```
	- Alternativ liegt das fertige Skript ~/HomelabKurs/kurs-cache/pull-files.sh im Repo (./pull-files.sh für Pflichtdateien, ./pull-files.sh --all inkl. optionaler Tag-3-ISOs; Tailscale- und BalenaEtcher-Installer bei Bedarf manuell von tailscale.com/download bzw. etcher.balena.io dazulegen)
- APT-Cache vorwärmen:
	- Auf je einem Test-PVE, Test-PBS und einer Debian-13-VM apt.sh ausführen und einmal apt update && apt dist-upgrade durchlaufen lassen (auf der Debian-VM inkl. qemu-guest-agent, git, curl, zsh, unattended-upgrades)
- Docker- & ghcr.io-Cache vorwärmen:
	- Achtung Architektur: Wenn die Teilnehmer x86-Server (amd64) haben, unbedingt von einer x86-Test-VM aus pullen ODER --platform linux/amd64 mitgeben – sonst landen auf einem ARM64-Pi nur ARM64-Layer im Cache!
	- Auf der Test-VM docker.sh ausführen und die Kurs-Images einmal ziehen:
```bash
for img in \
  hello-world \
  opencloudeu/opencloud-rolling:latest \
  louislam/uptime-kuma:1 \
  vaultwarden/server:latest \
  ghcr.io/paperless-ngx/paperless-ngx:latest \
  redis:7-alpine \
  adguard/adguardhome:latest \
  pihole/pihole:latest \
  syncthing/syncthing:latest \
  ghcr.io/gethomepage/homepage:latest \
  jellyfin/jellyfin:latest \
  ghcr.io/home-assistant/home-assistant:stable \
  ghcr.io/open-webui/open-webui:main
do
  docker pull --platform linux/amd64 "$img"
done
```
- Speicherbedarf einplanen: Allein die 5 größten Stacks brauchen zusammen >21 GB Images (Open WebUI ~6,15 GB, Immich ~4,8 GB, Paperless-ngx + Redis ~4,2 GB, Home Assistant ~3,7 GB, Jellyfin ~2,5 GB) -> auf dem Cache-Pi entsprechend Platz lassen (und die Teilnehmer sollten nicht alle 5 gleichzeitig auf einer 32-GB-VM installieren).
- Für [[Immich]]: offizielle docker-compose.yml herunterladen (siehe [[Immich]]) und im Immich-Ordner einmal docker compose pull ausführen (zieht Server, Machine Learning, Postgres und Redis/Valkey in den passenden Versionen)
- Danach im Browser unter http://10.0.2.10:3142/acng-report.html und per du -sh ~/HomelabKurs/kurs-cache/data/* prüfen, dass Daten im Cache liegen
