---
up: "[[Backup]]"
aliases:
  - PBS installieren
  - Proxmox Backup Server
  - PBS
tags:
next: "[[IP Addressen]]"
---
## Warum PBS als VM
- Im Kurs läuft PBS als VM auf eurem PVE, damit wir sofort inkrementelle Backups und Rollbacks üben können
- Achtung (siehe [[321 Backup Strategie]]): Auf derselben Platte schützt das nur vor Fehlbedienung und kaputten Updates, nicht vor Hardware-Defekt -> zuhause externe Platte oder Offsite ergänzen (Tag 3)

## Vorbereitung: ISO laden
- In PVE: local -> ISO Images -> Download from URL (oder ISO lokal von proxmox.com laden und hochladen)

## VM in PVE erstellen
1. Oben rechts auf Create VM klicken
2. General: Name z. B. pbs, Start at boot aktivieren
3. OS: PBS ISO auswählen, Typ Linux
4. System: Standard lassen, QEMU Agent aktivieren
5. Disks: 16 bis 32 GB fürs System (für echte Backups später eine zweite größere Disk dazuhängen)
6. CPU: 2 Cores, Typ host
7. Memory: 2048 MB (2 GB reicht für den Start)
8. Network: Standard lassen (vmbr0)
9. Finish -> VM starten -> Console öffnen

## PBS installieren
1. Install Proxmox Backup Server (Graphical) wählen, EULA akzeptieren
2. Festplatte wählen (in der VM reicht ext4)
3. Netzwerk: statische IP im selben Netz wie PVE (IP notieren), Gateway und DNS wie beim PVE
4. Hostname: z. B. pbs.home.arpa
5. Passwort (tippbare Passphrase, notieren) und E-Mail -> Installieren
6. Nach dem Reboot in PVE unter Hardware -> CD/DVD Drive die ISO wieder entfernen (Do not use any media)

## Initial verbinden & einrichten
- Browser: https://PBS-IP:8007 (Achtung: Port 8007 statt 8006)
- Zertifikatswarnung akzeptieren, Login als root (Realm Linux PAM)
- Non-Subscription Updates aktivieren: Administration -> Repositories -> Enterprise deaktivieren -> Add -> No-Subscription -> Updates ausführen
- Datastore anlegen: Add Datastore -> Name z. B. backups, Pfad /mnt/datastore/backups (bei zweiter Disk vorher unter Administration -> Storage/Disks formatieren und direkt als Datastore anlegen)

## PBS in PVE einbinden
- In PBS: Dashboard -> Show Fingerprint -> kopieren
- In PVE: Datacenter -> Storage -> Add -> Proxmox Backup Server
- Ausfüllen: ID (z. B. pbs), Server (PBS-IP), User (root@pam), Passwort, Datastore-Name und Fingerprint -> Add
