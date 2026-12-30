---
up: "[[Sicherheit]]"
aliases:
  - Hardening
  - Server Absichern
  - Firewall
  - Fail2ban
tags:
---
## Grundprinzip
- Sicherheit in Schichten: erst Angriffsfläche klein halten, dann Zugänge härten, dann aktuell halten
- Vor Änderungen an SSH oder Firewall immer eine zweite aktive Terminal-Session offen lassen, damit ihr euch nicht selbst aussperrt!

## 1. Keine offenen Ports
- Wichtigster Hebel überhaupt: PVE (:8006), PBS (:8007) und SSH (:22) niemals per Port-Forwarding direkt ins Internet stellen -> Zugriff nur über [[Tailscale Installieren]]
- Router einstellungen prüfen: keine ports offen, UPnP deaktiviert?

## 2. SSH absichern (auf Debian-VMs)
Erst machen, wenn euer normaler User mit sudo UND SSH-Key-Login getestet funktioniert (siehe [[SSH]]):
- In /etc/ssh/sshd_config (oder neuer Datei unter /etc/ssh/sshd_config.d/99-hardening.conf) setzen:
```
PermitRootLogin no
PasswordAuthentication no
```
- Danach SSH neu laden und in einem zweiten Terminal testen:
```bash
sudo systemctl reload ssh
```

## 3. Automatische Sicherheitsupdates (Debian-VMs)
```bash
sudo apt update && sudo apt install -y unattended-upgrades
sudo dpkg-reconfigure -plow unattended-upgrades
```
- Feineinstellung in /etc/apt/apt.conf.d/50unattended-upgrades (z. B. ob automatische Reboots nachts erlaubt sind oder manuell erfolgen)
- Hinweis: Auf PVE und PBS selbst lieber keine blinden Auto-Updates, sondern per Notification erinnern lassen und manuell updaten (siehe [[Uptime Kuma & Updates]])

## 4. Firewall (UFW auf Debian-VMs) 
### Achtung: Das macht schnell mehr Kopfschmerzen als es hilft
- Blockt eingehend alles außer dem, was ihr explizit erlaubt:
```bash
sudo apt install -y ufw
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow 22/tcp
sudo ufw allow in on tailscale0
sudo ufw enable
```

## 5. Diverses
- 2FA:
	- Tailscale!!!!!
	- Proxmox (macht keinen großen unterschied)
- Verschiedene VLANs mit firewall dazwischen (Kann FritzBox nicht)
- Smarthome geräte vorsichtig auswählen
- Docker-Ports lokal binden: Wenn ein Dienst nur über tailscale serve oder Reverse Proxy läuft, in der compose.yaml 127.0.0.1:8080:8080 statt 8080:8080 nutzen
- Fail2ban oder CrowdSec: sperrt IPs nach zu vielen Fehlversuchen – besonders sinnvoll falls ihr später doch Dienste öffentlich ins Internet stellt
- 
