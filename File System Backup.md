---
up: "[[Backup]]"
aliases:
  - Dateibackup
  - restic
  - borg
  - rsync
tags:
next: "[[TrueNAS]]"
---
## Wann File System Backup 
- Für PCs/ Laptops etc, wenn man nicht zb [[Opencloud]] nutzt
- File System Backups sichern gezielt einzelne Ordner (Fotos, Dokumente, Docker-Volumes, Configs) unabhängig vom Dateisystem-> leicht auf jedem beliebigen PC wiederherstellbar

## Bewährte Tools
- proxmox-backup-client: Sichert beliebige Linux-Ordner direkt in euren bestehenden PBS (dedupliziert & verschlüsselt)
- restic oder borgbackup: Moderne, verschlüsselte, inkrementelle Backups -> ideal für Cloud-Ziele (z. B. Hetzner Storage Box, Backblaze B2) oder externe Platten
- rsync: Klassisches Spiegeln von Ordnern auf eine USB-Platte oder einen zweiten Server (einfach, aber ohne eigene Versionierung/Verschlüsselung)
- [[Syncthing]] (Achtung: nur Dateisynchronisation, kein echtes Backup – gelöschte oder verschlüsselte Dateien werden mitsynchronisiert, siehe [[Syncthing]])

## Worauf achten
- Regelmäßig testen, ob sich Dateien aus dem Backup wirklich entpacken und öffnen lassen
- Zeitplan und Speicherort in [[Mein Homelab]] dokumentieren

## Drive-Image- / System-Backups (z. B. Time Machine)
- Sichert die komplette Platte bzw. das ganze Betriebssystem inkl. Programmen, Einstellungen und Dateien (vor allem für Laptops / Desktop-PCs)
- Typische Tools je System:
	- Mac: Time Machine (eingebaut, funktioniert auf USB-Platte oder SMB-Share auf eurem Homelab / NAS)
		- Achtung: Geht bei mir ca. 1x Pro Jahr kaputt, ist also eher ein Fallback Backup als das Haupt Backup
	- Windows: Veeam Agent for Microsoft Windows Free oder Macrium Reflect (eingebautes Windows-Systemabbild ist veraltet)
	- Linux: Rescuezilla / Clonezilla (Komplett-Image per Boot-Stick) oder Timeshift (System-Snapshots auf der Platte, kein externes Backup)
- Vorteile:
	- Nach SSD-Tod oder neuem Laptop ist alles 1:1 wieder da inkl. Programmen und Einstellungen
		- Insbesondere alles was man bei anderen Backupmethoden vergessen hat
	- Einmal eingerichtet (z. B. Time Machine / Veeam) läuft es sehr bequem automatisch im Hintergrund
	- Gutes Backup vom Backup, um die 3 der 321 zu erfüllen
- Nachteile:
	- Schwer zu Testen, erfahrungsgemäß wirds nie getestet und funktioniert oft nicht richtig
	- Viel Speicherplatz für Betriebssystem, Programme und Müll, den man auch einfach neu installieren könnte
	- Oft stark ans jeweilige OS / Format gebunden (auf einem anderen System kommt man schlecht an einzelne Dateien)
	- Man schleppt beim Restore alten System-Ballast oder kaputte Configs wieder mit
	- Für Server/VMs ist PBS besser; für persönliche Daten sind saubere Datei-Backups (restic / borg) oft flexibler
	- Schlecht für Offsite geeignet
