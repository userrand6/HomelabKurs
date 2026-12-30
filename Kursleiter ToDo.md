---
up: "[[Übersicht]]"
aliases:
  - Orga
  - Prep
  - Vorbereitung
  - ToDo
tags:
  - orga
---
Hinweis: Diese Datei vor dem Veröffentlichen des Teilnehmer-Repos entfernen oder privat halten.

## 1. Offline-Datenspende vorbereiten (LTE-Router schützen!)
- [ ] 4-6 USB-Sticks fertig mit Proxmox VE ISO flashen (spart 12x 1,5 GB Download + Rufus-Probleme)
- [ ] Datenspende-Ordner auf Kursleiter-Laptop UND auf 2-3 USB-Sticks (mind. 32-64 GB) packen:
	- [ ] Proxmox VE ISO (proxmox-ve_*.iso)
	- [ ] Proxmox Backup Server ISO (proxmox-backup-server_*.iso)
	- [ ] Debian 13 Cloud Image (debian-13-genericcloud-amd64.qcow2)
	- [ ] Obsidian Installer für Mac (.dmg), Windows (.exe) und Linux (.AppImage / .deb)
	- [ ] Rufus (Windows) und BalenaEtcher (Mac / Linux)
	- [ ] Tailscale Installer (Mac / Windows)
	- [ ] Kurs-Vault als fertige ZIP-Datei (Fallback für Teilnehmer ohne Git)
	- [ ] Vorgefertigte compose.yaml + .env Sammlung (OpenCloud, Immich, Paperless-ngx, Vaultwarden, Uptime Kuma, AdGuard Home, Homepage)
- [ ] Docker Images vorab zuhause pullen und als tar-Dateien exportieren (Immich + OpenCloud allein sind mehrere GB pro Person!):
```bash
# Zuhause nach docker compose pull im jeweiligen Stack-Ordner:
docker save -o opencloud-images.tar $(docker compose config --images)
```
	- Im Kurs dann lokal ohne LTE-Traffic laden:
```bash
docker load -i opencloud-images.tar
```
- [ ] Datenspende im Kurs-LAN per lokalem Webserver bereitstellen (1 Gbit/s statt LTE – dann klappt auch PVE "Download from URL" direkt aus dem LAN):
```bash
cd /pfad/zur/datenspende
python3 -m http.server 8000
```
- [ ] Optional (riesige LTE-Ersparnis): apt-cacher-ng auf dem Kursleiter-Server einrichten, damit PVE/PBS/Debian-Updates nur einmal über LTE geladen werden

## 2. Netzwerk, Hardware & Kabel einpacken
- [ ] LTE-Router + SIM mit reichlich Datenvolumen / Unlimited-Daypass (vorher prüfen ob Client Isolation AUS ist!)
- [ ] 16-Port (oder 2x 8-Port) Gigabit-Switch
- [ ] 15-20 LAN-Kabel (Cat5e / Cat6)
- [ ] Genug Mehrfachsteckdosen / Verlängerungskabel (12 Laptops + Server + Switch + Monitore)
- [ ] 2-4 Monitore ODER 3-5 USB-HDMI-Capture-Cards + HDMI-Kabel
- [ ] DisplayPort-zu-HDMI-Adapter (3-4x, für gebrauchte ThinkCentre / OptiPlex / EliteDesk!) + 1x VGA-zu-HDMI
- [ ] 3-4 USB-zu-Ethernet-Adapter (für dünne Laptops ohne LAN-Port)
- [ ] 3-4 kabelgebundene USB-Tastaturen fürs BIOS
- [ ] Kreppband + Edding (Server, Netzteile, USB-Sticks und zugewiesene IPs beschriften)

## 3. Fester IP-Plan fürs Kursnetz (Whiteboard / Zettel)
- [ ] Router auf festes Subnetz stellen (z. B. 192.168.50.0/24), DHCP nur auf .10 bis .99 begrenzen
- [ ] Feste Bereiche vorab reservieren und an die Tafel schreiben:
	- .1 = LTE-Router / Gateway
	- .2 = Kursleiter-Server / Datenspende-HTTP-Server
	- .101 bis .112 = Proxmox PVE Hosts
	- .121 bis .132 = PBS VMs
	- .141 bis .152 = Docker VMs
	- .161 bis .172 = Bereitgestellte VMs für Teilnehmer ohne eigene Hardware

## 4. Teilnehmer ohne eigene Hardware
- [ ] Isolierte Nested-PVE-Template-VM auf dem 100-GB-Host aufsetzen und klonen (siehe [[Nested PVE Template]])
- [ ] Pro Teilnehmer am Kurstag /root/init-student.sh ausführen und Tailscale-Login-Link öffnen lassen

## 5. Technischer Dry-Run vor dem Kurs
- [ ] VM Template Skript ([[VM Template Aufsetzen]]) einmal auf einem frischen PVE komplett durchlaufen lassen
- [ ] [[Opencloud]] Compose + .env + tailscale serve einmal komplett testen (HTTPS, Login, Upload)
- [ ] Compose-Files für [[Immich]], [[Paperless-ngx]], [[Vaultwarden]] und [[Uptime Kuma & Updates]] einmal testen und Images per docker save sichern
- [ ] Einmal [[PBS Erstes Backup]] + File Restore + Full Restore durchspielen

## 6. Vault vor dem Veröffentlichen aufräumen
- [ ] In [[Obsidian Installieren]] die Stellen für Linux und Repo Klonen (inkl. ZIP-Download-Hinweis) ausfüllen
- [x] In [[Proxmox PVE installieren]] die eigene Bildschirm-TBD-Zeile entfernen
- [x] Next-Kette glätten: [[File System Backup]] -> [[TrueNAS]] (statt direkt HexOS) und [[Sicherheit]] -> [[Zuhause einrichten (Heim-IP)]]
- [ ] Alte Uni-Dateien in Templates/ aufräumen (Welcome.md, Untitled.md, Templates.md & DONT_USE_FOLDERS bereits entfernt)
- [ ] [[Review]] abarbeiten und danach Review.md sowie diese Kursleiter ToDo.md aus dem Teilnehmer-Repo entfernen
- [ ] Obsidian schließen und .obsidian/workspace.json löschen (falls Vault als ZIP verteilt wird); entscheiden ob templater-obsidian im Teilnehmer-Repo bleiben soll
