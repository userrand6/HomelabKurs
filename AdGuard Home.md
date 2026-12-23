---
up: "[[Docker]]"
aliases:
  - AdGuard
  - Pi-hole
  - Werbeblocker
  - Lokales DNS
tags:
---
## Was ist AdGuard Home
- Netzwerkweiter Werbe- und Tracker-Blocker per DNS (funktioniert auf allen Geräten im WLAN, auch Smart-TVs und Handys)
- Kann zusätzlich eigene lokale DNS-Einträge verwalten (z. B. pve.home.arpa -> eure PVE-IP)
- Kurzvergleich: AdGuard Home hat eine sehr moderne UI und verschlüsseltes DNS (DoH/DoT) eingebaut; Pi-hole ist der bekannte Klassiker mit riesiger Community – beide sind super

## Mit Docker Compose installieren
Datei ~/docker/adguard/compose.yaml:
```yaml
services:
  adguardhome:
    image: adguard/adguardhome:latest
    restart: unless-stopped
    ports:
      - "53:53/tcp"
      - "53:53/udp"
      - "3000:3000/tcp"
      - "8081:80/tcp"
    volumes:
      - ./work:/opt/adguardhome/work
      - ./conf:/opt/adguardhome/conf
```
1. Starten mit docker compose up -d
2. Ersteinrichtung im Browser auf http://DOCKER-IP:3000 durchführen (danach läuft die Admin-UI auf Port 8081)
3. Aktivieren:
	- Zuhause im Router als lokalen DNS-Server eintragen (z. B. FritzBox -> Heimnetz -> Netzwerk -> Netzwerkeinstellungen -> IPv4-Einstellungen -> Lokaler DNS-Server)
	- Optional in Tailscale Admin -> DNS -> Global Nameservers eintragen (dann habt ihr den Werbeblocker auch unterwegs am Handy!)

## Achtung
- Fällt der AdGuard-Server aus, funktioniert im Heimnetz keine Namensauflösung mehr -> nur als Router-DNS setzen wenn der Server stabil 24/7 läuft (und ggf. Notfall-Plan für Mitbewohner / Familie)
