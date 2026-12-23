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

Minimal-Setup (~/docker/uptime-kuma/compose.yaml):
```yaml
services:
  uptime-kuma:
    image: louislam/uptime-kuma:1
    restart: unless-stopped
    ports:
      - "3001:3001"
    volumes:
      - ./data:/app/data
```
Starten mit docker compose up -d -> danach im Browser auf Port 3001 einrichten.

## Unattended Updates & CVEs
- Debian-VMs (empfohlen): unattended-upgrades installiert Sicherheitsupdates automatisch im Hintergrund (siehe [[Heimserver Hardening]])
- Proxmox PVE & PBS (lieber manuell!): keine blinden Auto-Updates auf dem Hypervisor (Kernel-Updates brauchen Reboot, gelegentlich Breaking Changes) -> stattdessen über Proxmox Notifications an neue Updates erinnern lassen und 1x im Monat mit apt update && apt dist-upgrade updaten
- Docker Images: lieber Diun (Docker Image Update Notifier) als blindes Watchtower-Auto-Update -> ihr bekommt eine Meldung bei neuen Images und macht vor großen Updates kurz ein Backup / Snapshot
- CVEs (bekannte Sicherheitslücken): Wenn eure Dienste nur über [[Tailscale Installieren]] erreichbar sind, ist der Zeitdruck deutlich kleiner – trotzdem regelmäßig patchen
