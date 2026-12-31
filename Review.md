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
- [x] [[Zuhause einrichten (Heim-IP)]] - Tag-4-Anleitung für Heimnetz-Umzug (interfaces, hosts, DHCP-Reservierung, Tailscale-Route)
- [x] [[HTTPS & Eigene Domain]] - Stufe 1 (tailscale serve / Sidecars) & Stufe 2 (eigene Domain + DNS-01)
- [x] [[Uptime Kuma & Updates]] - Monitoring-Compose, Watchtower-Fork / WUD / Dockge Enhanced, unattended-upgrades, CVEs
- [x] [[Heimserver Hardening]] - Keine offenen Ports, SSH härten, unattended-upgrades, UFW, 2FA, lokale Docker-Ports
- [x] [[Freies Arbeiten]] - Projekt-Menü (Quick Wins, Alltags-Apps, Fortgeschritten)
- [x] [[Immich]] - Google-Fotos-Ersatz mit Docker Compose
- [x] [[Paperless-ngx]] - Digitales Dokumentenarchiv mit OCR
- [x] [[Vaultwarden]] - Bitwarden-Passwortmanager (HTTPS + SIGNUPS_ALLOWED schließen)
- [x] [[Syncthing]] - P2P-Dateisync mit Docker Compose, Sync-ist-kein-Backup-Hinweis & Praxis-Tipps
- [x] [[Lokale LLMs]] - Lokale KI (Hinweis auf Tempo, Qwen 3.5 auf CPU/8 GB RAM, Qwen4 + Strata, Ollama + Open WebUI)
- [x] [[Datenverschlüsselung]] - Pro/Contra (inkl. Datenverlust & Drive RMA), Single-PVE ZFS Encryption, TrueNAS NFS Shares, Datenleck-Warnungen (Swap etc.), Stichwortliste weiterer Optionen
- [x] [[README]] - GitHub-Startseite mit Schnellstart, Kurs-Überblick, allen Links, KI-Hinweis und Lizenz (CC BY-SA 4.0, neue LICENSE-Datei)
- [x] [[Nested PVE Template]] - Anleitung für isolierte Nested-PVE-Templates (Phase A Prep-Netz vs Phase B isoliert, UUID-Handling, init-student.sh)
- [x] [[TrueNAS]] - Ausblick TrueNAS Scale vs Proxmox
- [x] [[Weitere Selfhosted Tools]] - Übersichtstabelle inkl. Seafile, Home Assistant, Nextcloud, Jellyfin u. v. m.
- [ ] [[AdGuard Home & Pi-hole]] - Werbeblocker + lokales DNS (Vergleich AdGuard Home vs Pi-hole v6, beide Compose-Blocks & Links)
- [ ] [[Homepage]] - Homelab-Startseite / Dashboard (inkl. Links)
- [ ] [[Home Assistant]] - Smart Home (HAOS-VM auf Proxmox vs Docker Compose, Links & Zigbee/Tailscale-Tipps)
- [ ] [[Alter Laptop & Raspberry Pi]] - LidSwitch, Akku-Ladelimit, Proxmox VE 9.2 ARM64 vs Raspberry Pi Device Tree, USB-SSD
- [ ] [[Jellyfin]] - Open-Source-Medienserver (Hardware-Encoding: nativer Jellyfin-LXC via community-scripts vs Docker Compose & Links)
- [ ] [[VM in Proxmox erstellen]] - Schritt-für-Schritt-UI-Anleitung für Create VM (alle Standard-Felder & Nachbereitung)
- [ ] [[Kurs Cache]] - Nutzung & Entfernen (Tag 4), Pi-Setup (10.0.2.10), ISO-Downloadbefehle (inkl. pull-files.sh) und Cache-Vorwärmen (APT, Docker/ghcr.io)
- [ ] [[Kursleiter ToDo]] - Kursleiter-Vorbereitung (Offline-Datenspende, Hardware, IP-Plan, Nested PVE Template, Dry-Run, Repo-Cleanup)

### Noch offen: Bearbeitet / Verlinkt (dedupliziert)
- [x] [[Opencloud]] - OpenCloud vs Nextcloud, MVP compose.yaml (PROXY_TLS=false für tailscale serve) + .env & Links ergänzt
- [x] [[Docker installieren]] - Auf offizielles Debian apt-Repo (docker.sources + GPG-Key) statt get.docker.com umgestellt
- [x] [[Docker Cheat Sheet]] - Speicherorte, --force-recreate, Volumes/Netzwerke, Prune-Warnung, RAM-Limits & Dockge ergänzt
- [x] [[IPv6]] - Abschnitt zu täglich wechselndem IPv6-Präfix & Umgang damit ergänzt
- [ ] [[File System Backup]] - Abschnitt zu Drive-Image-Backups (Time Machine, Windows/Linux-Alternativen, Pro/Contra), Syncthing-Hinweis & next: [[TrueNAS]] ergänzt
- [ ] [[PBS Erstes Backup]] - Abschnitt Failure Alerts & Verify-Jobs ergänzt
- [ ] [[RAID und ZFS]] - Hinweis auf SMART-/ZFS-Failure-Alerts ergänzt
- [ ] [[VM Template Aufsetzen]] - unattended-upgrades in Cloud-Init, automatische local-zfs/local-lvm-Erkennung & lokaler Pi-Download (nur bei ZFS im Kurs-LAN)
- [ ] [[Mein Homelab]] - Checkboxes für Failure Alerts & Unattended-Upgrades sowie monatliche Update-Checkliste ergänzt
- [ ] [[ZSH]] - Aufgeräumt, Hauptskript repariert (DISABLE_AUTO_TITLE/zstyle vor oh-my-zsh, cat-Heredoc, printf, $HOST) und verlinkt
- [ ] [[Obsidian Installieren]] - Linux-Installationsbefehle & lokale Fileserver-Links (10.0.2.10:8080/files/) ergänzt
- [ ] [[PBS VM installieren]] - Lokale Fileserver-Download-URL (10.0.2.10:8080/files/) & PBS Notifications ergänzt
- [ ] [[Offsite Backup]] - Abschnitt Least Privilege (DatastoreBackup-Token, Pull-Sync mit DatastoreReader & Namespaces) ergänzt
- [ ] [[Proxmox PVE installieren]] - Abschnitt Notifications einrichten (Failure Alerts) ergänzt
- [ ] Nur neue Links in MOCs & Kursplan: [[Hardware]], [[Docker]], [[Netzwerk]], [[Sicherheit]], [[Storage]], [[Kursplan]]
- [ ] Bereinigt (tailscale serve Port-Hinweis, Nested-PVE-Hinweise, TBD/Duplikate, IP Addressen -> IP Adressen, next:-Kette & Tippfehler): [[Opencloud]], [[Vaultwarden]], [[Immich]], [[Paperless-ngx]], [[Syncthing]], [[HTTPS & Eigene Domain]], [[Tailscale Cheat Sheet]], [[Tailscale Installieren]], [[Kursplan]], [[Übersicht]], [[Weitere Selfhosted Tools]], [[Sicherheit]], [[Virtualisierung und PVE Basics]], [[Vorstellung]], [[Uptime Kuma & Updates]], [[IP Adressen]], [[Homepage]], [[README]]
