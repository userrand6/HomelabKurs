---
up: "[[Proxmox]]"
aliases:
  - Proxmox Cheat Sheet
  - qm
  - pct
tags:
  - cheatsheet
---
## VMs verwalten (qm)
| Befehl | Bedeutung |
| --- | --- |
| qm list | Alle VMs mit ID und Status anzeigen |
| qm start ID | VM starten |
| qm shutdown ID | VM sauber herunterfahren (braucht Guest Agent) |
| qm stop ID | VM hart ausschalten (wie Stecker ziehen) |
| qm reboot ID | VM neu starten |
| qm config ID | Konfiguration einer VM anzeigen |
| qm snapshot ID name | Snapshot erstellen |
| qm rollback ID name | Auf Snapshot zurückrollen |

## Container / LXC (pct)
| Befehl | Bedeutung |
| --- | --- |
| pct list | Alle LXC-Container anzeigen |
| pct enter ID | Direkt eine Shell im Container öffnen |
| pct start ID / pct shutdown ID | Container starten / stoppen |

## Storage, ZFS & System
| Befehl | Bedeutung |
| --- | --- |
| zpool status | Zustand der ZFS-Platten & Fehler/Scrubs prüfen |
| zfs list | ZFS-Datasets und Speicherverbrauch anzeigen |
| pvesm status | Alle Proxmox-Storages und Füllstand |
| apt update && apt dist-upgrade | Proxmox updaten (immer dist-upgrade nutzen) |
| ip a | IP-Adressen vom PVE-Host prüfen |
| nano /etc/network/interfaces | Netzwerkkonfiguration vom PVE (wichtig für Tag 4 Heimnetz) |
