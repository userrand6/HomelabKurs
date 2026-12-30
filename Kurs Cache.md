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
cd kurs-cache
cp .env.example .env
nano .env
mkdir -p files
docker compose up -d --build
```
- Prüfen im Browser: http://10.0.2.10:8080/ (Übersicht), http://10.0.2.10:8080/files/ (Datenspende) und http://10.0.2.10:3142/acng-report.html (APT-Cache-Statistik)
- Optional: in .env AUTH_REGISTRIES mit einem Docker-Hub-Token setzen, um anonyme Pull-Rate-Limits beim Vorwärmen zu vermeiden

## Cache vorab befüllen (zuhause im schnellen Netz)
- ISOs & Dateien in kurs-cache/files/ ablegen:
	- Pflicht (spart am meisten LTE): Proxmox VE ISO, Proxmox Backup Server ISO, Debian 13 Cloud Image (debian-13-genericcloud-amd64.qcow2), Installer (Obsidian, Tailscale, BalenaEtcher / Rufus) & HomelabKurs.zip
	- Optional für Tag 3: Debian 13 Netinst ISO, Ubuntu 24.04 LTS Server ISO, Home Assistant OS (haos_ova-*.qcow2.xz), TrueNAS Scale ISO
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
  ghcr.io/open-webui/open-webui:main
do
  docker pull --platform linux/amd64 "$img"
done
```
- Für [[Immich]]: offizielle docker-compose.yml herunterladen (siehe [[Immich]]) und im Immich-Ordner einmal docker compose pull ausführen (zieht Server, Machine Learning, Postgres und Redis/Valkey in den passenden Versionen)
- Danach im Browser unter http://10.0.2.10:3142/acng-report.html und per du -sh kurs-cache/data/* prüfen, dass Daten im Cache liegen
