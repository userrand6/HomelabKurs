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

## Wichtig vorab: Port 53 auf Debian-VMs (systemd-resolved)
- Auf Debian-13-Cloud-Image-VMs (siehe [[VM Template Aufsetzen]]) belegt `systemd-resolved` lokal `127.0.0.53:53` und `127.0.0.54:53`. Deshalb schlägt `"53:53/tcp"` beim ersten `docker compose up -d` sonst mit `address already in use` fehl.
- Zwei saubere Lösungen:
	- **Option 1 (einfach & sicher im Kurs):** Port 53 in der `compose.yaml` explizit an die LAN-IP der Docker-VM binden, z. B. `"192.168.50.141:53:53/tcp"` und `"192.168.50.141:53:53/udp"`. Lässt das DNS der VM selbst unberührt – **Achtung an Tag 4:** beim Heimnetz-Umzug auf die neue Heim-IP anpassen (siehe [[Zuhause einrichten (Heim-IP)]]).
	- **Option 2 (dauerhaft für `0.0.0.0:53`):** Den `systemd-resolved` Stub-Listener abschalten:
```bash
sudo mkdir -p /etc/systemd/resolved.conf.d
printf "[Resolve]\nDNSStubListener=no\n" | sudo tee /etc/systemd/resolved.conf.d/dns-stub.conf
sudo ln -sf /run/systemd/resolve/resolv.conf /etc/resolv.conf
sudo systemctl reload-or-restart systemd-resolved
```

## Option A: AdGuard Home (Docker Compose)
Ordner vorab anlegen (verhindert `root`-Ordner):
```bash
mkdir -p /opt/stacks/adguard/work /opt/stacks/adguard/conf
cd /opt/stacks/adguard
```
Datei /opt/stacks/adguard/compose.yaml:
```yaml
services:
  adguardhome:
    image: adguard/adguardhome:latest
    restart: unless-stopped
    ports:
      - "53:53/tcp" # oder "<DOCKER-IP>:53:53/tcp" falls systemd-resolved aktiv ist
      - "53:53/udp" # oder "<DOCKER-IP>:53:53/udp" falls systemd-resolved aktiv ist
      - "3000:3000/tcp"
      - "8081:80/tcp"
    volumes:
      - ./work:/opt/adguardhome/work
      - ./conf:/opt/adguardhome/conf
```
- Starten mit `docker compose up -d` -> Ersteinrichtung unter http://DOCKER-IP:3000 (danach Admin-UI auf Port 8081)
- **Wichtig im Setup-Assistenten (Port 3000):** Den Admin-Webinterface-Port im Wizard unbedingt **auf `80` lassen** (NICHT auf `8081` umstellen – Docker mappt Port 80 im Container auf 8081 am Host; sonst sperrt ihr euch aus!)
- **Port-3000-Hinweis:** Port 3000 kollidiert mit [[Homepage]] – AdGuard braucht Port 3000 nur einmalig für den Setup-Wizard. Danach kann die Zeile `"3000:3000/tcp"` aus der `compose.yaml` entfernt werden (oder [[Homepage]] kurz stoppen bzw. auf einen anderen Port legen).

## Option B: Pi-hole v6 (Docker Compose)
Ordner vorab anlegen (verhindert `root`-Ordner):
```bash
mkdir -p /opt/stacks/pihole/etc-pihole
cd /opt/stacks/pihole
```
Datei /opt/stacks/pihole/compose.yaml (`HIER-SICHERES-PASSWORT` vor dem Start durch ein eigenes Passwort ersetzen):
```yaml
services:
  pihole:
    image: pihole/pihole:latest
    restart: unless-stopped
    ports:
      - "53:53/tcp" # oder "<DOCKER-IP>:53:53/tcp" falls systemd-resolved aktiv ist
      - "53:53/udp" # oder "<DOCKER-IP>:53:53/udp" falls systemd-resolved aktiv ist
      - "8081:80/tcp"
    environment:
      TZ: Europe/Berlin
      FTLCONF_webserver_api_password: HIER-SICHERES-PASSWORT
      FTLCONF_dns_listeningMode: ALL
    volumes:
      - ./etc-pihole:/etc/pihole
```
- Starten mit `docker compose up -d` -> Admin-UI unter http://DOCKER-IP:8081/admin
- Hinweis: Harmlose Log-Warnungen zu `CAP_SYS_NICE` / `CAP_SYS_TIME` sind im Standard-Container normal und können ignoriert werden (CLI-Tools wie `dig`/`nslookup` liegen auf Debian 13 bei Bedarf im Paket `bind9-dnsutils`).

## Im Netzwerk aktivieren & Achtung
- Zuhause im Router als lokalen DNS-Server eintragen (z. B. FritzBox -> Heimnetz -> Netzwerk -> Netzwerkeinstellungen -> IPv4-Einstellungen -> Lokaler DNS-Server)
- Optional in Tailscale Admin -> DNS -> Global Nameservers eintragen (dann habt ihr den Werbeblocker auch unterwegs am Handy!)
- Achtung: Fällt der DNS-Server aus, geht im Heimnetz keine Namensauflösung mehr -> nur als Router-DNS setzen wenn der Server stabil 24/7 läuft (und ggf. Notfall-Plan für Mitbewohner / Familie)
