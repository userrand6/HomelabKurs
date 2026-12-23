---
up: "[[Backup]]"
aliases:
  - Offsite
  - Remote Backup
  - PBS Sync
tags:
next: "[[File System Backup]]"
---
## Warum Offsite
- Schließt die 1 in der [[321 Backup Strategie]]: Schutz vor Feuer, Wasser, Einbruch und Blitzschlag
- Ein lokaler PBS im selben Raum hilft gegen Fehlbedienung und SSD-Tod, aber nicht wenn die Wohnung abbrennt

##  Wichtiger als 321:
- Nur ein Backup was läuft und regelmäßig getestet wird ist tatsächlich hilfreich
- Steckt lieber ein paar Stunden /Euro mehr in ein System was automatisch läuft und einfach zu Testen ist
- 

## Gute Optionen fürs Homelab
| Option                                                   | Wie es läuft                                                                                 | Vorteil / Nachteil                                                                |
| -------------------------------------------------------- | -------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------- |
| Zweiter PBS bei Freunden / Eltern                        | Kleiner Mini-PC oder Raspi/NAS dort, verbunden per [[Tailscale Installieren]] + PBS Sync Job | Einmalige HW-Kosten, inkrementell & verschlüsselt, keine laufenden Cloud-Gebühren |
| Cloud-Speicher (z. B. Hetzner Storage Box, Backblaze B2) | Verschlüsselter Upload mit restic, borg oder PBS                                             | Kein zweiter Standort nötig, günstige monatliche Kosten pro TB                    |
| Externe USB-Platte rotieren                              | Regelmäßig lokal sichern und Platte außer Haus lagern (z. B. bei Familie)                    | Low-Tech, komplett offline (Ransomware-sicher), muss man aber manuell dran denken |

## WICHTIG: Verschlüsselung
- Offsite-Backups immer clientseitig verschlüsseln (der fremde Server / Cloud-Anbieter sieht nur Datenmüll)
	- Der Key sollte auch ein Offsite Backup haben. z.B. Als QR-Code in Briefumschlag. NICHT am selben ort wie euer Offsite
	- Allgemein schadet es nicht, wenn man mit allem was man in einer Wohnung finden kann nichts lesen kann, siehe [[Datenverschlüsselung]]
- In Proxmox: beim PBS-Storage Encryption aktivieren -> den Encryption Key unbedingt im Passwortmanager UND einmal auf Papier sichern (ohne Key ist das Backup wertlos!)
