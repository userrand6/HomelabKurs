---
up: "[[Hardware]]"
aliases:
  - Alter Laptop
  - Raspberry Pi
  - Raspi
tags:
---
## Alter Laptop als Homelab-Server
- Riesige Vorteile für den Einstieg: schon vorhanden, extrem sparsam (~5-15 W), leise, eingebauter Bildschirm + Tastatur und der Akku wirkt bei kurzem Stromausfall wie eine kleine USV
- Wichtige Anpassung: Schlafmodus beim Zuklappen deaktivieren!
	- Auf dem PVE (oder Linux-Host) in /etc/systemd/logind.conf eintragen (bzw. # entfernen):
```
HandleLidSwitch=ignore
HandleLidSwitchExternalPower=ignore
```
	- Danach aktivieren:
```bash
systemctl restart systemd-logind
```
- Akku schonen: Im BIOS (z. B. bei ThinkPads) oder per TLP ein Ladelimit auf 70-80 % setzen, sonst bläht sich der Akku nach 1-2 Jahren Dauerstrom gerne auf
- LAN-Kabel nutzen (falls kein LAN-Port vorhanden: günstiger USB-zu-Ethernet-Adapter)

## Raspberry Pi als Homelab-Server
- Achtung ARM / Raspberry Pi: Proxmox VE unterstützt seit Version 9.2 zwar offiziell ARM64-Server (mit UEFI und ACPI), der Raspberry Pi wird aber weiter nicht offiziell unterstützt (nutzt Device Tree statt ACPI – inoffiziell lassen sich die Proxmox-ARM64-Pakete auf 64-Bit-Raspberry-Pi-OS nachinstallieren, dann laufen aber auch nur ARM64-VMs)
- Bester Weg auf dem Pi: Raspberry Pi OS Lite (64-Bit) oder Debian direkt installieren -> darauf dann direkt [[Docker installieren]] und [[Tailscale Installieren]] (funktioniert fast genauso wie in unserer Docker-VM!)
- Speicher-Tipp: Keine billige microSD-Karte für 24/7-Betrieb (sterben schnell durch viele Schreibvorgänge) -> lieber per USB-SSD booten
