---
up: "[[Netzwerk]]"
aliases:
  - Heim-IP
  - Tag 4
  - Zuhause einrichten
tags:
---
## Warum nötig
- Im Kurs hatte euer Server eine statische IP aus dem Kursnetz
- Zuhause hat euer Router meist ein anderes Subnetz (z. B. FritzBox 192.168.178.0/24, Telekom Speedport 192.168.2.0/24) -> solange PVE die alte IP behält, hat er zuhause kein Netzwerk

## Schritt für Schritt zuhause
1. Heimnetz-Daten am Router oder Laptop nachschauen:
	- Subnetz (z. B. 192.168.178.0/24), Router-IP / Gateway (z. B. 192.168.178.1), freie IP außerhalb vom DHCP-Bereich aussuchen
2. Monitor und Tastatur an den PVE anschließen und als root einloggen
3. IP und Gateway in der PVE-Netzwerkkonfiguration anpassen:
```bash
nano /etc/network/interfaces
```
	- Bei vmbr0 address (neue IP/24) und gateway (Router-IP) anpassen -> speichern mit Strg+O, beenden mit Strg+X
4. Auch die hosts-Datei auf die neue PVE-IP aktualisieren:
```bash
nano /etc/hosts
```
5. Netzwerk neu laden (oder einfach reboot):
```bash
systemctl restart networking
```
6. Prüfen ob https://NEUE-PVE-IP:8006 im Browser vom Laptop klappt
7. VMs (PBS und Docker) umstellen:
	- Einfachster Weg: In der VM auf DHCP stellen und im Router eine feste IP-Reservierung für die VM aktivieren (FritzBox: Heimnetz -> Netzwerk -> Gerät bearbeiten -> Immer die gleiche IPv4-Adresse zuweisen)
	- Falls PBS eine neue IP bekommen hat: in PVE unter Datacenter -> Storage -> pbs die neue IP eintragen
8. Tailscale Subnet Router auf das neue Heimnetz umstellen (auf dem PVE):
```bash
tailscale up --advertise-routes=192.168.178.0/24
```
	- Danach unter login.tailscale.com/admin die neue Route freigeben und die alte Kurs-Route deaktivieren
9. Neue Heim-IPs direkt in [[Mein Homelab]] eintragen
