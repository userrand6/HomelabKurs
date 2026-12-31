---
up: "[[Netzwerk]]"
aliases:
  - Tailscale
  - Mesh-VPN
  - VPN
tags:
next: "[[Port forwarding und DynDNS]]"
---
## Warum Tailscale
- CGNAT / DS-Lite (sehr häufig in DE bei Kabel, Glasfaser, Mobilfunk): ihr teilt euch oft sogar die öffentliche IPv4 mit den Nachbarn -> klassisches Port-Forwarding funktioniert dann gar nicht
- Tailscale baut ein verschlüsseltes Mesh-VPN direkt zwischen euren Geräten auf -> funktioniert trotzdem überall, ohne Ports am Router zu öffnen
- Tailscale-IPs liegen im reservierten Bereich 100.64.0.0/10 (fangen immer mit 100.x.x.x an) und kollidieren nie mit eurem Heimnetz (192.168.x.x)

## Installation
- Hinweis für alle mit bereitgestellter Nested-PVE-VM (ohne eigene Hardware): Tailscale und die Subnetz-Route sind beim Start eurer VM schon eingerichtet -> ihr braucht nur noch die Schritte unter Wichtige Einstellungen & HTTPS (und falls ihr später Tailscale direkt auf einer einzelnen Linux-VM oder einem Raspberry Pi ohne Proxmox nutzt, lasst einfach Schritt 4 weg und nutzt nur tailscale up)

1. Kostenlosen Account auf https://tailscale.com erstellen und die Tailscale App auf Laptop / Handy installieren:
	- Mac & Windows: über die Webseite https://tailscale.com/download (im Kurs ggf. auch unter http://10.0.2.10:8080/files/)
	- Linux-Laptop: über das Linux-Installationsskript (siehe Schritt 3)
	- Handy: im App Store / Play Store
2. Auf dem PVE-Node die Shell öffnen
3. Tailscale auf dem PVE installieren (das .sh-Skript ist nur für Linux):
	```bash
	curl -fsSL https://tailscale.com/install.sh | sh
	```
4. Nur auf Proxmox: IP-Forwarding aktivieren (für Subnet Routing auf PVE; auf einer einzelnen Linux-VM / Raspberry Pi ohne Subnet Router überspringen):
	```bash
	echo 'net.ipv4.ip_forward = 1' >> /etc/sysctl.d/99-tailscale.conf && sysctl -p /etc/sysctl.d/99-tailscale.conf
	```
5. Verbinden und den angezeigten Login-Link im Browser öffnen:
	```bash
	# Auf PVE (mit Subnet Router, z. B. 192.168.1.0/24)
	tailscale up --advertise-routes=EUER-SUBNETZ/24

	# Auf einzelner Linux-VM / Raspberry Pi (ohne Subnet Router)
	tailscale up
	```

## Wichtige Einstellungen (login.tailscale.com/admin)
- Machines -> drei Punkte beim Server -> Disable key expiry (sonst wird der Server nach 180 Tagen ausgeloggt)
- Bei Subnet Router: Machines -> drei Punkte -> Edit route settings -> Subnetz-Route freigeben (danach erreicht ihr auch PBS und alle VMs)
- DNS -> MagicDNS und HTTPS Certificates aktivieren

## HTTPS ohne Zertifikatswarnung (tailscale serve)
Auf dem PVE ausführen:
```bash
tailscale serve --bg https+insecure://localhost:8006
```
Danach ist Proxmox unter https://pve.euer-tailnet.ts.net mit gültigem HTTPS-Zertifikat erreichbar (an Tag 2 machen wir dasselbe für Docker / OpenCloud).

## Testen
- Am Handy WLAN aus (mobile Daten) -> Tailscale einschalten -> PVE / PBS öffnen
- Hinweis für Tag 4 (zuhause): falls sich euer Heimnetz-Subnetz ändert (z. B. FritzBox 192.168.178.0/24), einfach tailscale up --advertise-routes=192.168.178.0/24 neu ausführen und im Admin-Panel freigeben
