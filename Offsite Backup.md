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

## WICHTIG: Least Privilege (Schutz vor Ransomware & Löschung)
- Problem: Wenn sich PVE mit root@pam am PBS anmeldet und euer Server gehackt oder von Ransomware verschlüsselt wird, kann der Angreifer direkt alle Backups im PBS mitlöschen
- Lokaler PBS (Push mit minimalen Rechten):
	- Im PBS unter Access Control einen eigenen User (z. B. backup@pbs) + API Token anlegen
	- Unter Permissions dem Token nur die Rolle DatastoreBackup auf den Datastore (bzw. Namespace) geben -> darf neue Backups schreiben, aber keine alten Backups löschen oder überschreiben
	- Aufräumen (Prune & Garbage Collection) läuft dann nur noch als Zeitplan direkt im PBS, niemals vom PVE aus
- Offsite-PBS / Buddy-Backup (Pull statt Push!):
	- Noch sicherer: Der entfernte Offsite-PBS holt sich die Backups selbst per Sync Job (Pull) von eurem lokalen PBS ab
	- Dafür bekommt der Offsite-PBS auf eurem lokalen PBS nur einen Read-Only-Token (Rolle DatastoreReader)
	- Vorteil: Auf eurem lokalen Server liegen gar keine Zugangsdaten für den Offsite-PBS -> selbst bei komplettem Hack eures Heimservers kann niemand die Offsite-Backups löschen
	- Beim Buddy-Backup zusätzlich eigene Namespaces pro Person anlegen (zusammen mit Client-Side Encryption sieht niemand fremde Daten)
