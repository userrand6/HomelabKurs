---
up: "[[Sicherheit]]"
aliases:
  - Encryption
  - Verschlüsselung
  - ZFS Encryption
tags:
---
## Vor- und Nachteile
- Vorteile:
	- Schutz bei Einbruch / Diebstahl: ohne Schlüssel sind die Daten auf Server und Platten unlesbar
	- Defekte Festplatte einschicken (Drive RMA) oder alte Platte verkaufen: kein sicheres Überschreiben nötig, solange der Key natürlich nicht auf derselben Platte liegt
	- Sinnvoll bei [[Offsite Backup]] oder Servern an fremden Standorten
- Nachteile:
	- Datenverlust-Risiko: Key oder Passphrase weg = Daten für immer weg -> Schlüssel unbedingt im Passwortmanager UND offline (z. B. Papier) sichern
	- Je nach Setup: Kein vollautomatischer Neustart nach Stromausfall: der Server wartet nach dem Reboot, bis ihr das Dataset per Passphrase entsperrt
	- Etwas mehr Aufwand bei Wartung, Bootvorgang und Notfall-Recovery

## Verschlüsselte TrueNAS NFS Shares
- In TrueNAS ein verschlüsseltes ZFS-Dataset anlegen und als NFS Share freigeben (siehe [[TrueNAS]])
- Proxmox bindet den Share ganz normal als NFS-Storage ein -> Entsperren und Key-Verwaltung laufen bequem über die TrueNAS Web-UI
- Achtung: Das schützt die Daten auf den Festplatten (Data at Rest), aber klassisches NFS überträgt im lokalen Netz unverschlüsselt -> für Transportverschlüsselung ggf. über [[Tailscale Installieren]] oder NFS over TLS / Kerberos nutzen


## ZFS Encryption auf Proxmox (Single-PVE)
## Ungetestete AI Anleitung, wenn ihr das machen wollt, schaut das lieber nochmal genauer nach oder fragt mich nochmal
Hinweis: Gilt für ein einfaches Single-PVE-Homelab mit ZFS-Installation (rpool vorhanden, nicht bei ext4). In einem Multi-Node-Cluster (mit Live-Migration oder ZFS-Replikation) wird die Schlüsselverwaltung komplizierter.

- Idee: Ein verschlüsseltes ZFS-Dataset auf dem PVE anlegen und als eigenen VM-Storage in Proxmox einbinden -> alle VM-Festplatten darin sind automatisch verschlüsselt (Metadaten wie Dataset-/VM-Namen und Größen bleiben allerdings unverschlüsselt)
- Verschlüsseltes Dataset anlegen (PVE-Shell):
```bash
zfs create -o encryption=aes-256-gcm -o keyformat=passphrase -o canmount=noauto rpool/encrypted-vms
```
- In Proxmox einbinden: Datacenter -> Storage -> Add -> ZFS -> ID vergeben, rpool/encrypted-vms auswählen und Thin provision anhaken
- Nach jedem Neustart von PVE einmal entsperren (per SSH oder Konsole; zfs mount -a ist nur für LXC-Container nötig, für VM-Zvols reicht zfs load-key):
```bash
zfs load-key rpool/encrypted-vms
zfs mount -a
zfs list -o name,keystatus rpool/encrypted-vms
```
- Tipp: Die Proxmox-UI zeigt den Storage auch im gesperrten Zustand oft als grün an -> Status immer per keystatus (available) prüfen und bei VMs auf diesem Storage Start at boot deaktivieren

## Warnung: Typische Datenlecks trotz Verschlüsselung
Wenn nur einzelne Ordner oder ein Daten-Dataset verschlüsselt sind, können sensible Daten trotzdem unverschlüsselt landen in:
- Swap-Datei / Swap-Partition (RAM-Inhalte wie Passwörter oder offene Dateien werden bei Speichermangel auf die Platte ausgelagert -> Swap ebenfalls verschlüsseln oder deaktivieren)
- VM-Snapshots mit RAM-Zustand oder Hibernation (schreibt den gesamten Arbeitsspeicher auf den Storage)
- Unverschlüsselte Backups (in PBS unbedingt Client-Side Encryption aktivieren)
- Unverschlüsselte System-Partition (/tmp, Logs, Caches)

## Weitere gute Optionen zum Weiterrecherchieren
- LUKS / dm-crypt (inkl. Dropbear-SSH zum Entsperren beim Booten)
- Full Disk Encryption (FDE) direkt innerhalb der VM
- Clevis + Tang
- PBS Client-Side Encryption
- Cryptomator
- gocryptfs / CryFS
- VeraCrypt
- Restic / Borg
- Age / GPG
- SED (Self-Encrypting Drives / OPAL)
