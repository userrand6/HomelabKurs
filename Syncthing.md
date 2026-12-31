---
up: "[[Docker]]"
aliases:
  - Dateisync
  - Sync
tags:
---
## Links
- Projekt: https://syncthing.net (GitHub: https://github.com/syncthing/syncthing)
- Docker Getting Started: https://github.com/syncthing/syncthing/blob/main/README-Docker.md

## Was ist Syncthing
- Open-Source Peer-to-Peer-Dateisynchronisation: hält Ordner direkt zwischen Laptop, Handy und eurem Server synchron – ohne Cloud-Anbieter
- Extrem praktisch z. B. für euren Obsidian-Vault, Uni-Unterlagen oder Fotos
- Vorteil mit eigenem Server: Weil euer Homelab 24/7 läuft, synchronisieren sich Laptop und Handy auch dann, wenn sie nie gleichzeitig online sind

## Wichtig: Sync ist kein Backup!
- Wenn ihr eine Datei auf dem Laptop löscht (oder Ransomware sie verschlüsselt), synchronisiert Syncthing das sofort auf alle anderen Geräte
- Lösung: In Syncthing File Versioning (z. B. Staggered File Versioning) aktivieren UND den Server zusätzlich über PBS / [[321 Backup Strategie]] sichern

## Mit Docker Compose installieren
Ordner anlegen:
```bash
mkdir -p /opt/stacks/syncthing
cd /opt/stacks/syncthing
```
Datei /opt/stacks/syncthing/compose.yaml:
```yaml
services:
  syncthing:
    image: syncthing/syncthing:latest
    hostname: homelab-syncthing
    restart: unless-stopped
    environment:
      PUID: 1000
      PGID: 1000
    ports:
      - "8384:8384"
      - "22000:22000/tcp"
      - "22000:22000/udp"
      - "21027:21027/udp"
    volumes:
      - ./data:/var/syncthing
```

1. Starten mit docker compose up -d
2. Web-UI im Browser öffnen: http://DOCKER-IP:8384 (oder per `sudo tailscale serve --bg --https=8445 http://localhost:8384` bzw. eigene Subdomain per `sudo tailscale serve --service=svc:syncthing --https=443 http://127.0.0.1:8384` – siehe [[HTTPS & Eigene Domain]])
3. Direkt in der Web-UI unter Actions -> Settings -> GUI einen Usernamen und ein Passwort setzen
4. Syncthing auf Laptop / Handy installieren (Android: Syncthing-Fork, iOS: Möbius Sync, Mac/Win/Linux: syncthing.net)
5. Geräte per Geräte-ID (QR-Code) koppeln und den gewünschten Ordner freigeben

## Praxis-Tipps
- Standardmäßig läuft der Sync verschlüsselt über LAN, direktes Internet oder Syncthing-Relays – über [[Tailscale Installieren]] könnt ihr auch feste Tailscale-IPs eintragen
- Ordner-Typen nutzen: z. B. Send Only am Handy und Receive Only am Server, wenn ihr ein reines Einweg-Abladen wollt
- Daten liegen auf der VM in ./data -> Pfad in [[Mein Homelab]] notieren und ins Backup aufnehmen
