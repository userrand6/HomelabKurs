---
up: "[[Übersicht]]"
aliases:
  - Security
  - Absicherung
tags:
  - moc
next: "[[Zuhause einrichten (Heim-IP)]]"
---
Absicherung des Homelabs: sicherer Fernzugriff, HTTPS-Zertifikate, Updates und Monitoring.

## Relevante Themen
- Sicherer Zugriff ohne offene Ports: [[Tailscale Installieren]] vs [[Port forwarding und DynDNS]]
- Schutz vor Datenverlust / Ransomware: [[321 Backup Strategie]] und [[Offsite Backup]]
- [[Heimserver Hardening]]
- [[Uptime Kuma & Updates]]
- [[Datenverschlüsselung]]

## Basis-Checkliste fürs Homelab
- Keine unnötigen Ports am Router öffnen (PVE :8006, PBS :8007 und SSH :22 niemals direkt ins Internet hängen)
- Tailscale mit guter Zwei-Faktor-Authentifizierung nutzen 
- SSH-Keys statt Passwort-Login nutzen (siehe [[SSH]])
- Einzigartige Passwörter im Passwortmanager speichern (z. B. Bitwarden / KeePass)
- Regelmäßig Updates einspielen (PVE, PBS, Debian-VMs, Docker-Images)
- HTTPS für Web-Dienste aktivieren (im Tailnet per tailscale serve)
- Backups nach 3-2-1 einrichten und mindestens einmal den Restore testen ([[PBS Erstes Backup]])
- Backup Verschlüsselungs Keys gesondert sichern
- Optionales Monitoring: z. B. Uptime Kuma für Ausfälle und Update-Benachrichtigungen
