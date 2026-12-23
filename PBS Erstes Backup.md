---
up: "[[Backup]]"
aliases:
  - Erstes Backup
  - Backup Rollback
  - Restore
tags:
next: "[[IPv6]]"
---
## Backup-Job in Proxmox anlegen
Voraussetzung: [[PBS VM installieren]] ist fertig und PBS ist als Storage in PVE eingebunden.

1. In PVE: Datacenter -> Backup -> Add
2. Storage: euren PBS auswählen
3. Schedule: z. B. täglich nachts (03:00)
4. Selection mode: All (oder gezielt eure VMs, aber nicht die PBS-VM selbst in sich sichern)
5. Retention (Aufbewahrung): z. B. Keep Last 3, Keep Daily 7, Keep Weekly 4, Keep Monthly 3
6. Create -> danach den Job markieren und einmal Run now klicken

## Warum PBS so schnell ist
- Das erste Backup dauert kurz, weil die komplette VM gesichert wird
- Ab dem zweiten Backup nutzt PBS Dirty Bitmaps und Deduplizierung -> nur geänderte Blöcke werden übertragen (dauert oft nur wenige Sekunden)

## Übung: Mach mal was kaputt und Rollback
Ein Backup, das man nie getestet hat, ist kein Backup!

1. In eurer Docker- oder Test-VM absichtlich eine Testdatei löschen oder eine Config kaputt machen
2. Einzelne Datei wiederherstellen (ohne ganze VM zurückzusetzen):
	- VM in PVE auswählen -> Backup -> Backup anklicken -> File Restore -> Datei herunterladen
3. Komplette VM zurückrollen:
	- VM in PVE auswählen -> Backup -> Backup anklicken -> Restore (überschreibt die VM auf den letzten guten Stand)
4. VM starten und prüfen ob wieder alles läuft

## Failure Alerts & Verify-Jobs
- Ein Backup-Job, der still fehlschlägt, fällt sonst erst im Notfall auf -> in PVE unter Datacenter -> Notifications ein Ziel (Mail / ntfy / Webhook) einrichten und im Backup-Job Notification mode auf Notification system lassen (siehe [[Uptime Kuma & Updates]])
- In PBS unter Datastore -> Verify Jobs einen regelmäßigen Verify-Job (z. B. wöchentlich) anlegen, damit beschädigte Backup-Chunks früh auffallen – und auch in PBS Notifications aktivieren
