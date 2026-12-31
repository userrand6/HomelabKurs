---
up: "[[Sicherheit]]"
aliases:
  - Uptime Kuma
  - Monitoring
  - CVE Monitoring
  - Updates
  - Failure Alerts
  - Unattended Updates
tags:
---
## Links
- Projekt: https://github.com/louislam/uptime-kuma
- Docker Getting Started: https://github.com/louislam/uptime-kuma#-quick-start

## Failure Alerts in Proxmox & PBS (sehr wichtig!)
- Ohne Alerts bleiben kaputte Backups, sterbende SSDs (SMART-Fehler) oder ein degradierter ZFS-Pool oft monatelang unbemerkt
- Proxmox VE (ab PVE 8.1 eingebaut):
	- Datacenter -> Notifications -> Notification Targets -> Add (z. B. SMTP-Mail, Gotify, Webhook oder ntfy)
	- Unter Notification Matchers einstellen (Standard meldet Fehler & Warnungen) und einmal auf Test klicken
	- Meldet automatisch: fehlgeschlagene Backup-Jobs, SMART-Festplattenwarnungen, ZFS-Fehler und verfügbare Paket-Updates
- Proxmox Backup Server: dasselbe unter Configuration -> Notifications einrichten (meldet fehlgeschlagene Verify-, Prune-, Sync-Jobs und vollen Datastore)
- Einfacher Einstieg ohne eigenen Mailserver: ntfy.sh (Handy-App installieren, zufälliges Topic abonnieren, als Webhook eintragen) oder Telegram-Bot / Discord-Webhook

## Uptime Kuma (Dienst-Ausfälle sofort merken)
- Leichtgewichtiges Monitoring-Dashboard: prüft regelmäßig ob PVE, PBS, OpenCloud, Immich usw. noch erreichbar sind
- Benachrichtigt euch per Mail, Telegram, Discord oder ntfy wenn ein Dienst ausfällt oder ein Zertifikat abläuft
- Wichtig: Wenn Uptime Kuma auf demselben Server läuft und der ganze Server stirbt, kommt kein Alert -> für komplette Server-Ausfälle optional einen externen Ping nutzen (z. B. Healthchecks.io oder UptimeRobot)

Minimal-Setup (`mkdir -p /opt/stacks/uptime-kuma && cd /opt/stacks/uptime-kuma`, Datei `/opt/stacks/uptime-kuma/compose.yaml`):
```yaml
services:
  uptime-kuma:
    image: louislam/uptime-kuma
    restart: unless-stopped
    ports:
      - "3001:3001"
    volumes:
      - ./data:/app/data
```
Starten mit docker compose up -d -> danach im Browser auf Port 3001 einrichten.

## Unattended Updates 
- Debian-VMs (empfohlen): unattended-upgrades installiert Sicherheitsupdates automatisch im Hintergrund (siehe [[Heimserver Hardening]])
- Proxmox PVE & PBS (lieber manuell): keine blinden Auto-Updates auf dem Hypervisor (Kernel-Updates brauchen Reboot, gelegentlich Breaking Changes) -> stattdessen über Proxmox Notifications an neue Updates erinnern lassen und 1x im Monat mit apt update && apt dist-upgrade updaten
- Docker Auto-Updates & Update-Check (mit nächtlichen PBS-Backups im Homelab gut machbar – am besten Major-Tags pinnen, z. B. :1 oder :7-alpine):
	- Watchtower (aktiver Fork https://github.com/nicholas-fedor/watchtower, Image nickfedor/watchtower): einfachstes Auto-Update im Hintergrund (Achtung: das alte containrrr/watchtower wurde Ende 2025 archiviert -> unbedingt den aktiven Fork nutzen)
	- WUD / What's Up Docker (https://github.com/getwud/wud): übersichtliche Web-UI, benachrichtigt per ntfy/Discord/Mail und kann per Semver-Regel z. B. kleine Updates automatisch einspielen und bei Major-Versionen nur warnen
	- Dockge Enhanced (https://github.com/Aerya/Dockge-Enhanced): Compose-Web-UI (erweiterter Fork von Dockge) mit eingebautem Update-Check, Rollback, Trivy-CVE-Scan und Benachrichtigungen in einem Tool
	- Wenn alles nur über [[Tailscale Installieren]] erreichbar ist und regelmäßig gepatcht wird, ist der Zeitdruck deutlich kleiner
