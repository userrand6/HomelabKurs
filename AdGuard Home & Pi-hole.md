---
up: "[[Docker]]"
aliases:
  - AdGuard
  - AdGuard Home
  - Pi-hole
  - Pihole
  - Werbeblocker
  - Lokales DNS
tags:
---
## Links
- AdGuard Home Projekt: https://github.com/AdguardTeam/AdGuardHome
- AdGuard Home Docker: https://github.com/AdguardTeam/AdGuardHome/wiki/Docker
- Pi-hole Projekt: https://pi-hole.net (GitHub: https://github.com/pi-hole/docker-pi-hole)
- Pi-hole Docker: https://docs.pi-hole.net/docker/

## Was sie machen
- Netzwerkweiter Werbe- und Tracker-Blocker per DNS (funktioniert auf allen Geräten im WLAN, auch Smart-TVs und Handys)
- Können zusätzlich eigene lokale DNS-Einträge verwalten (z. B. pve.home.arpa -> eure PVE-IP)
- Beide blocken in der Praxis genau gleich gut, weil sie dieselben Community-Blocklisten nutzen (z. B. HaGeZi oder OISD)

## Vergleich: AdGuard Home vs Pi-hole (v6)
| Thema | AdGuard Home | Pi-hole (v6) |
| --- | --- | --- |
| Verschlüsseltes DNS (DoH / DoT) | Direkt eingebaut | Braucht extra Container (z. B. unbound / cloudflared) |
| Lokales DNS & Wildcards (*.home.domain.de) | Direkt in der UI (DNS Rewrites) | Einzel-Einträge in der UI, Wildcards per dnsmasq-Config |
| Bedienung & UI | Moderne UI + Setup-Assistent | Etwas technischer, starke Detail-Statistiken |
| 1-Klick-Dienstsperren (z. B. TikTok) | Eingebaut | Manuell per Liste / Regex |
| Gruppen-Regeln pro Gerät | Gut | Sehr fein steuerbar |
| Community & Tutorials | Groß | Riesig (fast jedes Einsteiger-Tutorial nutzt Pi-hole) |
| Herkunft / Governance | Open Source (GPLv3), Firma AdGuard (Sitz Zypern) | 100 % Community- & Spenden-finanziertes Open Source |

## Option A: AdGuard Home (Docker Compose)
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
- Starten mit docker compose up -d -> Ersteinrichtung unter http://DOCKER-IP:3000 (danach Admin-UI auf Port 8081)

## Option B: Pi-hole v6 (Docker Compose)
Datei ~/docker/pihole/compose.yaml:
```yaml
services:
  pihole:
    image: pihole/pihole:latest
    restart: unless-stopped
    ports:
      - "53:53/tcp"
      - "53:53/udp"
      - "8081:80/tcp"
    environment:
      TZ: Europe/Berlin
      FTLCONF_webserver_api_password: HIER-SICHERES-PASSWORT
      FTLCONF_dns_listeningMode: ALL
    volumes:
      - ./etc-pihole:/etc/pihole
```
- Starten mit docker compose up -d -> Admin-UI unter http://DOCKER-IP:8081/admin

## Im Netzwerk aktivieren & Achtung
- Zuhause im Router als lokalen DNS-Server eintragen (z. B. FritzBox -> Heimnetz -> Netzwerk -> Netzwerkeinstellungen -> IPv4-Einstellungen -> Lokaler DNS-Server)
- Optional in Tailscale Admin -> DNS -> Global Nameservers eintragen (dann habt ihr den Werbeblocker auch unterwegs am Handy!)
- Achtung: Fällt der DNS-Server aus, geht im Heimnetz keine Namensauflösung mehr -> nur als Router-DNS setzen wenn der Server stabil 24/7 läuft (und ggf. Notfall-Plan für Mitbewohner / Familie)
