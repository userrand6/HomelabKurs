---
up: "[[Docker]]"
aliases:
  - HA
  - HAOS
  - Smart Home
tags:
---
## Links
- Projekt: https://www.home-assistant.io
- Proxmox / VM Installation (HAOS): https://www.home-assistant.io/installation/alternative
- Docker Getting Started: https://www.home-assistant.io/installation/linux#docker-compose

## Was ist Home Assistant
- Der Open-Source-Standard für Smart Home (Licht, Heizung, Steckdosen, Balkonkraftwerk, Sensoren, Automationen)
- Läuft komplett lokal ohne Hersteller-Cloud und verbindet tausende Geräte verschiedener Marken in einer Oberfläche

## Wichtig: HAOS-VM (empfohlen) vs Docker Container
- Home Assistant OS (HAOS) als eigene VM auf Proxmox (empfohlen): bringt den Supervisor und den 1-Klick-Add-on-Store mit (z. B. Zigbee2MQTT, MQTT-Broker, ESPHome, Tailscale-Add-on) und lässt sich sauber per PBS sichern
- Docker Container: sehr sparsam, aber OHNE Supervisor und OHNE Add-on-Store -> eher etwas für Raspberry Pi ohne Proxmox oder wenn ihr alle Zusatzdienste selbst als Container betreiben wollt

## Option A: Als HAOS-VM auf Proxmox (empfohlen)
1. Einfachster Weg: fertiges Skript von community-scripts.github.io/ProxmoxVE (Home Assistant OS VM) oder manuell das aktuelle KVM/Proxmox-Image (haos_ova-*.qcow2.xz) von home-assistant.io/installation/alternative laden
2. VM-Specs: 2 Cores, 2 bis 4 GB RAM, 32 GB Disk, Machine Q35, BIOS OVMF (UEFI, Secure Boot aus)
3. VM starten -> nach 1-2 Minuten im Browser unter http://HAOS-IP:8123 einrichten

## Option B: Mit Docker Compose (ohne Add-on-Store)
Ordner anlegen:
```bash
mkdir -p /opt/stacks/homeassistant
cd /opt/stacks/homeassistant
```
Datei /opt/stacks/homeassistant/compose.yaml:
```yaml
services:
  homeassistant:
    image: ghcr.io/home-assistant/home-assistant:stable
    restart: unless-stopped
    network_mode: host
    environment:
      TZ: Europe/Berlin
    volumes:
      - ./config:/config
      - /etc/localtime:/etc/localtime:ro
```
- Starten mit `docker compose up -d` -> erreichbar unter http://DOCKER-IP:8123 (`network_mode: host` ist nötig, damit Home Assistant lokale Smart-Home-Geräte per mDNS / Broadcast automatisch findet)
- **Hinweise:** Das Image ist sehr groß (~3,7 GB -> im Kurs idealerweise über [[Kurs Cache]]). Die Dateien in `./config/` (z. B. `configuration.yaml`) gehören `root` -> zum Bearbeiten `sudo nano` nutzen.

## Praxis-Tipps fürs Homelab
- Zigbee / Matter-Geräte: USB-Stick (z. B. Sonoff Zigbee 3.0) in Proxmox unter VM -> Hardware -> Add -> USB Device durchreichen (noch schicker: ein Netzwerk-Koordinator wie SMLIGHT per LAN/PoE, dann braucht man gar kein USB-Passthrough)
- Fernzugriff unterwegs: Home Assistant Companion App am Handy + [[Tailscale Installieren]] (entweder als HAOS-Add-on oder über den PVE Subnet Router)
- IP, Port (8123) und Config-Pfad in [[Mein Homelab]] eintragen und in [[PBS Erstes Backup]] mit sichern
