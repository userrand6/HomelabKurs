---
up: "[[Storage]]"
aliases:
  - RAID
  - ZFS
  - Bitrot
tags:
  - fleeting
next: "[[Proxmox PVE installieren]]"
---
## RAID (Redundant Array of Independent Disks)
- Mehrere Festplatten zu einem logischen Speicher zusammenschalten (für Ausfallsicherheit und/oder Geschwindigkeit)
- Goldene Regel: RAID ist kein Backup! Schützt vor Plattenausfall (Server läuft weiter), aber nicht vor versehentlichem Löschen, Ransomware oder Brand (siehe [[321 Backup Strategie]])

| Level | Min. Platten | Darf ausfallen | Nutzbarer Speicher | Typisch für |
| --- | --- | --- | --- | --- |
| RAID 0 (Stripe) | 1-2 | 0 | 100 % | Geschwindigkeit / einzelne Platte im Kurs |
| RAID 1 (Mirror) | 2 | 1 | 50 % | Klassiker fürs kleine Homelab (2 SSDs) |
| RAID 5 / RAIDZ1 | 3 | 1 | n - 1 Platten | NAS ab 3 Platten |
| RAID 6 / RAIDZ2 | 4 | 2 | n - 2 Platten | Große NAS-Arrays mit vielen TB |

## ZFS
- Modernes Dateisystem + Software-RAID in einem (in Proxmox direkt eingebaut, lohnt sich auch bei nur 1 SSD)
- Copy-on-Write (CoW): Änderungen werden erst an eine freie Stelle geschrieben und danach umgeschaltet -> extrem robust bei Stromausfall (kein RAID-5-Write-Hole)
- Snapshots in Sekunden, fast ohne extra Speicherplatz
- Checksums: ZFS speichert für jeden einzelnen Datenblock eine Prüfsumme
- RAM-Cache (ARC): ZFS nutzt freien RAM als schnellen Cache -> nicht erschrecken, wenn RAM in Proxmox voll aussieht, ZFS gibt ihn für VMs automatisch wieder frei
- Failure Alerts wichtig: Ein Mirror hilft nichts, wenn Platte 1 unbemerkt stirbt und Monate später Platte 2 folgt -> Proxmox Notifications aktivieren (warnt automatisch bei SMART- und ZFS-Fehlern, siehe [[Uptime Kuma & Updates]])

## Bitrot (Silent Data Corruption)
- Über Jahre kippen auf HDDs und SSDs unbemerkt einzelne Bits (Alterung der Zellen/Magnetfelder, Firmware-Bugs, kosmische Strahlung)
- Normale Dateisysteme (ext4, NTFS) merken davon nichts -> Bilder oder Backups sind irgendwann kaputt, ohne Fehlermeldung
- ZFS erkennt Bitrot über seine Checksums (regelmäßiger Scrub im Hintergrund)
- Mit mindestens 2 Platten (Mirror / RAIDZ) repariert ZFS kaputte Blöcke automatisch aus der heilen Kopie (Self-Healing)

## Hardware-RAID-Controller vs ZFS
- Hardware-RAID-Controller (Steckkarte im Server) verstecken die echten Platten hinter einer virtuellen Platte
- Nachteile im Homelab:
	- Fällt der Controller aus, braucht man oft exakt dasselbe Modell als Ersatz, um an die Daten zu kommen
	- Klassisches RAID 5/6 hat ohne Pufferbatterie (BBU) das Write-Hole-Problem: bei Stromausfall mitten im Schreibvorgang passen Daten und Parität nicht mehr zusammen
	- ZFS braucht direkten Zugriff auf die echten Platten (für Checksums, Self-Healing und SMART-Werte) -> niemals Hardware-RAID unter ZFS!
- Falls ein Server schon eine RAID-Karte hat (z. B. LSI, Dell PERC): auf IT-Mode / HBA-Mode umstellen (reicht die Platten 1:1 durch)

## Fun Facts
- ZFS stand ursprünglich für Zettabyte File System (1 Milliarde Terabyte) – laut den Entwicklern bräuchte man zum Füllen eines kompletten ZFS-Pools mehr Energie, als um alle Ozeane der Erde zu verdampfen
- Kosmische Strahlung kippt wirklich echte Bits in Hardware (Single Event Upset) – u. a. deshalb nutzen Profi-Server ECC-RAM und Dateisysteme mit Checksums
- RAID5-Falle bei riesigen HDDs: Fällt eine 18-TB-Platte aus, läuft der Rebuild oft tagelang unter Volllast – genau dabei stirbt gern die zweite Platte, weshalb Profis bei großen Platten lieber RAIDZ2 oder Mirrors nehmen
