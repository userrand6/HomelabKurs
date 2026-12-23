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

## Änderungslog
| Datum | Was geändert | Warum / Notiz |
| --- | --- | --- |
| | Proxmox + PBS + Tailscale aufgesetzt | Kurstag 1 |
| | | |
