---
up: "[[Backup]]"
aliases:
  - PBS installieren
  - Proxmox Backup Server
  - PBS
tags:
next: "[[IP Adressen]]"
---
## Warum PBS als VM
- Im Kurs läuft PBS als VM auf eurem PVE, damit wir sofort inkrementelle Backups und Rollbacks üben können
- Achtung (siehe [[321 Backup Strategie]]): Auf derselben Platte schützt das nur vor Fehlbedienung und kaputten Updates, nicht vor Hardware-Defekt -> zuhause externe Platte oder Offsite ergänzen (Tag 3)
- Story Robocopy

## Vorbereitung: ISO laden
- Im Kurs (schnell über LAN vom lokalen Fileserver statt LTE):
	- In PVE: local -> ISO Images -> Download from URL -> URL eintragen: http://10.0.2.10:8080/files/proxmox-backup-server_4.2-1.iso -> Query URL -> Download
	- Falls sich der Dateiname geändert hat, kurz im Browser unter http://10.0.2.10:8080/files/ nachsehen und den Link kopieren
- Zuhause / ohne Kurs-Cache: ISO direkt von proxmox.com laden oder per Download from URL ziehen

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
- Notifications aktivieren: Configuration -> Notifications -> Notification Targets -> Add (z. B. Mail oder ntfy-Webhook) und einmal auf Test klicken (meldet fehlgeschlagene Verify-/Prune-Jobs und vollen Datastore)

## PBS in PVE einbinden
- In PBS: Dashboard -> Show Fingerprint -> kopieren
- In PVE: Datacenter -> Storage -> Add -> Proxmox Backup Server
- Ausfüllen: ID (z. B. pbs), Server (PBS-IP), User (root@pam), Passwort, Datastore-Name und Fingerprint -> Add
