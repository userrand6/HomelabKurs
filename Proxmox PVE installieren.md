---
up: "[[Proxmox]]"
aliases:
  - PVE installieren
  - Proxmox installieren
  - PVE Setup
tags:
next: "[[Virtualisierung und PVE Basics]]"
---

# Installation
### 1x Vormachen, dann selber probieren, VM menschen richten mit mir ihre VMs ein
1. Boot Stick erstellen (ISO von [proxmox.com](https://www.proxmox.com/en/downloads))
	1. Windows: Rufus (DD-Modus wählen) oder BalenaEtcher
	2. Mac: BalenaEtcher
	3. Linux: BalenaEtcher oder sudo dd if=proxmox-ve_*.iso of=/dev/sdX bs=1M status=progress
2. Ins BIOS/UEFI kommen (direkt beim Start spammen)
	1. Typische Keys: F2, Entf/Del, F10 (HP), Esc (Boot-Menü oft F12, F11 oder F8)
3. Virtualisierung aktivieren
	1. Intel: Intel VT-x / Virtualization Technology + VT-d
	2. AMD: SVM Mode / AMD-V + IOMMU
4. UEFI / BIOS Settings
	1. UEFI aktivieren (kein Legacy/CSM)
	2. Secure Boot deaktivieren
	3. Optional: Restore on AC Power Loss -> Power On (startet nach Stromausfall selbst)
5. Bootreihenfolge anpassen
	1. Von USB-Stick booten (über Bootreihenfolge oder direkt Boot-Menü)
6. Proxmox Installation starten
	1. Install Proxmox VE (Graphical) wählen, EULA akzeptieren
7. Memtest
	1. Im Boot-Menü verfügbar, testet RAM auf Fehler – im Kurs überspringen, zuhause bei gebrauchter HW / Abstürzen sinnvoll
8. Festplatte: Options -> zfs (RAID0) (bei 2 gleichen Platten RAID1)
9. Netzwerk (LAN-Kabel muss stecken, kein WLAN)
	1. Richtige Netzwerkkarte wählen
	2. Statische IP aus Kursnetz eintragen (zuhause außerhalb vom Router-DHCP), Gateway = Router-IP, DNS = Router-IP oder 1.1.1.1
	3. IP unbedingt notieren (muss zuhause ggf. ans Heimnetz angepasst werden)
10. Hostname / Domain (FQDN)
	1. z. B. pve.home.arpa (.home.arpa ist offiziell fürs Heimnetz)
11. Passwort & E-Mail
	1. Nehmt tippbare Passphrase, 3–4 Wörter, auf US- und DE-Keyboard gleich (kein y/z, keine Umlaute, kein -), ändert ggf. nach dem Kurs nochmal
	2. E-Mail: eure echte oder Dummy (z. B. admin@home.arpa)
12. Installieren & Reboot
	1. USB-Stick abziehen sobald der Reboot startet
	2. Angezeigte URL (https://<IP>:8006) notieren / abfotografieren

# Initial Verbinden
- Browser öffnen: https://<PVE-IP>:8006 (wichtig: https:// + Port 8006)
- Zertifikatswarnung akzeptieren (Erweitert -> Weiter) – normal wegen Self-Signed Cert
- Login: User root, Passwort von oben, Realm Linux PAM standard authentication
- "No valid subscription"-Hinweis einfach mit OK wegklicken

# WICHTIG: Non-Subscription Updates aktivieren
Sonst schlagen Updates fehl, weil standardmäßig das kostenpflichtige Enterprise-Repo aktiv ist:
1. Links den Node anklicken -> Updates -> Repositories
2. Enterprise-Repos (pve-enterprise, ggf. ceph-...-enterprise) markieren -> Disable
3. Add -> No-Subscription auswählen -> hinzufügen
4. Unter Updates -> Refresh -> Upgrade (oder in der Shell: apt update && apt dist-upgrade -y)

# Notifications einrichten (Failure Alerts)
Meldet automatisch kaputte Backups, SMART-Festplattenwarnungen, ZFS-Fehler und verfügbare Updates – sonst bleiben Probleme oft monatelang unbemerkt:
1. Links Datacenter anklicken -> Notifications -> Notification Targets -> Add
2. Ziel wählen: z. B. SMTP (euer Mail-Account) oder Webhook (sehr einfach ohne Mailserver: ntfy.sh App am Handy installieren, zufälliges Topic abonnieren und als Webhook eintragen – oder Discord / Gotify)
3. Ziel auswählen -> auf Test klicken und prüfen ob die Testmeldung ankommt
4. Unter Notification Matchers prüfen, dass das neue Ziel aktiv ist (Standard meldet Fehler & Warnungen)
- Dasselbe später auch im PBS unter Configuration -> Notifications einrichten (mehr Details in [[Uptime Kuma & Updates]])
