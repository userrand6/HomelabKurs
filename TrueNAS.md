---
up: "[[Hardware]]"
aliases:
  - TrueNAS Scale
  - TrueNAS Core
tags:
next: "[[HexOS]]"
---
## Was ist TrueNAS Scale
- Kostenloses, quelloffenes NAS-Betriebssystem auf Basis von Debian und ZFS (die technische Grundlage hinter [[HexOS]])
- Einer der bekanntesten Standards im Homelab wenn es um ernsthafte Datenspeicherung geht

## Vorteile
- Hervorragende ZFS-Verwaltung über die Web-UI (Pools, Datasets, Snapshots, Scrubs, Replikation)
- Einfache Netzwerkfreigaben für Windows/Mac/Linux (SMB, NFS)
- Eingebaute App-Unterstützung (Docker / Compose) und komplett kostenlos

## Nachteile
- Etwas steilere Lernkurve als ein Fertig-NAS
- Als reiner VM-Hypervisor weniger stark als Proxmox VE
- Backups komplizierter

## TrueNAS vs Proxmox
- Fokus auf VMs, Docker, Ausprobieren -> Proxmox (unser Kurs-Setup)
- Fokus auf großes Datengrab / viele Festplatten / Dateiserver -> TrueNAS Scale

## NFS Shares (z. B. für Proxmox)
- Dataset anlegen: Datasets -> Add Dataset (optional direkt Encryption aktivieren für verschlüsselte Shares, siehe [[Datenverschlüsselung]])
- NFS Share erstellen: Shares -> UNIX (NFS) Shares -> Add -> Pfad zum Dataset wählen
- Zugriff einschränken: unter Authorized Networks / Hosts nur eure PVE-IP oder euer LAN-Subnetz eintragen (nicht offen für alle)
- Maproot / Berechtigungen passend setzen, damit Proxmox schreiben darf (z. B. Maproot User: root)
- In Proxmox einbinden: Datacenter -> Storage -> Add -> NFS -> TrueNAS-IP eintragen, Export auswählen und gewünschte Inhalte (Disk image, ISO, Backup) anhaken
