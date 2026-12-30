---
up: "[[Übersicht]]"
aliases:
  - My Homelab
  - Setup
  - Doku
tags:
---
## Hardware
- Server / Modell:
- CPU / RAM:
- Festplatten / RAID / ZFS:
- BIOS-Taste:
- Besonderheiten (z. B. AC Power Loss, Adapter):

## Netzwerk
- Subnetz (Kurs):
- Subnetz (Zuhause, z. B. 192.168.178.0/24):
- Gateway / Router:
- DNS:
- Tailnet-Domain (z. B. tailxxxx.ts.net):
- Eigene Domain (optional):

## Geräte & VMs
| Name | Typ | IP (Kurs) | IP (Zuhause) | Tailscale / URL | Port | Notizen |
| --- | --- | --- | --- | --- | --- | --- |
| Router | Netzwerk | | | - | - | DHCP-Bereich: |
| pve | Proxmox Host | | | https://pve.tailnet.ts.net | 8006 | ZFS, Subnet Router |
| pbs | VM (Backup) | | | | 8007 | Datastore: |
| docker | VM (Dienste) | | | https://docker.tailnet.ts.net | 22 | |
| | | | | | | |

## Dienste (Docker / Apps)
| Dienst | Läuft auf | URL / Port | Compose-Pfad / Daten | Notizen |
| --- | --- | --- | --- | --- |
| OpenCloud | docker | | | |
| | | | | |

## Backup-Plan (3-2-1)
- Lokales Backup (PBS): VM / Platte / Speicherort:
- Backup-Zeitplan (wie oft, wie lange aufheben):
- Offsite-Backup (wo, wie oft):
- Letzter Restore-Test:

## Zugänge & Sicherheit
- Achtung: keine echten Passwörter hier reinschreiben (gehören in einen Passwortmanager wie Bitwarden / KeePass)
- Standard-User (VMs):
- SSH-Key (welcher Laptop / wo gespeichert):
- Tailscale Key Expiry auf Servern deaktiviert: [ ]
- Non-Subscription Updates (PVE + PBS) aktiv: [ ]
- PVE / PBS Failure Alerts (Mail / ntfy) getestet: [ ]
- Unattended-Upgrades auf Debian-VMs aktiv: [ ]

## Update-Checkliste
Empfohlen ca. 1x pro Monat (siehe [[Uptime Kuma & Updates]]). Nach dem Durchgang die Haken wieder entfernen und das Datum unten im Änderungslog eintragen.

### Vor dem Update
- [ ] PBS-Backups prüfen: Letztes Backup erfolgreich und aktuell? (Vor großen Updates ggf. manuell Backup oder Proxmox-Snapshot anlegen)
- [ ] Speicherplatz & Festplatten-Status kurz prüfen (PVE Summary, zpool status, PBS Datastore nicht voll, keine SMART-Warnungen)
- [ ] Bei größeren App-Updates (z. B. Immich, OpenCloud, Paperless) kurz die Release Notes auf Breaking Changes prüfen

### Updates einspielen
- [ ] Proxmox VE (PVE) updaten (Web-UI Updates -> Refresh -> Upgrade oder apt update && apt dist-upgrade) -> bei neuem Kernel neu starten
- [ ] Proxmox Backup Server (PBS) updaten (Web-UI oder apt update && apt dist-upgrade) -> Verify-, Prune- & Garbage-Collection-Jobs prüfen
- [ ] Debian-VMs (z. B. docker) prüfen (sudo apt update && sudo apt upgrade) -> neu starten, falls /var/run/reboot-required existiert
- [ ] Docker-Stacks updaten (im jeweiligen Stack-Ordner: docker compose pull && docker compose up -d; danach Logs kurz prüfen)
- [ ] Tailscale auf Servern und Endgeräten aktuell halten; Key Expiry & Subnet Routes kurz prüfen
- [ ] Router-Firmware (und ggf. NAS-OS wie TrueNAS / Synology / UGREEN) auf Updates prüfen
- [ ] Gelegentlich aufräumen: alte, ungenutzte Docker-Images entfernen (docker image prune – Vorsicht bei Volumes!)

### Nach dem Update
- [ ] Wichtigste Dienste im Browser / am Handy testen (z. B. OpenCloud, Immich, Vaultwarden – auch von unterwegs über Tailscale)
- [ ] Monitoring & Alerts prüfen (Uptime Kuma grün? Keine neuen Fehler-Meldungen von PVE oder PBS?)
- [ ] Alle paar Monate: kurzen Restore-Test im PBS durchführen und Offsite-Backup prüfen
- [ ] Update im Änderungslog unten eintragen

## Änderungslog
| Datum | Was geändert | Warum / Notiz |
| --- | --- | --- |
| | Proxmox + PBS + Tailscale aufgesetzt | Kurstag 1 |
| | | |
