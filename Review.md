---
up: "[[Übersicht]]"
aliases:
  - To Review
  - Review Liste
tags:
---
## Neu erstellt (bitte prüfen)
- [x] [[PBS Erstes Backup]] - Backup-Job anlegen, Dirty Bitmaps/Deduplizierung, Übung Kaputtmachen & Rollback
- [x] [[IPv6]] - 10-Min-Block: Warum IPv6, Adresstypen-Tabelle, Unterschied fürs Homelab
- [x] [[Offsite Backup]] - 3-2-1 Offsite-Optionen (2. PBS, Cloud, USB-Rotation) und Verschlüsselung
- [x] [[File System Backup]] - Unterschied zu VM-Backup, proxmox-backup-client / restic / borg / rsync, DB-Hinweis
- [x] [[HexOS]] - Ausblick Fertig-NAS (TrueNAS/ZFS-Basis, Vor-/Nachteile)
- [x] [[Syno]] - Ausblick Synology NAS (DSM, Vor-/Nachteile)
- [x] [[Ugreen]] - Ausblick UGREEN NASync (Hardware, UGOS vs Proxmox)

## Bearbeitet / Ausgefüllt (bitte prüfen)
- [x] [[Docker installieren]] - Was ist Docker + Installation + Gruppenrechte + Ordnerstruktur
- [x] [[Opencloud]] - Kurzinfo, Compose-Start, HTTPS via tailscale serve, Frontmatter gefixt
- [x] [[Sicherheit]] - Basis-Checkliste ergänzt, Backticks entfernt
- [x] [[Obsidian Installieren]] - Kaputten Doppelklammer-Wikilink in der Shortcut-Tabelle bereinigt

## Batch 2: Freies Arbeiten, Tag 4 & Hardening (bitte prüfen)
### Neu erstellt
- [ ] [[Zuhause einrichten (Heim-IP)]] - Tag-4-Anleitung für Heimnetz-Umzug (interfaces, hosts, DHCP-Reservierung, Tailscale-Route)
- [ ] [[HTTPS & Eigene Domain]] - Stufe 1 (tailscale serve / Sidecars) & Stufe 2 (eigene Domain + DNS-01)
- [ ] [[Uptime Kuma & Updates]] - Monitoring-Compose, Diun, unattended-upgrades, CVEs
- [ ] [[Heimserver Hardening]] - Keine offenen Ports, SSH härten, unattended-upgrades, UFW, 2FA, lokale Docker-Ports
- [ ] [[Freies Arbeiten]] - Projekt-Menü (Quick Wins, Alltags-Apps, Fortgeschritten)
- [ ] [[Immich]] - Google-Fotos-Ersatz mit Docker Compose
- [ ] [[Paperless-ngx]] - Digitales Dokumentenarchiv mit OCR
- [ ] [[Vaultwarden]] - Bitwarden-Passwortmanager (HTTPS + SIGNUPS_ALLOWED schließen)
- [ ] [[AdGuard Home]] - Werbeblocker + lokales DNS (inkl. Kurzvergleich Pi-hole)
- [ ] [[Homepage]] - Homelab-Startseite / Dashboard
- [ ] [[Syncthing]] - P2P-Dateisync mit Docker Compose, Sync-ist-kein-Backup-Hinweis & Praxis-Tipps
- [ ] [[Lokale LLMs]] - Lokale KI (Hinweis auf Tempo, Qwen 3.5 auf CPU/8 GB RAM, Qwen4 + Strata, Ollama + Open WebUI)
- [ ] [[Datenverschlüsselung]] - Pro/Contra (inkl. Datenverlust & Drive RMA), Single-PVE ZFS Encryption, TrueNAS NFS Shares, Datenleck-Warnungen (Swap etc.), Stichwortliste weiterer Optionen
- [ ] [[README]] - GitHub-Startseite mit Schnellstart, Kurs-Überblick, allen Links, KI-Hinweis und Lizenz (CC BY-SA 4.0, neue LICENSE-Datei)
- [ ] [[TrueNAS]] - Ausblick TrueNAS Scale vs Proxmox
- [ ] [[Alter Laptop & Raspberry Pi]] - LidSwitch, Akku-Ladelimit, ARM / USB-SSD Hinweis
- [ ] [[Weitere Selfhosted Tools]] - Übersichtstabelle inkl. Seafile, Home Assistant, Nextcloud, Jellyfin u. v. m.
- [ ] [[Kursleiter ToDo]] - Kursleiter-Vorbereitung (Offline-Datenspende für LTE-Router, Hardware, IP-Plan, Dry-Run, Repo-Cleanup)

### Bearbeitet / Verlinkt
- [ ] [[Opencloud]] - OpenCloud vs Nextcloud ergänzt
- [ ] [[Hardware]] - Alter Laptop & Raspberry Pi + TrueNAS verlinkt
- [ ] [[Docker]] - Alle neuen App- und Übersichtsseiten verlinkt
- [ ] [[Netzwerk]] - HTTPS & Eigene Domain + Zuhause einrichten verlinkt
- [ ] [[Sicherheit]] - Heimserver Hardening, Uptime Kuma & Updates + Datenverschlüsselung verlinkt
- [ ] [[Kursplan]] - Freies Arbeiten, TrueNAS und Zuhause einrichten (Heim-IP) verlinkt
- [ ] [[IPv6]] - Abschnitt zu täglich wechselndem IPv6-Präfix & Umgang damit ergänzt
- [ ] [[TrueNAS]] - NFS Shares Abschnitt (für Proxmox & verschlüsselte Datasets) ergänzt
- [ ] [[Storage]] - Datenverschlüsselung verlinkt
- [ ] [[File System Backup]] - Abschnitt zu Drive-Image-Backups (Time Machine, Windows/Linux-Alternativen, Pro/Contra) ergänzt
- [ ] [[Docker installieren]] - Auf offizielles Debian apt-Repo (docker.sources + GPG-Key) statt get.docker.com umgestellt
- [ ] [[Docker Cheat Sheet]] - Speicherorte, --force-recreate, Volumes/Netzwerke, Prune-Warnung, RAM-Limits & Dockge ergänzt
- [ ] [[Opencloud]] - MVP compose.yaml (mit PROXY_TLS=false für tailscale serve) + .env ergänzt
- [ ] [[Paperless-ngx]] - MVP compose.yaml (SQLite + Redis) + .env ergänzt
- [ ] [[Immich]] - MVP .env Beispiel ergänzt
- [ ] [[Uptime Kuma & Updates]] - PVE/PBS Failure Alerts (SMART, ZFS, Backups, ntfy, externer Ping) und Unattended-Updates-Strategie ergänzt
- [ ] [[PBS Erstes Backup]] - Abschnitt Failure Alerts & Verify-Jobs ergänzt
- [ ] [[RAID und ZFS]] - Hinweis auf SMART-/ZFS-Failure-Alerts ergänzt
- [ ] [[VM Template Aufsetzen]] - unattended-upgrades direkt in Cloud-Init packages aufgenommen
- [ ] [[Heimserver Hardening]] - Hinweis zu 50unattended-upgrades und manuellem PVE/PBS-Update ergänzt
- [ ] [[Mein Homelab]] - Checkboxes für Failure Alerts und Unattended-Upgrades ergänzt
- [ ] [[Obsidian Installieren]] - Linux-Installationsbefehle (Flatpak, Arch, AppImage/.deb) ergänzt
